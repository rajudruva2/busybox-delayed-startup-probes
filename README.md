# BusyBox delayed-startup demo

This demo uses a BusyBox-based container. The container starts immediately, but the application HTTP server does not start until the configured delay has elapsed (150 seconds by default).

The readiness probe checks `/`. While the HTTP server is not running, the probe fails and the pod remains `0/1 Running`. After the delay, BusyBox `httpd` starts and the pod becomes Ready.

## Build and push

Replace `YOUR_DOCKERHUB_USERNAME` with your Docker Hub username.

```bash
docker build -t YOUR_DOCKERHUB_USERNAME/busybox-delayed-startup:v1 .
docker login
docker push YOUR_DOCKERHUB_USERNAME/busybox-delayed-startup:v1
```

Update the image field in `k8s/deployment.yaml` with the same image name.

## Deploy

```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl get pods -w
```

Expected: the container is Running but NotReady (`0/1`) during startup. After approximately 150 seconds, the HTTP server starts and the pod becomes Ready (`1/1`).

## Verify

```bash
kubectl logs deployment/busybox-delayed-startup -f
kubectl describe pod -l app=busybox-delayed-startup
kubectl get endpoints busybox-delayed-startup
```

To test from inside the cluster, you can run:

```bash
kubectl run curl-test --rm -it --restart=Never --image=busybox:1.36 --   wget -qO- http://busybox-delayed-startup
```

## Change the delay

Change `STARTUP_DELAY` in `k8s/deployment.yaml` to another number of seconds, then apply the file again:

```bash
kubectl apply -f k8s/deployment.yaml
```

Note: `initialDelaySeconds` only delays the first readiness check; it does not delay application startup. This demo delays the actual HTTP server startup using `sleep`.
