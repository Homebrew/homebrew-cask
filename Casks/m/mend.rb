cask "mend" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "26.11.1"
  sha256 arm:          "8e0caca37bab6a02e18e016f12f2e7a2d716578e68e54b902db25082ee866437",
         intel:        "c49d8ae328d87f42a6aa46be4b25548916ac7039fffd047608c15fdbc4644916",
         x86_64_linux: "65486a3b80d357127d8e5c73dc55c5f6002aee8981439e94ef235a92bce43ac2"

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
