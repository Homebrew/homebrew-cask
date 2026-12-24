cask "snug" do
  version "2.16.5"
  sha256 "8da4ec3f579fcc9370002fd74ecba1937e82c696658a13ef607909a06c5720b1"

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
