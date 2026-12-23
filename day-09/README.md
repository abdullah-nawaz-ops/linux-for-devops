# Day 09 - Linux Networking Fundamentals

Practical inspection of network interfaces, routing, connectivity, DNS resolution, listening ports, and HTTP requests using standard Linux tools.

## Environment

| Item | Value |
|------|-------|
| OS | Windows 11 |
| Linux | WSL2 (Ubuntu) |
| Shell | Bash |
| Tools | VS Code, Git, SSH |

## Commands Mastered

### 1. Interfaces & Routing
| Command | Purpose |
|---------|---------|
| `ip addr` / `ip a` | Network interfaces and IP addresses (IPv4 + IPv6) |
| `ip route` / `ip r` | Routing table and default gateway |
| `hostname -i` | Hostname-mapped IP (loopback mapping) |
| `hostname -I` | All non-loopback interface IPs |

### 2. Connectivity
| Command | Purpose |
|---------|---------|
| `ping -c 4 <host>` | ICMP connectivity test |
| `ping -c 4 127.0.0.1` | Loopback connectivity test |

### 3. Ports & Listening Services
| Command | Purpose |
|---------|---------|
| `ss -tulnp` | Listening TCP/UDP ports |
| `sudo ss -tulnp` | Listening ports with process names and PIDs |
| `ss -tan` | TCP connections (numeric) |

### 4. DNS Resolution
| Command | Purpose |
|---------|---------|
| `host <domain>` | DNS lookup (A, AAAA, MX, HTTPS bindings) |
| `dig <domain>` | Detailed DNS query and answer |
| `dig +short <domain>` | Clean IP-only output |

### 5. HTTP Requests
| Command | Purpose |
|---------|---------|
| `curl -I <url>` | Headers only (HEAD request) |
| `curl -s <url>` | Silent body (no progress meter) |

## Key Concepts

### Interfaces
| Interface | Role |
|-----------|------|
| `lo` | Loopback (`127.0.0.1`, `::1`) |
| `eth0` | Network interface (WSL2 NAT IP) |

### Default Gateway
- Route: `default via 172.18.160.1 dev eth0` — all outbound traffic goes through this gateway.

### Listening Ports Observed
| Port | Protocol | Service | Scope |
|------|----------|---------|-------|
| `22` | TCP | `sshd` | All interfaces (`0.0.0.0`, `[::]`) |
| `53` | UDP/TCP | `systemd-resolve` | Local only (`127.0.0.53`, `127.0.0.54`) |
| `323` | UDP | `chronyd` | Loopback only (`127.0.0.1`, `[::1]`) |

### `0.0.0.0` vs `127.0.x.x`
- `0.0.0.0` → listening on all interfaces (reachable externally)
- `127.0.x.x` → loopback only (reachable locally)

### DNS Resolution
- `host` / `dig` returned the A record for `google.com`.
- `dig` showed the DNS server: `10.255.255.254#53` (WSL2 DNS proxy on loopback).
- `dig +short` returns only the resolved IP for scripts.

### HTTP Request Types
| Flag | Behavior |
|------|----------|
| `-I` | Headers only (HEAD) |
| `-i` | Headers + body |
| `-s` | Silent (no progress) |
| `-sI` | Silent + headers only |

## Real-World Applications

| Scenario | Command |
|----------|---------|
| Find my machine's IP | `ip addr` or `hostname -I` |
| Check default gateway | `ip route` |
| Check internet connectivity | `ping -c 4 google.com` |
| Check which services are listening | `sudo ss -tulnp` |
| Verify DNS resolution | `dig google.com` |
| Check HTTP status of a URL | `curl -I https://example.com` |

## Skills Demonstrated

- Inspecting network interfaces and IP addresses.
- Reading routing tables and identifying the default gateway.
- Testing connectivity to localhost and external hosts.
- Identifying listening services with process names and PIDs.
- Resolving DNS records with `host` and `dig`.
- Making HTTP HEAD and GET requests with `curl`.

## Common Pitfalls & Troubleshooting

| Error / Scenario | Cause | Correct Approach |
|------------------|-------|------------------|
| `ip adrr` — unknown object | Typo | `ip addr` or `ip a` |
| `ping abdullah` hangs | `abdullah` is a username, not a hostname | Use `hostname` or a real domain/IP |
| `ping 172.0.0.1` → 100% packet loss | Wrong IP (not on this subnet) | Use `127.0.0.1` for localhost |
| `ss -tulnp` process column empty | Non-root user cannot see other users' processes | `sudo ss -tulnp` |
| `hostname -` invalid | Incomplete option | Use `hostname -i` or `hostname -I` |
| `http://` URL returned 200 but servers often redirect | CDN serving over HTTP too | Use `https://` for real HTTPS check |