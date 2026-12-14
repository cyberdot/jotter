{
  "title": "Install Jotter",
  "description": "Install the standalone executable or the Jotter .NET tool.",
  "created": "2026-12-13T00:00:00Z",
  "tags": [],
  "slug": "install-jotter"
}

[Documentation](/docs.html) / Install Jotter

## Standalone executable

Download the archive for your platform from [GitHub Releases](https://github.com/cyberdot/jotter/releases)
and extract the complete archive. The standalone executable does not require the .NET SDK or runtime.

On Windows, run:

```powershell
.\jotter.exe --help
```

On Linux or macOS, run:

```bash
./jotter --help
```

The examples in the following guides use `jotter` and assume it is on your `PATH`. Otherwise, use
the path to the executable instead.

## .NET tool

With a compatible .NET runtime installed, install the global tool:

```bash
dotnet tool install --global Cyberdot.Jotter
jotter --help
```

Alternatively, install it as a repository-local tool:

```bash
dotnet new tool-manifest
dotnet tool install Cyberdot.Jotter
dotnet tool run jotter --help
```

For a local tool, replace `jotter` in the following examples with `dotnet tool run jotter`.
Commit the tool manifest and use `dotnet tool restore` to restore it on another machine.

The first theme listing or initialization may need internet access to download the theme catalog.

[Next: Get started](/getting-started.html)
