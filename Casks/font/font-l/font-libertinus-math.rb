cask "font-libertinus-math" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/libertinusmath/LibertinusMath-Regular.ttf"
  name "Libertinus Math"
  desc "Mathematics font for typesetting equations alongside Libertinus text"
  homepage "https://fonts.google.com/specimen/Libertinus+Math"

  font "LibertinusMath-Regular.ttf"

  zap :not_required
end
