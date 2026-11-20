load("//build/kernel/kleaf:kernel.bzl", "ddk_module")

KERNEL_ROOT = "//exynos/device/erd/erd8865"
COMMON_ROOT = "//exynos/soc-series/common"
EXTERNAL_MODULE = "//exynos/external-modules"

def lego_ddk_module(path, name, srcs, out, slsi_deps, includes=[], config=None, hdrs=None, conditional_srcs=None, qcom_deps=None, copts=None):
    ddk_module(
        name = name,
        srcs = srcs,
        hdrs = hdrs,
        kernel_build="//exynos/soc-series/common:exynos_kernel_build",
        conditional_srcs = conditional_srcs,
        includes = includes,
        deps = slsi_deps,
        out = out,
        visibility = [
            "//exynos/device:__subpackages__",
        ],
        copts = copts,
    )
    return name


