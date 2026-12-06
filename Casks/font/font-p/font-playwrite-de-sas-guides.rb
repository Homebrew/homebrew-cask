cask "font-playwrite-de-sas-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritedesasguides/PlaywriteDESASGuides-Regular.ttf"
  name "Playwrite DE SAS Guides"
  desc "School handwriting font with guides for Germany (Schulausgangsschrift)"
  homepage "https://fonts.google.com/specimen/Playwrite+DE+SAS+Guides"

  font "PlaywriteDESASGuides-Regular.ttf"

  zap :not_required
end
