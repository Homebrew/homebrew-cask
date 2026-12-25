cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.72.1"
  sha256 arm:          "099e396f83787a7815274a501a99043a1583d7d33b382756565effbd917353aa",
         intel:        "099e396f83787a7815274a501a99043a1583d7d33b382756565effbd917353aa",
         arm64_linux:  "46af95d247ba9b385281ff5af0a13709bf3eb454fe9e37b28b83bffb36aa6021",
         x86_64_linux: "16ec1e6b55b4548842883ff8704fc782c18f4cd2a12f6f73fd7fc0576a0b477d"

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
