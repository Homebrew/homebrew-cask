cask "go2tv" do
  arch arm: "arm64", intel: "amd64"

  version "2.10.0"
  sha256 arm:   "3c6c91a7a5a5a5b8f3b403cde4ff720814d2dafda9364d8c7e9301db51e178cc",
         intel: "d65c432820dff4772b46a7d37bffd6ebc5f51888bc4a1c17f11960b5c44ba433"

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
