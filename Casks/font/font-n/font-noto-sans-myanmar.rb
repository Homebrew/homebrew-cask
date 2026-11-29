cask "font-noto-sans-myanmar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmyanmar/NotoSansMyanmar%5Bwdth%2Cwght%5D.ttf"
  name "Noto Sans Myanmar"
  desc "Sans serif typeface for Myanmar"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Myanmar"

  font "NotoSansMyanmar[wdth,wght].ttf"

  zap :not_required
end
