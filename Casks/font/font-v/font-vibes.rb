cask "font-vibes" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vibes/Vibes-Regular.ttf"
  name "Vibes"
  desc "Display typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Vibes"

  font "Vibes-Regular.ttf"

  zap :not_required
end
