# Config
CONTAINER_NAME = vitis_20_2
IMAGE_NAME = ubuntu:20.04
MOUNT_DIR = /home/anhthh/Upenn 						 # NOTE: change this to the directory you want to mount
INSTALLER = Xilinx_Unified_2020.2_1118_1232.tar.gz   # NOTE: tarball file, this one can be remove right after extract

all: create deps copy install-gui clear-tmp

# Create container with mount dir
create:
	@echo ">>> Creating container $(CONTAINER_NAME) ..."
	sudo docker run -dit \
	  --name $(CONTAINER_NAME) \
	  -v $(MOUNT_DIR):/workspace \
	  -v /tmp/.X11-unix:/tmp/.X11-unix \
	  $(IMAGE_NAME) bash

# Install dependencies inside container
deps:
	@echo ">>> Installing dependencies (GUI + X11 + build tools) ..."
	sudo docker exec -it $(CONTAINER_NAME) bash -c "\
	  apt-get update && apt-get install -y \
	    build-essential \
	    libtinfo5 libncurses5 \
	    libxext6 libxrender1 libxtst6 libxi6 libxrandr2 \
	    libfreetype6 libfontconfig1 \
	    libgtk2.0-0 libgtk-3-0 \
	    libcanberra-gtk-module libcanberra-gtk3-module \
	    libx11-xcb1 libxslt1.1 libxpm4 libatk1.0-0 \
	    libgdk-pixbuf2.0-0 libasound2 \
	    ttf-dejavu fontconfig \
	    x11-apps"

# Copy installer tarball
copy:
	@echo ">>> Copying installer into container ..."
	sudo docker cp $(INSTALLER) $(CONTAINER_NAME):/tmp/

install:
	@echo ">>> Extracting and installing Vitis HLS inside container ..."
	sudo docker exec -it $(CONTAINER_NAME) bash -c "\
	  cd /tmp && \
	  tar -xzvf $(INSTALLER) && \
	  cd Xilinx_Unified_2020.2_1118_1232 && \
	  ./xsetup --batch Install \
	    --agree XilinxEULA,3rdPartyEULA,WebTalkTerms \
	    --location /tools/Xilinx \
	    --products Vitis_HLS"

install-gui:
	@echo ">>> Extracting and running Vitis HLS GUI installer ..."
	xhost +local:docker
	sudo docker exec -it \
	  -e DISPLAY=$$DISPLAY \
	  $(CONTAINER_NAME) bash -c "\
	    cd /tmp && \
	    tar -xzvf $(INSTALLER) && \
		rm $(INSTALLER) && \
	    cd Xilinx_Unified_2020.2_1118_1232 && \
	    ./xsetup && \
		source /tools/Xilinx/Vitis_HLS/2020.2/settings64.sh"

clear-tmp: 
	@echo ">>> clear /tmp/"
	sudo docker exec -it $(CONTAINER_NAME) bash -c "\
		cd / && rm -rf /tmp/* "

# Remove container
clean:
	docker rm -f $(CONTAINER_NAME) || true

