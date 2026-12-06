cask "font-orienta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/orienta/Orienta-Regular.ttf"
  name "Orienta"
  desc "Humanist sans serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Orienta"

  font "Orienta-Regular.ttf"

  zap :not_required
end
