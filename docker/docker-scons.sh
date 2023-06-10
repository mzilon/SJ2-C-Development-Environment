#!/bin/bash

# Get the absolute path of the current directory
current_dir=$(realpath "$(dirname "$0")")

# Execute the Docker run command with the absolute path
docker run --rm -v "$current_dir/..:/usr/project" docker-sj2 scons $1