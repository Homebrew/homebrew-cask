cask "font-playwrite-pt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritept/PlaywritePT%5Bwght%5D.ttf"
  name "Playwrite PT"
  desc "School handwriting model for Portugal"
  homepage "https://fonts.google.com/specimen/Playwrite+PT"

  font "PlaywritePT[wght].ttf"

  zap :not_required
end
