cask "font-noto-sans-nushu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnushu/NotoSansNushu-Regular.ttf"
  name "Noto Sans Nushu"
  desc "Sans serif typeface for Nushu"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Nushu"

  font "NotoSansNushu-Regular.ttf"

  zap :not_required
end
