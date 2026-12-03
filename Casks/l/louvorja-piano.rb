cask "louvorja-piano" do
  version "1.38.1"
  sha256 "2f6ef575c498df5c6b4e2d6b19d30dbb9d8c30e31a25761bbbe23fefefed82cc"

  url "https://github.com/Piano-Louvor-JA/app/releases/download/v#{version}/LouvorJA-PIANO-#{version}-universal.dmg",
      verified: "github.com/Piano-Louvor-JA/app/"
  name "LouvorJA PIANO"
  desc "Worship presentation and media manager for church services"
  homepage "https://pianolouvorja.com.br/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :el_capitan"

  app "louvorja-piano.app"
end
