#!/bin/bash
# Setup script to replace turtlebot3_burger URDF with depth camera version
# This script should be run inside the devcontainer

echo "Setting up turtlebot3_burger with depth camera..."

# Backup original file
if [ -f "/opt/ros/noetic/share/turtlebot3_description/urdf/turtlebot3_burger.urdf.xacro" ]; then
    cp /opt/ros/noetic/share/turtlebot3_description/urdf/turtlebot3_burger.urdf.xacro \
       /opt/ros/noetic/share/turtlebot3_description/urdf/turtlebot3_burger.urdf.xacro.bak
    echo "Original file backed up to .bak"
fi

# Copy the modified file
if [ -d "/workspace" ]; then
    cp /workspace/turtlebot3_modifications/turtlebot3_burger.urdf.xacro \
       /opt/ros/noetic/share/turtlebot3_description/urdf/turtlebot3_burger.urdf.xacro
    echo "Modified URDF with depth camera installed successfully!"
else
    echo "Warning: /workspace directory not found"
    exit 1
fi

echo "Setup complete. The turtlebot3_burger now includes a depth camera."
