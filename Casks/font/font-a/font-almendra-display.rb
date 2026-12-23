cask "font-almendra-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/almendradisplay/AlmendraDisplay-Regular.ttf"
  name "Almendra Display"
  desc "Blackletter typeface by Ana Sanfelippo"
  homepage "https://fonts.google.com/specimen/Almendra+Display"

  font "AlmendraDisplay-Regular.ttf"

  zap :not_required
end
