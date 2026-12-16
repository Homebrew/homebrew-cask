cask "font-lucide" do
  version "1.93.0"
  sha256 "b57ebf0970d02712d02b2e4f1b583c83755286882f8e660d45418e3ff3e60b73"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
