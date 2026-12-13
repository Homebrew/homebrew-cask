cask "protonplus" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.10"
  sha256 arm64_linux:  "efdd70f7f47bf8bf52f99db25989c7c3556de4e06902ff8c6ad2fa0c9f5723cc",
         x86_64_linux: "51d76c75601f2a8890d4818dd158d60e574de45512e22c1a558153dcd5eea89d"

  url "https://github.com/Vysp3r/ProtonPlus/releases/download/v#{version}/ProtonPlus-#{version}-anylinux-#{arch}.AppImage"
  name "ProtonPlus"
  desc "Compatibility tool manager for Linux gaming"
  homepage "https://protonplus.vysp3r.com/"

  auto_updates true
  depends_on :linux

  app_image "ProtonPlus-#{version}-anylinux-#{arch}.AppImage", target: "ProtonPlus.AppImage"
  binary "ProtonPlus-#{version}-anylinux-#{arch}.AppImage", target: "protonplus"

  zap trash: [
        "~/.cache/AppImage-Cache/ProtonPlus",
        "~/.cache/ProtonPlus",
        "~/.config/auto-updates-policy/com.vysp3r.ProtonPlus-update-setting",
        "~/.config/systemd/user/protonplus.service",
        "~/.config/systemd/user/protonplus.timer",
        "~/.config/systemd/user/timers.target.wants/protonplus.timer",
        "~/.local/share/ProtonPlus",
        "~/.local/state/ProtonPlus",
      ],
      rmdir: [
        "~/.cache/AppImage-Cache",
        "~/.config/auto-updates-policy",
      ]
end
