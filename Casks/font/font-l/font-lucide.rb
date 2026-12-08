cask "font-lucide" do
  version "1.89.0"
  sha256 "3fdec16592a90b7475e0be544ae525c13c717af0d6b56d49fc2d11ec6eb2617b"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
