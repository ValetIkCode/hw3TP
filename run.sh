#!/bin/bash

COMMAND=$1

if [ "$COMMAND" = "build_generator" ]; then
    docker build -t tp-generator ./generator

elif [ "$COMMAND" = "run_generator" ]; then
    mkdir -p data
    docker run --rm -v "$(pwd)/data:/data" tp-generator

elif [ "$COMMAND" = "create_local_data" ]; then
    mkdir -p local_data
    python3 generator/generate.py local_data

elif [ "$COMMAND" = "build_reporter" ]; then
    docker build -t tp-reporter ./reporter

elif [ "$COMMAND" = "run_reporter" ]; then
    mkdir -p data
    docker run --rm -v "$(pwd)/data:/data" tp-reporter

elif [ "$COMMAND" = "structure" ]; then
    find . -maxdepth 3 -print

elif [ "$COMMAND" = "clear_data" ]; then
    mkdir -p data
    rm -f data/*

elif [ "$COMMAND" = "inside_generator" ]; then
    mkdir -p data
    docker run --rm -v "$(pwd)/data:/data" tp-generator ls -la /data

elif [ "$COMMAND" = "inside_reporter" ]; then
    mkdir -p data
    docker run --rm -v "$(pwd)/data:/data" tp-reporter ls -la /data

else
    echo "Unknown command"
    echo "Commands:"
    echo "  build_generator"
    echo "  run_generator"
    echo "  create_local_data"
    echo "  build_reporter"
    echo "  run_reporter"
    echo "  structure"
    echo "  clear_data"
    echo "  inside_generator"
    echo "  inside_reporter"
fi
