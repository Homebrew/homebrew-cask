cask "font-dela-gothic-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/delagothicone/DelaGothicOne-Regular.ttf"
  name "Dela Gothic One"
  desc "Grotesque sans serif display typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Dela+Gothic+One"

  font "DelaGothicOne-Regular.ttf"

  zap :not_required
end
