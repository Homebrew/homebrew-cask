cask "font-stix-two-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/stixtwotext"
  name "STIX Two Text"
  desc "Serif text companion to the STIX Two mathematics font"
  homepage "https://fonts.google.com/specimen/STIX+Two+Text"

  font "STIXTwoText-Italic[wght].ttf"
  font "STIXTwoText[wght].ttf"

  zap :not_required
end
