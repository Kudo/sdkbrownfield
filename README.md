# An Expo brownfield project example

## How-to

```sh
# Build framework package
pushd sandboxes/subapp1
bun i
npx expo prebuild -p ios --clean
npx expo-brownfield build:ios --package Subapp1Package --verbose
```

and getting errors

```
error: unable to spawn process '/bin/sh' (Argument list too long) (in target 'ReactNativeDependencies' from project 'Pods')
```
