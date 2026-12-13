FROM osrf/ros:humble-desktop

RUN apt-get update && apt-get install -y \
    python3-colcon-common-extensions \
    && rm -rf /var/lib/apt/lists/*

ARG UID=1000
ARG GID=1000
RUN groupadd -g $GID dev && useradd -m -u $UID -g $GID -s /bin/bash dev \
    && echo "source /opt/ros/humble/setup.bash" >> /home/dev/.bashrc \
    && echo '[ -f /workspace/install/setup.bash ] && source /workspace/install/setup.bash' >> /home/dev/.bashrc

USER dev
WORKDIR /workspace
CMD ["bash"]
