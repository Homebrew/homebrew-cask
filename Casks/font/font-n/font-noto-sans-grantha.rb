cask "font-noto-sans-grantha" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansgrantha/NotoSansGrantha-Regular.ttf"
  name "Noto Sans Grantha"
  desc "Sans serif typeface for Grantha"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Grantha"

  font "NotoSansGrantha-Regular.ttf"

  zap :not_required
end
