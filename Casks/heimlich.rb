cask "heimlich" do
  version "0.2.0"
  sha256 "7c6c62dbf8905770923434415e4eea2790b8bcddaf82e23be74c5bc4f0a5e6d3"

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
