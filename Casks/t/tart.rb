cask "tart" do
  version "2.43.0"
  sha256 "5816bc7d7c292bea1255a0f6a394d3765b07fe776ed899cf8e8de4459a2c1411"

  url "https://github.com/openai/tart/releases/download/#{version}/tart.tar.gz"
  name "Tart"
  desc "Run and manage Linux and macOS virtual machines"
  homepage "https://tart.run/"

  depends_on macos: :ventura

  command_wrapper "tart", executable: "#{staged_path}/tart.app/Contents/MacOS/tart"
  generate_completions_from_executable "tart.app/Contents/MacOS/tart", "--generate-completion-script"

  # Local VMs in `~/.tart/vms` can depend on `~/.tart/cache/content`.
  zap trash: [
    "~/.tart/cache/IPSWs",
    "~/.tart/cache/OCIs",
    "~/.tart/tmp",
    "~/Library/Caches/com.github.cirruslabs.tart",
    "~/Library/HTTPStorages/com.github.cirruslabs.tart",
    "~/Library/Preferences/com.github.cirruslabs.tart.plist",
  ]
end
