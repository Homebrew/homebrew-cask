cask "font-noto-sans-kannada-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskannadaui/NotoSansKannadaUI%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Kannada UI"
  desc "Sans serif interface typeface for Kannada"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Kannada+UI"

  font "NotoSansKannadaUI[wdth,wght].ttf"

  zap :not_required
end
