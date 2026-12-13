#!/bin/bash

dnf -y remove \
  moby-engine \
  docker-cli \
  docker-buildx \
  containerd

groupdel docker
