cask "font-libron" do
  version "0.33"
  sha256 "ba1d39c9446804acf4ddca95fb6b0a1580b92bad65f3a06552429ed53f458ac4"

  url "https://github.com/nicoverbruggen/libron/releases/download/v#{version}/Libron.zip"
  name "Libron"
  desc "Text typeface adapted for reading on e-book readers"
  homepage "https://nicoverbruggen.be/fonts"

  font "Libron-Bold.ttf"
  font "Libron-BoldItalic.ttf"
  font "Libron-Italic.ttf"
  font "Libron-Regular.ttf"

  zap :not_required
end
