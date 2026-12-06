cask "font-digital-numbers" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/digitalnumbers/DigitalNumbers-Regular.ttf"
  name "Digital Numbers"
  desc "Monospaced numeral font styled after a segmented digital display"
  homepage "https://fonts.google.com/specimen/Digital+Numbers"

  font "DigitalNumbers-Regular.ttf"

  zap :not_required
end
