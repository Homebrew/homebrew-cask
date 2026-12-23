cask "font-scoutie-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/scoutiesans"
  name "Scoutie Sans"
  desc "Sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Scoutie+Sans"

  font "ScoutieSans-Italic[wght].ttf"
  font "ScoutieSans[wght].ttf"

  zap :not_required
end
