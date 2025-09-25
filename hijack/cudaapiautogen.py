#!/usr/bin/env python3
import re
import sys
import argparse
from pathlib import Path

def main():
    ap = argparse.ArgumentParser(description="Generate CUDA forward stubs with CUDA_ENTRY_CALL template.")
    ap.add_argument("--newsyms", required=True, help="File of prototypes (one per line).")
    ap.add_argument("--exclude", help="File of names to skip (one per line).")
    args = ap.parse_args()

    in_list = []
    with open(args.newsyms, "r") as f:
        for sym in f:
            in_list.append(sym.strip())
    
    exclude_list = []
    with open(args.exclude, "r") as f:
        for sym in f:
            exclude_list.append(sym.strip())

    in_set = set(in_list)
    exclude_set = set(exclude_list)

    final_list = []
    for sym in in_set:
        if sym not in exclude_set:
            final_list.append(sym)

    final_list.sort()
    for sym in final_list:
        print(sym)

if __name__ == "__main__":
    main()
