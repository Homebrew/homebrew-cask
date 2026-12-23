cask "font-pt-serif-caption" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ptserifcaption"
  name "PT Serif Caption"
  desc "Humanist slab serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/PT+Serif+Caption"

  font "PT_Serif-Caption-Web-Italic.ttf"
  font "PT_Serif-Caption-Web-Regular.ttf"

  zap :not_required
end
