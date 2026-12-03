cask "font-lucide" do
  version "1.87.0"
  sha256 "ef149168fd0b12c3cc7e0478985fac6ca70ad6f5023b947564f63be228cf84b4"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
