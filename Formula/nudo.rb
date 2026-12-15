class Nudo < Formula
  desc "nudo, a to-do list that lives where you work: one per repo or directory, from the terminal and for AI agents."
  homepage "https://github.com/nudo-app/nudo"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudo-aarch64-apple-darwin.tar.xz"
      sha256 "bd200668619e33f3b5d46f74b77e54b2d131dea2a35ca89b4426641b08d96725"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudo-x86_64-apple-darwin.tar.xz"
      sha256 "d670d1c6ff8f98ab097b8250cbdfe209f5006e9433ea7d70215ed1424da9d226"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c196aae66b49cab6b4eeddadd24f3c619481494cee67b778f5ab5bf2d65d2440"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.3.0/nudo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4ec0100705a5b08d8fb9b216761302c20290c9b1a8bcb973b3cc2ed088086d0c"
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
      bin.install "nudo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nudo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nudo"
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
