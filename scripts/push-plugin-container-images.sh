#!/bin/bash

set -e

localImage="localhost/rhdh-loadtest-plugins"
remoteRepo="quay.io/backstage-performance/rhdh-loadtest-plugins"

# list local podman containers
for tag in $(podman images --filter=reference="$localImage:*" --format '{{.Tag}}' | grep -v -e "-n$" | grep -e "1.45"); do
    echo "Pushing $localImage:$tag to $remoteRepo:$tag"
    podman push "$localImage:$tag" "$remoteRepo:$tag" &
    sleep 1s
done
wait