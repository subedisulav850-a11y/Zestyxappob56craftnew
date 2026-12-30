#!/bin/sh
# Gradle start script (CI will regenerate full wrapper if needed)
DIR="$(cd "$(dirname "$0")" && pwd)"
exec java -jar "$DIR/gradle/wrapper/gradle-wrapper.jar" "$@" 2>/dev/null || \
  (command -v gradle >/dev/null && gradle wrapper --gradle-version 8.5 && exec "$DIR/gradlew" "$@") || \
  (echo "Install gradle or run: gradle wrapper" && exit 1)
