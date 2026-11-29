cask "font-mrs-saint-delafield" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mrssaintdelafield/MrsSaintDelafield-Regular.ttf"
  name "Mrs Saint Delafield"
  desc "Handwritten typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Mrs+Saint+Delafield"

  font "MrsSaintDelafield-Regular.ttf"

  zap :not_required
end
