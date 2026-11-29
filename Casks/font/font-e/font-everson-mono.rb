cask "font-everson-mono" do
  version "7.0.0"
  sha256 :no_check

  url "https://www.evertype.com/emono/evermono.zip"
  name "Everson Mono"
  desc "Monospaced Unicode typeface covering multiple writing systems"
  homepage "https://www.evertype.com/emono/"

  livecheck do
    url :homepage
    regex(/current\s+version.*?v?(\d+(?:\.\d+)+)/i)
  end

  font "evermono-#{version}/Everson Mono Bold Oblique.ttf"
  font "evermono-#{version}/Everson Mono Bold.ttf"
  font "evermono-#{version}/Everson Mono Oblique.ttf"
  font "evermono-#{version}/Everson Mono.ttf"

  zap :not_required
end
