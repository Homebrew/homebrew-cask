cask "font-zalando-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zalandosans"
  name "Zalando Sans"
  desc "Neo-grotesque sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Zalando+Sans"

  font "ZalandoSans-Italic[wdth,wght].ttf"
  font "ZalandoSans[wdth,wght].ttf"

  zap :not_required
end
