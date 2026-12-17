cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.67.1"
  sha256 arm:          "247cd8d93d2fe7767bde77f3383824bc58d62d86a6e91833860ed66047451a63",
         intel:        "247cd8d93d2fe7767bde77f3383824bc58d62d86a6e91833860ed66047451a63",
         arm64_linux:  "9bf05b62cbc2cca890ae509ffe6179d08d22f38083b4552d7155a4626bc139f5",
         x86_64_linux: "665fadb9f3db1bf20acdd95ae1978c9fde9329ef0ebf78ce617775604de4f77f"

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
