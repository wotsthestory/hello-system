#!/bin/sh
# Print a short system summary as seen from inside the container.
case "$(uname -r)" in
  *orbstack*)        runtime="OrbStack VM" ;;
  *microsoft*|*WSL*) runtime="WSL2 (Windows)" ;;
  *linuxkit*)        runtime="Docker Desktop VM" ;;
  *)                 runtime="Linux kernel (native or other VM)" ;;
esac
echo "Hello from Docker!"
echo
fastfetch --config /etc/hello-system/config.jsonc "$@"
echo
echo "Runs on: $runtime, $(uname -m)"
echo "Values describe the Docker host or VM kernel, as visible to a container."
