cask "font-hundar" do
  version :latest
  sha256 :no_check

  url "https://raw.githubusercontent.com/The-EPL-Type-Foundry/Hundar/refs/heads/main/fonts/otf/Hundar.otf"
  name "Hundar"
  desc "Typeface for academic and scientific publishing"
  homepage "https://darwintypeface.com/"

  font "Hundar.otf"

  zap :not_required
end
