cask "rustowl" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-gnu"

  version "0.4.0"
  sha256 arm:          "42aec5ac581199d8c59210ea9a4be77d3a15864eef01c6fa99987aca9bbeb78c",
         intel:        "1619e535d7fa39c626f53679f94f1da93463fd0cfe6294902afa3fa965e843c8",
         arm64_linux:  "e374c80724065b007c54868bb5b870588244e34f36e7807d68c578b5c1dead2a",
         x86_64_linux: "054c8947babf38b9868e20431b109204ff22864ae49673d0e0967847d6d7679a"

  url "https://github.com/cordx56/rustowl/releases/download/v#{version}/rustowl-#{arch}-#{os}.tar.gz"
  name "RustOwl"
  desc "Visualise ownership and lifetimes in Rust"
  homepage "https://github.com/cordx56/rustowl"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "rustowl"
  manpage "man/rustowl.1"
  bash_completion "completions/rustowl.bash"
  zsh_completion "completions/_rustowl"
  fish_completion "completions/rustowl.fish"
  pwsh_completion "completions/_rustowl.ps1"

  zap trash: "~/.rustowl"

  caveats <<~EOS
    RustOwl needs its Rust toolchain installed once:
      rustowl toolchain install
  EOS
end
