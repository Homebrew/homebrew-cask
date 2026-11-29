cask "font-kufam" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kufam"
  name "Kufam"
  desc "Sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Kufam"

  font "Kufam-Italic[wght].ttf"
  font "Kufam[wght].ttf"

  zap :not_required
end
