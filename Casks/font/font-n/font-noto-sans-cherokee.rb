cask "font-noto-sans-cherokee" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscherokee/NotoSansCherokee%5Bwght%5D.ttf"
  name "Noto Sans Cherokee"
  desc "Sans serif typeface for Cherokee"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Cherokee"

  font "NotoSansCherokee[wght].ttf"

  zap :not_required
end
