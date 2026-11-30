cask "font-shizuru" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shizuru/Shizuru-Regular.ttf"
  name "Shizuru"
  desc "Distressed display typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Shizuru"

  font "Shizuru-Regular.ttf"

  zap :not_required
end
