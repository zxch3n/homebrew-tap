class Offcut < Formula
  desc "Safely free disk space by cleaning old node_modules, target/, and other Git-ignored build folders"
  homepage "https://github.com/zxch3n/offcut"
  version "0.4.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zxch3n/offcut/releases/download/v0.4.2/offcut-v0.4.2-aarch64-apple-darwin"
      sha256 "6d9045dfb8de35be61a29486b840e3553e74b476d888e9ba3aec9746b6c0f019"
    else
      url "https://github.com/zxch3n/offcut/releases/download/v0.4.2/offcut-v0.4.2-x86_64-apple-darwin"
      sha256 "2bac9bac4147e1fcad3e787e3066e1a3fe5aeac8249950121c314d245ae2fef7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zxch3n/offcut/releases/download/v0.4.2/offcut-v0.4.2-aarch64-unknown-linux-gnu"
      sha256 "0627d92bb1b1190874d2af7b810562f77822af1fd1aa1889d54384de019aa8eb"
    else
      url "https://github.com/zxch3n/offcut/releases/download/v0.4.2/offcut-v0.4.2-x86_64-unknown-linux-gnu"
      sha256 "0f7fa7c0863f745d35e1a9e22b4b30efa9cb339dc875a0c8bb271e01085d8ed5"
    end
  end

  def install
    bin.install Dir["offcut-*"].first => "offcut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offcut --version")
  end
end
