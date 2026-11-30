cask "font-instrument-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/instrumentserif"
  name "Instrument Serif"
  desc "Scotch Roman serif typeface by Rodrigo Fuenzalida and Jordan Egstad"
  homepage "https://fonts.google.com/specimen/Instrument+Serif"

  font "InstrumentSerif-Italic.ttf"
  font "InstrumentSerif-Regular.ttf"

  zap :not_required
end
