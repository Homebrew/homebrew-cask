cask "font-noto-sans-hanifi-rohingya" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanshanifirohingya/NotoSansHanifiRohingya%5Bwght%5D.ttf"
  name "Noto Sans Hanifi Rohingya"
  desc "Sans serif typeface for Hanifi Rohingya"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Hanifi+Rohingya"

  font "NotoSansHanifiRohingya[wght].ttf"

  zap :not_required
end
