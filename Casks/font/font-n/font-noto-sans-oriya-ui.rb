cask "font-noto-sans-oriya-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/notosansoriyaui"
  name "Noto Sans Oriya UI"
  desc "Sans serif interface typeface for Odia"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Oriya"

  font "NotoSansOriyaUI-Black.ttf"
  font "NotoSansOriyaUI-Bold.ttf"
  font "NotoSansOriyaUI-Regular.ttf"
  font "NotoSansOriyaUI-Thin.ttf"

  zap :not_required
end
