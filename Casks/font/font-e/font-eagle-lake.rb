cask "font-eagle-lake" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/eaglelake/EagleLake-Regular.ttf"
  name "Eagle Lake"
  desc "Handwritten typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Eagle+Lake"

  font "EagleLake-Regular.ttf"

  zap :not_required
end
