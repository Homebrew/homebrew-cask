cask "font-simple-icons" do
  version "16.39.0"
  sha256 "6370b3d61d73f01da31b9425d41a1e56b5b8ac95017dcb6de1ef5398d0406b30"

  url "https://github.com/simple-icons/simple-icons-font/releases/download/#{version}/simple-icons-font-#{version}.zip"
  name "Simple Icons"
  desc "Icon font for brand logos"
  homepage "https://simpleicons.org/"

  font "font/SimpleIcons-Fit.otf"
  font "font/SimpleIcons.otf"

  zap :not_required
end
