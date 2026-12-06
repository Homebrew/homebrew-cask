cask "font-chau-philomene-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/chauphilomeneone"
  name "Chau Philomene One"
  desc "Squarish sans serif typeface by Vicente Lamónaca"
  homepage "https://fonts.google.com/specimen/Chau+Philomene+One"

  font "ChauPhilomeneOne-Italic.ttf"
  font "ChauPhilomeneOne-Regular.ttf"

  zap :not_required
end
