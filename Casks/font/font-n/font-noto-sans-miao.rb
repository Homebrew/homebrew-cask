cask "font-noto-sans-miao" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmiao/NotoSansMiao-Regular.ttf"
  name "Noto Sans Miao"
  desc "Sans serif typeface for Miao"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Miao"

  font "NotoSansMiao-Regular.ttf"

  zap :not_required
end
