cask "font-simple-icons" do
  version "16.42.0"
  sha256 "e00d64eb9899a268e13f74944a3b675bd6b06bc900ca0572b8a924ddc564b017"

  url "https://github.com/simple-icons/simple-icons-font/releases/download/#{version}/simple-icons-font-#{version}.zip"
  name "Simple Icons"
  desc "Icon font for brand logos"
  homepage "https://simpleicons.org/"

  font "font/SimpleIcons-Fit.otf"
  font "font/SimpleIcons.otf"

  zap :not_required
end
