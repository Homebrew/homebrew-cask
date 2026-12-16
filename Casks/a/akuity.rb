cask "akuity" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.34.0-rl.1.0.20261215213529-70ffc056a4ee"
  sha256 arm:          "f72cb1e470be651ca44c318d442c22a6583b6174df691cbd555e464f362b4f9e",
         intel:        "84d922cbf47f82b72040f76f7dd2046a32cddf5cc9f9b0bcc52c63c16f3b0958",
         arm64_linux:  "ba72b09ee7c10bf3fbb91bbab78b25d6e0cab793d9decb2a8b20a2c03a37dd60",
         x86_64_linux: "0436b8c3d0a97e6afb42b8493eb637ddb9995f52fd8e64126f5349f00cb3b46b"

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
