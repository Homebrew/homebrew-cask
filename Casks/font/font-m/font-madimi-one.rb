cask "font-madimi-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/madimione/MadimiOne-Regular.ttf"
  name "Madimi One"
  desc "Rounded sans serif typeface by Taurai Valerie Mtake and Mirko Velimirović"
  homepage "https://fonts.google.com/specimen/Madimi+One"

  font "MadimiOne-Regular.ttf"

  zap :not_required
end
