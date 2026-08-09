cask "airjedi" do
  version "0.1.1"
  sha256 "35cebc67f25a8449b353c8fa235c67b97d0f536f5929fff3604268cafe9b0049"

  url "https://github.com/airjedi/airjedi-app/releases/download/v#{version}/AirJedi-#{version}-macos-universal.zip"
  name "AirJedi"
  desc "Real-time aircraft map tracker with ADS-B and Mode-S decoding"
  homepage "https://github.com/airjedi/airjedi-app"

  depends_on macos: ">= :ventura"

  app "AirJedi.app"

  zap trash: [
    "~/Library/Caches/airjedi",
    "~/Library/Application Support/airjedi",
  ]
end
