cask "heimlich" do
  version "0.4.0"
  sha256 "dc764815b96cdd3e70b0a1c856659de1f9aa67f4984c73b426990e5a9948508c"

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
