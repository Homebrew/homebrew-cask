cask "font-hyppolit" do
  version :latest
  sha256 :no_check

  url "https://www.1001fonts.com/download/hyppolit.zip"
  name "Hyppolit"
  desc "Hand-drawn display typeface with floral ornaments"
  homepage "https://www.1001fonts.com/hyppolit-font.html"

  font "Hyppolit.ttf"

  zap :not_required
end
