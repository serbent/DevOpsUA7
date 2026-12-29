# 07. Linux Fundamentals - Services, Scheduling, and Troubleshooting: Assignments

**Before you start**

All tasks can be done in one Ubuntu container. Create it on your computer:

```
docker run -it --name lesson07 -p 80:80 -p 8080:8080 ubuntu:latest /bin/bash
```

Then, inside the container, install the tools:

```
apt update && apt install -y nginx cron curl nano lsof strace
```

If you leave the container, return with `docker start -ai lesson07` and start the services you need again, for example `service nginx start`. You are the root user in the container, so `sudo` is not needed.

1. "Same app, two package managers":

   Start a second container with `docker run -it fedora:latest /bin/bash` and install Nginx there with `dnf`. Compare it with Nginx in your Ubuntu container. Make a table with one column for each distribution, showing the install command, the command that updates all packages, and the files and directories in `/etc/nginx/`. Which directory from the slides is missing on Fedora?

2. "From container to full Linux":

   Run `cat /proc/1/comm` in your container to see the name of the first process. Use the result to explain in one or two sentences why `systemctl` does not work there. Then write the `systemctl` or `journalctl` command that you would use on a full Linux server to:

   - restart Nginx
   - make Nginx start at boot
   - show the Nginx logs from 1 March 2026, between 09:00 and 12:00
   - show only messages with priority "err" or more serious

3. "Service checker script":

   Write a script `check_service.sh` that accepts a service name as an argument and:

   - prints a usage message and exits with code 1 if no argument is given
   - starts the service if it is not running
   - appends the date, the service name and `OK` or `STARTED` to `services.log`

   Test it with Nginx running, then with Nginx stopped.

   *Hint: `service nginx status` returns exit code 0 only when Nginx is running, so you can use it directly in an `if`.*

4. "Read and write cron schedules":

   Write the cron schedule for each of these:

   - every day at 6:45 AM
   - every 10 minutes
   - Monday to Friday at 6:00 PM
   - the first day of every month at midnight

   Then explain in words when each of these runs:

   - `15 3 * * 0`
   - `0 */4 * * *`
   - `30 9 1 1 *`

   Check your answers at https://crontab.guru/.

   *Hint: `*/5` means "every 5" and `1-5` means "from 1 to 5".*

5. "Website health check":

   Write a script `health.sh` that uses `curl` to check `http://localhost` and appends the date and `UP` or `DOWN` to `/root/health.log`. Schedule it to run every minute. While it is running, stop Nginx for two minutes, then start it again. Show the lines in the log where the status changes.

   *Hint: cron must be running (`service cron start`). `curl -s` returns an exit code other than 0 when it cannot connect.*

6. "The silent cron job":

   Schedule a script that does not exist, `/root/no_such.sh`, to run every minute. Wait two minutes. Can you see any error? Now add `>> /root/job.log 2>&1` to the end of the cron line, wait again and read the log. Create the script so that the job works, and confirm it in the log. Finally, remove only this job without using `crontab -r`, and explain why `crontab -r` is risky.

7. "A second website":

   Make Nginx serve a second page on port 8080:

   - create `/var/www/site2/index.html` with your own text
   - create `/etc/nginx/sites-available/site2` with this content:

     ```
     server {
         listen 8080;
         root /var/www/site2;
         index index.html;
     }
     ```

   - link it into `/etc/nginx/sites-enabled/` with `ln -s`, using full paths
   - check the configuration with `nginx -t`, then run `service nginx reload`

   Open `http://localhost:8080` in your browser. Then remove the `;` after `8080`, run `nginx -t` again and write down what it reports. Put the `;` back when you finish.

8. "Who is using my port?":

   With Nginx running, install Apache with `apt install -y apache2` and try to start it with `service apache2 start`. Read the error message carefully. Use `lsof` to find which program is using port 80. Change `Listen 80` to `Listen 8081` in `/etc/apache2/ports.conf` and start Apache again. Use `curl` and `lsof` to prove that both web servers are running, each on its own port.

   *Hint: run `curl` inside the container, because port 8081 is not open to your computer.*

9. "Find the missing file with strace":

   Run `strace -o trace.txt cat /etc/missing.conf`. Use `grep` to find the line in `trace.txt` where the program tries to open this file. Which system call was used, and which error code did it return? Create the file with some text in it, run the command again and compare the two lines. In one sentence, explain when `strace` is more useful than a log file.

10. "Access log report":

    Use a `for` loop with `curl` to request `http://localhost` 5 times and `http://localhost/missing` 3 times. Then write a script `report.sh` that reads `/var/log/nginx/access.log` and saves to `report.txt`:

    - the total number of requests
    - the number of requests for each status code, such as 200 and 404
    - the time and address of each request that returned 404

    While you send a few more requests from your browser, watch the log live with `tail -f`.

    *Hint: in `awk`, the status code is `$9`, the time is `$4` and the address is `$7`. `sort | uniq -c` counts repeated lines.*
