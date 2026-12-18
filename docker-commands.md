# Docker Hands-on Lab

Practical Docker commands executed during image building, container management, port mapping, and Dockerfile configuration.

## 1. List Docker Images

```bash
docker images
```

## 2. Run Firefox Container

```bash
docker run -d -p 8081:3000 --name firefox-container linuxserver/firefox:latest
```

## 3. Run Nginx Container

```bash
docker run -d -p 8080:80 --name nginx-container nginx:latest
```

## 4. Inspect Nginx Image

```bash
docker inspect de707b1306d4
```

## 5. Inspect Nginx Container

```bash
docker inspect bd7ef1b42ff8
```

## 6. Build Custom Docker Image

```bash
docker build -t custom-dockerfile .
```

## 7. Run Custom Container

```bash
docker run -d --name container-testing custom-dockerfile:latest
```

## 8. Run Custom Container with Port Mapping

```bash
docker run -d -p 8082:80 --name container-custom-testing custom-dockerfile:latest
```

## 9. Check Running Containers

```bash
docker ps
```

## 10. Check All Containers

```bash
docker ps -a
```

## 11. Create Docker Images Using Commit

```bash
docker commit 98da593ae252 commit-testing
docker commit 98da593ae252 commit-testing01
docker commit 98da593ae252 commit-testing02
```

## 12. Inspect Custom Container

```bash
docker inspect 98da593ae252
```

## 13. Verify Docker Images

```bash
docker images
```

---

# Docker Build and Container Execution

## 14. Docker Build Help

```bash
docker build --help
```

## 15. Build Docker Image Using Buildx

```bash
docker buildx build .
```

## 16. Build and Tag Custom Image

```bash
docker buildx build -t test-image .
docker build -t test-image:latest .
```

## 17. Run Docker Containers

```bash
docker run -d test-image2:latest .
docker run -d test-image:latest .
```

## 18. Start Docker Container

```bash
docker start b7ee07824823
```

## 19. Access Container Using Exec

```bash
docker exec -it b7ee07824823 bash
docker exec -it bcd9687f2c2 bash
```

---

# Dockerfile Instructions Practice

## 20. Dockerfile – FROM and RUN

```dockerfile
FROM nginx:latest
RUN pwd
RUN apt update
RUN apt install nano -y
```

## 21. Dockerfile – ADD Instruction

```dockerfile
FROM nginx:latest

RUN pwd

RUN apt update

RUN apt install -y

ADD index.html /usr/share/nginx/html/

ADD https://devopsinsiders.com/assets/logo-dark.png /usr/src/things/
```

## 22. Build Docker Image Using Buildx

```bash
docker buildx build .
```

### Build Output

- Dockerfile loaded successfully.
- Nginx base image loaded.
- RUN pwd executed successfully.
- RUN apt update executed successfully.
- RUN apt install -y executed successfully (no package specified).
- Local index.html added to Nginx web directory.
- Remote logo-dark.png downloaded.
- Docker image build completed successfully.
