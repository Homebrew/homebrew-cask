cask "font-lucide" do
  version "1.84.0"
  sha256 "d577b12b1c2beef76a33361e5d477364efb6809f70b4438cd783e50c340ce21b"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
