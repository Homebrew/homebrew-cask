cask "font-della-respira" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dellarespira/DellaRespira-Regular.ttf"
  name "Della Respira"
  desc "Serif typeface by Nathan Willis"
  homepage "https://fonts.google.com/specimen/Della+Respira"

  font "DellaRespira-Regular.ttf"

  zap :not_required
end
