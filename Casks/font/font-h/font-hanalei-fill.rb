cask "font-hanalei-fill" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hanaleifill/HanaleiFill-Regular.ttf"
  name "Hanalei Fill"
  desc "Glyphic sans serif display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Hanalei+Fill"

  font "HanaleiFill-Regular.ttf"

  zap :not_required
end
