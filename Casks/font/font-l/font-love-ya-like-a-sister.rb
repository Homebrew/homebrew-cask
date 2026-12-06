cask "font-love-ya-like-a-sister" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/loveyalikeasister/LoveYaLikeASister.ttf"
  name "Love Ya Like A Sister"
  desc "Distressed display typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Love+Ya+Like+A+Sister"

  font "LoveYaLikeASister.ttf"

  zap :not_required
end
