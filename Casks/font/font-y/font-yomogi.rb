cask "font-yomogi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yomogi/Yomogi-Regular.ttf"
  name "Yomogi"
  desc "Handwritten typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Yomogi"

  font "Yomogi-Regular.ttf"

  zap :not_required
end
