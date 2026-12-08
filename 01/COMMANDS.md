### Commands used during hands-on

Change directory: 
`cd`

generate SSH keys: 
`ssh-keygen -t ecdsa`


Create directory: 
`mkdir`

list files: 
`ls`

Initialize and push code to new repo: 
```bash
echo "# ca-DevOpsUA7tmp" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin git@github.com:serbent/ca-DevOpsUA7tmp.git
git push -u origin main
```

Push code after changes:

Save changes to the file. 

Run: 
```bash
git commit -m "Some message"
git push 
```

If you create a new file you need to add it to git repo by 
`git add .`