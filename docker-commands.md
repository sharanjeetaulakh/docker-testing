
mkdir -p docs

cat > docs/docker-commands.md <<'EOF'
# Docker Hands-on Lab

Practical Docker commands executed during container and image management.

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

