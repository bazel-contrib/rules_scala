load("//scala:scala.bzl", "scala_binary", "scala_library")
load(":runfiles_test.bzl", "runfiles_hold_test")

scala_library(
    name = "with_data",
    srcs = ["WithData.scala"],
    data = ["//test/data:foo.txt"],
)

scala_binary(
    name = "binary_with_deps",
    srcs = ["Main.scala"],
    main_class = "scalarules.test.runfiles.Main",
    unused_dependency_checker_mode = "off",
    deps = [":with_data"],
)

scala_binary(
    name = "binary_with_runtime_deps",
    srcs = ["Main.scala"],
    main_class = "scalarules.test.runfiles.Main",
    runtime_deps = [":with_data"],
)

[
    runfiles_hold_test(
        name = "data_of_%s_test" % attribute,
        size = "small",
        file = "//test/data:foo.txt",
        target_under_test = ":binary_with_" + attribute,
    )
    for attribute in [
        "deps",
        "runtime_deps",
    ]
]
