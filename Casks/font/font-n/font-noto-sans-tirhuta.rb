cask "font-noto-sans-tirhuta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstirhuta/NotoSansTirhuta-Regular.ttf"
  name "Noto Sans Tirhuta"
  desc "Sans serif typeface for Tirhuta"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Tirhuta"

  font "NotoSansTirhuta-Regular.ttf"

  zap :not_required
end
