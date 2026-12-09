cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.59.0"
  sha256 arm:          "41c7ba9328c78b6444ab2e0192b645eca320041f38f26529a09f7283b77095c7",
         intel:        "41c7ba9328c78b6444ab2e0192b645eca320041f38f26529a09f7283b77095c7",
         arm64_linux:  "6b2fd483bc0c68690f7aedbccdee634be85559f7667c2eb90eb911b8d7c867a9",
         x86_64_linux: "0d826a8bc928c9df72f464a63e9939af43078f755aff08ba22a3beffe9c7dadb"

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
