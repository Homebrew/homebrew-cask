cask "font-noto-sans-syriac" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssyriac/NotoSansSyriac%5Bwght%5D.ttf"
  name "Noto Sans Syriac"
  desc "Sans serif typeface for Syriac"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Syriac"

  font "NotoSansSyriac[wght].ttf"

  zap :not_required
end
