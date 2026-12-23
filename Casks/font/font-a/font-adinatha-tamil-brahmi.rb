cask "font-adinatha-tamil-brahmi" do
  version :latest
  sha256 :no_check

  url "https://www.virtualvinodh.com/downloads/Adinatha-Tamil-Brahmi.zip"
  name "Adinatha Tamil Brahmi"
  desc "Font for transcribing inscriptions in the Tamil-Brahmi script"
  homepage "https://virtualvinodh.com/projects/adinatha"

  font "Adinatha-Tamil-Brahmi/Adinatha-Tamil-Brahmi.otf"

  zap :not_required
end
