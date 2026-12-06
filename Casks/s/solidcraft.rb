cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.57.0"
  sha256 arm:          "f400e37fff05b6a157feab760466b6ba00c5005b24bc2e046bdca7df1fb52493",
         intel:        "f400e37fff05b6a157feab760466b6ba00c5005b24bc2e046bdca7df1fb52493",
         arm64_linux:  "d6e601574cd045d8fb741e4fb4aa3aa5156ebb57b2fa16d583ef6657b363dcfb",
         x86_64_linux: "52198bb1d9dcd5ab13494951ba69552eac452938552faea748c619dd3b04a85b"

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
