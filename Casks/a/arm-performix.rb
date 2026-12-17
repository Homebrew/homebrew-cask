cask "arm-performix" do
  arch arm: "arm64", intel: "x64"
  appimage_arch = on_arch_conditional arm: "arm64", intel: "x86_64"

  version "2026.4.3"
  sha256 arm:          "e4860d89e6af83de694dac3097c48d3c4986078cc0e517b6ff5ed50a5f2c77c4",
         intel:        "a8232375bbad944fce71b1ff16dc0cf7bf8bc6510ed02c3a4b2be1492c1296b2",
         arm64_linux:  "5f59334fcb1310048d135b6796ad3941d68e615404db48ff3c3b36654b5b2c41",
         x86_64_linux: "ea0ad0345123f58fa27f1179f5643956721ce48e43a18b314eb15f133eed4bd8"

  on_macos do
    url "https://artifacts.tools.arm.com/arm-performix/app/#{version}/darwin/#{arch}/ArmPerformix-darwin-#{arch}.pkg"

    depends_on macos: :monterey

    pkg "ArmPerformix-darwin-#{arch}.pkg"
    binary "/Applications/Arm Performix.app/Contents/assets/apx/apx"
    generate_completions_from_executable "/Applications/Arm Performix.app/Contents/assets/apx/apx",
                                         shells:                 [:bash, :zsh, :pwsh],
                                         shell_parameter_format: :cobra

    uninstall pkgutil: "com.arm.arm-performix"

    zap trash: [
      "~/Library/Application Support/Arm Performix",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.arm.arm-performix.*",
      "~/Library/Logs/Arm Performix",
      "~/Library/Preferences/com.arm.arm-performix.*",
    ]
  end
  on_linux do
    url "https://artifacts.tools.arm.com/arm-performix/app/#{version}/linux/#{arch}/ArmPerformix-linux-#{appimage_arch}.AppImage"

    app_image "ArmPerformix-linux-#{appimage_arch}.AppImage", target: "Arm Performix.AppImage"
    binary "ArmPerformix-linux-#{appimage_arch}.AppImage", target: "arm-performix"

    zap trash: [
          "~/.config/apxd",
          "~/.config/Arm Performix",
          "~/.local/state/apxd",
          "~/.local/state/arm/performix",
        ],
        rmdir: [
          "~/.local/share/apxd",
          "~/.local/state/arm",
        ]
  end

  name "Arm Performix"
  desc "Performance analysis toolkit for Arm server and cloud environments"
  homepage "https://developer.arm.com/servers-and-cloud-computing/arm-performix", browsed: "2026-08-27"

  livecheck do
    url "https://artifacts.tools.arm.com/its-arm-performix/app/latest/darwin/#{arch}/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
end
