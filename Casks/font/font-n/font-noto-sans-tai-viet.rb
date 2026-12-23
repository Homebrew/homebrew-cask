cask "font-noto-sans-tai-viet" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstaiviet/NotoSansTaiViet-Regular.ttf"
  name "Noto Sans Tai Viet"
  desc "Sans serif typeface for Tai Viet"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Tai+Viet"

  font "NotoSansTaiViet-Regular.ttf"

  zap :not_required
end
