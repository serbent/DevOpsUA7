# 04. Introduction to docker

## Commands used: 

### Enable and run docker service after installation (if it's not running )
```bash
sudo systemctl enable docker 
sudo systemctl start docker 
```

### Check running docker containers. (should throw an error)
```bash
docker ps
```
### Check running docker containers. (should not throw an error)

```bash
sudo docker ps 
```

### Add your user to `docker` group
```bash
sudo usermod -aG docker USERNAME         
```

### Run a nginx container and map the local port (8800) to port 80 inside the container.
```bash
docker run --name nginx --rm -p 8800:80 nginx 
```

### Run nginx container in daemon mode (in the background)
```bash
docker run -d nginx
```

### Ecetute a command inside the container in interactive mode
```bash
docker exec -it nginx bash
```

### Start a stopped container
```bash
docker start nginx 
```

### Docker on disk
```bash
cd /var/lib/docker/
```
