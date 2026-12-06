cask "font-unifrakturmaguntia" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/unifrakturmaguntia/UnifrakturMaguntia-Book.ttf"
  name "UnifrakturMaguntia"
  desc "Blackletter typeface by j. 'mach' wust"
  homepage "https://fonts.google.com/specimen/UnifrakturMaguntia"

  font "UnifrakturMaguntia-Book.ttf"

  zap :not_required
end
