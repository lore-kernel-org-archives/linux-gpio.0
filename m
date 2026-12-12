Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797085529;
	b=crjZTf/3VA2Kumbvhv9wIDTBeaLaGdZSTcGFkzZlx+Pj3AjxDU5vKHNFPBNRk+cKYkj6
	 rfV5ZNCNI3KJBxUIfTHQHYU9GrIP0UEueU5EoLUt6P4yBtDlPxE26qBDs4z3d3c10nyA2
	 KfjVPke0Gu8YNAmr3PBGhMg+DT3tUqtz5xGU9+JuQjpdPiPjvjY7K8u8Ksy5oZj7RsNMb
	 twVceAh53uXEIulOaflpTaiav+VugJ+ol+LZTwAmiP4fXpQ1voUXvCLRLhsWPBEJ+lxYr
	 I6DAepgpK3JM4M21tr37htgbI2u3XBtTyG4KpvhvN49llDPRy0VtrSVR1pYxzAWoPhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bTMXM5ADn3rUW4WohsnRCov/DKuhicjofFyNNS9vNnw=;
	b=CZHbsXJEhilJ/Bh9qV41PLppTVGWPj1hZ8n2bZud7Wa0e+QBaHwekwlND8dfLSacl7ei
	 PmQbXBDDkR8SJ97vI/9XxcumZ/g+Cwd422CECLxqLIM9qpRir4c7skbDiHjpY2cgJsRSy
	 ZeTX+XkoWuah+WpyOnWnODtdwxtou5ufiNz1r03aATF0eqPKPk0bnEb65OkRzV5Z8dq4t
	 MqxH50FgaEzKKQy/WPkzpbtSUKaUgplLMqVTZPAPmdY18BvcE5l7bqbeUnaqyqWYDIArd
	 fv/Hi6IYu/9JfBDvrpwKn6Cwc17QkIS9EzV7Mg9v9ei2tMyNJosFv5h8DizqhTnduHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNLz5WUH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4499606A33F;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNLz5WUH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797085529;
	b=DN3NQsv1FJSPHlarbaQnQ4VO/Vtc4rB6fMCcDoJH0QWWNbLhot1YqxSZzapMmnCU9A6U
	 TOEZi97j34/nf38OFZm/CA7fAxDPQaO3ZvBOxJowlytfYQJVVabS2pNoEI9c51Sbxgrti
	 Ci/PpaSO+oSgtalAS8iiEYOdtcImiXket/TzSWH5QYwT2JPvCSvWwFKzs8V8sbsfaXgCs
	 Ml2a5+7Zid+bf6w9BkP8Ya9W1Vu/Uhxkrl3wghiCgajKc2aKpsHSRPLO+eZ5reVGTrEoZ
	 ifVqThE2qORKGv6xBp2jkMmnztPrQxPEEIFjcZX3Us1vV5HDuF8UTk/JkiCFKXF42cQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bTMXM5ADn3rUW4WohsnRCov/DKuhicjofFyNNS9vNnw=;
	b=Lnti/dRIvXhUFO4gwviIZwkSO3dWEMqkStUoha35j+FM3YAWNhFssF5YUZVbvfUCj7HC
	 /mTFdIOBVYudWohwyD+zVwHrk2B/2W4A7UBmdYLDyxOGnYnvQiYLuLJjM4HRJaCUTrPsM
	 d2GO4OY1740lXJX03zRvhp+WBZiCEyzm/hY+OcZXTV7lgIviK1SOtJkn4q1U/zs2UorIr
	 qHenJjct30/tua4umepg8tdvbgST+3WgrL3a1mLlZla7yp91g83T2iHjtr4UlkvGW1sEj
	 xDC2fJZrCjTfe0yDdZJxLnLwbIboQWx2aM4zVm1G/S2ZluQb0MHzqPWoixaAM3pJZxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D56F1F01562;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085529;
	bh=bTMXM5ADn3rUW4WohsnRCov/DKuhicjofFyNNS9vNnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jNLz5WUHWg0UQOiGi9ILN+OKvPuRp+CkC6JG8q4HD9tUgNtDVRWXKQS70gPj1nSVB
	 tSMphlJ1OR/fmMpos9vbuvCj/SxOH5YsF10lATR8dsNqn32mxlGkkm0YGSb98TdNVO
	 0X394AGQS9z3JDWqBL5E2Rj9DP0GzOHj4RuFxO0mWU23j2/XSIbzET81TTIZSpE0zH
	 NJ28480TQp/pZ8oQkyny1BRs8/f9CzeyHnrd5X8rWomVdS1WVJY35dW1pnCKOkjNfk
	 8QO51cb8u5G80EYcaAIc0RnzKcyhsCj7YndulxQ1b7VOCJwAVFWEsNxPFlJ3HuCacf
	 Hu7e2VQcK5P+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C28C52F09;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:25:00 +0100
Subject: [PATCH v5 3/3] arm64: dts: rockchip: enable hdmi sound on
 rk3588-h96-max-v58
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
Message-Id: <20261212-dw-hdmi-qp-bridge_attach-v5-3-7cd2428bc15c@gmail.com>
References: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
In-Reply-To: <20261212-dw-hdmi-qp-bridge_attach-v5-0-7cd2428bc15c@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797085527; l=1017;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=AM73d1waMpm9rM0w1rm4G6kzqGK4F9Y6gt9LHrnxAlg=;
 b=wSIJRFfmdw/wVi9z4ZtKvT7Az93eqIRZelLLKYhJ+bTCvEPknXcr1ly64Me0QorgvnHd/oC5c
 iFSLK7i92xFAr0ctX8lVduhZl0rREAeJgEtisKhzzfsMtAaelp4xR8+
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Enable hdmi0_sound and i2s5_8ch to get sound over HDMI.

Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index 437e89c3a8a52..5d1c45a080f6e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 /* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
 &hdmim0_tx0_scl {
 	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5_no_smt>;
@@ -294,6 +298,10 @@ hym8563: rtc@51 {
 	};
 };
 
+&i2s5_8ch {
+	status = "okay";
+};
+
 &gmac1 {
 	clock_in_out = "output";
 	phy-handle = <&rgmii_phy1>;

-- 
2.56.1


