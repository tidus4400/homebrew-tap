cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.8"
  sha256 arm:   "ac82722bb6198355cdb8c73372ba4fd172d1db67c658275f9929cfbe4ee72c96",
         intel: "1caaa61369c438ea3a609ad3240437c267a359a57d6f3cd3044beb2e59f23374"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
