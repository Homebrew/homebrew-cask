cask "pokemon-showdown" do
  version "0.11,bf46c879d0"
  sha256 :no_check

  url "https://pokemonshowdown.com/files/pokemonshowdown-mac.zip"
  name "Pokémon Showdown"
  desc "Online Pokémon battle simulator and team builder"
  homepage "https://pokemonshowdown.com/"

  deprecate! date: "2025-06-07", because: :discontinued
  disable! date: "2026-06-08", because: :discontinued

  depends_on :macos

  app "Pokemon Showdown.app"

  caveats do
    requires_rosetta
  end
end
