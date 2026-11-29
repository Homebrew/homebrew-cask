cask "font-noto-sans-caucasian-albanian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanscaucasianalbanian/NotoSansCaucasianAlbanian-Regular.ttf"
  name "Noto Sans Caucasian Albanian"
  desc "Sans serif typeface for Caucasian Albanian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Caucasian+Albanian"

  font "NotoSansCaucasianAlbanian-Regular.ttf"

  zap :not_required
end
