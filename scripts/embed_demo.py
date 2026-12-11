"""Minimal UniXcoder embedding demo (kept from the first smoke test).

Run from the project root: python scripts/embed_demo.py
"""

import sys
from pathlib import Path

import torch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from unixcoder import UniXcoder

# 1. 自动检测并使用 GPU 或 CPU
device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
print(f"当前使用的设备: {device}")

# 2. 实例化 UniXcoder 模型
# 第一次运行此代码时，程序会自动联网下载 microsoft/unixcoder-base 模型的权重到本地缓存
print("正在加载 UniXcoder 模型...")
model = UniXcoder("microsoft/unixcoder-base")
model.to(device)
print("模型加载成功！")

# 3. 准备一段测试代码
code_snippet = "def calculate_sum(a, b):\n    return a + b"

# 4. 对代码进行 Tokenize 并转为张量
tokens_ids = model.tokenize([code_snippet], max_length=512, mode="<encoder-only>")
source_ids = torch.tensor(tokens_ids).to(device)

# 5. 获取代码的向量表示（Embedding）
tokens_embeddings, sentence_embedding = model(source_ids)

print("代码文本:", code_snippet)
print("生成的句子向量维度 (Sentence embedding shape):", sentence_embedding.shape)