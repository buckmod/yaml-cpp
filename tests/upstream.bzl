"""Use the upstream test executable's main and the Buckmod GoogleTest package."""

_SUITE = [
    "test/binary_test.cpp",
    "test/fptostring_test.cpp",
    "test/main.cpp",
    "test/ostream_wrapper_test.cpp",
    "test/parser_test.cpp",
    "test/regex_test.cpp",
    "test/integration/emitter_test.cpp",
    "test/integration/encoding_test.cpp",
    "test/integration/error_messages_test.cpp",
    "test/integration/gen_emitter_test.cpp",
    "test/integration/handler_spec_test.cpp",
    "test/integration/handler_test.cpp",
    "test/integration/load_node_test.cpp",
    "test/integration/node_spec_test.cpp",
    "test/node/node_test.cpp",
]

def upstream_tests():
    native.prebuilt_cxx_library(
        name = "test_headers",
        header_only = True,
        header_dirs = [":source[test_dir]", ":source[integration]"],
    )
    native.cxx_test(
        name = "upstream",
        srcs = [":source[suite]"],
        deps = [":yaml-cpp", ":internal_headers", ":test_headers", "googletest//:gmock"],
    )
    return {
        "suite": _SUITE,
        "test_dir": ["test"],
        "integration": ["test/integration"],
    }
