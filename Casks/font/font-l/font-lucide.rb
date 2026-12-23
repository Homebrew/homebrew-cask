cask "font-lucide" do
  version "1.95.0"
  sha256 "0dc12eef20b72c5f9a3a026c2a1bdd7c06210e7345755bad0d1056254e5bc3b5"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
