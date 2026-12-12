cask "shellrs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.23"
  sha256 arm:   "36e4cf4820f32260e7b173d536adf74229727e75e396ba927ff515a81537d844",
         intel: "c4fe8dd06b96ad7ec6ef10b1a0c6f4d84bc6889d4688cf3ac9016c50c3f6afbb"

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
