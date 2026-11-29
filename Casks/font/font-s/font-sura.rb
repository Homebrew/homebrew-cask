cask "font-sura" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sura"
  name "Sura"
  desc "Humanist slab serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Sura"

  font "Sura-Bold.ttf"
  font "Sura-Regular.ttf"

  zap :not_required
end
