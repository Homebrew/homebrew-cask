cask "font-bree-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/breeserif/BreeSerif-Regular.ttf"
  name "Bree Serif"
  desc "Humanist slab serif typeface by TypeTogether"
  homepage "https://fonts.google.com/specimen/Bree+Serif"

  font "BreeSerif-Regular.ttf"

  zap :not_required
end
