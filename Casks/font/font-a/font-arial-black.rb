cask "font-arial-black" do
  version :latest
  sha256 :no_check

  url "https://downloads.sourceforge.net/corefonts/arialb32.exe"
  name "Arial Black"
  desc "Heavy sans serif display face from the Arial family"
  homepage "https://sourceforge.net/projects/corefonts/files/the%20fonts/final/"

  font "AriBlk.TTF"

  zap :not_required
end
