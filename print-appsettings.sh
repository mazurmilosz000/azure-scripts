#!/usr/bin/env bash

set -e

usage() {
  echo "Usage: $0 [-f] <resource-group> <app-name>"
  echo
  echo "  -f    Save output to a JSON file instead of printing it"
  exit 1
}

# --- Parse flags ---
SAVE_TO_FILE=false
while getopts ":f" opt; do
  case $opt in
    f) SAVE_TO_FILE=true ;;
    *) usage ;;
  esac
done
shift $((OPTIND - 1))


RESOURCE_GROUP="$1"
APP_NAME="$2"

if [ -z "$RESOURCE_GROUP" ] || [ -z "$APP_NAME" ]; then
  usage
fi

if [ "$SAVE_TO_FILE" = true ]; then
  OUTPUT_FILE="appsettings-${APP_NAME}.json"
  echo "Saving app settings for '$APP_NAME' to $OUTPUT_FILE ..."
  az webapp config appsettings list \
    --name "$APP_NAME" \
    --resource-group "$RESOURCE_GROUP" \
    -o json > "$OUTPUT_FILE"
  echo "Done."
else
  echo "Fetching app settings for '$APP_NAME' in '$RESOURCE_GROUP'..."
  az webapp config appsettings list \
    --name "$APP_NAME" \
    --resource-group "$RESOURCE_GROUP" \
    -o json
fi
