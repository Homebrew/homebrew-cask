cask "font-cascadia-mono-nf" do
  version "2407.24"
  sha256 "e67a68ee3386db63f48b9054bd196ea752bc6a4ebb4df35adce6733da50c8474"

  url "https://github.com/microsoft/cascadia-code/releases/download/v#{version}/CascadiaCode-#{version}.zip"
  name "Cascadia Mono NF"
  desc "Monospaced coding typeface with Nerd Fonts icons and unjoined operators"
  homepage "https://github.com/microsoft/cascadia-code"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "ttf/CascadiaMonoNF.ttf"
  font "ttf/CascadiaMonoNFItalic.ttf"

  zap :not_required
end
