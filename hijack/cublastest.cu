#include <cublas_v2.h>
#include <cuda_runtime.h>
#include <stdio.h>
int main() {
  cudaSetDevice(0);
  cudaError_t e = cudaFree(0);                 // init primary context
  printf("cudaFree(0)=%d\n", (int)e);
  cublasHandle_t h;
  cublasStatus_t s = cublasCreate(&h);
  printf("cublasCreate -> %d\n", (int)s);
  if (s == CUBLAS_STATUS_SUCCESS) cublasDestroy(h);
  return 0;
}
