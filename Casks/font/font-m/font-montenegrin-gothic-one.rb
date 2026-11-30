cask "font-montenegrin-gothic-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/montenegringothicone/MontenegrinGothicOne-Regular.ttf"
  name "Montenegrin Gothic One"
  desc "Serif typeface by Žarko Banović"
  homepage "https://fonts.google.com/specimen/Montenegrin+Gothic+One"

  font "MontenegrinGothicOne-Regular.ttf"

  zap :not_required
end
