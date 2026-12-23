cask "glaze-app" do
  arch arm: "arm64", intel: "Intel"

  sha256 arm:   "b6f320f1d5168e3644b05c6e49fbf15bfcb59bc2c6d234b06d16a4b1ed8688ba",
         intel: "34546f93a98625cfad6a215c7274acdacb365f8d666e338219af02465ff7ba94"

  on_arm do
    version "2.2.1"
  end
  on_intel do
    version "2.1"
  end

  url "https://webvault.cs.uchicago.edu/sandlab/fawkes/files/glaze/Glaze-#{version}-#{arch}.dmg"
  name "Glaze"
  desc "Art style AI mimicry disruptor"
  homepage "https://glaze.cs.uchicago.edu/index.html"

  livecheck do
    url "https://glaze.cs.uchicago.edu/downloads.html"
    regex(/href=.*?Glaze[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg/i)
  end

  conflicts_with cask: "raycast-glaze"
  depends_on macos: :ventura

  app "Glaze.app"

  uninstall quit: "Glaze"

  zap trash: "~/.glaze"
end
