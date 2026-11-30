cask "font-libertinus-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/libertinussans"
  name "Libertinus Sans"
  desc "Glyphic sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Libertinus+Sans"

  font "LibertinusSans-Bold.ttf"
  font "LibertinusSans-Italic.ttf"
  font "LibertinusSans-Regular.ttf"

  zap :not_required
end
