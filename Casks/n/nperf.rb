cask "nperf" do
  arch arm: "arm64", intel: "amd64"
  livecheck_arch = on_arch_conditional arm: "arm64", intel: "x86_64"

  version "3.0.5"
  sha256 arm:   "52bffb51f7277a4a5f9e251806dc288e4075869f5ed4b918e0a6a73818889aa2",
         intel: "695735f54ff3b6e9c21f8d64ea65ac538192a0318dd63a4739467202f48f0ad8"

  url "https://repo.nperf.com/macos/nperf/nPerf-#{version}-#{arch}.pkg"
  name "nPerf"
  desc "Internet speed test utility"
  homepage "https://www.nperf.com/"

  livecheck do
    url "https://app.nperf.com/getMacApp?arch=#{livecheck_arch}"
    regex(/nPerf[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.pkg/i)
    strategy :header_match
  end

  depends_on :macos

  pkg "nPerf-#{version}-#{arch}.pkg"

  uninstall pkgutil: "com.nperf.nPerf"

  zap trash: [
    "~/Library/Application Support/nPerf",
    "~/Library/Saved Application State/com.nperf.nPerf.savedState",
  ]
end
