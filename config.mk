# Variables.
ENVIRONMENT             ?=
APP_DIR                 ?= .
DOCKERFILE              ?= ./docker/Dockerfile.rgs
IMAGE_TAG               ?= latest
REGISTRY_HOST           ?= ghcr.io/utexo-protocol
IMAGE_NAME              ?= rapid-gossip-sync-server
CURRENT_DATE_TIME       := $(shell date +'%Y-%m-%d')
LATEST_COMMIT           := $(shell git rev-parse --short HEAD)

# Image names.
IMAGE_RGS_BACKUP = $(REGISTRY_HOST)/$(IMAGE_NAME)$(ENVIRONMENT):$(CURRENT_DATE_TIME)-$(LATEST_COMMIT)
IMAGE_RGS_LATEST = $(REGISTRY_HOST)/$(IMAGE_NAME)$(ENVIRONMENT):$(IMAGE_TAG)
