cask "font-comic-sans-ms" do
  version :latest
  sha256 :no_check

  url "https://downloads.sourceforge.net/corefonts/comic32.exe"
  name "Comic Sans"
  desc "Casual handwriting typeface inspired by comic book lettering"
  homepage "https://sourceforge.net/projects/corefonts/files/the%20fonts/final/"

  font "Comic.TTF"
  font "Comicbd.TTF"

  zap :not_required
end
