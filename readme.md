# helloos

从零写一个引导扇区：机器加电后 BIOS 把这段 512 字节读进 `0x7c00`，它清屏、打印一行字，然后停机。

## 内容

| 文件 | 作用 |
| --- | --- |
| `boot.asm` | 引导扇区源码（16 位实模式汇编） |
| `make.bat` | `nasm boot.asm -o boot.img` |
| `boot.img` | 编译产物，正好 512 字节，结尾是 `0x55 0xAA` |

## 运行

编译需要 NASM。用 QEMU 启动：

```
qemu-system-i386 -fda boot.img
```

屏幕上会显示 `Start boot HelloOS.`。
