cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.3"
  sha256 arm:   "8990b4d80565d70ae407bfd522f4ec5bac39159b2fe1faea5e65f4e3c5b23a75",
         intel: "2eff6281eaf44bf3ab8943f01427ce3ac17ca27d72581f51af3848a3c1affd56"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: ">= :big_sur"

  app "Paint4Mac.app"
end
