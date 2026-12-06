cask "font-pathway-gothic-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pathwaygothicone/PathwayGothicOne-Regular.ttf"
  name "Pathway Gothic One"
  desc "Grotesque sans serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Pathway+Gothic+One"

  font "PathwayGothicOne-Regular.ttf"

  zap :not_required
end
