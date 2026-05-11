FROM ros:humble-ros-base
ENV DEBIAN_FRONTEND=noninteractive

# ::: [S1] DEPENDENCIES :::

RUN apt-get update && apt-get install -y \
	git \
	neovim \
	nano \
	wget \
	curl \
	htop \
	net-tools \
	iputils-ping \
	usbutils \
	apt-transport-https \
	libgl1-mesa-glx \
	libgl1-mesa-dri \
	ros-humble-perception-pcl \
	ros-humble-pcl-ros \
	ros-humble-robot-localization \
	ros-humble-navigation2 \
	ros-humble-nav2-bringup \
	ros-humble-xacro \
	ros-dev-tools \
	ros-humble-mavros \
	ros-humble-mavros-extras \
	python3-pip \
	build-essential \
	python3-colcon-common-extensions \
	ros-humble-cv-bridge \
	ros-humble-image-transport \
	libasio-dev \
	libboost-all-dev \
	libapr1-dev \
	libaprutil1-dev \
	ros-humble-rviz2 \
	software-properties-common \
	lsb-release \
	x11-apps \
	&& rm -rf /var/lib/apt/lists/*

RUN curl -sSL https://packages.osrfoundation.org/gazebo.gpg \
	| gpg --dearmor -o /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg

RUN echo "deb [signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] \
	http://packages.osrfoundation.org/gazebo/ubuntu-stable jammy main" \
	> /etc/apt/sources.list.d/gazebo-stable.list

#RUN apt-get update && apt-get install -y \
#	gz-harmonic \
#	ros-humble-ros-gzharmonic \
#	&& rm -rf /var/lib/apt/lists/*


RUN apt-get update && apt-get install -y \
	python3-jinja2 \
	python3-empy \
	python3-toml \
	python3-numpy \
	python3-yaml \
	python3-setuptools \
	ninja-build \
	exiftool \
	zip \
	unzip \
	cmake \
	pkg-config \
	genromfs \
	ccache \
	g++ \
	make \
	libc6-dev \
	libxml2-utils \
	xsltproc \
	protobuf-compiler \
	&& rm -rf /var/lib/apt/lists/*

RUN apt-get update && apt-get install -y \
	ros-humble-ros-gz \
	ros-humble-ros-gz-bridge \
	ros-humble-ros-gz-sim \
	ros-humble-ros-gz-image \
	&& rm -rf /var/lib/apt/lists/*

RUN git clone -b v2.4.3 https://github.com/eProsima/Micro-XRCE-DDS-Agent.git /tmp/Micro-XRCE-DDS-Agent && \
	cd /tmp/Micro-XRCE-DDS-Agent && \
	mkdir build && \
	cd build && \
	cmake .. && \
	make -j$(nproc) && \
	make install && \
	rm -rf /tmp/Micro-XRCE-DDS-Agent
	

RUN echo "force_color_prompt=yes" >> /root/.bashrc && \
	echo "export PS1='\[\033[01;31m\]\u@\h[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$'" >> /root/.bashrc


WORKDIR /root/pixhawk_ws
COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENV RCUTILS_COLORIZED_OUTPUT=1
ENV TERM=xterm-256color
ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
