cask "nvidia-nsight-compute" do
  arch arm: "arm64", intel: "x86_64"

  version "2026.4.1.3"
  sha256 arm:   "95a78b88331e56a044b6a3db42624a427cc558dac6ac2b0afa75e982f30b64d3",
         intel: "d71938a79dd3b99846ed7c5a06e42d3a45fff1e830aa218d74c7b30cb1fc7deb"

  url "https://developer.nvidia.com/downloads/assets/tools/secure/nsight-compute/#{version.major_minor_patch.dots_to_underscores}/nsight_compute-mac-#{arch}-#{version}.dmg"
  name "NVIDIA Nsight Compute"
  desc "Interactive profiler for CUDA and NVIDIA OptiX"
  homepage "https://developer.nvidia.com/nsight-compute"

  livecheck do
    url "https://developer.nvidia.com/tools-overview/nsight-compute/get-started"
    regex(/nsight[._-]compute[._-]mac[._-]#{arch}[._-]v?(\d+(?:[.-]\d+)+)\.dmg/i)
  end

  depends_on :macos

  app "NVIDIA Nsight Compute.app"

  uninstall quit: "com.nvidia.devtools.Rebel"

  zap trash: [
        "~/Library/Application Support/NVIDIA Corporation/NVIDIA Nsight Compute",
        "~/Library/Preferences/com.nvidia.devtools.Rebel.plist",
      ],
      rmdir: "~/Documents/NVIDIA Nsight Compute"
end
