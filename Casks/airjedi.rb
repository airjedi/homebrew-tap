cask "airjedi" do
  version "0.1.3"
  sha256 "0942c1c81821102ef6d21817427faabbff052588df2e6896433f4876676f9712"

  url "https://github.com/airjedi/airjedi-app/releases/download/v#{version}/AirJedi-#{version}-macos-universal.zip"
  name "AirJedi"
  desc "Real-time aircraft map tracker with ADS-B and Mode-S decoding"
  homepage "https://github.com/airjedi/airjedi-app"

  depends_on macos: :ventura

  app "AirJedi.app"

  zap trash: [
    "~/Library/Caches/airjedi",
    "~/Library/Application Support/airjedi",
  ]
end
