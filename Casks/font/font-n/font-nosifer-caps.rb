cask "font-nosifer-caps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nosifercaps/NosiferCaps-Regular.ttf"
  name "Nosifer Caps"
  desc "Uppercase horror display typeface with dripping strokes"
  homepage "https://fonts.google.com/specimen/Nosifer+Caps"

  font "NosiferCaps-Regular.ttf"

  zap :not_required
end
