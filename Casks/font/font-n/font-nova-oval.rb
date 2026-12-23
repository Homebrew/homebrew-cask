cask "font-nova-oval" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/novaoval/NovaOval.ttf"
  name "Nova Oval"
  desc "Display typeface by Wojciech Kalinowski"
  homepage "https://fonts.google.com/specimen/Nova+Oval"

  font "NovaOval.ttf"

  zap :not_required
end
