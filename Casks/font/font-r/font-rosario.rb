cask "font-rosario" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rosario"
  name "Rosario"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Rosario"

  font "Rosario-Italic[wght].ttf"
  font "Rosario[wght].ttf"

  zap :not_required
end
