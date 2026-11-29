cask "font-loved-by-the-king" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lovedbytheking/LovedbytheKing.ttf"
  name "Loved by the King"
  desc "Upright script typeface by Kimberly Geswein"
  homepage "https://fonts.google.com/specimen/Loved+by+the+King"

  font "LovedbytheKing.ttf"

  zap :not_required
end
