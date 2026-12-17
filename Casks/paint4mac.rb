cask "paint4mac" do
  arch arm: "AppleSilicon", intel: "Intel"

  version "0.1.5"
  sha256 arm:   "5234f0dfacccdbae3628039fb518a1ef9c690bc823bb0a8071fdf5fdb7292f10",
         intel: "126174cfb3d1fd056a4ba5053a60e5a75781f7ea20ae23886848f6d7436a6ec3"

  url "https://github.com/tidus4400/Paint4Mac/releases/download/v#{version}/Paint4Mac-#{arch}.dmg"
  name "Paint4Mac"
  desc "Bitmap editor inspired by Windows 95 Paint"
  homepage "https://github.com/tidus4400/Paint4Mac/"

  depends_on macos: :big_sur

  app "Paint4Mac.app"
end
