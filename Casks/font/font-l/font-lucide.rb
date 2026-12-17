cask "font-lucide" do
  version "1.94.0"
  sha256 "e389c505a888c9ef8efdf674a9012c6eaca6e73b44f3d03ad41bb8ce26121cf6"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
