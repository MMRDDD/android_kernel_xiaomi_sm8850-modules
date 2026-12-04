# SPDX-License-Identifier: GPL-2.0-only

load("//build/kernel/kleaf:kernel.bzl", "ddk_module")
load("//vendor/xiaomi/sm8850-modules/kleaf:repo_paths.bzl", "soc_label")

def define_modules(target):
    ddk_module(
        name = "{}_stm_st54se_gpio".format(target),
        out = "stm_st54se_gpio.ko",
        srcs = ["st54spi_gpio.c"],
        deps = [soc_label("all_headers")],
        kernel_build = soc_label("{}_base_kernel".format(target)),
        visibility = ["//visibility:public"],
    )
