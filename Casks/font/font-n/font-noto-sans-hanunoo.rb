cask "font-noto-sans-hanunoo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanshanunoo/NotoSansHanunoo-Regular.ttf"
  name "Noto Sans Hanunoo"
  desc "Sans serif typeface for Hanunoo"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Hanunoo"

  font "NotoSansHanunoo-Regular.ttf"

  zap :not_required
end
