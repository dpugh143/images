include versions.env
export

APP_NAME=cloud-native-devhost
TAG=latest
IMAGE_NAME=$(APP_NAME):$(TAG)
K3D_CLUSTER_NAME=marimba-demo

.PHONY: build run shell push-k3d clean

## Build the development image
build:
	docker build \
		--build-arg GO_VERSION=$(GO_VERSION) \
		--build-arg OPERATOR_SDK_VERSION=$(OPERATOR_SDK_VERSION) \
		--build-arg KUBECTL_VERSION=$(KUBECTL_VERSION) \
		-t $(IMAGE_NAME) .

## Run the image locally with the current dir mounted
run:
	docker run -it --rm \
		-v $(PWD):/workspace \
		-v /var/run/docker.sock:/var/run/docker.sock \
		$(IMAGE_NAME)

## Open a shell into the running container (if detached)
shell:
	docker exec -it $$(docker ps -qf "ancestor=$(APP_NAME)") bash

deploy:
	IMG=cloud-native-devhost:latest REGISTRY_PUSH=false

## Import the built image into your local k3d cluster
push-k3d:
	k3d image import $(IMAGE_NAME) -c $(K3D_CLUSTER_NAME) 

## Clean up built images
clean:
	docker rmi -f $(IMAGE_NAME) || true