cask "font-noticia-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/noticiatext"
  name "Noticia Text"
  desc "Humanist slab serif typeface by JM Solé"
  homepage "https://fonts.google.com/specimen/Noticia+Text"

  font "NoticiaText-Bold.ttf"
  font "NoticiaText-BoldItalic.ttf"
  font "NoticiaText-Italic.ttf"
  font "NoticiaText-Regular.ttf"

  zap :not_required
end
