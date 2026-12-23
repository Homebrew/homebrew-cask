cask "font-noto-sans-thai-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansthaiui/NotoSansThaiUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Thai UI"
  desc "Sans serif interface typeface for Thai"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Thai+UI"

  font "NotoSansThaiUI[wdth,wght].ttf"

  zap :not_required
end
