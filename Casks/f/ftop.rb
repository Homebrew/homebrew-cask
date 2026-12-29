cask "ftop" do
  version "0.2.13"
  sha256 "4d2425ce4fccea78a1bd7d9359f3609864cb179c7e666b445d81b065188cd815"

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
