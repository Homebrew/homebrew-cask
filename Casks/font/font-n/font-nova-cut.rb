cask "font-nova-cut" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/novacut/NovaCut.ttf"
  name "Nova Cut"
  desc "Display typeface by Wojciech Kalinowski"
  homepage "https://fonts.google.com/specimen/Nova+Cut"

  font "NovaCut.ttf"

  zap :not_required
end
