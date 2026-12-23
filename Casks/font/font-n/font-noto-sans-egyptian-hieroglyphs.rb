cask "font-noto-sans-egyptian-hieroglyphs" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansegyptianhieroglyphs/NotoSansEgyptianHieroglyphs-Regular.ttf"
  name "Noto Sans Egyptian Hieroglyphs"
  desc "Sans serif typeface for Egyptian Hieroglyphs"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Egyptian+Hieroglyphs"

  font "NotoSansEgyptianHieroglyphs-Regular.ttf"

  zap :not_required
end
