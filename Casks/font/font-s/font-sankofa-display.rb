cask "font-sankofa-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sankofadisplay/SankofaDisplay-Regular.ttf"
  name "Sankofa Display"
  desc "Sans serif typeface by Batsirai Madzonga"
  homepage "https://fonts.google.com/specimen/Sankofa+Display"

  font "SankofaDisplay-Regular.ttf"

  zap :not_required
end
