# iec-80000-13

An independent implementation of IEC 80000-13. Not affiliated with, endorsed by or certified by the IEC.

Use this package when you need the units of information and the binary prefixes of IEC 80000-13, or want to show a byte count as a size such as 1.5 KiB or 5.2 MB.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iec-80000-13", branch: "main")`
- `.product(name: "IEC 80000-13", package: "iec-80000-13")`
- `.product(name: "IEC 80000-13 Formatting", package: "iec-80000-13")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IEC 80000-13` (library)
- `IEC 80000-13 Formatting` (library)

## Traits

- `Formatter`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IEC_80000_13

- `IEC.80000.13` (enum)
- `IEC.80000.13.Prefix` (struct)
- `IEC.80000.13.Unit` (struct)
