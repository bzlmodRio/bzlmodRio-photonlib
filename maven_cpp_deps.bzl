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
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photonlib-cpp/v2027.0.0-beta-1/photonlib-cpp-v2027.0.0-beta-1-headers.zip",
        sha256 = "0f17912af58626052a5c5c8b9f07dee697a341c265aea6b0e3f61e8e6e916a43",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_windowsx86-64",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photonlib-cpp/v2027.0.0-beta-1/photonlib-cpp-v2027.0.0-beta-1-windowsx86-64.zip",
        sha256 = "dc239fa4107cf5b4d272bf5624686574d51e2bfc89acd8eda1d75806769ac848",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_windowsarm64",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photonlib-cpp/v2027.0.0-beta-1/photonlib-cpp-v2027.0.0-beta-1-windowsarm64.zip",
        sha256 = "a099f03a9602e670cd16776355ed4ef878036b649cfcf3a0319f144ef337b1c5",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_linuxsystemcore",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photonlib-cpp/v2027.0.0-beta-1/photonlib-cpp-v2027.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "8cc59984c4058b9aec7bc234bfdd1dad2fd9b2f9b0acb82dfadfb6a79caaf327",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_linuxx86-64",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photonlib-cpp/v2027.0.0-beta-1/photonlib-cpp-v2027.0.0-beta-1-linuxx86-64.zip",
        sha256 = "d32eabd8ee7e85f9e68be31cad898dadedf81e372c9f88486930fe2ecdd723fb",
        build_file = "@bzlmodrio-photonlib//private/cpp/photonlib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photonlib-cpp_osxuniversal",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photonlib-cpp/v2027.0.0-beta-1/photonlib-cpp-v2027.0.0-beta-1-osxuniversal.zip",
        sha256 = "88271b389df4ddd744130b1d9b4b5566c8f59e256546898e8540fdb7f729288b",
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
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photontargeting-cpp/v2027.0.0-beta-1/photontargeting-cpp-v2027.0.0-beta-1-headers.zip",
        sha256 = "fb19e0a667ff4b11e24a28e4a4b74f1eed8875338860f4958d105b5807c50128",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_windowsx86-64",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photontargeting-cpp/v2027.0.0-beta-1/photontargeting-cpp-v2027.0.0-beta-1-windowsx86-64.zip",
        sha256 = "cd766d151057a0a6efded4a547d8eca0e8eaac931eec222e9fb30a9adaa199f5",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_windowsarm64",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photontargeting-cpp/v2027.0.0-beta-1/photontargeting-cpp-v2027.0.0-beta-1-windowsarm64.zip",
        sha256 = "66cd2e8f217d2d6a4398162c07ff7d7f3dfef55cada688730425844f41a8915a",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_linuxsystemcore",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photontargeting-cpp/v2027.0.0-beta-1/photontargeting-cpp-v2027.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "b80a696b93dbc80302828ac9794d91f5e18065947ff405275f77b800626bd43e",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_linuxx86-64",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photontargeting-cpp/v2027.0.0-beta-1/photontargeting-cpp-v2027.0.0-beta-1-linuxx86-64.zip",
        sha256 = "8d0190a75b40a72d74ffbbdc952d557e6e6d30c287a831c285cfde6c3fb7b5c1",
        build_file = "@bzlmodrio-photonlib//private/cpp/photontargeting-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_org_photonvision_photontargeting-cpp_osxuniversal",
        url = "https://maven.photonvision.org/repository/internal/org/photonvision/photontargeting-cpp/v2027.0.0-beta-1/photontargeting-cpp-v2027.0.0-beta-1-osxuniversal.zip",
        sha256 = "40c9ac45476eb4b38b1fd8d7176f0fe247622ad86d22324c095aecba52689aa4",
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
