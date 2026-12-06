cask "font-webdings" do
  version :latest
  sha256 :no_check

  url "https://downloads.sourceforge.net/corefonts/webdin32.exe"
  name "Webdings"
  desc "Dingbat font of pictograms for web pages"
  homepage "https://sourceforge.net/projects/corefonts/files/the%20fonts/final/"

  font "Webdings.TTF"

  zap :not_required
end
