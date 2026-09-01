# typed: strict
# frozen_string_literal: true

# This file is generated from Tailpreview release checksums. DO NOT EDIT.
class Tailpreview < Formula
  desc "Private HTTPS previews for localhost services over Tailscale Serve"
  homepage "https://github.com/JhumanJ/tailpreview"
  version "0.2.0"
  license "MIT"

  depends_on "caddy"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_darwin_arm64.tar.gz"
      sha256 "d610988681b509784229438ffa9557a0a29b5c3a64eee95775a74ff30d21a9cc"
    else
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_darwin_amd64.tar.gz"
      sha256 "016ebce488799ad40e5721b4a86e1c581aa012eee6f89ac25369b2fd1643d879"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_linux_arm64.tar.gz"
      sha256 "e1a6a2a8490b96f46440445d036350a6d1e3a37d49807e2c4caa169710754ed7"
    else
      url "https://github.com/JhumanJ/tailpreview/releases/download/v#{version}/tailpreview_#{version}_linux_amd64.tar.gz"
      sha256 "f6e3bc3354355cbf639792803091e1a777fee3219c3fbc06f201a939146098aa"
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
