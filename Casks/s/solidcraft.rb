cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.60.0"
  sha256 arm:          "cf420816bd2ba78595f95e68f3f474785ea7f6f2a81c1d54dae13625f0020499",
         intel:        "cf420816bd2ba78595f95e68f3f474785ea7f6f2a81c1d54dae13625f0020499",
         arm64_linux:  "24cd9e592fc6a7c0ec600ddb8bfe20ce008e61faa5211bfb82f5afecce6e4cdf",
         x86_64_linux: "089e60aebdb414cb65e8ac9280947d8275c6a65da2ccba84bd3ff3fe5c98dbdc"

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
