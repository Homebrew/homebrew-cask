cask "font-noto-sans-siddham" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssiddham/NotoSansSiddham-Regular.ttf"
  name "Noto Sans Siddham"
  desc "Sans serif typeface for Siddham"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Siddham"

  font "NotoSansSiddham-Regular.ttf"

  zap :not_required
end
