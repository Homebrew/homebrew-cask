cask "font-nico-moji" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nicomoji/NicoMoji-Regular.ttf"
  name "Nico Moji"
  desc "Japanese display typeface with wide, flat kana"
  homepage "https://fonts.google.com/specimen/Nico+Moji"

  font "NicoMoji-Regular.ttf"

  zap :not_required
end
