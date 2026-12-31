load("//tests:upstream.bzl", "upstream_tests")

_TEST_FILES = upstream_tests() if get_cell_name() == get_root_cell_name() else {}

http_archive(
    name = "source",
    urls = ["https://codeload.github.com/jbeder/yaml-cpp/tar.gz/refs/tags/yaml-cpp-0.9.0"],
    sha256 = "25cb043240f828a8c51beb830569634bc7ac603978e0f69d6b63558dadefd49a",
    strip_prefix = "yaml-cpp-yaml-cpp-0.9.0",
    sub_targets = {
        "include": ["include"],
        "private": ["src"],
        "library": [
            "src/binary.cpp",
            "src/convert.cpp",
            "src/depthguard.cpp",
            "src/directives.cpp",
            "src/emit.cpp",
            "src/emitfromevents.cpp",
            "src/emitter.cpp",
            "src/emitterstate.cpp",
            "src/emitterutils.cpp",
            "src/exceptions.cpp",
            "src/exp.cpp",
            "src/fptostring.cpp",
            "src/memory.cpp",
            "src/node.cpp",
            "src/node_data.cpp",
            "src/nodebuilder.cpp",
            "src/nodeevents.cpp",
            "src/null.cpp",
            "src/ostream_wrapper.cpp",
            "src/parse.cpp",
            "src/parser.cpp",
            "src/regex_yaml.cpp",
            "src/scanner.cpp",
            "src/scanscalar.cpp",
            "src/scantag.cpp",
            "src/scantoken.cpp",
            "src/simplekey.cpp",
            "src/singledocparser.cpp",
            "src/stream.cpp",
            "src/tag.cpp",
            "src/contrib/graphbuilder.cpp",
            "src/contrib/graphbuilderadapter.cpp",
        ],
    } | _TEST_FILES,
)

prebuilt_cxx_library(
    name = "headers",
    header_only = True,
    header_dirs = [":source[include]"],
)

prebuilt_cxx_library(
    name = "internal_headers",
    header_only = True,
    header_dirs = [":source[private]"],
)

cxx_library(
    name = "yaml-cpp",
    srcs = [":source[library]"],
    soname = "libyaml-cpp.so.0.9",
    deps = [":internal_headers"],
    exported_deps = [":headers"],
    visibility = ["PUBLIC"],
)
