load(":audio_modules.bzl", "audio_modules")
load(":build/canoe.bzl", "arch_config_options", "arch_modules")
load(":module_mgr.bzl", "define_target_modules")

_XIAOMI_TARGETS = {
    # keep sorted
    "byron": {
        "modules": ["tfa98xx_dlkm"],
        "config_options": ["CONFIG_TARGET_PRODUCT_BYRON"],
    },
    "myron": {
        "modules": ["tfa98xx_dlkm"],
        "config_options": ["CONFIG_TARGET_PRODUCT_MYRON"],
    },
    "nezha": {
        "modules": ["tas25xx_dlkm"],
        "config_options": [
            "CONFIG_SND_SOC_TAS25XX",
            "CONFIG_TARGET_PRODUCT_NEZHA",
        ],
    },
    "pandora": {
        "modules": ["cs35l43_dlkm"],
        "config_options": [
            "CONFIG_SND_SOC_CS35L43",
            "CONFIG_TARGET_PRODUCT_PANDORA",
        ],
    },
    "popsicle": {
        "modules": ["cs35l43_dlkm"],
        "config_options": [
            "CONFIG_SND_SOC_CS35L43",
            "CONFIG_TARGET_PRODUCT_POPSICLE",
        ],
    },
    "pudding": {
        "modules": ["cs35l43_dlkm"],
        "config_options": [
            "CONFIG_SND_SOC_CS35L43",
            "CONFIG_TARGET_PRODUCT_PUDDING",
        ],
    },
}

def define_xiaomi_targets():
    for target, cfg in _XIAOMI_TARGETS.items():
        define_target_modules(
            target = target,
            arch = "canoe",
            variants = ["consolidate", "perf"],
            registry = audio_modules,
            modules = arch_modules + cfg["modules"],
            config_options = arch_config_options + cfg["config_options"],
        )
