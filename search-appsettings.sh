#!/usr/bin/env bash
set -e

usage() {
  echo "Usage: $0 <resource-group> <search-string>"
  exit 1
}

RESOURCE_GROUP="$1"
SEARCH_STRING="$2"

if [ -z "$RESOURCE_GROUP" ] || [ -z "$SEARCH_STRING" ]; then
  usage
fi

echo "🔍 Searching for '$SEARCH_STRING' in app settings of resource group '$RESOURCE_GROUP'..."
echo

# List all Web Apps in resource group
WEB_APPS=$(az webapp list --resource-group "$RESOURCE_GROUP" --query "[].name" -o tsv)
FUNC_APPS=$(az functionapp list --resource-group "$RESOURCE_GROUP" --query "[].name" -o tsv)

for APP in $WEB_APPS; do
  # Fetch app settings as TSV
  az webapp config appsettings list \
    --name "$APP" \
    --resource-group "$RESOURCE_GROUP" \
    --query "[].{Name:name,Value:value}" \
    -o tsv \
  | while IFS=$'\t' read -r NAME VALUE; do
      # Normalize line endings and search string
      if echo "$NAME" "$VALUE" | tr -d '\r' | grep -i "$SEARCH_STRING" >/dev/null; then
        echo "Found in web app: $APP"
        echo "  Key: $NAME"
        echo "  Value: $VALUE"
        echo
      fi
    done
done

for APP in $FUNC_APPS; do
  az functionapp config appsettings list \
    --name "$APP" \
    --resource-group "$RESOURCE_GROUP" \
    --query "[].{Name:name,Value:value}" \
    -o tsv \
  | while IFS=$'\t' read -r NAME VALUE; do
      # Normalize line endings and search string
      if echo "$NAME" "$VALUE" | tr -d '\r' | grep -i "$SEARCH_STRING" >/dev/null; then
        echo "Found in function app: $APP"
        echo "  Key: $NAME"
        echo "  Value: $VALUE"
        echo
      fi
    done
done