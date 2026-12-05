#!/bin/sh
# Print a short system summary as seen from inside the container.
config=/etc/hello-system/config.jsonc

# JSON output must stay parseable, so skip the greeting and footer.
case " $* " in
  *" --format json "*|*" --json "*|*" -j "*) exec fastfetch --config "$config" "$@" ;;
esac

case "$(uname -r)" in
  *orbstack*)        runtime="OrbStack VM" ;;
  *microsoft*|*WSL*) runtime="WSL2 (Windows)" ;;
  *linuxkit*)        runtime="Docker Desktop VM" ;;
  *)                 runtime="Linux kernel (native or other VM)" ;;
esac
echo "Hello from Docker!"
echo
fastfetch --config "$config" "$@" || exit $?
echo
echo "Runs on: $runtime, $(uname -m)"
echo "Values describe the Docker host or VM kernel, as visible to a container."
