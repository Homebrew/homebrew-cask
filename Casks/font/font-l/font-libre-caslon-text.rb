cask "font-libre-caslon-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/impallari/Libre-Caslon-Text/archive/refs/heads/master.tar.gz"
  name "Libre Caslon Text"
  desc "Old-style serif typeface by Impallari Type"
  homepage "https://github.com/impallari/Libre-Caslon-Text/"

  font "Libre-Caslon-Text-master/fonts/OTF/LibreCaslonText-Bold.otf"
  font "Libre-Caslon-Text-master/fonts/OTF/LibreCaslonText-Italic.otf"
  font "Libre-Caslon-Text-master/fonts/OTF/LibreCaslonText-Regular.otf"

  zap :not_required
end
