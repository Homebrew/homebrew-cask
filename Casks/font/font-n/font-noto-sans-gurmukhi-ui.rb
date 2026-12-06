cask "font-noto-sans-gurmukhi-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansgurmukhiui/NotoSansGurmukhiUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Gurmukhi UI"
  desc "Sans serif interface typeface for Gurmukhi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Gurmukhi+UI"

  font "NotoSansGurmukhiUI[wdth,wght].ttf"

  zap :not_required
end
