cask "font-lucide" do
  version "1.86.0"
  sha256 "74e8fc1ed8bdbe68141fafb372ecd80f0816fa05bb55ceb6814fd36b4abef2a5"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
