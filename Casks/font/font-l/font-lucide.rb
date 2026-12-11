cask "font-lucide" do
  version "1.90.0"
  sha256 "acef006125fdf9df7ce69b42dd54d3d21b3dc23e6b6bd01165d366dc3699c5f9"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
