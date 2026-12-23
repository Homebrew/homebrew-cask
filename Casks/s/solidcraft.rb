cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.70.0"
  sha256 arm:          "bafef4a566c1cec4e3278f50fef9e103228a1daebf741651f2de4e2ffeba023d",
         intel:        "bafef4a566c1cec4e3278f50fef9e103228a1daebf741651f2de4e2ffeba023d",
         arm64_linux:  "4bb1a0d5a6a4d250822c2963b6ec1011a42e866f354f91b5bf095e3d56a6f703",
         x86_64_linux: "c3814a2d2bb635ed6526c505c123367b9ad03ea1862db68d2c63b2ebe40b2d3d"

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
