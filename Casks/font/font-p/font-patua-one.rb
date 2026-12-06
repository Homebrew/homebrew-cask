cask "font-patua-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/patuaone/PatuaOne-Regular.ttf"
  name "Patua One"
  desc "Transitional serif display typeface by LatinoType"
  homepage "https://fonts.google.com/specimen/Patua+One"

  font "PatuaOne-Regular.ttf"

  zap :not_required
end
