cask "font-asar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/asar/Asar-Regular.ttf"
  name "Asar"
  desc "Venetian serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Asar"

  font "Asar-Regular.ttf"

  zap :not_required
end
