cask "jayjay" do
  version "0.3.26"
  sha256 "ec3084e7bd81d582d53fc8f97a452fd362103a52201c6761aabfb2cb98f62bef"

  url "https://github.com/hewigovens/jayjay/releases/download/v#{version}/JayJay-#{version}.zip"
  name "JayJay"
  desc "Native GUI for Jujutsu version control"
  homepage "https://jayjay.hewig.dev/"

  livecheck do
    url "https://raw.githubusercontent.com/hewigovens/jayjay/main/docs/appcast.xml"
    strategy :sparkle do |items|
      items.find { |item| item.channel.nil? }&.short_version
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on formula: "jj"
  depends_on macos: :tahoe

  app "JayJay.app"
  binary "#{appdir}/JayJay.app/Contents/MacOS/jayjay-cli", target: "jayjay"

  zap trash: [
    "~/Library/Application Support/dev.hewig.jayjay",
    "~/Library/Caches/dev.hewig.jayjay",
    "~/Library/HTTPStorages/dev.hewig.jayjay",
    "~/Library/Preferences/dev.hewig.jayjay.plist",
    "~/Library/WebKit/dev.hewig.jayjay",
  ]
end
