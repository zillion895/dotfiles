# System research notes

Reserved for hardware, boot, and kernel research.

## Questions to investigate

- Is the iGPU (`i915`/`xe`) available for PRIME offload? The explicit package
  list has no Intel GPU driver package, but the CPU has one. Check
  `lspci -k` and `glxinfo`/`vulkaninfo`.
- NVIDIA suspend/resume reliability: inspect
  `journalctl -b -u nvidia-suspend -u nvidia-resume` after a suspend cycle.
- Secure Boot is enabled in user mode with `sbctl`. Document the exact key
  enrollment/re-signing procedure before the next kernel update.
- `nowatchdog` on the cmdline: confirm whether the hardware watchdog is needed.
- `systemd-networkd-wait-online` failure (status 1) on boot. Find the slow
  interface or adjust `RequiredForOnline`/timeout.
- Data disk `nvme1n1p2` is NTFS and not mounted via fstab. Decide whether to
  automount it (and whether to use `ntfs3`).
- No firewall is configured. Evaluate `ufw` or `nftables` for untrusted
  networks, especially with `ollama` listening locally.
- zram is 4 GiB with zstd. Tune size/algorithm based on memory pressure.
- Monitor scale 1.6 on `eDP-1` and 1 on `DP-2`: check cursor/UI consistency
  across both outputs.

## Useful commands

```sh
lspci -k
lsblk -f
bootctl status
sbctl status
cat /proc/cmdline
mkinitcpio -P
journalctl -k -b
dmesg --level=err,warn
networkctl status
resolvectl status
timedatectl
sensors
nvidia-smi
prime-run glxinfo -B
```

## Change log

Add dated entries here when changing kernel cmdline, bootloader, Secure Boot,
GPU drivers, or network stack.
