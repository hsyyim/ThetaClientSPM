# ThetaClientSPM

A Swift Package Manager wrapper for the RICOH THETA Client SDK.

## Package Information

- **SPM Version**: 1.9.1-20250818-152446
- **Original ThetaClient Version**: 1.9.1
- **Build Date**: 20250818-152446
- **Framework Type**: xcframework

## Installation

### Add to Package.swift

```swift
dependencies: [
    .package(path: "../ThetaClientSPM")
]

targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "ThetaClient", package: "ThetaClientSPM")
        ]
    )
]
```

## Usage

```swift
import ThetaClientWrapper

// Check version information
print(ThetaClientSPMInfo.shortInfo)
ThetaClientSPMInfo.printDebugInfo()

// Use ThetaClient (same as original API)
// let repository = ThetaRepository.newInstance()
```

## Conversion Information

This package was generated via an automated conversion script:
- Conversion Date: 20250818-152446
- Conversion Tool Version: 2.0.0

## References

- Original ThetaClient SDK: https://github.com/ricohapi/theta-client
- RICOH THETA Official Documentation: https://api.ricoh/docs/theta-web-api-v2.1/
