# flutter_template

A starter template for your next flutter projects

## Getting Started

```bash

git clone https://github.com/dartbucket/flutter_riverpod_template

cd flutter_riverpod_template

flutter pub get

dart run build_runner build --delete-conflicting-outputs

```

## Generate Asset Paths

```bash
dart run build_runner build
```

## Update Launcher Icons

update the flutter_launcher_icons.yaml

```bash
dart run flutter_launcher_icons -f flutter_launcher_icons.yaml
```

## Update Package Name

Update the package_rename_config.yaml

```bash
dart run package_rename --path="package_rename_config.yaml"
```

## Project Structure

```bash

└───src
    ├───common
    │   ├───provider
    │   └───widget
    ├───core
    ├───feature
    │   └───recipe
    │       ├───controller
    │       ├───repository
    │       ├───state
    │       ├───view
    │       └───widget
    ├───model
    │   ├───recipe
    │   └───user
    ├───network
    ├───resources
    └───utils

```


## 📺 Demo Video

[![Watch on YouTube](https://img.youtube.com/vi/q8dh4FB4WAE/maxresdefault.jpg)](https://www.youtube.com/watch?v=q8dh4FB4WAE)

> Click the image above to watch the full video on YouTube.

