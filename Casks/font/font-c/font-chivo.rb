cask "font-chivo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/chivo"
  name "Chivo"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Chivo"

  font "Chivo-Italic[wght].ttf"
  font "Chivo[wght].ttf"

  zap :not_required
end
