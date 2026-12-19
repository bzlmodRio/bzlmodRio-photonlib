load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")

cc_library_headers = """cc_library(
    name = "headers",
    hdrs = glob(["**"]),
    includes = ["."],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "header_files",
    srcs = glob(["**"]),
    visibility = ["//visibility:public"],
)
"""

cc_library_sources = """filegroup(
     name = "sources",
     srcs = glob(["**"]),
     visibility = ["//visibility:public"],
 )
 """

def __setup_bzlmodrio_photonlib_cpp_dependencies(mctx):
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_headers",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photonlib-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photonlib-cpp-dev-v2027.0.0-alpha-2-90-g36248706-headers.zip",
        sha256 = "611b253ea5e9a34f87596989db7b4e497d8756f9d68ef2f325e3ad872258fe49",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_windowsx86-64",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photonlib-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photonlib-cpp-dev-v2027.0.0-alpha-2-90-g36248706-windowsx86-64.zip",
        sha256 = "08ac65100f471fe664cbcf5e24023111873e510f3c78d09b50004ee98717b8c6",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_linuxsystemcore",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photonlib-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photonlib-cpp-dev-v2027.0.0-alpha-2-90-g36248706-linuxsystemcore.zip",
        sha256 = "ed10e7c2de2396e14fae4734c13746b7a8e58c9b636d9f3e6c4ae5933eac03ab",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_linuxx86-64",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photonlib-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photonlib-cpp-dev-v2027.0.0-alpha-2-90-g36248706-linuxx86-64.zip",
        sha256 = "371101aa5462fc3db57f9dba8cc269656f459b37398c4dba3ac96eeb093b4c99",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_osxuniversal",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photonlib-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photonlib-cpp-dev-v2027.0.0-alpha-2-90-g36248706-osxuniversal.zip",
        sha256 = "0a9795678d28d383136128f2fe7e96db8461b91fb0d8392e05c7fc2ae782ea6c",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libphotonlib.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libapriltag.dylib @rpath/libapriltag.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libcameraserver.dylib @rpath/libcameraserver.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libcscore.dylib @rpath/libcscore.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libdrivers.dylib @rpath/libdrivers.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libfields.dylib @rpath/libfields.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libphotontargeting.dylib @rpath/libphotontargeting.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libphotonlib.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libphotonlib.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_headers",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photontargeting-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photontargeting-cpp-dev-v2027.0.0-alpha-2-90-g36248706-headers.zip",
        sha256 = "c198b9712dfe13855cff5b2ee995ebaa646bddb9e0e10d8d89a4a095854eefdd",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_windowsx86-64",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photontargeting-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photontargeting-cpp-dev-v2027.0.0-alpha-2-90-g36248706-windowsx86-64.zip",
        sha256 = "9340e2398fe3e6978cb9ab7dc9ac573fed0f01bb49eeb497a7bed18dfed53194",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_linuxsystemcore",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photontargeting-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photontargeting-cpp-dev-v2027.0.0-alpha-2-90-g36248706-linuxsystemcore.zip",
        sha256 = "7ffbf6aa66347a50c0291378766a800ca67469ae925457ad4abdb9cf2739c8a9",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_linuxx86-64",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photontargeting-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photontargeting-cpp-dev-v2027.0.0-alpha-2-90-g36248706-linuxx86-64.zip",
        sha256 = "0e380f8df1f6e6ce2593e840bf4ec8e87728ee95701b3497d71270ac19f424fc",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_osxuniversal",
        url = "https://maven.photonvision.org/repository/snapshots/org/photonvision/photontargeting-cpp/dev-v2027.0.0-alpha-2-90-g36248706/photontargeting-cpp-dev-v2027.0.0-alpha-2-90-g36248706-osxuniversal.zip",
        sha256 = "e231733174db2a8d51d845a1b5b7b601677c81691a285f463daa9ebdae276271",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libphotontargeting.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libapriltag.dylib @rpath/libapriltag.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libcameraserver.dylib @rpath/libcameraserver.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libcscore.dylib @rpath/libcscore.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libfields.dylib @rpath/libfields.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libphotontargeting.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libphotontargeting.dylib",
        ],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

deps = module_extension(
    __setup_bzlmodrio_photonlib_cpp_dependencies,
)
