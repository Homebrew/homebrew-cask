cask "font-noto-sans-pahawh-hmong" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanspahawhhmong/NotoSansPahawhHmong-Regular.ttf"
  name "Noto Sans Pahawh Hmong"
  desc "Sans serif typeface for Pahawh Hmong"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Pahawh+Hmong"

  font "NotoSansPahawhHmong-Regular.ttf"

  zap :not_required
end
