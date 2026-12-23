cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.69.2"
  sha256 arm:          "a4c980026871866459bbb50aee18d820da3b2b0b93295ab376a1c34ec2634af2",
         intel:        "a4c980026871866459bbb50aee18d820da3b2b0b93295ab376a1c34ec2634af2",
         arm64_linux:  "0ed8a2aa897125cd7813eeeb2194752e32229f3a4ce1d8cd4dd81879060cb9af",
         x86_64_linux: "58b9a6c4100bb3ef31791fb719740248694c6ae561d56a584d63abe534b8108a"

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
