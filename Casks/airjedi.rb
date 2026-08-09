cask "airjedi" do
  version "0.1.2"
  sha256 "2b7ddcd10429f6c3bc8e273206a0a7e06a147ffdcb2e7f697e000bca37aae24a"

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
