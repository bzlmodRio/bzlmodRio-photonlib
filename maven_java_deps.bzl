load("@bazel_tools//tools/build_defs/repo:jvm.bzl", "jvm_maven_import_external")

def __setup_bzlmodrio_photonlib_java_dependencies(mctx):
    jvm_maven_import_external(
        name = "org_photonvision_photonlib_java",
        artifact = "org.photonvision:photonlib-java:dev-v2027.0.0-alpha-2-90-g36248706",
        artifact_sha256 = "d19da21f5996a5b14eec654b85ecbdcc240c1b341f8eae786068699df1151fdf",
        server_urls = ["https://maven.photonvision.org/repository/snapshots"],
    )
    jvm_maven_import_external(
        name = "org_photonvision_photontargeting_java",
        artifact = "org.photonvision:photontargeting-java:dev-v2027.0.0-alpha-2-90-g36248706",
        artifact_sha256 = "ddf5be541ed425ae4a037de7b8ac3b40fe97bf96a78c5576f1e49e423de00c87",
        server_urls = ["https://maven.photonvision.org/repository/snapshots"],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

setup_bzlmodrio_photonlib_java_dependencies = module_extension(
    __setup_bzlmodrio_photonlib_java_dependencies,
)
