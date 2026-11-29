cask "font-noto-sans-osage" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansosage/NotoSansOsage-Regular.ttf"
  name "Noto Sans Osage"
  desc "Sans serif typeface for Osage"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Osage"

  font "NotoSansOsage-Regular.ttf"

  zap :not_required
end
