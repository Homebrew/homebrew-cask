cask "font-waterfall" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/waterfall/Waterfall-Regular.ttf"
  name "Waterfall"
  desc "Calligraphic typeface combining italic handwriting with joined script"
  homepage "https://fonts.google.com/specimen/Waterfall"

  font "Waterfall-Regular.ttf"

  zap :not_required
end
