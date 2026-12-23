cask "font-simple-icons" do
  version "16.41.0"
  sha256 "4cb9c5e1029725a2b551ffb5e29faef33f2cf3b4df2e0b0da6bf379dd1ce2281"

  url "https://github.com/simple-icons/simple-icons-font/releases/download/#{version}/simple-icons-font-#{version}.zip"
  name "Simple Icons"
  desc "Icon font for brand logos"
  homepage "https://simpleicons.org/"

  font "font/SimpleIcons-Fit.otf"
  font "font/SimpleIcons.otf"

  zap :not_required
end
