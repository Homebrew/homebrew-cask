cask "font-lucide" do
  version "1.98.0"
  sha256 "0372c636aeac24fb3171d50b9468c97309e336c9ba3805ecb517c6acb9bcc2ad"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
