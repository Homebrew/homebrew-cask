cask "go2tv" do
  arch arm: "arm64", intel: "amd64"

  version "3.0.0"
  sha256 arm:   "89589fd2de70b3a3394c4a3cfc902fe5036f2b8dec8c119f81dde7419a22a95f",
         intel: "dc7cbaee83528a52750eac6a0a3a9563b9f7d35e32338bdf45cc6c1e8011e3a4"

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
