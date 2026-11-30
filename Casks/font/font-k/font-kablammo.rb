cask "font-kablammo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kablammo/Kablammo%5BMORF%5D.ttf"
  name "Kablammo"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Kablammo"

  font "Kablammo[MORF].ttf"

  zap :not_required
end
