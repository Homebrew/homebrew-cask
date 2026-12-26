cask "ftop" do
  version "0.2.12"
  sha256 "37843db16559db2397a444364d54595cf76a444a15f5b4e9a197f2ec6771686d"

  url "https://github.com/Nongfsq/ftop/releases/download/v#{version}/Ftop-#{version}-arm64.zip"
  name "ftop"
  desc "System monitor tool"
  homepage "https://github.com/Nongfsq/ftop"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ftop.app"
  binary "#{appdir}/Ftop.app/Contents/MacOS/ftop"

  uninstall quit: "dev.ftop.app"

  zap delete: "/usr/local/libexec/ftop",
      trash:  [
        "~/.config/ftop",
        "~/Library/Preferences/dev.ftop.app.plist",
      ]
end
