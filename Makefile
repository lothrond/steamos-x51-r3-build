# Copyright (C) 2025, lothrond <lothrond@proton.me>
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

include config.mk

# Define ALL_PKGS:
ALL_PKGS := $(BASE_PKGS) $(LINUX_PKGS) $(GFX_PKGS) $(DESKTOP_PKGS) $(MEDIA_PKGS) $(DEV_PKGS)

# Main make build operation.
build: build-pkgs sign-pkgs repo-pkgs db-pkgs

# Make all packages in source code repositories from packages file.
build-pkgs: $(ALL_PKGS)
	@./build $(BASE_PKGS)
	@./build $(LINUX_PKGS)
#	@./build $(GFX_PKGS)
#	@./build $(DESKTOP_PKGS)
#	@./build $(MEDIA_PKGS)
#	@./build $(DEV_PKGS)

# Sign all built packages in source code repositories from packages file.
sign-pkgs: $(ALL_PKGS)
	@./sign $(BASE_PKGS)
	@./sign $(LINUX_PKGS)
#	@./sign $(GFX_PKGS)
#	@./sign $(DESKTOP_PKGS)
#	@./sign $(MEDIA_PKGS)
#	@./sign $(DEV_PKGS)

# Move built packages in source code repositories from packages file to local repo.
repo-pkgs: $(ALL_PKGS)
	@./repo $(BASE_PKGS)
	@./repo $(LINUX_PKGS)
#	@./repo $(GFX_PKGS)
#	@./repo $(DESKTOP_PKGS)
#	@./repo $(MEDIA_PKGS)
#	@./repo $(DEV_PKGS)

# Make database for local repo from packages in packages file.
db-pkgs: $(ALL_PKGS)
	@./db $(BASE_PKGS)
	@./db $(LINUX_PKGS)
#	@./db $(GFX_PKGS)
#	@./db $(DESKTOP_PKGS)
#	@./db $(MEDIA_PKGS)
#	@./db $(DEV_PKGS)

# Clean all packages in source code repositories from packages file.
clean-pkgs: $(ALL_PKGS)
	@./clean $(BASE_PKGS)
	@./clean $(LINUX_PKGS)
#	@./clean $(GFX_PKGS)
#	@./clean $(DESKTOP_PKGS)
#	@./clean $(MEDIA_PKGS)
#	@./clean $(DEV_PKGS)

#####################################
## Other package build operations: ##
#####################################

# Initialize all source code repos.
repos-init: $(ALL_PKGS)
	@./init $(BASE_PKGS)
	@./init $(LINUX_PKGS)
	@./init $(GFX_PKGS)
	@./init $(DESKTOP_PKGS)
	@./init $(MEDIA_PKGS)
	@./init $(DEV_PKGS)

# Sync/Update all source code repos.
repos-sync: $(ALL_PKGS)
	@./sync $(BASE_PKGS)

