cask "font-uncial-antiqua" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/uncialantiqua/UncialAntiqua-Regular.ttf"
  name "Uncial Antiqua"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Uncial+Antiqua"

  font "UncialAntiqua-Regular.ttf"

  zap :not_required
end
