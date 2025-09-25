set -o errexit
set -o pipefail
set -o nounset
set -o xtrace

pushd "$(dirname "$0")/.." >/dev/null

python3 worker.py --trace config/test_gvm.csv \
	--mount "~/GCgroupProject/playground/infer/diffusion:/diffusion"\
	--mount "~/.cache/huggingface:/root/.cache/huggingface"\
	--log_path results/test_gvm_results.csv 2>&1 | tee backup_logs/test_gvm.log

popd >/dev/null
