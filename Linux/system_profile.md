# System Profile and Linux Fundamentals

## Workstation specifications

The following values were transcribed from the student's Arch Linux on WSL2 terminal screenshots.

| Component | Observed specification |
|---|---|
| CPU model | Intel(R) Core(TM) 5 210H |
| CPU cores | 6 |
| Logical CPUs / threads visible to Linux | 12 |
| Architecture | x86_64 |
| CPU vendor | GenuineIntel |
| Memory visible to WSL | 7.6 GiB |
| Memory available at capture time | 7.0 GiB |
| Swap visible to WSL | 2.0 GiB |
| Linux distribution | Arch Linux |
| Kernel | 6.18.58.1-microsoft-standard-WSL2 |
| Environment | Windows Subsystem for Linux 2 (Microsoft hypervisor) |

### Storage observation

The captured `lsblk` output showed WSL virtual block devices: `sda` (722.9M), `sdb` (97.4M), `sdc` (2G swap), and `sdd` (1T, mounted as the WSL root filesystem). These are the devices exposed to the Linux environment. They do **not** identify the physical host SSD model or prove whether the host storage is SSD or HDD. The physical storage type should be verified in Windows if the instructor requires it.

## Commands used

```bash
lscpu
free -h
lsblk
uname -a
```

Save a fresh combined capture from the terminal:

```bash
{
  echo '===== lscpu ====='; lscpu
  echo '===== free -h ====='; free -h
  echo '===== lsblk ====='; lsblk
  echo '===== uname -a ====='; uname -a
} | tee Linux/commands_output.txt
```

## Binary number representation

### Convert decimal 75 to binary

Repeatedly divide by 2 and record each remainder:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75₁₀ = 1001011₂**.

### Convert binary 110101 to decimal

Using positional weights:

`110101₂ = (1×2⁵) + (1×2⁴) + (0×2³) + (1×2²) + (0×2¹) + (1×2⁰)`

`= 32 + 16 + 0 + 4 + 0 + 1 = 53`

Therefore, **110101₂ = 53₁₀**.

### Why computers use binary

Computers use binary because digital electronic circuits can reliably represent two states, commonly interpreted as 0 and 1.

## Operating System Verification

- Distribution: Arch Linux
- Release model: Rolling release
- Environment: Windows Subsystem for Linux 2 (WSL2)
- Kernel: 6.18.58.1-microsoft-standard-WSL2
- Architecture: x86_64

Verified using `cat /etc/os-release` and `uname -a`.
