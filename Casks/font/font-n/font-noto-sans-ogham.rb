cask "font-noto-sans-ogham" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansogham/NotoSansOgham-Regular.ttf"
  name "Noto Sans Ogham"
  desc "Sans serif typeface for Ogham"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Ogham"

  font "NotoSansOgham-Regular.ttf"

  zap :not_required
end
