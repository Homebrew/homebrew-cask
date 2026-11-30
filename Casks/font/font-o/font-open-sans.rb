cask "font-open-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/opensans"
  name "Open Sans"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Open+Sans"

  font "OpenSans-Italic[wdth,wght].ttf"
  font "OpenSans[wdth,wght].ttf"

  zap :not_required
end
