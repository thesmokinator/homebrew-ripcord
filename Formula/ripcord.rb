class Ripcord < Formula
  desc "Back up iCloud Photos and iCloud Drive to local/NAS/S3"
  homepage "https://github.com/thesmokinator/ripcord"
  url "https://github.com/thesmokinator/ripcord/releases/download/v0.3.0/ripcord-v0.3.0-macos-universal.tar.gz"
  version "0.3.0"
  sha256 "27a61477c84a91a2d3a8b8725781a7d9eec8f4f6634645096ef3958744da6add"
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "ripcord"
  end

  test do
    assert_match "ripcord #{version}", shell_output("#{bin}/ripcord --version")
  end
end
