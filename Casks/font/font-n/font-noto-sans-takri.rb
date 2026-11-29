cask "font-noto-sans-takri" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstakri/NotoSansTakri-Regular.ttf"
  name "Noto Sans Takri"
  desc "Sans serif typeface for Takri"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Takri"

  font "NotoSansTakri-Regular.ttf"

  zap :not_required
end
