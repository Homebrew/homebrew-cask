cask "font-noto-sans-lycian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanslycian/NotoSansLycian-Regular.ttf"
  name "Noto Sans Lycian"
  desc "Sans serif typeface for Lycian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Lycian"

  font "NotoSansLycian-Regular.ttf"

  zap :not_required
end
