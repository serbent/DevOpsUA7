## Assignment (WSL) – more practice

12. **Limited sudo:** 
Let `newuser` run only `apt update` as root. Create the rule with `sudo visudo -f /etc/sudoers.d/newuser-apt` (`newuser ALL=(root) /usr/bin/apt update`). As `newuser`, check `sudo -l`, show that `sudo apt update` works but `sudo apt install htop` is refused, and find the refusal with `sudo journalctl -t sudo`.

13. **Account lifecycle:** 
Create `tempuser` with a password, lock it with `sudo usermod -L tempuser` and show that `su - tempuser` (run as your normal user) fails, then unlock it with `-U`. Set an expiry date with `chage -E 2027-01-31` and check it with `chage -l`. Create a file as `tempuser` in `/tmp`, remove the user with `userdel -r` and find the leftover file with `sudo find / -xdev -nouser`.

14. **Permission debugging:** 
As root, create `/data/project/secret.txt` with mode 644 and set `/data/project` to 700. As `newuser`, try to read the file and explain why it fails. Use `namei -l /data/project/secret.txt` to see the permissions of every directory on the path, then fix it with the smallest possible change and explain why `x` is enough.

15. **ACLs** (`sudo apt install acl`): 
Create `report.txt` with mode 640 and, without changing its owner, group or mode, give `newuser` read access with `setfacl -m u:newuser:r report.txt`. Check it with `getfacl` and the `+` in `ls -l`. Add a default ACL to a directory (`setfacl -d -m g:groupname:rwx dir`), show that a new file inherits it, then remove all ACLs with `setfacl -b`.

16. **ip in depth:** 
Use `ip -br a`, `ip r` and `ip route get 1.1.1.1` to find which interface and gateway your traffic uses, and `ip neigh` to see neighbour MAC addresses. Add a temporary address with `sudo ip addr add 10.10.10.1/32 dev lo`, ping it, remove it with `ip addr del`, and show that such changes are lost after `wsl --shutdown`.

17. **REJECT vs DROP:** 
Start a listener with `nc -l 5000` and chat with it from a second terminal (`nc localhost 5000`); find the connection in `ss -tn`. Add `sudo iptables -I INPUT 1 -p tcp --dport 5000 -j REJECT` and test with `nc -zv -w 5 localhost 5000`, then repeat with `DROP`. Explain the two different results and remove the rules.

18. **SSH tunnels and file copy:** 
With the web server from task 6 running, forward a port with `ssh -L 8080:localhost:80 mywsl` and test `curl http://localhost:8080` from a second terminal; explain when a tunnel helps. Copy a directory to `newuser@localhost` with `scp -r`, then with `rsync -avz`; change one file and run rsync again to show only that file is sent.

19. **Packet capture** (`sudo apt install tcpdump`): 
Run `sudo tcpdump -i any -n icmp` while you `ping -c 3 1.1.1.1` and identify the request and reply. Capture `port 53` during `dig example.com` to see the DNS query and answer, and `tcp port 80` during `curl -I http://example.com` to find the three-way handshake (flags `S`, `S.`, `.`). Save one capture with `-w capture.pcap`.

20. **iptables logging and backup:** 
Show rule counters with `sudo iptables -L INPUT -v -n --line-numbers`. Insert a LOG rule (`-j LOG --log-prefix "BLOCKED-8081: "`) at position 1 and a DROP rule at position 2 for TCP port 8081, test from PowerShell with `Test-NetConnection <WSL IP> -Port 8081` and find the log with `sudo dmesg | grep BLOCKED`. Save the rules with `iptables-save`, flush them, and restore them with `iptables-restore`.

21. **Login auditing:** 
Open an SSH session to localhost and look at the output of `who`, `w` and `last`. Make three failed attempts with `su - newuser` and a wrong password, find them with `sudo journalctl --since today | grep -i "authentication failure"` and count them with `grep -c`. Explain how `ufw limit` from task 11 protects SSH against repeated attempts.
