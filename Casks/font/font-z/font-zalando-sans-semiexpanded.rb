cask "font-zalando-sans-semiexpanded" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zalandosanssemiexpanded"
  name "Zalando Sans SemiExpanded"
  desc "Expanded neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Zalando+Sans+SemiExpanded"

  font "ZalandoSansSemiExpanded-Italic[wght].ttf"
  font "ZalandoSansSemiExpanded[wght].ttf"

  zap :not_required
end
