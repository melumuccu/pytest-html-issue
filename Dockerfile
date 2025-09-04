# Base Image
FROM ubuntu:22.04

# 環境変数の設定 (非対話モード、UTF-8)
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG C.UTF-8

# Python 3.11.4 をインストールするために PPA (deadsnakes) を使用
RUN apt-get update && \
    apt-get install -y software-properties-common && \
    add-apt-repository ppa:deadsnakes/ppa && \
    apt-get update && \
    apt-get install -y python3.11 python3.11-venv python3-pip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# pip のアップグレード
RUN python3.11 -m pip install --upgrade pip

# 作業ディレクトリの設定
WORKDIR /app

# requirements.txt をコンテナにコピー
COPY requirements.txt .

# requirements.txt に記載のライブラリをインストール
RUN pip install --no-cache-dir -r requirements.txt

# プロジェクト全体をコンテナにコピー
COPY . .

# コンテナ起動時のデフォルトコマンド (何もしない)
CMD ["/bin/bash"]
