#!/bin/bash

# Get the absolute path of the current directory
current_dir=$(realpath "$(dirname "$0")")

# Get the number of threads
threads=-j$(nproc --all)

# Execute the Docker run command with the absolute path, using all threads for faster compile time
docker run --rm -v "$current_dir/..:/usr/project" docker-sj2 scons $threads