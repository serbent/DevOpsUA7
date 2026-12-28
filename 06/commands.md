List conten of a directory
```bash
ls                                                    # Simple list
ls -l                                                 # List detailed
ls -la                                                # List detailed with hidden files/directories
```
```bash
tree                                                  # Display a directory structure
tree -L 2                                             # Display the directory structure up to 2 levels
```
```bash
df -h                                                 # Show disk usage in human-readable units
```

```bash
alias df='df -h'                                      # Create an alias for df to use human-readable units
unalias df                                            # Remove the df alias
```
```bash
cat /etc/fstab                                        # Display mounted filesystem configuration
umount /mnt                                           # Unmount the /mnt filesystem
mount -a                                              # Mount all filesystems listed in /etc/fstab
```
```bash
sudo fsck /dev/nvme1n1p1                              # Check and repair the filesystem on the specified partition
sudo btrfs check /dev/nvme1n1p1                       # Check a Btrfs filesystem for errors
```
```bash
ls | wc                                               # Count lines, words, and bytes in the ls output
wc README.md                                          # Count lines, words, and bytes in README.md
cat README.md                                         # Display the contents of README.md
```
```bash
ls -la > output                                       # Redirect detailed directory listing to output
cat output                                            # Display the contents of output
```
```bash
echo "This '' \$HOME is just a text" > output        # Write text to output, replacing existing contents
cat output                                            # Display the contents of output
echo "This '' \$HOME is just a text" >> output       # Append text to output
cat output                                            # Display the contents of output
```

```bash
ls -la > output                                       # Redirect detailed directory listing to output
sort < output                                         # Sort input read from output
sort < output > output.new                            # Sort output and write the result to output.new
cat output.new                                        # Display the contents of output.new
```
```bash
find . -type f                                        # Find files in the current directory and subdirectories
find . -type d                                        # Find directories in the current directory and subdirectories
```
```bash
env                                                   # List environment variables
echo $SHELL                                           # Print the current shell
```
```bash
TEST=123                                              # Set a shell variable named TEST
echo TEST                                             # Print the text TEST
```

```bash
cat /etc/profile                                      # Display system-wide shell profile settings

echo "TEST=321" >> ~/.zshrc                           # Add TEST=321 to the Zsh configuration

# Open a new terminal to check the environment variable
echo $TEST                                            # Print the TEST environment variable

# Create a script
chmod +x script.sh                                    # Make script.sh executable
cat output.log                                        # Display the contents of output.log
```
