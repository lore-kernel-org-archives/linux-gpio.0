Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440489;
	b=3cW2t8qPrEC4WvwJA4tBZB/G3UXq/5pUL5VJr+nXneFQgyqXxCxDwkh9JcQGamdakziw
	 4W4aNUgEPzpuKdsnMBHrVGA4skj0u/v0FTyur0Ja4MPhIgFWFxmIDpJLAbkenMnZdoYLA
	 mxBJgI/dZzqLZGCBtKFyW6jwCuAm9GqgjrclBXu7+U/Ud9o6cYRzCKTZofKk3aQyCtLv8
	 4+v5HdTW0WgSw/YIS9MhHXv4qtg855sigkdJfOKJOSwve4jQN6uH6QKYXt/wviaV1jrID
	 Na6Cr1o48XxSATQhSAxZdoxGDJ8+ezjwjGxcWjeRPBCkoaC02QBFGEdxDBelmTWPyOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440489;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1bD0VGQY7a+34odjg+zKnHy2ufO6y+a37T3W78k+guk=;
	b=bR3QCbdjM0TKaivJN/z0IhB1CfCpNgiRRNZtxYIu0i+kg30SeaOeqCoPcjo1PiU+ySqZ
	 4KBuDS/sqbmipSBb+z+cSnHtDvn2/SRXOXuaOrT+8OO6aHu+I8N/ZSivndPUIA9NSxTEa
	 xqgRE1ZD7H50B11zTP/nvF3HQBa6WDA9hSqW23/OLp9HykDe/1YuYbW3hNRbQFhIVSwQk
	 3yVUTUAFylgcHKrBsmXPXsURNhDwvlhdk2sfO6MeQXov6ooYBzMt2DUWN7nqSddkN/Wmi
	 W8Wc8ePsHyNvT9rCwBalOXF8w+uTRlbdgMJq0GdeKEz66eV30h4IvDGsGG8QIsO1M/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ojAbGgde;
	arc=none smtp.remote-ip=91.218.175.75
Received: from mta0.migadu.com (out-75.mta0.migadu.com [91.218.175.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA08606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 17:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ojAbGgde
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ldxYdPoxa6k2zsFL47+vlusWKnCeWk+2XDm4jxWksGg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797440486; v=1; x=1798045286;
 b=ojAbGgde15fe4VEafBi+HJsrdlq0NzXWyGvHIZNtOQJ05P6mksfMqNPlHa3sWxvWvIj25fjs
 2gXEjGxxE68UP8F4kyO/sTRKcEh37aIuge0fb0Tlmu6qgeBLgAmP8yssVU8sDrxwc6j8g91L8m7
 jygfefdS5ZOBhPWaOt9MMCFs=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 017eae86e7dca452;
	Wed, 16 Dec 2026 17:01:26 +0000
X-Mizu-Trace-ID: 017eae86e7dca452
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Thu, 17 Dec 2026 00:59:51 +0800
Subject: [PATCH v2 4/4] riscv: defconfig: Enable K230 clock and pinctrl
 drivers
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-4-c22810a91272@linux.dev>
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
In-Reply-To: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Xukai Wang <kingxukai@zohomail.com>, 
 Troy Mitchell <TroyMitchell988@gmail.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440410; l=955;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=ldxYdPoxa6k2zsFL47+vlusWKnCeWk+2XDm4jxWksGg=;
 b=SuwsEkwVhMEIXza95ljdaJWCwUBWbJ/CT/1fdNnbwuAw3W0RDQPcD2G3PYa89Z16YF5FDAut7
 ScNXNfCDlrFDMTI3fuNwfMD4ejd2fHoTNI5aJXvkODwxkrK7cY7fB1g
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

K230 pin controller gets IOMUX APB clock from K230 clock controller.
Build both drivers in so pin controller can probe with default riscv
config.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 arch/riscv/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 04ae305d5511..3178077df04a 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -167,6 +167,7 @@ CONFIG_SPI_PL022=m
 CONFIG_SPI_SIFIVE=y
 CONFIG_SPI_SUN6I=y
 # CONFIG_PTP_1588_CLOCK is not set
+CONFIG_PINCTRL_K230=y
 CONFIG_PINCTRL_TH1520=y
 CONFIG_PINCTRL_SOPHGO_CV1800B=y
 CONFIG_PINCTRL_SOPHGO_CV1812H=y
@@ -255,6 +256,7 @@ CONFIG_VIRTIO_PCI=y
 CONFIG_VIRTIO_BALLOON=y
 CONFIG_VIRTIO_INPUT=y
 CONFIG_VIRTIO_MMIO=y
+CONFIG_COMMON_CLK_K230=y
 CONFIG_CLK_SOPHGO_CV1800=y
 CONFIG_CLK_SOPHGO_SG2042_PLL=y
 CONFIG_CLK_SOPHGO_SG2042_CLKGEN=y

-- 
2.56.1

