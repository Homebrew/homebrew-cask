cask "font-padyakke-expanded-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/padyakkeexpandedone/PadyakkeExpandedOne-Regular.ttf"
  name "Padyakke Expanded One"
  desc "Expanded humanist slab serif typeface for Kannada and Latin"
  homepage "https://fonts.google.com/specimen/Padyakke+Expanded+One"

  font "PadyakkeExpandedOne-Regular.ttf"

  zap :not_required
end
