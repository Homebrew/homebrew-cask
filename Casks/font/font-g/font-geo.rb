cask "font-geo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/geo"
  name "Geo"
  desc "Geometric sans serif typeface by Ben Weiner"
  homepage "https://fonts.google.com/specimen/Geo"

  font "Geo-Oblique.ttf"
  font "Geo-Regular.ttf"

  zap :not_required
end
