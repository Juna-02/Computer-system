#include "gpt_mini.h"
#include "utils.h"

#include <algorithm>
#include <cmath>
#include <fstream>
#include <iomanip>
#include <memory>
#include <stdexcept>
#include <string>
#include <vector>

#include <immintrin.h>

using std::max;
using std::unique_ptr;
using std::vector;

namespace {

int sample_from(const float* p, int size) {
    int best_idx = 0;
    float best_val = p[0];
    for (int i = 1; i < size; i++) {
        if (p[i] > best_val) {
            best_val = p[i];
            best_idx = i;
        }
    }
    return best_idx;
}

float* softmax(const float* x, int size) {
    float maxv = *std::max_element(x, x + size);
    float sum = 0;
    float* y = new float[size];
    for (int i = 0; i < size; i++) {
        y[i] = std::exp(x[i] - maxv);
        sum += y[i];
    }
    for (int i = 0; i < size; i++) y[i] /= sum;
    return y;
}

float* transpose(const float* M, int rows, int cols) {
    float* T = new float[cols * rows];
    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            T[j * rows + i] = M[i * cols + j];
        }
    }
    return T;
}

// === Need to Optimize === //

float* matrix_matrix_multiply(const float* A, int m, int k, const float* B, int n) {
    #define Block_out 64 
    float* C = new float[m * n](); 

    for (int i = 0; i < m; i += Block_out) {        // 몇번째 블록 row인지
        for (int p = 0; p < k; p += Block_out) {    // 값을 구할 블록이 교체되는 인덱스. p가 바뀌면 값을 구할 블록도 바뀜. p 순환 완료 -> 하나의 블럭 row연산완료.
            for (int j = 0; j < n; j += Block_out) { 

                int i_bound = std::min(i + Block_out, m);   
                int p_bound = std::min(p + Block_out, k);
                int j_bound = std::min(j + Block_out, n);

                int ii = i;
                
                for (; ii <= i_bound - 8; ii += 8) {
                    int jj = j;
                    for (; jj <= j_bound - 16; jj += 16) {                          // 512비트 단위로 바뀌었으므로 벡터도 16개의 float를 처리함 -> 점프단위도 16으로 수정

                        __m512 c_vec0 = _mm512_loadu_ps(&C[(ii + 0) * n + jj]);     // C의 8개 행에서의 벡터를 레지스터에 로드.
                        __m512 c_vec1 = _mm512_loadu_ps(&C[(ii + 1) * n + jj]);
                        __m512 c_vec2 = _mm512_loadu_ps(&C[(ii + 2) * n + jj]);
                        __m512 c_vec3 = _mm512_loadu_ps(&C[(ii + 3) * n + jj]);
                        __m512 c_vec4 = _mm512_loadu_ps(&C[(ii + 4) * n + jj]);
                        __m512 c_vec5 = _mm512_loadu_ps(&C[(ii + 5) * n + jj]);
                        __m512 c_vec6 = _mm512_loadu_ps(&C[(ii + 6) * n + jj]);
                        __m512 c_vec7 = _mm512_loadu_ps(&C[(ii + 7) * n + jj]);

                        for (int pp = p; pp < p_bound; pp++) {

                            __m512 b_vec = _mm512_loadu_ps(&B[pp * n + jj]);        // 8개 행이 공유하는 B의 연속된 16개 float (16차원 벡터)

                            c_vec0 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 0) * k + pp]), b_vec, c_vec0);  // A의 8개 행에서의 다른 값(scalar)을 붙여넣기. 한 레지스터 내에서는 동일한 값으로 채움.
                            c_vec1 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 1) * k + pp]), b_vec, c_vec1);  // A와 B벡터를 곱한 값을 C의 기존 값에 더하는 과정을(누산) 반복함.
                            c_vec2 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 2) * k + pp]), b_vec, c_vec2);
                            c_vec3 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 3) * k + pp]), b_vec, c_vec3);
                            c_vec4 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 4) * k + pp]), b_vec, c_vec4);
                            c_vec5 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 5) * k + pp]), b_vec, c_vec5);
                            c_vec6 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 6) * k + pp]), b_vec, c_vec6);
                            c_vec7 = _mm512_fmadd_ps(_mm512_set1_ps(A[(ii + 7) * k + pp]), b_vec, c_vec7);
                        }
                        
                        _mm512_storeu_ps(&C[(ii + 0) * n + jj], c_vec0);    // for문이 끝나면 해당 값을 레지스터에서 변수로 다시 저장.
                        _mm512_storeu_ps(&C[(ii + 1) * n + jj], c_vec1);
                        _mm512_storeu_ps(&C[(ii + 2) * n + jj], c_vec2);
                        _mm512_storeu_ps(&C[(ii + 3) * n + jj], c_vec3);
                        _mm512_storeu_ps(&C[(ii + 4) * n + jj], c_vec4);
                        _mm512_storeu_ps(&C[(ii + 5) * n + jj], c_vec5);
                        _mm512_storeu_ps(&C[(ii + 6) * n + jj], c_vec6);
                        _mm512_storeu_ps(&C[(ii + 7) * n + jj], c_vec7);
                    }
                    
                    for (; jj < j_bound; jj++) {        // 자투리 열에 대한 처리.(16단위가 아닌 가로 끝부분)
                        for (int r = 0; r < 8; r++) {   // 벡터가 아닌 스칼라단위로 연산해줘야함.
                            float sum = C[(ii + r) * n + jj];
                            for (int pp = p; pp < p_bound; pp++) {
                                sum += A[(ii + r) * k + pp] * B[pp * n + jj];
                            }
                            C[(ii + r) * n + jj] = sum;
                        }
                    }
                }

                for (; ii < i_bound; ii++) {            // 자투리 행에 대한 처리. (8단위가 아닌 세로 끝부분)
                    int jj = j;                         // 행처리에는 여전히 벡터연산을 적용가능함.
                    for (; jj <= j_bound - 16; jj += 16) {
                        __m512 c_vec = _mm512_loadu_ps(&C[ii * n + jj]);
                        for (int pp = p; pp < p_bound; pp++) {
                            __m512 a_vec = _mm512_set1_ps(A[ii * k + pp]);
                            __m512 b_vec = _mm512_loadu_ps(&B[pp * n + jj]);
                            c_vec = _mm512_fmadd_ps(a_vec, b_vec, c_vec);
                        }
                        _mm512_storeu_ps(&C[ii * n + jj], c_vec);
                    }                       
                    for (; jj < j_bound; jj++) {        // 자투리 행의 자투리 열 처리(다시 스칼라로)
                        float sum = C[ii * n + jj];
                        for (int pp = p; pp < p_bound; pp++) {
                            sum += A[ii * k + pp] * B[pp * n + jj];
                        }
                        C[ii * n + jj] = sum;
                    }
                }
            }
        }
    }
    
    return C;
}


