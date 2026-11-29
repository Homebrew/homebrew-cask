cask "font-cuprum" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cuprum"
  name "Cuprum"
  desc "Neo-grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Cuprum"

  font "Cuprum-Italic[wght].ttf"
  font "Cuprum[wght].ttf"

  zap :not_required
end
