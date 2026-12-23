cask "font-niconne" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/niconne/Niconne-Regular.ttf"
  name "Niconne"
  desc "Handwritten typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Niconne"

  font "Niconne-Regular.ttf"

  zap :not_required
end
