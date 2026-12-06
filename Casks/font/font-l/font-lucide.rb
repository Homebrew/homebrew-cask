cask "font-lucide" do
  version "1.88.0"
  sha256 "3d6897f9d557af354602445dfd414c7d955d7eb4d4b7cb3859f5408c2f5c24f0"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
