cask "font-manuale" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/manuale"
  name "Manuale"
  desc "Serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Manuale"

  font "Manuale-Italic[wght].ttf"
  font "Manuale[wght].ttf"

  zap :not_required
end
