cask "font-noto-sans-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssc/NotoSansSC%5Bwght%5D.ttf"
  name "Noto Sans SC"
  desc "Sans serif typeface for Simplified Chinese"
  homepage "https://fonts.google.com/specimen/Noto+Sans+SC"

  font "NotoSansSC[wght].ttf"

  zap :not_required
end
