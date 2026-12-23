cask "font-abril-fatface" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/abrilfatface/AbrilFatface-Regular.ttf"
  name "Abril Fatface"
  desc "Modern-face serif display typeface by TypeTogether"
  homepage "https://fonts.google.com/specimen/Abril+Fatface"

  font "AbrilFatface-Regular.ttf"

  zap :not_required
end
