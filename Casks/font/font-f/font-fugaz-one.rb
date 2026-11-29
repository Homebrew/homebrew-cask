cask "font-fugaz-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fugazone/FugazOne-Regular.ttf"
  name "Fugaz One"
  desc "Geometric sans serif display typeface by LatinoType"
  homepage "https://fonts.google.com/specimen/Fugaz+One"

  font "FugazOne-Regular.ttf"

  zap :not_required
end
