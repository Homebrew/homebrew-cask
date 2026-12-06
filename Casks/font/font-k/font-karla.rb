cask "font-karla" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/karla"
  name "Karla"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Karla"

  font "Karla-Italic[wght].ttf"
  font "Karla[wght].ttf"

  zap :not_required
end
