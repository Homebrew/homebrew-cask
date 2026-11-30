cask "font-italianno" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/italianno/Italianno-Regular.ttf"
  name "Italianno"
  desc "Connected calligraphic script with italic letterforms"
  homepage "https://fonts.google.com/specimen/Italianno"

  font "Italianno-Regular.ttf"

  zap :not_required
end
