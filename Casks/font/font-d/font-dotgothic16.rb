cask "font-dotgothic16" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dotgothic16/DotGothic16-Regular.ttf"
  name "DotGothic16"
  desc "Glyphic sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/DotGothic16"

  font "DotGothic16-Regular.ttf"

  zap :not_required
end
