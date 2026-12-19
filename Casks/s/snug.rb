cask "snug" do
  version "2.16.4"
  sha256 "bdaa8361383679f872975d5c1f2b4fa6e309dbb4fb8320e2dd4a0f9f0adf1a6e"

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
