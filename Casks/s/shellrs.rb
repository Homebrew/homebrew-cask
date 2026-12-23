cask "shellrs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.25"
  sha256 arm:   "6b4381363fb7cf1106652141464c6f53e4a9bcb23ed3ef4c5c4f8ac9dac35895",
         intel: "9a8d75fb5a5dc48a240b0d4a8c5c850c4f19cdf213edddeb244347363ad5f826"

  url "https://github.com/since2006/shell-rs/releases/download/v#{version}/ShellRS-#{version}-macos-#{arch}.dmg"
  name "ShellRS"
  desc "SSH and SFTP client"
  homepage "https://shellrs.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "ShellRS.app"
  binary "#{appdir}/ShellRS.app/Contents/MacOS/shellrs"

  uninstall quit: "com.shellrs.ShellRS"

  zap trash: [
    "~/Library/Application Support/shellrs",
    "~/Library/Caches/shellrs",
    "~/Library/Preferences/com.shellrs.ShellRS.plist",
  ]
end
