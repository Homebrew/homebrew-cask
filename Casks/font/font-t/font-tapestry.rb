cask "font-tapestry" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tapestry/Tapestry-Regular.ttf"
  name "Tapestry"
  desc "Roman calligraphic typeface with the stroke contrast of a flat-nib pen"
  homepage "https://fonts.google.com/specimen/Tapestry"

  font "Tapestry-Regular.ttf"

  zap :not_required
end
