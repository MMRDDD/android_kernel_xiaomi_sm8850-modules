# SPDX-License-Identifier: GPL-2.0-only

load("//build/kernel/kleaf:kernel.bzl", "ddk_module")
load("//vendor/xiaomi/sm8850-modules/kleaf:repo_paths.bzl", "modules_label", "soc_label")

def define_modules(target):
    ddk_module(
        name = "{}_stm_nfc_i2c".format(target),
        out = "stm_nfc_i2c.ko",
        srcs = [
            "nfc/st21nfc.c",
            "nfc/st21nfc.h",
        ],
        hdrs = ["include/uapi/linux/nfc/st_uapi.h"],
        includes = ["include/uapi/linux/nfc"],
        copts = ["-DNFC_SECURE_PERIPHERAL_ENABLED"],
        deps = [
            soc_label("all_headers"),
            soc_label("{}/drivers/pinctrl/qcom/pinctrl-msm".format(target)),
            modules_label("qcom/opensource/securemsm-kernel:smcinvoke_kernel_headers"),
            modules_label("qcom/opensource/securemsm-kernel:{}_smcinvoke_dlkm".format(target)),
        ],
        kernel_build = soc_label("{}_base_kernel".format(target)),
        visibility = ["//visibility:public"],
    )
