cask "heimlich" do
  version "0.1.0"
  sha256 "b25e3d0a3b1c186733291c10f09481a9c80570750942415933bdcfdecff65c47"

  url "https://github.com/isdaniarf/heimlich/releases/download/v#{version}/Heimlich-#{version}-arm64.zip"
  name "Heimlich"
  desc "Minimalist database client for MongoDB and PostgreSQL"
  homepage "https://github.com/isdaniarf/heimlich"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Heimlich.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/Heimlich.app"]
  end

  zap trash: [
    "~/Library/Application Support/Heimlich",
    "~/Library/Saved Application State/dev.fithrantyo.heimlich.savedState",
  ]
end
