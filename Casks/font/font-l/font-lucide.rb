cask "font-lucide" do
  version "1.96.0"
  sha256 "7f16fa041cbc36777fdf41b4ccfc2c6b3725d297faf94ebd4c75ec0f365101f4"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
