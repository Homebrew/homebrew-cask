cask "font-noto-sans-shavian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansshavian/NotoSansShavian-Regular.ttf"
  name "Noto Sans Shavian"
  desc "Sans serif typeface for Shavian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Shavian"

  font "NotoSansShavian-Regular.ttf"

  zap :not_required
end
