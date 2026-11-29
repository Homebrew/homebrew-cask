cask "font-noto-sans-kawi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanskawi/NotoSansKawi%5Bwght%5D.ttf"
  name "Noto Sans Kawi"
  desc "Sans serif typeface for Kawi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Kawi"

  font "NotoSansKawi[wght].ttf"

  zap :not_required
end
