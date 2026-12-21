6. "Container lifecycle":  
Create a container without starting it (`docker create --name life alpine sleep 300`), then `docker start`, `docker pause` / `docker unpause`, `docker restart`, and finally `docker stop`. Run `docker ps -a` after each step and write down the STATUS. Time `docker stop` against `docker kill` on a new `sleep 300` container (`time docker stop ...`) and explain why stop takes about 10 seconds (SIGTERM, then SIGKILL).

7. "Exit codes and --rm":  
Run `docker run --rm alpine echo hello` and show that no container is left in `docker ps -a`. Run `docker run --name failer alpine sh -c 'exit 3'` and read the code from `docker ps -a` and from `docker inspect -f '{{.State.ExitCode}}' failer`. Then run `docker run ubuntu` with no command and explain why it exits right away, while `docker run -it ubuntu` does not.

8. "Tags and image IDs":  
Pull `alpine:3.20`, `alpine:3.21` and `alpine:latest`. Compare their IMAGE IDs in `docker images` and explain why two tags can point to the same image. Run `cat /etc/os-release` in each. Tag one image as `myalpine:v1` with `docker tag`, remove the tag with `docker rmi myalpine:v1`, and show that the image itself is still there.


9. "The container filesystem":  
Start an `ubuntu` container, create `/root/notes.txt` inside it, and list your changes with `docker diff`. Stop and start the container and show that the file is still there. Then remove the container, start a new one from the same image, and show that the file is gone. Copy a file from your host into a running container and back out again with `docker cp`.


10. "Logs, filters and cleanup":  
For a running `nginx` container, show only the last 5 log lines with timestamps (`docker logs -t --tail 5`) and the lines from the last minute (`--since 1m`). List only stopped containers with `docker ps -a --filter status=exited`, and show a custom table with `--format "table {{.Names}}\t{{.Image}}\t{{.Status}}"`. Rename a container with `docker rename`. Finally, compare `docker system df` before and after `docker container prune` and `docker image prune -a`, and explain what each prune command removes.