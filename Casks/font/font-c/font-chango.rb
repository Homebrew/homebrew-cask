cask "font-chango" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chango/Chango-Regular.ttf"
  name "Chango"
  desc "Wood type-inspired display typeface by Fontstage"
  homepage "https://fonts.google.com/specimen/Chango"

  font "Chango-Regular.ttf"

  zap :not_required
end
