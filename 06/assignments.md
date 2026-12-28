# 06. Linux Fundamentals - Advanced Linux Usage and Scripting: Assignments

1. "Separate results from errors":

   Use `find` to list all files in `/etc` whose names end in `.conf`. Run it without `sudo`, saving the results to `configs.txt` and the error messages to `errors.txt`. Count the lines in each file with `wc -l`, then append both counts to `summary.txt` without overwriting it.

2. "Disk usage report":

   Run `df -h` and use a pipe with `awk` to show only the lines containing `/dev`. Print just the filesystem name, usage percentage and mount point. Save the result to `disk_report.txt`. In one sentence, explain why a filesystem should be unmounted before running `fsck` on it.

3. "Make your settings permanent":

   Add an environment variable `PROJECT_DIR` that points to a directory of your choice, and an alias `proj` that changes to that directory. Put both in `~/.bashrc` and reload it with `source`. Open a new terminal and check that both still work. Then run `unalias proj`, open another terminal and explain why the alias is back.

4. "Back up text files":

   Write a script `backup.sh` that accepts a directory name as an argument. Use a `for` loop to copy every `.txt` file in it to a file with `.bak` added to the name (e.g., `notes.txt` to `notes.txt.bak`). If no argument is given, print a usage message to error output and exit with code 1. Test it with a file name that contains a space.

5. "Reusable log function":

   Write a script with a function `log_message` that accepts a level and a message, and appends them with the current date to `script.log`. Call it three times, with the levels INFO, WARNING and ERROR. Check the script with `shellcheck` and fix anything it reports.

   *Hint: inside a function, `$1` and `$2` are the function's own arguments, and `$(date)` inserts the current date.*

6. "Find the order codes":

   Save this text as `orders.txt`:

   ```
   ORD-1024 shipped
   ord-2048 shipped
   ORD-77 cancelled
   Order 4096 pending
   ORD-5120 color: red
   ORD-6144 colour: blue
   ORD- missing number
   ```

   Write three `grep -E` commands that find:

   - lines with `ORD-` followed by four digits (3 lines)
   - lines with `ORD-` in upper or lower case, followed by one or more digits (5 lines)
   - lines with either spelling of "color" (2 lines)

7. "User account report":

   Use `awk` on `/etc/passwd` to print the line number, username and login shell (the 7th field) of each user, separated by ` | `. Then change the command to show only the lines containing `bash`. Save the second result to `bash_users.txt`.

   *Hint: set the output separator with `BEGIN {OFS=" | "}`.*

8. "Clean up a config file":

   Save this text as `app.conf`:

   ```
   # Database settings
   host=localhost
   port=3306
   # Old server
   user=admin
   debug=true
   ```

   Use `sed` to delete the lines containing `#`, replace `localhost` with `db.example.com`, and put square brackets around the port number using `&`. Save the result to `app_clean.conf` and leave the original unchanged. The port line should become `port=[3306]`.

   *Hint: `sed -E` lets you use `+` as in `grep -E`.*

9. "Log analyser script":

   Save this text as `app.log`:

   ```
   2026-01-10 09:15:02 INFO Service started
   2026-01-10 09:17:44 ERROR Disk full
   2026-01-10 09:20:10 WARNING High memory usage
   2026-01-11 10:02:31 ERROR Connection lost
   2026-01-11 10:05:00 INFO Service restarted
   ```

   Write a script `analyse.sh` that accepts a log file name as an argument and:

   - prints a usage message and exits with code 1 if no argument is given
   - uses a `for` loop to print the number of INFO, WARNING and ERROR lines (2, 1 and 2 here)
   - uses `awk` to save the date and time of each ERROR line to `error_times.txt`
