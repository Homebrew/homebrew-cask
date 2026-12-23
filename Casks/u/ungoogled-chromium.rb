cask "ungoogled-chromium" do
  arch arm: "arm64", intel: "x86_64"

  version "159.0.8154.112-1.1"
  sha256 arm:   "fa9340288e7609d1d345ac5a35482aef088353e3fd5845c9fc708f92ffda7ee8",
         intel: "20404585203e09d88fe4244db1ce05dfbfce523b6adfae7454ad0e83b55302e8"

  url "https://github.com/ungoogled-software/ungoogled-chromium-macos/releases/download/#{version}/ungoogled-chromium_#{version}_#{arch}-macos.dmg"
  name "Ungoogled Chromium"
  desc "Google Chromium, sans integration with Google"
  homepage "https://ungoogled-software.github.io/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)(?:[._-]#{arch})?(?:[._-]+?(\d+(?:\.\d+)*))?$/i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      next if match.blank?

      match[1]
    end
  end

  conflicts_with cask: "chromium"
  depends_on macos: :ventura

  app "Chromium.app"

  uninstall quit: "io.ungoogled-software.ungoogled-chromium"

  zap trash: [
    "~/Library/Application Support/Chromium",
    "~/Library/Caches/Chromium",
    "~/Library/Preferences/io.ungoogled-software.ungoogled-chromium.plist",
    "~/Library/Preferences/org.chromium.Chromium.plist",
    "~/Library/Saved Application State/org.chromium.Chromium.savedState",
  ]
end
