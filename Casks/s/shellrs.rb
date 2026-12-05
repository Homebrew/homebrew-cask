cask "shellrs" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.22"
  sha256 arm:   "0a9c80ffabf03d494b8aaf01eb1e7cb99067102bb58b578d7131b0475b350556",
         intel: "72100eff67e3240e9ea361ca50ef3e49a753d7d259206917e70bbbfef9d47246"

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
