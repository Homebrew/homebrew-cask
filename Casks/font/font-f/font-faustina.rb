cask "font-faustina" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/faustina"
  name "Faustina"
  desc "Scotch Roman serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Faustina"

  font "Faustina-Italic[wght].ttf"
  font "Faustina[wght].ttf"

  zap :not_required
end
