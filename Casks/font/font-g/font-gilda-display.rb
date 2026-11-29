cask "font-gilda-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gildadisplay/GildaDisplay-Regular.ttf"
  name "Gilda Display"
  desc "Transitional serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Gilda+Display"

  font "GildaDisplay-Regular.ttf"

  zap :not_required
end
