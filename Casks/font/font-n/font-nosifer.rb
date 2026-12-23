cask "font-nosifer" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nosifer/Nosifer-Regular.ttf"
  name "Nosifer"
  desc "Horror display typeface with dripping letterforms"
  homepage "https://fonts.google.com/specimen/Nosifer"

  font "Nosifer-Regular.ttf"

  zap :not_required
end
