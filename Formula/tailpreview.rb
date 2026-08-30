# typed: strict
# frozen_string_literal: true

# This file is generated from Tailpreview release checksums. DO NOT EDIT.
class Tailpreview < Formula
  desc "Private HTTPS previews for localhost services over Tailscale Serve"
  homepage "https://github.com/JhumanJ/tailpreview"
  version "0.1.0"
  license "MIT"

  depends_on "caddy"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_darwin_arm64.tar.gz"
      sha256 "9212fd62475e54403f2ec25f1b9bd7d4390903aaab303229b18aeb681725bd00"
    else
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_darwin_amd64.tar.gz"
      sha256 "4b47e9c6ce5fd8727677bd058b7a57d2cbdbf88a336fec7645d59272dfca37c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_linux_arm64.tar.gz"
      sha256 "34f3a83a81f2e3e1b36e70e001cff15c8002d4750383d7714d0be3a9ff85ffcd"
    else
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_linux_amd64.tar.gz"
      sha256 "2e692ab9204c95fff96bb536507db9dc90674ce248a0e09dc3ccae0b78ce64ac"
    end
  end

  def install
    bin.install "tailpreview"
  end

  def caveats
    <<~EOS
      Tailscale must be installed, connected, and available on PATH.

      Verify the local prerequisites with:
        tailpreview doctor

      Optional automatic expiry cleanup:
        tailpreview service install
    EOS
  end

  test do
    assert_match "tailpreview #{version}", shell_output("#{bin}/tailpreview version")
  end
end
