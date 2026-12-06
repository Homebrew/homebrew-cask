cask "font-donegal-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/donegalone/DonegalOne-Regular.ttf"
  name "Donegal One"
  desc "Transitional serif typeface by Gary Lonergan"
  homepage "https://fonts.google.com/specimen/Donegal+One"

  font "DonegalOne-Regular.ttf"

  zap :not_required
end
