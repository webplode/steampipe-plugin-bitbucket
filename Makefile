STEAMPIPE_INSTALL_DIR ?= ~/.steampipe
BUILD_TAGS = netgo
PLUGIN_ORG ?= webplode
PLUGIN_STREAM ?= latest
PLUGIN_INSTALL_DIR = $(STEAMPIPE_INSTALL_DIR)/plugins/hub.steampipe.io/plugins/$(PLUGIN_ORG)/bitbucket@$(PLUGIN_STREAM)
install:
	mkdir -p $(PLUGIN_INSTALL_DIR)
	go build -trimpath -o $(PLUGIN_INSTALL_DIR)/steampipe-plugin-bitbucket.plugin -tags "${BUILD_TAGS}" *.go
