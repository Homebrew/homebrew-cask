cask "font-signika-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/signikasc/SignikaSC%5Bwght%5D.ttf"
  name "Signika SC"
  desc "Small-cap sans serif designed for signs and wayfinding"
  homepage "https://fonts.google.com/specimen/Signika+SC"

  font "SignikaSC[wght].ttf"

  zap :not_required
end
