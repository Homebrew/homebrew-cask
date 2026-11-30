cask "font-oxygen-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/oxygenmono/OxygenMono-Regular.ttf"
  name "Oxygen Mono"
  desc "Monospaced typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Oxygen+Mono"

  font "OxygenMono-Regular.ttf"

  zap :not_required
end
