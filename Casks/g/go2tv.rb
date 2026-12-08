cask "go2tv" do
  arch arm: "arm64", intel: "amd64"

  version "2.10.1"
  sha256 arm:   "859075fca0003d8d8c01f63b5f3deb3385a4c4193db110e5890baa0c0a094714",
         intel: "a123199db07eed417de518d1fb76f3989e32ad9e369c42b4f9226ae19b0cb682"

  url "https://github.com/alexballas/go2tv/releases/download/v#{version}/go2tv_v#{version}_macOS_#{arch}.zip"
  name "Go2TV"
  desc "Cast media files to Smart TVs and Chromecast devices"
  homepage "https://github.com/alexballas/go2tv"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos

  app "go2tv.app"

  zap trash: [
    "~/Library/Caches/go2tv",
    "~/Library/Preferences/fyne/app.go2tv.go2tv",
  ]
end
