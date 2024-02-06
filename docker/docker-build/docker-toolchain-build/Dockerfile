FROM ubuntu:latest as builder

WORKDIR /dependencies
COPY gcc-arm-none-eabi-8-2019-q3-update-linux.tar.bz2 .

WORKDIR /home/dev
RUN apt-get update && apt-get install -y lbzip2 && \
    tar xf /dependencies/gcc-arm-none-eabi-8-2019-q3-update-linux.tar.bz2 && \
    rm -rf gcc-arm-none-eabi-8-2019-q3-update/share/doc

FROM frolvlad/alpine-glibc:latest

ENV LANG C.UTF-8
ENV RUBY_MAJOR 3.1
ENV RUBY_VERSION 3.1.4
ENV RUBY_DOWNLOAD_SHA256 1b6d6010e76036c937b9671f4752f065aeca800a6c664f71f6c9a699453af94f

RUN apk add --no-cache \
    python3 \
    py3-setuptools \
    scons \
    ruby ruby-bundler \
    gcc musl-dev &&\
    apk update

COPY --from=builder /home/dev/ /home/dev/
ENV PATH="/home/dev/gcc-arm-none-eabi-8-2019-q3-update/bin:${PATH}"

WORKDIR /usr/project
