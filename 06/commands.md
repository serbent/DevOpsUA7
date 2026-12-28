ls
ls -l
ls -la

tree
tree -L 2

df -h 


alias df='df -h'
unalias df

cat /etc/fstab
umount /mnt
mount -a

sudo fsck /dev/nvme1n1p1
sudo btrfs check /dev/nvme1n1p1

ls | wc
wc README.md
cat README.md

ls -la > output 
cat output

echo "This '' \$HOME is just a text" > output
cat output
echo "This '' \$HOME is just a text" >> output
cat output

ls -la > output
sort < output
sort < output > output.new
cat output.new

find . -type f
find . -type d

env
echo $SHELL

TEST=123
echo TEST

cat /etc/profile

echo "TEST=321" >> ~/.zshrc

open new terminal to check 
echo $TEST


create a script 
chmod +x script.sh
cat output.log

