cask "embyserver" do
  arch arm: "arm64", intel: "x64"

  version "4.10.3.0"
  sha256 arm:   "0e6498a03696f3918c51e911bf668970da61405b41e4896529be2307a7dc5881",
         intel: "47c7b5b43c724cef82ed828997ee2680182e89d1db1de8b47119fe4be5764286"

  url "https://github.com/MediaBrowser/Emby.Releases/releases/download/#{version}/embyserver-osx-#{arch}-#{version}.zip"
  name "Emby Server"
  desc "Personal media server with apps on just about every device"
  homepage "https://emby.media/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "osx-#{arch}/EmbyServer.app"

  uninstall quit: "com.embyapp.embymediaserver"

  zap trash: "~/.config/emby-server"
end