// ======================= //

float* relu(const float* input, int size) {
    float* output = new float[size];
    for (int i = 0; i < size; i++) output[i] = max(0.0f, input[i]);
    return output;
}

struct Linear {
    int in_dim;
    int out_dim;
    float* W;

    Linear(int in_dim, int out_dim, float* weights)
        : in_dim(in_dim), out_dim(out_dim), W(weights) {}

    ~Linear() { delete[] W; }

    float* forward(const float* x, int batch_size) const {
        float* x_transposed = transpose(x, batch_size, in_dim);
        float* y = matrix_matrix_multiply(W, out_dim, in_dim, x_transposed, batch_size);
        delete[] x_transposed;
        float* y_transposed = transpose(y, out_dim, batch_size);
        delete[] y;
        return y_transposed;
    }
};

struct LayerNorm {
    int dim;
    float* gamma;

    explicit LayerNorm(int dim) : dim(dim), gamma(new float[dim]) {
        for (int i = 0; i < dim; i++) gamma[i] = 1.0f;
    }

    ~LayerNorm() { delete[] gamma; }

    float* forward(const float* x) const {
        float mean = 0, var = 0;
        for (int i = 0; i < dim; i++) mean += x[i];
        mean /= dim;
        for (int i = 0; i < dim; i++) var += (x[i] - mean) * (x[i] - mean);
        var /= dim;
        float stdv = std::sqrt(var + 1e-5f);
        float* y = new float[dim];
        for (int i = 0; i < dim; i++) y[i] = gamma[i] * (x[i] - mean) / stdv;
        return y;
    }
};

