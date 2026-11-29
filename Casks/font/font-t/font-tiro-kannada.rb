cask "font-tiro-kannada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tirokannada"
  name "Tiro Kannada"
  desc "Transitional serif typeface for Kannada and Latin"
  homepage "https://fonts.google.com/specimen/Tiro+Kannada"

  font "TiroKannada-Italic.ttf"
  font "TiroKannada-Regular.ttf"

  zap :not_required
end
