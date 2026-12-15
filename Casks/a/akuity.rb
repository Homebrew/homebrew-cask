cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261215070345-cca540cf9ed5"
  sha256 arm:          "fd2e9bd9089c12e9f194a465c8b457895a1f7e8323ce078a796b33f5a8b38a8d",
         intel:        "b0d49930527b94e7e9dd45790f01f06ab5c53baa3ac4920424708d149d1b1a59",
         arm64_linux:  "dc0f9b41a3749da7c3f81a21d32b5ab7bc0d62ebb233165cf7f7f6ba29cc732b",
         x86_64_linux: "0f7666ff0badec99679bdcc8d3daaca7a482db67fcbc0faeca0e021a643205eb"

  url "https://dl.akuity.io/akuity-cli/v#{version}/#{os}/#{arch}/akuity"
  name "Akuity"
  desc "Management tool for the Akuity Platform"
  homepage "https://akuity.io/"

  livecheck do
    url "https://dl.akuity.io/akuity-cli/stable.txt"
    regex(/^v?(\d+(?:\.\d+)+.*)$/i)
  end

  binary "akuity"

  zap trash: "~/.config/akuity"
end
