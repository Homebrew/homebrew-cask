cask "font-noto-sans-lao-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslaoui/NotoSansLaoUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Lao UI"
  desc "Sans serif interface typeface for Lao"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Lao+UI"

  font "NotoSansLaoUI[wdth,wght].ttf"

  zap :not_required
end
