cask "font-quantico" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/quantico"
  name "Quantico"
  desc "Glyphic sans serif typeface by MADType"
  homepage "https://fonts.google.com/specimen/Quantico"

  font "Quantico-Bold.ttf"
  font "Quantico-BoldItalic.ttf"
  font "Quantico-Italic.ttf"
  font "Quantico-Regular.ttf"

  zap :not_required
end
