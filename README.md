# 2048

This repository contains all the code for my ICS3U (Introduction to Computer Science) Summative Project, completed in January 2023.

It is a clone of the game 2048 using the Java Swing library with features such as choosing the colour palette, changing the size of the board, and keeping track of high scores.

[Daily Log](DAILYLOG.md)

## Project structure

- `src/` contains the Java source code.
- `build/classes/` contains compiled Java classes.
- `dist/2048.jar` is the browser-ready application archive.
- `index.html` launches the game with CheerpJ.

## Run in a browser

From the repository root, start a local server:

```sh
npx http-server -p 8080
```

Then open `http://localhost:8080`. CheerpJ cannot run the game by opening
`index.html` directly from the filesystem.

## Rebuild the archive

```sh
./scripts/build-jar.sh
```

## Install the pre-commit hook

Run this once after cloning the repository:

```powershell
.\scripts\install-hooks.ps1
```

Before every commit, the hook rebuilds `dist/2048.jar`, validates it, and stages
the updated archive automatically. Committing requires a Java 17 JDK on `PATH`.

## Deploy to GitHub Pages

The workflow in `.github/workflows/deploy-pages.yml` rebuilds the JAR and deploys
the site whenever `main` is pushed. In the repository settings, set **Pages →
Build and deployment → Source** to **GitHub Actions**.
