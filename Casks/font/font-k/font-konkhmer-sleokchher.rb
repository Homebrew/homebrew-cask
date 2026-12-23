cask "font-konkhmer-sleokchher" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/konkhmersleokchher/KonkhmerSleokchher-Regular.ttf"
  name "Konkhmer Sleokchher"
  desc "Display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Konkhmer+Sleokchher"

  font "KonkhmerSleokchher-Regular.ttf"

  zap :not_required
end
