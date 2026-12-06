cask "font-comforter" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/comforter/Comforter-Regular.ttf"
  name "Comforter"
  desc "Informal script typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Comforter"

  font "Comforter-Regular.ttf"

  zap :not_required
end
