cask "font-zalando-sans-expanded" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zalandosansexpanded"
  name "Zalando Sans Expanded"
  desc "Expanded neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Zalando+Sans+Expanded"

  font "ZalandoSansExpanded-Italic[wght].ttf"
  font "ZalandoSansExpanded[wght].ttf"

  zap :not_required
end
