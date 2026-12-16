cask "shellrs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.24"
  sha256 arm:   "4c783a8cc8f28cf0b1d2cc4086b5ed7fd2d1f7c375c79a68fc78017b4f1a2bdd",
         intel: "7f60cee2d7e33d3e783729f189f3343161f8e2cdfe797a5181298cb551f602d8"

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
