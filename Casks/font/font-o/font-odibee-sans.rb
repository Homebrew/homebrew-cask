cask "font-odibee-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/odibeesans/OdibeeSans-Regular.ttf"
  name "Odibee Sans"
  desc "Display typeface by James Barnard"
  homepage "https://fonts.google.com/specimen/Odibee+Sans"

  font "OdibeeSans-Regular.ttf"

  zap :not_required
end
