class Nudod < Formula
  desc "nudod, the server of nudo: the one process that writes the SQLite database and serves the HTTP API."
  homepage "https://github.com/nudo-app/nudo"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudod-aarch64-apple-darwin.tar.xz"
      sha256 "f4ce51ecc6c89691c9bd4c77a0821e95adb56327e86edd279b28c3d2dad115c0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudod-x86_64-apple-darwin.tar.xz"
      sha256 "2e994e3e582a851f900abd6dd3ac308cb106b04b905c43d729b1c672215c916b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudod-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "07f0ad74dc615251be6c67acd6ef20c258371cc2dfb8cb474643307e779002af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.5.0/nudod-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "676b5447c0b91c1d60662b4fbf2ffdab8f6f4e77e6de766603da2ce575921443"
    end
  end
  license "AGPL-3.0-or-later"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "nudod"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nudod"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nudod"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nudod"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
