cask "embyserver" do
  arch arm: "arm64", intel: "x64"

  version "4.10.3.0"
  sha256 arm:   "6a56916b331869a3e51f282cd06655ae87883079c0befd1edeb70c9b9001a4c0",
         intel: "f2a424aff6e4206566a7af6e7711ced3b16d4b584d597ae09d409bd52c948b0a"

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
