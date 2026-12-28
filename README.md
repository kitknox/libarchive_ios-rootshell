# libarchive for rootshell

This repository packages rootshell's existing libarchive command integration
as a public Swift binary package. It preserves the source and behavior already
used by rootshell; it is not an automatically updated mirror of upstream
libarchive.

- Upstream base: [`libarchive/libarchive@v3.8.12`](https://github.com/libarchive/libarchive/releases/tag/v3.8.12) (`68acf70c`)
- Binary product and module: `libarchive_ios`
- C entry points: `tar_main`, `cpio_main`, `bsdcat_main`, and `unzip_main`
- Commands: `tar`, `bsdtar`, `cpio`, `bsdcpio`, `bsdcat`, `unzip`, and `bsdunzip`
- Platforms: iOS 14+, iOS Simulator, Mac Catalyst 14+, visionOS 1+, and visionOS Simulator

The integration makes mutable command state thread-local, routes standard
streams through ios_system, resets state between invocations, converts process
exits to recoverable control flow, and supports cooperative session
cancellation. liblzma is statically incorporated for xz archive support. The
framework dynamically links `ios_system.framework`; consumers must also link
and embed a compatible ios_system product.

## Swift Package Manager

Add this repository with an exact dependency on `0.1.5`, then link the
`libarchive_ios` product. The package downloads the public
`libarchive_ios.xcframework.zip` release asset.

```swift
.package(
    url: "https://github.com/kitknox/libarchive_ios-rootshell.git",
    exact: "0.1.5"
)
```

## Apple framework development

Check out libarchive, xz, xz_ios, and ios_system beside this repository at the
pinned revisions, build ios_system and xz_ios, and then build libarchive_ios:

```bash
git -C ../libarchive checkout v3.8.12
git -C ../xz checkout v5.8.5
git -C ../xz_ios checkout v0.1.3
git -C ../ios_system checkout v0.1.9
cd ../ios_system
xcrun swift run --package-path xcfs build ios_system
cd ../xz_ios
xcrun swift run --package-path xcfs build
cd ../libarchive_ios
xcrun swift run --package-path xcfs build
```

`LIBARCHIVE_SOURCE_DIR`, `XZ_SOURCE_DIR`, `XZ_IOS_SOURCE_DIR`, and
`IOS_SYSTEM_SOURCE_DIR` can point at other checkouts of the same pinned
revisions. The build applies `patches/` to its own copy of the libarchive
source, never to the checkout. Generated frameworks, archives, and release
notes remain under the ignored `.build` directory.

Release maintainers publish a clean, audited build with:

```bash
./scripts/release-rootshell.sh vMAJOR.MINOR.PATCH
```

The release script uses detached worktrees at the pinned source revisions, so
it does not alter existing sibling checkouts.

## Licensing and issues

libarchive remains licensed and maintained by the upstream project. Source
files retain their upstream license notices; see [COPYING](COPYING). Report
reproducible upstream libarchive problems there, and report rootshell
integration problems in the [rootshell issue tracker](https://github.com/kitknox/rootshell-app/issues).
