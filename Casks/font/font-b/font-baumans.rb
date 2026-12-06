cask "font-baumans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/baumans/Baumans-Regular.ttf"
  name "Baumans"
  desc "Geometric sans serif display typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Baumans"

  font "Baumans-Regular.ttf"

  zap :not_required
end
