cask "font-playwrite-hr-lijeva-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritehrlijevaguides/PlaywriteHRLijevaGuides-Regular.ttf"
  name "Playwrite HR Lijeva Guides"
  desc "School handwriting font with guides for Croatia (left-handed)"
  homepage "https://fonts.google.com/specimen/Playwrite+HR+Lijeva+Guides"

  font "PlaywriteHRLijevaGuides-Regular.ttf"

  zap :not_required
end
