cask "ungoogled-chromium" do
  arch arm: "arm64", intel: "x86_64"

  version "159.0.8154.107-1.1"
  sha256 arm:   "a8317876f4aa44ea96097ad82989ac209b059c3055c84799a45126946d6539bb",
         intel: "87daaaa63068967e469b3769263fd21d9257cdace246301715cfa8f74b4fa3fd"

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
