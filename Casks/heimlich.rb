cask "heimlich" do
  version "0.5.0"
  sha256 "0cfb41a2b2d936972ae6c5d0d183df50594697bd90b30d115f0c08edbf0ecf5d"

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
