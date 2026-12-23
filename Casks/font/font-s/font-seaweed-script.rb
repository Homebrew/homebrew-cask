cask "font-seaweed-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/seaweedscript/SeaweedScript-Regular.ttf"
  name "Seaweed Script"
  desc "Display typeface by Neapolitan"
  homepage "https://fonts.google.com/specimen/Seaweed+Script"

  font "SeaweedScript-Regular.ttf"

  zap :not_required
end
