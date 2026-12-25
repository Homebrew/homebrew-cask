cask "shellrs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.26"
  sha256 arm:   "6458b87597cf5681cbdbfa859d25b1727c8494f8e76d5bae00b8d05e76d53bf1",
         intel: "6b4b9485f1ede11efc3d388949d4ca06a60484cee0454662fa2ff08a13b6d2fe"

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
