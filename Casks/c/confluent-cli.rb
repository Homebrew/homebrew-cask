cask "confluent-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "4.85.0"
  sha256 arm:          "4cfe6b149964952d9fe01e9fbbdbe8ce939271b42b63b12331786432b23d83ed",
         intel:        "700e86e9ba675faa8cacc08b9c64d0c36d62838cd0b1837b606d308ea2c3b77a",
         arm64_linux:  "c34b50e1043476d821910f6c92f0057665b38abeeaceca512af111bc7ec33f3e",
         x86_64_linux: "d91cd7120d0647c4dfe193711721b2cd747aa27d7e6c65d03972089b9198e7c1"

  url "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/#{version}/confluent_#{version}_#{os}_#{arch}.tar.gz"
  name "Confluent CLI"
  desc "Enables developers to manage Confluent Cloud or Confluent Platform"
  homepage "https://docs.confluent.io/confluent-cli/current/overview.html"

  livecheck do
    url "https://s3-us-west-2.amazonaws.com/confluent.cloud?prefix=confluent-cli/archives/&delimiter=/"
    regex(%r{confluent[._-]cli/archives/v?(\d+(?:\.\d+)+)/}i)
    strategy :xml do |xml, regex|
      xml.get_elements("//Prefix").map do |item|
        match = item.text&.strip&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  binary "confluent/confluent"

  zap trash: "~/.confluent"
end
