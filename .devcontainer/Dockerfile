# Use an official OSRF ROS image that already has OpenGL/GLX capabilities for rendering
FROM osrf/ros:noetic-desktop-full

ENV DEBIAN_FRONTEND=noninteractive
ENV TURTLEBOT3_MODEL=burger



# 1. Install system tools and fundamental build dependencies
RUN apt-get update && apt-get install -y \
    nvidia-cuda-toolkit \
    curl \
    gnupg2 \
    lsb-release \
    sudo \
    git \
    nano \
    wget \
    build-essential \
    python3-catkin-tools \
    python3-osrf-pycommon \
    && rm -rf /var/lib/apt/lists/*

# 2. Install specific third-party dependencies required by HKUST FALCON
RUN apt-get update && apt-get install -y \
    linux-tools-generic \
    linux-tools-common \
    libarmadillo-dev \
    libgoogle-glog-dev \
    libdw-dev \
    libc++1 \
    libc++abi1 \
    ros-noetic-geographic-msgs \
    ros-noetic-hector-models \
    ros-noetic-cmake-modules \
    ros-noetic-pcl-conversions \
    ros-noetic-octomap-ros \
    ros-noetic-octomap-rviz-plugins \
    ros-noetic-turtlebot3-description \
    ros-noetic-gazebo-plugins \
    ros-noetic-turtlebot3 \
    ros-noetic-turtlebot3-simulations \
    mesa-utils \
    && rm -rf /var/lib/apt/lists/*

# 3. Download and unpack Open3D C++ Package with modern C++11 ABI matching ROS Noetic
RUN mkdir -p /opt/open3d && \
    wget https://github.com/isl-org/Open3D/releases/download/v0.19.0/open3d-devel-linux-x86_64-cxx11-abi-cuda-0.19.0.tar.xz -O /tmp/open3d.tar.xz && \
    tar -xvf /tmp/open3d.tar.xz -C /opt/open3d/ --strip-components=1 && \
    rm /tmp/open3d.tar.xz

RUN git clone --depth 1 --branch v2.7.1 https://github.com/stevengj/nlopt.git \
    && cd nlopt \
    && mkdir build && cd build \
    && cmake .. \
    && make -j$(nproc) \
    && make install \
    && cd ../.. && rm -rf nlopt


# 4. Source setup on terminal startup
RUN echo "source /opt/ros/noetic/setup.bash" >> ~/.bashrc && \
    echo "if [ -f /workspace/devel/setup.bash ]; then source /workspace/devel/setup.bash; fi" >> ~/.bashrc

# for profiling
RUN ln -s /usr/lib/linux-tools/*-generic/perf /usr/bin/perf || true
ENV CMAKE_BUILD_TYPE=RelWithDebInfo