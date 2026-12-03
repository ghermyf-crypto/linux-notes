# Etc/sysctl.d/sysctl.conf

## Recommended settings for /etc/sysctl.d/sysctl.conf

| Parameter | Insecure | Recommended | Verdict |
| :---- | :---- | :---- | :---- |
| kernel.kptr\_restrict | 0 | 2 | ⚠️ Partial |
| net.ipv4.icmp\_echo\_ignore\_broadcasts | 0 | 1 | ✅ |
| kernel.dmesg\_restrict | 0 | 1 | ✅ |
| net.ipv4.tcp\_syncookies | 0 | 1 | ✅ |
| kernel.randomize\_va\_space | 0 or 1 | 2 | ✅ |
| net.ipv4.ip\_forward | 1 | 0 (end-host) | ⚠️ Risky |

