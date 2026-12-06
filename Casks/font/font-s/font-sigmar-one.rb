cask "font-sigmar-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sigmarone/SigmarOne-Regular.ttf"
  name "Sigmar One"
  desc "Humanist sans serif display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Sigmar+One"

  font "SigmarOne-Regular.ttf"

  zap :not_required
end
