cask "snug" do
  version "2.17.4"
  sha256 "4895fb928083a18dcc6a65605bc318ffc440a91f8f0eada326b1a8029c730669"

  url "https://github.com/zephyr4123/snug/releases/download/v#{version}/Snug-#{version}.dmg"
  name "Snug"
  desc "Virtual display manager for remote desktop from phones and tablets"
  homepage "https://github.com/zephyr4123/snug"

  auto_updates true
  depends_on macos: :sonoma

  app "Snug.app"

  uninstall quit: "com.zephyr4123.snug"

  zap trash: [
    "~/Library/Application Support/Snug",
    "~/Library/Logs/Snug-*-check",
    "~/Library/Logs/Snug.log*",
  ]
end
