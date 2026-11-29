cask "font-sansita-swashed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sansitaswashed/SansitaSwashed%5Bwght%5D.ttf"
  name "Sansita Swashed"
  desc "Display typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Sansita+Swashed"

  font "SansitaSwashed[wght].ttf"

  zap :not_required
end