struct FeedForward {
    Linear fc1;
    Linear fc2;

    FeedForward(int d_model, int d_ff, float* fc1_weights, float* fc2_weights)
        : fc1(d_model, d_ff, fc1_weights), fc2(d_ff, d_model, fc2_weights) {}

    float* forward(const float* x, int batch_size) {
        float* h = fc1.forward(x, batch_size);
        float* r = relu(h, batch_size * fc1.out_dim);
        delete[] h;
        float* o = fc2.forward(r, batch_size);
        delete[] r;
        return o;
    }
};

struct SelfAttention {
    int d_model;
    float* Wq;
    float* Wk;
    float* Wv;
    float* Wo;

    SelfAttention(int d_model, [[maybe_unused]] int n_head_unused, float* Wq_weights, float* Wk_weights,
                  float* Wv_weights, float* Wo_weights)
        : d_model(d_model),
          Wq(Wq_weights),
          Wk(Wk_weights),
          Wv(Wv_weights),
          Wo(Wo_weights) {}

    ~SelfAttention() {
        delete[] Wq;
        delete[] Wk;
        delete[] Wv;
    }

    float* forward(const float* x, int T) {
        float* Q = matrix_matrix_multiply(x, T, d_model, Wq, d_model);
        float* K = matrix_matrix_multiply(x, T, d_model, Wk, d_model);
        float* V = matrix_matrix_multiply(x, T, d_model, Wv, d_model);

        float* KT = transpose(K, T, d_model);
        float* scores = matrix_matrix_multiply(Q, T, d_model, KT, T);
        for (int i = 0; i < T * T; i++) scores[i] /= std::sqrt(static_cast<float>(d_model));
        delete[] KT;

        float* attn = new float[T * T];
        for (int i = 0; i < T; i++) {
            float* row_softmax = softmax(scores + i * T, i + 1);
            for (int j = 0; j <= i; ++j) {
                attn[i * T + j] = row_softmax[j];
            }
            delete[] row_softmax;
            for (int j = i + 1; j < T; ++j) {
                attn[i * T + j] = 0.0f;
            }
        }
        delete[] scores;

        float* out = matrix_matrix_multiply(attn, T, T, V, d_model);
        delete[] attn;
        delete[] Q;
        delete[] K;
        delete[] V;

        float* out_proj = matrix_matrix_multiply(out, T, d_model, Wo, d_model);

        delete[] out;
        return out_proj;
    }
};

struct TransformerBlock {
    SelfAttention attn;
    FeedForward ffn;
    LayerNorm ln1;
    LayerNorm ln2;

    TransformerBlock(int d_model, int n_head, int d_ff, float* Wq_weights, float* Wk_weights,
                     float* Wv_weights, float* Wo_weights, float* fc1_weights, float* fc2_weights)
        : attn(d_model, n_head, Wq_weights, Wk_weights, Wv_weights, Wo_weights),
          ffn(d_model, d_ff, fc1_weights, fc2_weights),
          ln1(d_model),
          ln2(d_model) {}

