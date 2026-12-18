class Nudod < Formula
  desc "nudod, the server of nudo: the one process that writes the SQLite database and serves the HTTP API."
  homepage "https://github.com/nudo-app/nudo"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudod-aarch64-apple-darwin.tar.xz"
      sha256 "11edaf9435ee8d5c672649acfb6b907991d2e0613d28c4c74c77e2bbe7e8624c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudod-x86_64-apple-darwin.tar.xz"
      sha256 "d7cc65a1914e6f43d396533c31b2f38415ed4f704e4b41238c6906bfa5c79aab"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudod-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "99a64432f58626675f18876eb2c83aed26161d6c044b3b6c0c4c16f31910053f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nudo-app/nudo/releases/download/v0.4.2/nudod-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7ff04a7e26ce3ae3071f8ee6ec9d299d4e4fa1c58753a4277d989c7486d035ad"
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
