#include <iostream>
#include <cuda_runtime.h>

int main() {
	int count;
	cudaGetDeviceCount(&count);
	std::cout << "Cuda device count: " << count << std::endl;
	
	return 0;
}