    float* forward(const float* x, int T, int d_model) {
        float* x_norm = new float[T * d_model];
        for (int t = 0; t < T; t++) {
            float* norm = ln1.forward(x + t * d_model);
            for (int i = 0; i < d_model; i++) x_norm[t * d_model + i] = norm[i];
            delete[] norm;
        }

        float* attn_out = attn.forward(x_norm, T);
        delete[] x_norm;

        float* out = new float[T * d_model];
        for (int i = 0; i < T * d_model; i++) out[i] = x[i] + attn_out[i];
        delete[] attn_out;

        float* final_out = new float[T * d_model];
        float* y_norm = new float[T * d_model];
        for (int t = 0; t < T; t++) {
            float* norm = ln2.forward(out + t * d_model);
            for (int i = 0; i < d_model; i++) y_norm[t * d_model + i] = norm[i];
            delete[] norm;
        }
        
        float* f = ffn.forward(y_norm, T);
        delete[] y_norm;
        for (int i = 0; i < T * d_model; i++) final_out[i] = out[i] + f[i];
        delete[] f;
        delete[] out;
        return final_out;
    }
};

}  // namespace

struct GPTMini::Impl {
    int vocab_size;
    int d_model;
    int n_head;
    int d_ff;
    int n_layer;
    vector<unique_ptr<TransformerBlock>> blocks;
    Linear embed;
    Linear lm_head;
    bool dump_enabled = false;
    std::string dump_dir;

    Impl(int vocab, int d_model, int n_head, int d_ff, int n_layer, float* embed_weights,
         float* lm_head_weights, const vector<GPTMini::BlockWeights>& block_weights)
        : vocab_size(vocab),
          d_model(d_model),
          n_head(n_head),
          d_ff(d_ff),
          n_layer(n_layer),
          blocks(),
          embed(vocab, d_model, embed_weights),
          lm_head(d_model, vocab, lm_head_weights) {
        blocks.reserve(n_layer);
        for (int i = 0; i < n_layer; i++) {
            const auto& bw = block_weights[i];
            blocks.emplace_back(std::make_unique<TransformerBlock>(d_model, n_head, d_ff, bw.Wq,
                                                                   bw.Wk, bw.Wv, bw.Wo, bw.fc1,
                                                                   bw.fc2));
        }
    }

    void enable_layer_dumping(const std::string& directory) {
        utils::enable_layer_dumping(dump_enabled, dump_dir, directory);
    }

    void dump_layer_output(const float* data, int rows, int cols) {
        utils::dump_layer_output(dump_enabled, dump_dir, data, rows, cols);
    }

    float* embed_tokens(const vector<int>& tokens) {
        int T = tokens.size();
        float* x = new float[T * d_model];
        for (int t = 0; t < T; t++) {
            int id = tokens[t];
            for (int i = 0; i < d_model; i++) x[t * d_model + i] = embed.W[id * d_model + i];
        }
        return x;
    }

    int generate_next(const vector<int>& context) {
        int T = context.size();
        float* x = embed_tokens(context);
        for (int layer = 0; layer < n_layer; ++layer) {
            float* new_x = blocks[layer]->forward(x, T, d_model);
            delete[] x;
            x = new_x;
        }
        dump_layer_output(x, T, d_model);
        float* logits = lm_head.forward(x + (T - 1) * d_model, 1);
        float* probs = softmax(logits, vocab_size);
        int next = sample_from(probs, vocab_size);
        
        delete[] x;
        delete[] logits;
        delete[] probs;
        return next;
    }
};

GPTMini::GPTMini(int vocab, int d_model, int n_head, int d_ff, int n_layer,
                 float* embed_weights, float* lm_head_weights,
                 const vector<BlockWeights>& block_weights)
    : impl(new Impl(vocab, d_model, n_head, d_ff, n_layer, embed_weights, lm_head_weights,
                    block_weights)) {}

GPTMini::~GPTMini() { delete impl; }

int GPTMini::generate_next(const vector<int>& context) { return impl->generate_next(context); }

void GPTMini::enable_layer_dumping(const std::string& directory) {
    impl->enable_layer_dumping(directory);
}

