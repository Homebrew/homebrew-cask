cask "font-monofett" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/monofett/Monofett-Regular.ttf"
  name "Monofett"
  desc "Monospaced typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Monofett"

  font "Monofett-Regular.ttf"

  zap :not_required
end
