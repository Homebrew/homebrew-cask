cask "lunacy" do
  version "16.0"
  sha256 "28e57cdcd2942f7c0ea67a3e95c8cae209ce15675730015bf32772f4f0bff298"

  url "https://lcdn.icons8.com/setup/Lunacy_#{version}.dmg"
  name "Lunacy"
  desc "Graphic design software"
  homepage "https://icons8.com/lunacy"

  livecheck do
    url "https://lunacy.docs.icons8.com/release-notes/"
    regex(/Lunacy[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on macos: :sonoma

  app "Lunacy.app"

  zap trash: [
    "~/.local/share/Icons8/Lunacy",
    "~/Library/Application Scripts/com.icons8.Lunacy",
    "~/Library/Application Scripts/L87ZGZ3STE.icons8.Lunacy",
    "~/Library/Containers/com.icons8.Lunacy",
    "~/Library/Group Containers/L87ZGZ3STE.icons8.Lunacy",
  ]
end
