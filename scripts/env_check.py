from itertools import islice
from datasets import load_dataset

ds = load_dataset(
    "Goedel-LM/Goedel-Pset-v1",
    split="train",
    streaming=True,
)

# 使用缓冲区打乱后抽样，避免只检查数据开头一段
sample = list(islice(ds.shuffle(seed=42, buffer_size=1000), 100))

print("样本数：", len(sample))
print("字段：", list(sample[0].keys()) if sample else "没有读到样本")

for row in sample[:5]:
    print("\nproblem_id:", row.get("problem_id"))
    print("informal:", str(row.get("informal_statement", ""))[:300])
    print("formal:", str(row.get("formal_statement", ""))[:300])

print("\n空 informal 数量：",
      sum(not row.get("informal_statement") for row in sample))
print("空 formal 数量：",
      sum(not row.get("formal_statement") for row in sample))
print("唯一 problem_id 数量：",
      len({row.get("problem_id") for row in sample}))