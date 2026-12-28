# V1 调试固件

[交付总览](../README.md) → [购买后操作与调试](../03_购买后操作与调试.md) → [测试记录](../04_验证记录模板.md)。

## 工程与配置

- 源码：[breeho_bringup.ino](breeho_bringup/breeho_bringup.ino)。Arduino-ESP32 3.3.5，`ESP32C3 Dev Module`，UART0 921600，USB CDC on Boot 关闭。
- 引脚与数据包格式以操作说明和原理图为准，不复用旧 ESP32-S3 配置。
- BLE 名称 `Breeho-V1-RAW`，20 字节原始状态包，约 5 Hz。
- MAX30102 原始红/IR 计数约 100 Hz，LIS2DW12 三轴数据；音频为 16 kHz 左通道诊断采集。
- FIFO 溢出时显式报告并丢弃/复位积压样本，不把缺失数据当连续有效记录。
- 心率和血氧返回 null；没有胸部标定算法、临床告警、手机后台服务、鉴权或离线补传。

## 音频抓取

关闭串口监视器，安装 Python 的 pyserial，运行：

```powershell
python -m pip install pyserial
python capture_audio.py --port COM5 --out sample.wav
```

将 COM5 替换为实际 USB-UART 端口。脚本发送 `a`，取 10 秒单声道 PCM16 WAV 和伴随 JSON。期间常规传感器与 BLE 更新暂停。传输不完整时不保存有效 WAV；固件补零的录音名称带 INVALID。链路有效也不代表采到了呼吸音，仍需听音、波形和佩戴对照。

## 构建与实测状态

本机的构建结果见 [构建状态](build_status.json) 和 [编译日志](compile.log)。只有 build_status 中 status 为 passed 才表示该版源码成功构建。成功构建也不代表已烧录、已接到真实硬件或已测得有效生理信号。

2026-09-27：本版成功编译并导出，程序占用 714,510 / 1,310,720 字节，静态 RAM 24,708 / 327,680 字节。`bin/` 包含应用、引导程序、分区表及合并镜像。合并镜像由原生工具生成；不要把应用 bin 和合并 bin 混用，也不要照搬 ESP32-S3 的烧录地址。优先按下文用 Arduino IDE 上传源码。

优先用 Arduino IDE 打开源码，按操作说明接线并上传。预编译二进制如生成则保存到 `bin/`，具体文件和适配目标在构建状态中记录。
