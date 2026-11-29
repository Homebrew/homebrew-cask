cask "font-noto-sans-saurashtra" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssaurashtra/NotoSansSaurashtra-Regular.ttf"
  name "Noto Sans Saurashtra"
  desc "Sans serif typeface for Saurashtra"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Saurashtra"

  font "NotoSansSaurashtra-Regular.ttf"

  zap :not_required
end
