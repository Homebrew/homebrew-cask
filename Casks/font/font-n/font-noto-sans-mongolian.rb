cask "font-noto-sans-mongolian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmongolian/NotoSansMongolian-Regular.ttf"
  name "Noto Sans Mongolian"
  desc "Sans serif typeface for Mongolian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Mongolian"

  font "NotoSansMongolian-Regular.ttf"

  zap :not_required
end
