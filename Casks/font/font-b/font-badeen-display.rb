cask "font-badeen-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/badeendisplay/BadeenDisplay-Regular.ttf"
  name "Badeen Display"
  desc "Display typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Badeen+Display"

  font "BadeenDisplay-Regular.ttf"

  zap :not_required
end
