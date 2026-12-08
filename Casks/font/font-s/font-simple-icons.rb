cask "font-simple-icons" do
  version "16.40.0"
  sha256 "fda0a0eabd099180a984cd18ce35242be189023b14e38ce814e7c2ea95e7f51d"

  url "https://github.com/simple-icons/simple-icons-font/releases/download/#{version}/simple-icons-font-#{version}.zip"
  name "Simple Icons"
  desc "Icon font for brand logos"
  homepage "https://simpleicons.org/"

  font "font/SimpleIcons-Fit.otf"
  font "font/SimpleIcons.otf"

  zap :not_required
end
