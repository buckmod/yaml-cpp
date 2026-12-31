# yaml-cpp for Buckmod

Build [yaml-cpp 0.9.0](https://github.com/jbeder/yaml-cpp/releases/tag/yaml-cpp-0.9.0)
in a Linux Buck2 project. The public target `yaml-cpp//:yaml-cpp` builds
the parser, emitter and contrib graph builder with your project's toolchain.
Buck2 checks the upstream archive against its SHA-256 digest.

## Use the library

Add the package from the official Registry in a
[Buck2 C++ Starter](https://github.com/buckmod/buck2-cpp-starter) workspace.

```sh
./buckmod add buckmod/yaml-cpp@0.9.0.1 --yes
./buck2 mod check
./buck2 mod inspect yaml-cpp --targets
```

To use a local checkout in `vendor/yaml-cpp`, run
`./buckmod add buckmod/yaml-cpp --path vendor/yaml-cpp --yes` instead.

Add a target in `app/BUCK`. Buck2 selects static or shared linkage from the
consumer's link style. The shared library uses the upstream SONAME
`libyaml-cpp.so.0.9`.

```python
cxx_binary(
    name = "config",
    srcs = ["config.cc"],
    deps = ["yaml-cpp//:yaml-cpp"],
)
```

Use the public header in `app/config.cc` and run `./buck2 run //app:config`.

```cpp
#include <yaml-cpp/yaml.h>

int main() {
    const auto config = YAML::Load("server: {port: 443}");
    return config["server"]["port"].as<int>() == 443 ? 0 : 1;
}
```

## Verify the port

Run from this checkout with DotSlash, Python 3, binutils and either Clang
with libc++ or GCC with libstdc++ installed.

```sh
./buck2 mod check
for compiler in clang gcc; do
    ./buck2 test //:upstream -c cxx.compiler="$compiler"
    tests/consumer.sh "$compiler"
done
```

The upstream target uses yaml-cpp's test sources and main together with
the GoogleTest package from Buckmod. GoogleTest is a development dependency.
The consumer test checks that it stays out of the downstream dependency
graph, runs parsing and serialization with both link styles, and verifies
the executable's ELF dependencies.
