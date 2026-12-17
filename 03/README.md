#

## Commands used

```bash
groupadd pocker
cat /etc/group
chown openvpn:pocker README.md
sudo chown openvpn:pocker README.md
sudo chown serpent:serpent README.md
```

`sudo visudo`

```bash
ping delfi.lt
ping -c 4 delfi.lt
```

```bash
traceroute delfi.lt
traceroute 192.168.88.1
```

```bash
netstat 
```

```bash

sudo ufw status               # active or inactive, plus the rules
sudo ufw enable               # if service is disabled
sudo ufw status verbose       # also shows default policies and logging
sudo ufw status numbered      # rules with numbers, which you need for deleting 

sudo ufw allow 22/tcp                     # one port
sudo ufw allow ssh                        # by service name (from /etc/services)
sudo ufw allow 6000:6010/tcp              # a port range (protocol required)
sudo ufw allow from 192.168.88.0/24       # everything from your LAN
sudo ufw allow from 192.168.88.0/24 to any port 22 proto tcp   # LAN-only SSH
sudo ufw deny 23                          # block a port
sudo ufw limit ssh                        # allow, but slow down brute-force 

sudo ufw status numbered
sudo ufw delete 3                         # by number
sudo ufw delete allow 22/tcp              # or by repeating the rule
```

```bash
ip a                          # all interfaces and their IPs (short for: ip address show)
ip -br a                      # one line per interface
ip a show enp3s0              # just one interface

ip r show default             # Show default gateway

sudo ip link set enp3s0 up    # bring an interface up
sudo ip link set enp3s0 down  # bring it down
```

Handy flags

* -br: short output, one line per item
* -c: coloured output (e.g. ip -c a)
* -4 or -6: show only IPv4 or only IPv6
* -j -p: JSON output, good for scripts