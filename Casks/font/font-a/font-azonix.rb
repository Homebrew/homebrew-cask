cask "font-azonix" do
  version :latest
  sha256 :no_check

  url "https://dl.dafont.com/dl/?f=azonix"
  name "Azonix"
  desc "Geometric display typeface with uppercase letters"
  homepage "https://www.dafont.com/azonix.font"

  font "Azonix.otf"

  zap :not_required
end
