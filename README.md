# FizzBuzzBlazor

A Blazor WebAssembly app that solves the classic FizzBuzz coding challenge. Enter a Fizz value, a Buzz value, and a stop value, then generate the sequence.

Live site: [https://justarunsthing-fizzbuzz-blazor.onrender.com/](https://justarunsthing-fizzbuzz-blazor.onrender.com/)

## Pages

| Route | Description |
| --- | --- |
| `/` | Home page and overview of the challenge |
| `/fizzbuzz` | FizzBuzz form with data annotation checks |
| `/fizzbuzz-custom` | FizzBuzz form with extra custom rules |
| `/themes` | Preview and apply the built-in color themes |

On `/fizzbuzz-custom`, Fizz must be less than Buzz, and Stop must be at least Fizz × Buzz.

## Tech stack

- .NET 8 Blazor WebAssembly
- Bootstrap 5
- HTML and CSS

## Run locally

Install the [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0), then from the repo root:

```bash
dotnet run
```

The app listens on the URLs in `Properties/launchSettings.json`. The default HTTP profile is `http://localhost:5182`.

## Deploy on Render

This repo includes `build.sh` and `render.yaml` for a Render static site.

1. In the Render Dashboard, create a **Static Site** from `justarunsthing/FizzBuzzBlazor`.
2. Use branch `main`.
3. Set **Build Command** to `bash build.sh`.
4. Set **Publish Directory** to `output/wwwroot`.
5. Add environment variable `SKIP_INSTALL_DEPS` = `true`.
6. After the first deploy, add a rewrite from `/*` to `/index.html` so client-side routes work on refresh.

`build.sh` installs the .NET 8 SDK on Render and publishes the site to `output/wwwroot`.

You can also deploy with the Blueprint in `render.yaml` via **New → Blueprint**.
