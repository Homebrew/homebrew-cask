cask "font-kelly-slab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kellyslab/KellySlab-Regular.ttf"
  name "Kelly Slab"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Kelly+Slab"

  font "KellySlab-Regular.ttf"

  zap :not_required
end
