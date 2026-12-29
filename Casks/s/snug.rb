cask "snug" do
  version "2.17.3"
  sha256 "82ef6a6a0310f21498c69cad8f81e5fb6d48832b1da10f03a6e996eeec06dcbe"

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
