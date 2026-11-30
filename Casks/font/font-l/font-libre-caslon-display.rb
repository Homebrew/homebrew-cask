cask "font-libre-caslon-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/impallari/Libre-Caslon-Display/archive/refs/heads/master.tar.gz"
  name "Libre Caslon Display"
  desc "Old-style serif typeface by Impallari Type"
  homepage "https://github.com/impallari/Libre-Caslon-Display/"

  font "Libre-Caslon-Display-master/fonts/OTF/LibreCaslonDisplay-Regular.otf"

  zap :not_required
end
