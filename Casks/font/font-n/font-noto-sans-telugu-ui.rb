cask "font-noto-sans-telugu-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansteluguui/NotoSansTeluguUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Telugu UI"
  desc "Sans serif interface typeface for Telugu"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Telugu+UI"

  font "NotoSansTeluguUI[wdth,wght].ttf"

  zap :not_required
end
