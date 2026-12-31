load("@bazel_tools//tools/build_defs/repo:jvm.bzl", "jvm_maven_import_external")

def __setup_bzlmodrio_photonlib_java_dependencies(mctx):
    jvm_maven_import_external(
        name = "org_photonvision_photonlib_java",
        artifact = "org.photonvision:photonlib-java:v2027.0.0-beta-1",
        artifact_sha256 = "fcc9a8e5f77aaf2011df8f1c63c7185efad3bb66d46221244526e84def09cb08",
        server_urls = ["https://maven.photonvision.org/repository/internal"],
    )
    jvm_maven_import_external(
        name = "org_photonvision_photontargeting_java",
        artifact = "org.photonvision:photontargeting-java:v2027.0.0-beta-1",
        artifact_sha256 = "fcb7b3ce1a598382e886d61f4b03e084d4c40ef0ced6f5ebea1e1f14ff21aa4e",
        server_urls = ["https://maven.photonvision.org/repository/internal"],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

setup_bzlmodrio_photonlib_java_dependencies = module_extension(
    __setup_bzlmodrio_photonlib_java_dependencies,
)
