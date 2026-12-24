class DiscordAmRichpresent < Formula
  desc "Show your Apple Music track on Discord"
  homepage "https://github.com/D3ller/discord-am-rich-present"
  url "https://github.com/D3ller/discord-am-rich-present/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2b03bfd59e5922a0865c4e7423b0b7b6eb0f72557557d962ec9f1fae712bfbfa"
  license "GPL-3.0-or-later"

  depends_on :macos

  def install
    system ENV.cc, "-fobjc-arc", "-framework", "Foundation", "-framework", "AppKit",
           *Dir["am-richpresent/am-richpresent/*.m"], "-o", "discord-am-richpresent"
    bin.install "discord-am-richpresent"
  end

  service do
    run opt_bin/"discord-am-richpresent"
    keep_alive true
    throttle_interval 30
    log_path var/"log/discord-am-richpresent.log"
    error_log_path var/"log/discord-am-richpresent.log"
  end

  test do
    assert_predicate bin/"discord-am-richpresent", :executable?
  end
end
