cask "font-rakkas" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rakkas/Rakkas-Regular.ttf"
  name "Rakkas"
  desc "Venetian serif display typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Rakkas"

  font "Rakkas-Regular.ttf"

  zap :not_required
end
