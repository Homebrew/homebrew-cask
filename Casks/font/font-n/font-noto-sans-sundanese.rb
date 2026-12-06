cask "font-noto-sans-sundanese" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssundanese/NotoSansSundanese%5Bwght%5D.ttf"
  name "Noto Sans Sundanese"
  desc "Sans serif typeface for Sundanese"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Sundanese"

  font "NotoSansSundanese[wght].ttf"

  zap :not_required
end
