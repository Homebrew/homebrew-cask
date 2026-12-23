cask "lutris" do
  version "0.5.23"
  sha256 "8c13069836dbffa4fc2b474f46dcfe9fc7d8279dbd6cbaf0e5c20854dba96128"

  url "https://github.com/lutris/lutris/releases/download/v#{version}/Lutris-#{version}-x86_64.AppImage"
  name "Lutris"
  desc "Video game manager and launcher"
  homepage "https://lutris.net/"

  depends_on arch: :x86_64
  depends_on :linux

  app_image "Lutris-#{version}-x86_64.AppImage", target: "Lutris.AppImage"
  binary "Lutris-#{version}-x86_64.AppImage", target: "lutris"

  zap trash: [
    "~/.cache/lutris",
    "~/.config/lutris",
    "~/.local/share/lutris",
  ]
end
