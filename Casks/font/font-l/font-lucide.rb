cask "font-lucide" do
  version "1.92.0"
  sha256 "942c2e1112383c88962dc1d588c12b117c7ee1a9c32b7fce1b16079deadea6f7"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
