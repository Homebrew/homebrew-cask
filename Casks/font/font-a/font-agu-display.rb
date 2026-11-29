cask "font-agu-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/agudisplay/AguDisplay%5BMORF%5D.ttf"
  name "Agu Display"
  desc "Display typeface by Seun Badejo"
  homepage "https://fonts.google.com/specimen/Agu+Display"

  font "AguDisplay[MORF].ttf"

  zap :not_required
end
