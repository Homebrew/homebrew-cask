cask "font-original-surfer" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/originalsurfer/OriginalSurfer-Regular.ttf"
  name "Original Surfer"
  desc "Glyphic sans serif display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Original+Surfer"

  font "OriginalSurfer-Regular.ttf"

  zap :not_required
end
