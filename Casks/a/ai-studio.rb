cask "ai-studio" do
  version "2609.0000.0002"
  sha256 "52e4ccd3d686172042b3d777bb494783144a8145775619a78629cb78fb446428"

  url "https://releases.rapidminer.com/archive/rapidminer-studio/#{version}/rapidminer-ai-studio-osx-#{version}.dmg"
  name "Altair AI Studio"
  desc "Data science platform"
  homepage "https://altair.com/altair-rapidminer"

  livecheck do
    url "https://releases.rapidminer.com/latest/rapidminer-studio/rapidminer-studio-osx.dmg"
    strategy :header_match
  end

  depends_on :macos

  app "AI Studio #{version}.app"

  zap trash: "~/.RapidMiner",
      rmdir: "~/Documents/RapidMiner"

  caveats do
    requires_rosetta
  end
end
