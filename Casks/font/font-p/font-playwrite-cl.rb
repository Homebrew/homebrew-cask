cask "font-playwrite-cl" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/playwritecl/PlaywriteCL%5Bwght%5D.ttf"
  name "Playwrite CL"
  desc "School handwriting model for Chile"
  homepage "https://fonts.google.com/specimen/Playwrite+CL"

  font "PlaywriteCL[wght].ttf"

  zap :not_required
end
