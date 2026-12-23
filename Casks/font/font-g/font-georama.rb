cask "font-georama" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/georama"
  name "Georama"
  desc "Humanist sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Georama"

  font "Georama-Italic[wdth,wght].ttf"
  font "Georama[wdth,wght].ttf"

  zap :not_required
end
