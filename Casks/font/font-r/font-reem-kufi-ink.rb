cask "font-reem-kufi-ink" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/reemkufiink/ReemKufiInk-Regular.ttf"
  name "Reem Kufi Ink"
  desc "Geometric sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Reem+Kufi+Ink"

  font "ReemKufiInk-Regular.ttf"

  zap :not_required
end
