# 本地图片 OCR 验证记录

## 范围

- 新增独立、可选的 PNG/JPEG OCR 适配器，使用 RapidOCR + ONNX Runtime 在本机推理。
- 适配器只返回识别行、四点坐标框与置信度；不会将文本解释或写入任何医学字段。结果明确标记需要人工确认。
- 限制输入为 10 MiB、25 MP；导入适配器本身不要求安装 OCR 依赖。依赖缺失时以 `OCRUnavailable` 明确报错，输入图片问题为 `OCRAdapterError`（`ValueError` 子类）。

## 环境与合成样本验证

- 环境：项目 `backend/.venv`，Python 3.12；`rapidocr_onnxruntime 1.4.4`、`onnxruntime 1.32.0`、`Pillow 13.0.0`。
- 用 Windows 字体 `C:\Windows\Fonts\Deng.ttf` 本地渲染 1050×320 PNG，内容为“肺功能报告”、“FEV1/FVC 0.61”、“检查日期 2026-11-22”。该图由测试代码现场合成，不涉及真实患者资料，也不修改任何用户图片。
- 真实 OCR 识别测试通过：能识别完整中文标题“肺功能报告”和英文数值行“FEV1/FVC 0.61”；测试同时校验输出含文本、坐标、0–1 置信度，且医学字段未应用、人工确认标记开启。
- 命令：`.venv\\Scripts\\python.exe -m pytest -q test_ocr_adapter.py`；结果 `3 passed`。包括可选引擎缺失时报错、非法/超限图片拒绝和本地合成样本实际推理。

## 边界

验证只说明本地合成图片的 OCR 通路可运行，不代表真实报告照片准确率、医学数据抽取准确率或临床适用性。旋转、反光、低清晰度、复杂表格及不同医院版式需要后续用经授权且脱敏的样本另行评估；OCR 原文仍需用户或医护人员核对。首次初始化 RapidOCR 若无法取得模型，会抛出 `OCRUnavailable`，不会伪造识别结果。
