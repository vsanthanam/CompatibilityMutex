# CompatibilityMutex

A mutex that can be used on older apple platforms, but that uses the new Synchronization framework when it is available at runtime.

## Installation

CompatibilityMutex is primarily distributed through the [Swift Package Manager](https://www.swift.org/package-manager/). 

To add CompatibilityMutex as a dependency to an existing Swift package, add the following line of code to the `dependencies` parameter of your `Package.swift` file:

```swift
dependencies: [
    .package(url: "https://github.com/vsanthanam/CompatibilityMutex.git", from: "0.1.0")
]
```

Then, add the `CompatibilityMutex` product to your target or targets of choice:

```swift
.target(
    name: "YourTarget",
    dependencies: [
        .product(name: "CompatibilityMutex", package: "CompatibilityMutex")
    ]
)
```
