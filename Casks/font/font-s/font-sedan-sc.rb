cask "font-sedan-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sedansc/SedanSC-Regular.ttf"
  name "Sedan SC"
  desc "Old-style serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Sedan+SC"

  font "SedanSC-Regular.ttf"

  zap :not_required
end
