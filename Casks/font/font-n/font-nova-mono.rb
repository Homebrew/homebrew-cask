cask "font-nova-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/novamono/NovaMono.ttf"
  name "Nova Mono"
  desc "Monospaced typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/Nova+Mono"

  font "NovaMono.ttf"

  zap :not_required
end
