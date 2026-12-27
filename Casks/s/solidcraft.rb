cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.75.0"
  sha256 arm:          "4ff19ee3fcfabbdd14669d0073a43c1a3ba1ebd18d2391c9a44db0b3ec2a5104",
         intel:        "4ff19ee3fcfabbdd14669d0073a43c1a3ba1ebd18d2391c9a44db0b3ec2a5104",
         arm64_linux:  "6223405d2089ff97c97aa8280e0dd3a6e9558051f77c569236b1cd510b13f8d8",
         x86_64_linux: "af42462c73d9f02c1ff3a4478fb549414f6c31a606f820bc9acbc0073fdb7823"

  on_macos do
    app "SolidCraft.app"

    zap trash: [
      "~/Library/Application Support/SolidCraft",
      "~/Library/Caches/SolidCraft",
      "~/Library/Preferences/ai.storyteller.solidcraft.plist",
      "~/Library/Preferences/io.tangencylabs.solidcraft.plist",
    ]
  end
  on_linux do
    app_image "solidcraft-#{version}-linux-#{arch}.AppImage", target: "SolidCraft.AppImage"

    zap trash: "~/.local/share/solidcraft"
  end

  url "https://github.com/tangency-labs/solidcraft/releases/download/v#{version}/solidcraft-#{version}-#{url_end}"
  name "SolidCraft"
  desc "Parametric 3D CAD modeller"
  homepage "https://solidcraft.io/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
