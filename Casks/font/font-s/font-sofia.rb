cask "font-sofia" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sofia/Sofia-Regular.ttf"
  name "Sofia"
  desc "Upright script typeface by LatinoType"
  homepage "https://fonts.google.com/specimen/Sofia"

  font "Sofia-Regular.ttf"

  zap :not_required
end
