cask "heimlich" do
  version "0.3.0"
  sha256 "e671c2406517d07ea39719ce9ff0c2913756a82ac9e2af4d565a19d26374831a"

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
