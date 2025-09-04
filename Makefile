# 変数定義
IMAGE_NAME = pytest-sample-project
CONTAINER_NAME = $(IMAGE_NAME)-container
CURRENT_DIR = $(shell pwd)
OUTPUT_DIR = $(CURRENT_DIR)/output

.PHONY: help build shell test clean

# デフォルトターゲット
help:
	@echo "利用可能なコマンド:"
	@echo "  make build      - Dockerイメージをビルドします"
	@echo "  make shell      - コンテナを起動してシェルに入ります"
	@echo "  make test       - コンテナ内でpytestを実行します"
	@echo "  make clean      - 生成されたレポートやキャッシュを削除します"

# Dockerイメージをビルド
build:
	docker build -t $(IMAGE_NAME) .

# コンテナを起動してインタラクティブなシェルを起動
# -v $(CURRENT_DIR):/app : ホストの現在地をコンテナの/appにマウント
shell:
	docker run -it --rm \
		-v $(CURRENT_DIR):/app \
		--name $(CONTAINER_NAME) \
		$(IMAGE_NAME)

# テストを実行
test:
	docker run --rm \
		-v $(CURRENT_DIR):/app \
		$(IMAGE_NAME) \
		pytest --trace-config

# 生成されたファイルをクリーンアップ
clean:
	rm -rf $(OUTPUT_DIR)
	rm -rf .pytest_cache
	find . -type d -name "__pycache__" -exec rm -r {} +
