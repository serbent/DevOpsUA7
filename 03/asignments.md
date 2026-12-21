6. "Container lifecycle":  
Create a container without starting it (`docker create --name life alpine sleep 300`), then `docker start`, `docker pause` / `docker unpause`, `docker restart`, and finally `docker stop`. Run `docker ps -a` after each step and write down the STATUS. Time `docker stop` against `docker kill` on a new `sleep 300` container (`time docker stop ...`) and explain why stop takes about 10 seconds (SIGTERM, then SIGKILL).

7. "Exit codes and --rm":  
Run `docker run --rm alpine echo hello` and show that no container is left in `docker ps -a`. Run `docker run --name failer alpine sh -c 'exit 3'` and read the code from `docker ps -a` and from `docker inspect -f '{{.State.ExitCode}}' failer`. Then run `docker run ubuntu` with no command and explain why it exits right away, while `docker run -it ubuntu` does not.

8. "Tags and image IDs":  
Pull `alpine:3.20`, `alpine:3.21` and `alpine:latest`. Compare their IMAGE IDs in `docker images` and explain why two tags can point to the same image. Run `cat /etc/os-release` in each. Tag one image as `myalpine:v1` with `docker tag`, remove the tag with `docker rmi myalpine:v1`, and show that the image itself is still there.

9. "Layers and image size":  
Compare the sizes of `ubuntu`, `debian`, `alpine` and `busybox` with `docker images`. Look at the layers of `nginx` with `docker history nginx`. Pull `nginx:alpine` and `redis:alpine` one after the other and look for "Already exists" lines in the output. Explain how shared layers save space, and check the totals with `docker system df`.

10. "The container filesystem":  
Start an `ubuntu` container, create `/root/notes.txt` inside it, and list your changes with `docker diff`. Stop and start the container and show that the file is still there. Then remove the container, start a new one from the same image, and show that the file is gone. Copy a file from your host into a running container and back out again with `docker cp`.

11. "Saving changes with docker commit":  
In an `ubuntu` container run `apt update && apt install -y curl`, exit, and save the container as an image with `docker commit <container> myubuntu:curl`. Start a new container from `myubuntu:curl` and show that `curl` works. Compare `docker history myubuntu:curl` with `docker history ubuntu` and explain why a Dockerfile (next lessons) is better than commit.

12. "Isolation under the hood":  
Run `docker run -d --name sleeper alpine sleep 1000`. Compare `docker exec sleeper ps` (sleep is PID 1) with `docker top sleeper` and `ps aux | grep "sleep 1000"` on the host (different PIDs). Compare `hostname` and `uname -r` inside and outside the container, and explain which part is isolated (namespaces) and which is shared (the kernel). With Docker Desktop, run the host-side commands from `docker run -it --rm --pid=host alpine` instead, because the containers run inside a separate VM.

13. "Resource limits (cgroups)":  
Run a CPU-hungry container with `docker run -d --name busy --cpus 0.5 alpine sh -c 'while :; do :; done'` and watch it stay at about 50% in `docker stats`. Then run `docker run --name hog --memory 64m python:3-alpine python -c "x = 'a' * 200_000_000"`. Show that it is killed, with exit code 137 and `docker inspect -f '{{.State.OOMKilled}}' hog` showing `true`. Explain what would happen without the limit.

14. "Restart policies":  
Run `docker run -d --name flaky --restart on-failure:3 alpine sh -c 'echo started; sleep 2; exit 1'`. Watch it with `docker ps -a` and `docker logs flaky`, and read the count with `docker inspect -f '{{.RestartCount}}' flaky`. Then start a container with `--restart unless-stopped`, restart Docker (restart Docker Desktop, or `sudo service docker restart` in WSL), and show that the container came back on its own. Compare this with `--restart no`.

15. "Logs, filters and cleanup":  
For a running `nginx` container, show only the last 5 log lines with timestamps (`docker logs -t --tail 5`) and the lines from the last minute (`--since 1m`). List only stopped containers with `docker ps -a --filter status=exited`, and show a custom table with `--format "table {{.Names}}\t{{.Image}}\t{{.Status}}"`. Rename a container with `docker rename`. Finally, compare `docker system df` before and after `docker container prune` and `docker image prune -a`, and explain what each prune command removes.