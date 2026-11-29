cask "font-noto-sans-manichaean" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmanichaean/NotoSansManichaean-Regular.ttf"
  name "Noto Sans Manichaean"
  desc "Sans serif typeface for Manichaean"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Manichaean"

  font "NotoSansManichaean-Regular.ttf"

  zap :not_required
end
