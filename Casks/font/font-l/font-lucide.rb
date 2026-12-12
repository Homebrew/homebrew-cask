cask "font-lucide" do
  version "1.91.0"
  sha256 "90c931833703f0d9a2fdb81a0a064e0ca44ab5cbd1da4a63e371b6fd9b19f01f"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
