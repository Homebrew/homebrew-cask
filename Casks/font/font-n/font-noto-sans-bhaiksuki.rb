cask "font-noto-sans-bhaiksuki" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansbhaiksuki/NotoSansBhaiksuki-Regular.ttf"
  name "Noto Sans Bhaiksuki"
  desc "Sans serif typeface for Bhaiksuki"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Bhaiksuki"

  font "NotoSansBhaiksuki-Regular.ttf"

  zap :not_required
end
