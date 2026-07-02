# An Expo brownfield project example

## How-to

```sh
# Build framework package
pushd sandboxes/subapp1
bun i
npx expo prebuild -p ios --clean
npx expo-brownfield build:ios --package Subapp1Package
popd

pushd sandboxes/subapp2
bun i
npx expo prebuild -p ios --clean
npx expo-brownfield build:ios --package Subapp2Package
popd
```

`pod install` in subapp2 may occassionally have the error

```
Updating expo-brownfield mangling
expo-brownfield mangle: expo-brownfield: failed to build pod target 'EXConstants' for symbol mangling. This usually means a Swift module couldn't compile against the current Pod xcconfigs. Inspect the full xcodebuild output at: /Users/kudo/sdkbrownfiel
d/sandboxes/subapp2/ios/Pods/build/expo-brownfield-mangle.log
[!] An error occurred while processing the post-install hook of the Podfile.
```

try to cleanup DerivedData, `subapp1/ios/build` / `subapp2/ios/build` and `pod install` again

## Errors

1. when adding Subapp2Package to xcode project. it shows

    ```
    Subapp1Package:
    Subapp2Package:
    multiple packages ('subapp1package' (at '/Users/kudo/sdkbrownfield/sandboxes/subapp1/artifacts/Subapp1Package'), 'subapp2package' (at '/Users/kudo/sdkbrownfield/sandboxes/subapp2/artifacts/Subapp2Package')) declare products with a conflicting name: 'ExpoModulesJSI’; product names need to be unique across the package graph
    unexpectedly did not find the new dependency in the package graph: fileSystem(identity: subapp2package, absolutePath: SwiftPM.SPMAbsolutePath(absolutePath: <AbsolutePath:"/Users/kudo/sdkbrownfield/sandboxes/subapp2/artifacts/Subapp2Package">), traits: Set(["default"]))
    ```

2. even if we keep only Subapp1Package, there's an build error

```
Missing package product 'Subapp1Package'
```
