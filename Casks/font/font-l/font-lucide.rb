cask "font-lucide" do
  version "1.97.0"
  sha256 "b99226816a2d092079373560455189b9aa3310a505c6361bc9bee750af87dcb2"

  url "https://github.com/lucide-icons/lucide/releases/download/#{version}/lucide-font-#{version}.zip"
  name "Lucide"
  desc "Lucide icons as a TrueType font"
  homepage "https://lucide.dev/"

  font "lucide-font/lucide.ttf"

  zap :not_required
end
