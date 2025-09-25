#include <cstdio>
#include <cublasLt.h>
#include <cuda_runtime.h>
#include <iostream>

int main() {
    int M = 3072, N = 77, K = 768;
    float alpha = 1.0f, beta = 0.0f;

    // Allocate device buffers
    float *dA, *dB, *dC;
    cudaMalloc(&dA, M * K * sizeof(float));
    cudaMalloc(&dB, K * N * sizeof(float));
    cudaMalloc(&dC, M * N * sizeof(float));

    // Create handle
    cublasLtHandle_t lt;
    cublasLtCreate(&lt);

    // Operation descriptor
    cublasLtMatmulDesc_t opDesc;
    cublasLtMatmulDescCreate(&opDesc, CUBLAS_COMPUTE_32F_FAST_TF32, CUDA_R_32F);
    cublasOperation_t transA = CUBLAS_OP_T, transB = CUBLAS_OP_N;
    cublasLtMatmulDescSetAttribute(opDesc, CUBLASLT_MATMUL_DESC_TRANSA, &transA, sizeof(transA));
    cublasLtMatmulDescSetAttribute(opDesc, CUBLASLT_MATMUL_DESC_TRANSB, &transB, sizeof(transB));

    // Layouts
    cublasLtMatrixLayout_t layoutA, layoutB, layoutC;
    cublasLtMatrixLayoutCreate(&layoutA, CUDA_R_32F, K, M, K); // A is KxM, transposed
    cublasLtMatrixLayoutCreate(&layoutB, CUDA_R_32F, K, N, K);
    cublasLtMatrixLayoutCreate(&layoutC, CUDA_R_32F, M, N, M);

    // The single call we want to test
    cublasStatus_t stat = cublasLtMatmul(
        lt, opDesc,
        &alpha,
        dA, layoutA,
        dB, layoutB,
        &beta,
        dC, layoutC,
        dC, layoutC,
        nullptr, nullptr, 0, 0);

    printf("cublasLtMatmul status = %d\n", stat);

	std::cin.get();

    return 0;
}
