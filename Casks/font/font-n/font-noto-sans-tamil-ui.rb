cask "font-noto-sans-tamil-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstamilui/NotoSansTamilUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Tamil UI"
  desc "Sans serif interface typeface for Tamil"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Tamil+UI"

  font "NotoSansTamilUI[wdth,wght].ttf"

  zap :not_required
end
