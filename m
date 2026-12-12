Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797085529;
	b=Y4ODLBdoM0Nf9suxAAa6TiiDO77eB9P6LHgxytuhII0H00GxdS732rOi+LoDGNmWgKgv
	 lWdiAE9RxRDinPN624eLxQUkj4jIQc8u3aUKiBwDgmwDFk6TjJWWmA437BB5gqsxmr6Gn
	 CAaDMIRLSs5IXkYE0bH2m+svMjt2wPZcB90foJzrfUif3vGJOgpiQ/ac/5TAoPJbSNfSV
	 fLlgjKExqmyQZRByy8PezN5A8MfzeruN0pmtNOZCvYMSZXP/k3kcwD5kZoxbxCY+1vGYf
	 SqAOb9No8Momab8F11CIRCEwrtTBcas65cR/y6xit6R+pSF247yiGoK79405EsCOqtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AlLWloABaNEsrISs3xEiMs8mIlfLUSihBGf3yB5+yU4=;
	b=SB8S4NxhhSkoWU3A0vqhXDC9/TQCRgz0VnQfX+HmH0lA5boZYRLv69psIN46ts3fwMsM
	 iUlo3/d67fXIve+Qo8ekmVWhCXfWKLDjndP4cWONoZ2LB6O6SVSMrEiNmlciDqaLDarzq
	 8E5F4Bq1FQl2kdqUd1CSnjmRQvYkTF4jpB4A1Fr+tXMVsPC42/vAwGfXk4w4AWe5Ti74j
	 2rUWt4v7TIOOciufRipX17YCAJw+cN6IebHhaXBmqqfcwr+MwuR70RU1w1zNJxQKZ/LDH
	 xSw2v+JHVZBAoXcnJd5JLHUnrao84zjvtejEbCUejOINBNIhta760rDnmJXX3IMyH4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZLlwzr6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A335C606A339;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZLlwzr6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797085529;
	b=Oi0pG9xigJVyX0sSAQDdqGdM6QQzTf7nzKtrLuEzeQ6emo3RThMFyAnHoe/JuKAbhLWy
	 j02R4y9EfhX2klCWr2MS7rmdyz4kIqSt8/+8sISUUkZb5YmkKsWYXNhjtz9ruZ39z966n
	 6Bo76mKjsFqnkK2ikmI21ui/Ew7XH1jVYHLmGXF2ba/Egk8AHYrNwDM9E8DpGmMMiIBjB
	 IqcteBBwSGFH2dtSPVCxF3Y8Q6VYKQDfGHUHATA/n/VWgizHUvgzNbfBGVf1sA6471Vtc
	 8GrxXGWVrgxaRqW0KF+BWoOdVNKr0pwCETFuC74OFL0KxuAbewur+auOQnI+oLLip8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AlLWloABaNEsrISs3xEiMs8mIlfLUSihBGf3yB5+yU4=;
	b=ysp6xBuWlZFHX1tjYxa/keGR/EGtZAf/wLGX9MQtTdN20/IZR5PyQLaulXIoT5ugfMOL
	 42CvTdI8E7SRkhnYL6SOoiRU+7rbBbFYI2GkZdGv0ETFUUN+b47FtVgboFObJcJNXK9XH
	 zcvd962y3+7CGTNutQBtBjLwU4DajXSFo0fSgKPe3hDzLDmY8DlSqfjP/LXA2Zi4bmz2p
	 li6iP0AXRWRd+P0TmR07cCSpukEtGowONBP1ytkzp3c23rLk3swytp4Ke4s159/H+m/Xm
	 DGIN6aL432Rjic3AhA/RKvbePMQOnSi25wMecLQ5biWk68+CQraho8IFE8s22kVqsaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D07961F00936;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085529;
	bh=AlLWloABaNEsrISs3xEiMs8mIlfLUSihBGf3yB5+yU4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PZLlwzr6qYmynoB4wpraN7l/cnD/a4fjRiiUmIptI56A2iKciyQR9WZiEV2qoeLta
	 9oLZFLemuc/8I84f/fnM+8nugAurVrsDFo2T5dg4I9bDATZdNSBean5LftvOyANOM+
	 8U7/pZEPg9GQm4NmIL3rM0oIAwDS3nLvTUsvCfCQRyIBQkZ7OBc97Uxvc/uk8eyrW9
	 ymhKK8U3s930eqD8rhfhyfJHhNsVrGgJW8WSLlFoMqve5O/7BurP39H7NRecypJfwn
	 BxY5KAXfMDWMeAMj8kFF56ya7vovqsv7TyB3tpmSWq80sq7c5XECormgyyaAYlYtzb
	 CLQ0Zwl4o4kaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CD6C52F05;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:24:59 +0100
Subject: [PATCH v5 2/3] arm64: dts: rockchip: fix hdmi ddc on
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
Message-Id: <20261212-dw-hdmi-qp-bridge_attach-v5-2-7cd2428bc15c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797085527; l=1938;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=gTlPiMKl/o/PTENDLbx88v/A2hpVzJQXplKy4i3EOOA=;
 b=4S4dwyf6nmnnVjLbUdfjsuocl9RfCffRDCHKyw0mjR7VLNNEwjx/6RRamdKjv66vqZ4Ymyf/2
 oe7mipSoD3iAT97i23gUDxALoxPIji7KIJoY1IxeEKNhS19qZMGsZIn
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Fix HDMI EDID reading by removing Schmitt trigger input on DDC SCL pin.
With Schmitt trigger disabled reading EDID works fine on two tested TVs.
Exactly why this is necessary for this board is not known. But there
must be some kinda design flaw and/or signal integrity issue.

Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box based on RK3588 SoC")
Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 5 +++++
 arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi  | 7 +++++++
 2 files changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index e869f7ecf93ce..437e89c3a8a52 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -229,6 +229,11 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+/* HDMI DDC bus fails on this board if Schmitt trigger is enabled on scl */
+&hdmim0_tx0_scl {
+	rockchip,pins = <4 RK_PB7 5 &pcfg_pull_none_drv_level_5_no_smt>;
+};
+
 &hdptxphy0 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi b/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi
index b0475b7c655ae..8e4d3ba3ca114 100644
--- a/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rockchip-pinconf.dtsi
@@ -367,6 +367,13 @@ pcfg_pull_none_drv_level_5_smt: pcfg-pull-none-drv-level-5-smt {
 		input-schmitt-enable;
 	};
 
+	/omit-if-no-ref/
+	pcfg_pull_none_drv_level_5_no_smt: pcfg-pull-none-drv-level-5-no-smt {
+		bias-disable;
+		drive-strength = <5>;
+		input-schmitt-disable;
+	};
+
 	/omit-if-no-ref/
 	pcfg_output_high: pcfg-output-high {
 		output-high;

-- 
2.56.1


