cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.74.0"
  sha256 arm:          "7153e38a7953d14c79c8e48d5b3c0d1d809f784282cfc0188423c09e8e1fee69",
         intel:        "7153e38a7953d14c79c8e48d5b3c0d1d809f784282cfc0188423c09e8e1fee69",
         arm64_linux:  "622983cd1e9cf69ace9a3a883a15692d35c0a20eeb2a0267af1b5eb9da32ed68",
         x86_64_linux: "dc3feadd6441070e74d0851b738ece4062c79ef01d0562949d004c54ce4b2300"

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
