cask "font-verdana" do
  version :latest
  sha256 :no_check

  url "https://downloads.sourceforge.net/corefonts/verdan32.exe"
  name "Verdana"
  desc "Wide sans serif designed for legibility on low-resolution screens"
  homepage "https://sourceforge.net/projects/corefonts/files/the%20fonts/final/"

  font "Verdana.TTF"
  font "Verdanab.TTF"
  font "Verdanai.TTF"
  font "Verdanaz.TTF"

  zap :not_required
end
