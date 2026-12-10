cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.60.2"
  sha256 arm:          "e6199c2b6a6e66ef67e9af9d78e6962c326e2389f48fcdb412228f19368cff3b",
         intel:        "e6199c2b6a6e66ef67e9af9d78e6962c326e2389f48fcdb412228f19368cff3b",
         arm64_linux:  "4548d436bd93302ed72c8d900feed21af365986fdb0bcf43658ee4d29e929970",
         x86_64_linux: "0575011789c391b9bff68dc479b045e5c9f5f20b966df864a2da24e85028d827"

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
