cask "ungoogled-chromium" do
  arch arm: "arm64", intel: "x86_64"

  version "158.0.8127.88-1.1"
  sha256 arm:   "c8c208fb19c3deeb5d04249e269fd636990af18bd5bc12ae3d3afa375dc191e7",
         intel: "49b601c75ac2869c48a2cb0591fdc03f7589b21fb9fcdcbad2b7f24b3b850e70"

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
