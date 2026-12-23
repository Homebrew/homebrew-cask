cask "font-modern-antiqua" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/modernantiqua/ModernAntiqua-Regular.ttf"
  name "Modern Antiqua"
  desc "Display typeface by Wojciech Kalinowski"
  homepage "https://fonts.google.com/specimen/Modern+Antiqua"

  font "ModernAntiqua-Regular.ttf"

  zap :not_required
end
