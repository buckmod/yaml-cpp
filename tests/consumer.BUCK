[
    cxx_test(
        name = style,
        srcs = ["consumer.cc"],
        deps = ["dep//:yaml-cpp"],
        link_style = style,
    )
    for style in ["static", "shared"]
]
