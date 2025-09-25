import sys
import argparse
import os
import math
import time

sys.path.append(os.path.join(os.path.dirname(__file__), '..'))

from trainer import Trainer
import utils

# Training settings
parser = argparse.ArgumentParser(description='vllm inference',
                                 formatter_class=argparse.ArgumentDefaultsHelpFormatter)
parser.add_argument('--batch_size', type=int, default=32, help='input batch size for training')
parser.add_argument('--epochs', type=int, default=90, help='number of epochs to train')
parser.add_argument('--scheduler_ip', type=str, required=True)
parser.add_argument('--scheduler_port', type=int, default=6889)
parser.add_argument('--trainer_port', type=int)
parser.add_argument('--job_id', type=int, default=-1)


if __name__ == '__main__':
    args = parser.parse_args()

    print("Running vllm_infer")
    trainer = Trainer(args.scheduler_ip, args.scheduler_port, utils.get_host_ip(), args.trainer_port, args.job_id, args.batch_size)
    for i in range(1000):
        trainer.record(1)
        time.sleep(0.02)
    trainer.close()
