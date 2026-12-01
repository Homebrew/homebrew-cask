cask "font-lucide" do
  version "1.85.0"
  sha256 "ace70930732b74f7b5fde3569513eecb8f2e353109bf090413b3be1336864e61"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
