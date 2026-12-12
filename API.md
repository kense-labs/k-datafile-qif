# 账簿交换接口草案

建议导入名为 `datafile_qif`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_transactions(input, options) -> Result
qif_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 格式描述与数据文件，首个夹具使用「为账簿交换构造最小有效格式描述与数据文件，调用 parse_transactions。对照组覆盖原始样例和包含空值的变体」 |
| 成功 | 返回字段模型及元信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。截断数据报告最后成功读取的位置 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
