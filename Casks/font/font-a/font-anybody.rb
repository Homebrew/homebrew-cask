cask "font-anybody" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/anybody"
  name "Anybody"
  desc "Display typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Anybody"

  font "Anybody-Italic[wdth,wght].ttf"
  font "Anybody[wdth,wght].ttf"

  zap :not_required
end
