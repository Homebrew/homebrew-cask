cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.58.0"
  sha256 arm:          "d852bc1269b97a895672ec9a545ccc960fe408665248faf690548859201e3982",
         intel:        "d852bc1269b97a895672ec9a545ccc960fe408665248faf690548859201e3982",
         arm64_linux:  "a7ccd8aff636133b433aa08bf7ca5850ee1ffb360888454ef4b8875fcdd4d940",
         x86_64_linux: "609066eea02d44907c383cb5199e246ef9a0d93b695fa5640c351df657ae084a"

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
