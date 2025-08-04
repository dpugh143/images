#!/bin/bash

make build

make deploy IMG=cloud-native-devhost:latest REGISTRY_PUSH=false

k3d image import cloud-native-devhost:latest -c marimba-demo