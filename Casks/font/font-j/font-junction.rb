cask "font-junction" do
  version :latest
  sha256 :no_check

  url "https://github.com/theleagueof/junction/archive/refs/heads/master.tar.gz"
  name "Junction"
  desc "Humanist sans serif from the League of Moveable Type"
  homepage "https://www.theleagueofmoveabletype.com/junction"

  font "junction-master/Junction-bold.otf"
  font "junction-master/Junction-light.otf"
  font "junction-master/Junction-regular.otf"

  zap :not_required
end
