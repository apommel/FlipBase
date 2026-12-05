# build.sh's container. Fedora for an LLVM matching Buildroot's (host-mesa-clc).
FROM fedora:45

# Installs can pull libraries newer than the base image's programs expect.
RUN dnf -y upgrade \
 && dnf -y install --setopt=install_weak_deps=False \
      gcc gcc-c++ make which file wget cpio unzip rsync bc git ca-certificates \
      python3 perl patch xz bzip2 gzip tar findutils diffutils ncurses-devel \
      cmake \
      llvm-devel clang-devel spirv-llvm-translator-devel spirv-tools-devel \
 && dnf clean all
