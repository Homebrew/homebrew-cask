cask "font-libertinus-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/libertinusmono/LibertinusMono-Regular.ttf"
  name "Libertinus Mono"
  desc "Monospaced typeface by Philipp H. Poll"
  homepage "https://fonts.google.com/specimen/Libertinus+Mono"

  font "LibertinusMono-Regular.ttf"

  zap :not_required
end
