cask "font-dynapuff" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dynapuff/DynaPuff%5Bwdth%2Cwght%5D.ttf"
  name "DynaPuff"
  desc "Rounded sans serif display typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/DynaPuff"

  font "DynaPuff[wdth,wght].ttf"

  zap :not_required
end
