cask "nperf" do
  arch arm: "arm64", intel: "amd64"
  livecheck_arch = on_arch_conditional arm: "arm64", intel: "x86_64"

  version "3.0.4"
  sha256 arm:   "fd355ac0cda19d3a5408f979d345d478624c577223aba7c503302a8951d9d51b",
         intel: "304fcf52955380b01e5d2e3d6f90ec8358709813a50746eba6bf10e3ab362b3f"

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
