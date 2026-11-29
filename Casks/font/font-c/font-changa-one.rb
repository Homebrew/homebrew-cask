cask "font-changa-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/changaone"
  name "Changa One"
  desc "Squarish sans serif display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Changa+One"

  font "ChangaOne-Italic.ttf"
  font "ChangaOne-Regular.ttf"

  zap :not_required
end
