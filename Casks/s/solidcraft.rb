cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.67.0"
  sha256 arm:          "609d2006041747f288a3e4819076300ed5d71b8cf1bc5d2fa56489eca91533c6",
         intel:        "609d2006041747f288a3e4819076300ed5d71b8cf1bc5d2fa56489eca91533c6",
         arm64_linux:  "fb79314dbc3d08b9667513bc96c7d1c2e24c727eccd9bb04600b3a31d84473fa",
         x86_64_linux: "7f59048375d74ecf29f6f388111b5d442a78b7446d57c11287c0178a4791cfb9"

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
