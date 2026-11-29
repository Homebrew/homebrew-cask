cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.52.0"
  sha256 arm:          "8805de7401e0cf0c03eec5a5ab04f3b05612b723780d2c7d0a316831a08ac7ad",
         intel:        "8805de7401e0cf0c03eec5a5ab04f3b05612b723780d2c7d0a316831a08ac7ad",
         arm64_linux:  "5fc04df3c73321a59d8cb27844902ab8c495c5534e5594b556bf92f9a0889b6e",
         x86_64_linux: "8c357a823c0b9fb09a67dcf951a0693341319e14e72c385ac263bc3c7299d94e"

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
