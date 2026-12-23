cask "font-cutive-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cutivemono/CutiveMono-Regular.ttf"
  name "Cutive Mono"
  desc "Monospaced typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Cutive+Mono"

  font "CutiveMono-Regular.ttf"

  zap :not_required
end
