cask "font-bhavuka" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bhavuka/Bhavuka-Regular.ttf"
  name "Bhavuka"
  desc "Display typeface with rounded forms for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Bhavuka"

  font "Bhavuka-Regular.ttf"

  zap :not_required
end
