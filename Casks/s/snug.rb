cask "snug" do
  version "2.17.0"
  sha256 "80bf081349d184c60a17953b139720b70b1ea1a6cf075b593b7536301b7f2f4c"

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
