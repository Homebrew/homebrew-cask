cask "mend" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "26.11.2-hf1"
  sha256 arm:          "3bd4fc77697ea5fb96dc028163150a61e987b2fea8f936ea10defdd70c4210e1",
         intel:        "63001b3b1c41828191494cf544492d85de0a22f18410f8e5fcda83ef618f9832",
         x86_64_linux: "86a84db34846432e311ba9850d1591c8e07fe8647544ddad2ea7fdbd8f6b43c9"

  on_linux do
    depends_on arch: :x86_64
  end

  url "https://downloads.mend.io/cli/#{os}_#{arch}/mend"
  name "mend"
  desc "Application security scanning CLI"
  homepage "https://www.mend.io/"

  livecheck do
    url "https://downloads.mend.io/matrix.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  binary "mend"

  zap trash: "~/.mend"
end
