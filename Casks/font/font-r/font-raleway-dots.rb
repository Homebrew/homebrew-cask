cask "font-raleway-dots" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ralewaydots/RalewayDots-Regular.ttf"
  name "Raleway Dots"
  desc "Geometric sans serif display typeface"
  homepage "https://fonts.google.com/specimen/Raleway+Dots"

  font "RalewayDots-Regular.ttf"

  zap :not_required
end
