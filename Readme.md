# Azure App Settings scripts

A simple shell scripts to fetch **Azure App Service** or **Function App** settings and either print them to the console or save them as JSON file.

## print-appsettings.sh

### Features

- Fetch app settings from an Azure Web App or Function App.
- Output options:
  - Print JSON to the console.
  - Save JSON to a file using a `-f` flag.
- Works on Linux, macOS, and Windows (with Git Bash, WSL, or similar).

### Usage

1. **Make the script executable:**

```bash
chmod +x print-appsettings.sh
```

2. **Print app settings to the console:**

```bash
./print-appsettings.sh <resource-group> <app-name>
```

3. **Save app settings to a JSON file:**

```bash
./print-appsettings.sh -f <resource-group> <app-name>
```

## search-appsetting.sh

### Features

- Search for a specific string in **all app settings** across a reource group.
- Works for both **Web Apps** and **Function Apps**.
- Searches in **both keys and values** partial matches are allowed.
- Works on Linux, macOS, and Windows (with Git Bash, WSL, or similar).

### Usage

1. **Make the script executable:**

```bash
chmod +x search-appsettings.sh
```

2. **Search for a string in all app settings of a resource group:**

```bash
./search-appsettings.sh <resource-group> <search-string>
```
