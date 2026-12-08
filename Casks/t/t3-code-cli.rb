cask "t3-code-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "0.1.15"
  sha256 arm:          "df287940e8c75b23f766bc77110351e1d4569ab9e9e62773cc4e3adbe1009d64",
         arm64_linux:  "e7dc5bb8d5fd0059fbca314810fd12e5e42b65f4222514059e6cd1b8c4670015",
         x86_64_linux: "ea80913cdfb6c823614cac110dc86b32dc7a9fb3369cedacea029ef08414e7a4"

  on_macos do
    depends_on arch: :arm64
  end

  url "https://github.com/pingdotgg/t3code/releases/download/v#{version}/t3-#{version}-#{os}-#{arch}.tar.gz"
  name "T3 Code CLI"
  desc "Server and command-line interface for T3 Code"
  homepage "https://t3.codes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "t3-#{version}-#{os}-#{arch}/t3"
  generate_completions_from_executable "t3-#{version}-#{os}-#{arch}/t3", "--completions"

  zap rmdir: "~/.t3"
end
