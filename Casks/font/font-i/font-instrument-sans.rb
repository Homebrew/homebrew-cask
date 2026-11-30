cask "font-instrument-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/instrumentsans"
  name "Instrument Sans"
  desc "Geometric sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Instrument+Sans"

  font "InstrumentSans-Italic[wdth,wght].ttf"
  font "InstrumentSans[wdth,wght].ttf"

  zap :not_required
end
