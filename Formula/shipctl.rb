class Shipctl < Formula
  desc "Professional Docker deployment automation tool"
  homepage "https://github.com/arramandhanu/shipctl"
  url "https://github.com/arramandhanu/shipctl/archive/refs/tags/v0.8.1.tar.gz"
  sha256 "5bc8c83b298a1ab05f8d1f2238d649f127cc347cfdefbbebb5e02abaf743ee88"
  license "MIT"
  version "0.8.1"

  depends_on "bash"
  depends_on "git"

  def install
    # Install all files to prefix first
    prefix.install Dir["*"]
    
    # Create symlink to bin
    bin.install_symlink prefix/"shipctl" => "shipctl"
    
    # Install completions from prefix location
    bash_completion.install prefix/"completions/shipctl.bash" => "shipctl" if (prefix/"completions/shipctl.bash").exist?
    zsh_completion.install prefix/"completions/shipctl.bash" => "_shipctl" if (prefix/"completions/shipctl.bash").exist?
  end

  def caveats
    <<~EOS
      Shell completions installed for Bash and Zsh.
      Run 'shipctl init' in your project directory to get started.
    EOS
  end

  test do
    system "#{bin}/shipctl", "--version"
  end
end
