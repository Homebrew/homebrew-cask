cask "font-noto-sans-lydian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslydian/NotoSansLydian-Regular.ttf"
  name "Noto Sans Lydian"
  desc "Sans serif typeface for Lydian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Lydian"

  font "NotoSansLydian-Regular.ttf"

  zap :not_required
end
