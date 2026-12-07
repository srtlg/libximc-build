exec podman run --platform linux/arm/v7 --rm -it \
-v "$PWD/libximc:/work:Z"  debian-trixie-armhf \
"$@"
