import os

from bazelrio_gentool.deps.dependency_container import ModuleDependency
from bazelrio_gentool.load_vendordep_dependency import vendordep_dependency
from get_allwpilib_dependencies import get_allwpilib_dependencies


def get_photonlib_dependencies(
    use_local_allwpilib=False,
    use_local_opencv=False,
    use_local_ni=True,
    allwpilib_version_override="2027.0.0-alpha-8.bcr1",
    opencv_version_override="2027.4.13.0-4",
):
    SCRIPT_DIR = os.path.dirname(os.path.realpath(__file__))

    allwpilib_dependency = ModuleDependency(
        get_allwpilib_dependencies(
            use_local_opencv=use_local_opencv,
            use_local_ni=use_local_ni,
            opencv_version_override=opencv_version_override,
        ),
        use_local_version=use_local_allwpilib,
        local_rel_folder="../../libraries/bzlmodRio-allwpilib",
        remote_repo="bzlmodRio-allwpilib",
        override_version=allwpilib_version_override,
    )

    group = vendordep_dependency(
        "bzlmodrio-photonlib",
        os.path.join(SCRIPT_DIR, f"vendor_dep.json"),
        fail_on_hash_miss=False,
        has_static_libraries=False,
        maven_dependency_ignore_list=["fields-cpp"],
        install_name_lookup={
            "photonlib-cpp": dict(
                artifact_install_name="photonlib",
                deps=[
                    "photontargeting-cpp",
                    allwpilib_dependency.container.get_cc_dependency("wpilibc-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("apriltag-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("cscore-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("fields-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("drivers-cpp"),
                ],
            ),
            "photontargeting-cpp": dict(
                artifact_install_name="photontargeting",
                deps=[
                    allwpilib_dependency.container.get_cc_dependency("wpilibc-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("apriltag-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("cscore-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("fields-cpp"),
                    allwpilib_dependency.container.get_cc_dependency(
                        "cameraserver-cpp"
                    ),
                ],
            ),
        },
    )
    group.add_module_dependency(allwpilib_dependency)

    # Nightly builds are versioned "dev-v...". The maven artifacts keep that
    # name, but the module version (and its release tag) drops the prefix.
    group.version = group.version.removeprefix("dev-")
    group.sanitized_version = group.sanitized_version.removeprefix("dev-")

    group.add_cc_meta_dependency(
        "photontargeting-cpp",
        deps=[
            "photontargeting-cpp",
            "apriltag-cpp",
            "cscore-cpp",
            "fields-cpp",
            "ntcore-cpp",
        ],
        platform_deps={
            "@wpilib_toolchains//constraints/is_systemcore:systemcore": [
                "mrclib-cpp",
            ],
            "//conditions:default": [],
        },
        jni_deps={
            "//conditions:default": [
                "photontargeting-cpp",
                "cscore-cpp",
            ],
        },
    )

    group.add_cc_meta_dependency(
        "photonlib-cpp",
        deps=[
            "photontargeting-cpp",
            "photonlib-cpp",
            "apriltag-cpp",
            "wpilibc-cpp",
            "cscore-cpp",
            "cameraserver-cpp",
            "fields-cpp",
            "drivers-cpp",
        ],
        platform_deps={},
    )

    group.add_java_meta_dependency(
        "photontargeting-java",
        group_id=f"org.photonvision",
        deps=[
            "apriltag-java",
            "cscore-java",
            "datalog-java",
            "fields-java",
            "hal-java",
            "ntcore-java",
            "wpimath-java",
            "wpinet-java",
            "wpiutil-java",
            "photontargeting-cpp",
        ],
    )

    group.add_java_meta_dependency(
        "photonlib-java",
        group_id=f"org.photonvision",
        deps=[
            "apriltag-java",
            "cameraserver-java",
            "fields-java",
            "ntcore-java",
            "wpilibj-java",
            "photontargeting-java",
        ],
    )

    return group
