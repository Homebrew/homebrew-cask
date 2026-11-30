cask "font-coral-pixels" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/coralpixels/CoralPixels-Regular.ttf"
  name "Coral Pixels"
  desc "Pixel typeface by Tanukizamurai"
  homepage "https://fonts.google.com/specimen/Coral+Pixels"

  font "CoralPixels-Regular.ttf"

  zap :not_required
end
