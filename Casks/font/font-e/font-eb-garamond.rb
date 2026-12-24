cask "font-eb-garamond" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ebgaramond"
  name "EB Garamond"
  desc "Old-style serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/EB+Garamond"

  font "EBGaramond-Italic[wght].ttf"
  font "EBGaramond[wght].ttf"

  zap :not_required
end
