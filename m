Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797085529;
	b=tmQUd6sSTEcbSYRrE2JKG2VRGDogWR/h8jn0ZoZNNPSGb8xd5UyCqgyfDO0isgO4sFxk
	 4QVKhTAfKQfqcQ7NK24Ebd9VwdpVEUEPGNPFtkXge9eJGxUFJgRjlGcmT2pTBoYjtNpFS
	 VavaH13jdJG06fj1naQUPJnJkzTnj/gk16wTnsQnrMeC5ustJNdqbUJNLGKNNO/FFGjOS
	 8/0P6vbGTMiDewMoa9QU1z4ETE3H/yOtiNxmC/U2Qu6JNJRuAVIGbDCl63jq+4Cw3xQIZ
	 7inM5zPFrlb8G4ADpM+9jC2uqbAWnBOAoR1RE/rCKB1n9z2MF5M0ynWBKNmOcUonfUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qgtQoF5qyMBjYRXy5z5k9OF6RMLq3tiq0LHjy9/Qdl0=;
	b=Y/J1TECqlYSgUTvrbgMnv/i8IM4E1oRMHfdaf1g/AXRHGLch5c10IBakzOL8dll3LBSA
	 C8+hCzMKXSNz+tbbtM0GOCTftC6W7JMNIaWeOjDtCjQ0OueAAHFtC4bNJXImyjtJD0o9E
	 /Iplstii0Vs/+M+nteCeMjZsX1zhL89s+YNs09TZa+FWIf+HvZ9HatfY2tM6JeEx1DGoE
	 JEmguiL8DznHvvA1ZIpvi+pS5zFwqkn0HIoFiVHcxioDkFFrhCk0u55Gh/XMiu5sxKLqX
	 U1LwksxPN2vS8O7yIlPQ2BsoK4Cwul8GOVr05oOLnb8ejpHw45A78j5u9Rvun2w2kUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2pV9Qkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619CA606A32E;
	Sat, 12 Dec 2026 14:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2pV9Qkg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797085529;
	b=q/x+myLuhNZ7n4La+Yzzf8NLQZUuJfJaEY6wHQUT1oHDszenKFgA22GpzzpU4lSrWM6P
	 Gcc6ackaeJmPdseiKhlIHmIWEUiGzTJi0D/pIhjgQIaXleP35si12CPJus5azgF6JfCyF
	 8KE2KOHEdO/wXA8rksrs+5NkNrjqGTeV7ci2VXsC2VN1+L8wxZ4wQsOv6bv7zwLjXAfWr
	 hrCYYVvWjFOlFBPb/iupGMsyEfExiWllUo7PKiCaxxDPJUmpjlQCf8cC59Gk/9veV7Tzw
	 Pw9ntSdC6z6QUoqRIXmqvO468bGXclhKV1eSmtvgzl66QCzJXMNqOo86MGzm1iL02Uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qgtQoF5qyMBjYRXy5z5k9OF6RMLq3tiq0LHjy9/Qdl0=;
	b=qffXHesNzlxEkMXMq3uvalCIOVI8EsdDA7IGjhkdyIw1ocF9RWug6zBogaOzyKPNoDRn
	 dzEuVE41uc7HZvN69WhNrJoHVEgXQsvDECkudSVcg3zQcEPRKvQeUm99CEcakMI9oFKjF
	 M43wHyDVCp/qra5OA35wdbHi0QxAeI+0QAMKFRmrrfWgsUGxPnx8nMo/NHKK5Zf4DpCak
	 Ec+wg+0tPd9wlAg2d/Ytq9SiUMDuePCZqlUpJfbBVFd2Y7AyMv6hc/la2Fhm7kw5GavkX
	 8I6i3+3eIHCi7SKZdoB84U2aaKuNELL/tpqBz0mPIWvDUB2y8RxwWOXxyL8teIw3jqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A01101F01565;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085529;
	bh=qgtQoF5qyMBjYRXy5z5k9OF6RMLq3tiq0LHjy9/Qdl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L2pV9QkgNGyeEiERXBAUhbHoTqSiPyDSc/gfr55u1PhufAh19U7kb0GaG8dje9/Zk
	 bm+4hCP2YWKayHZ2be9qIX+uGDVFRlH/lUFThLVwFsrQvfaX0nRY0NsEcRfgkbCNoE
	 cbZO59c/AuvgxzausP7PqB0BUjIXaHUFbIdVPktEziY6KbR3/3A/Irbg60yAny7DhJ
	 rbBrbFX5GxSkIhlQLFWfDATtD/YnPhauJl2IBHDB0H0ogNd8r7XCq8s8Xk3AOJQGL+
	 gWioIYPJP8CIvlYf7F0LQ/4F4YVRj2vEbmSoRYrG3Zm3s8VE6EG1yDnPwitwfgHplU
	 0U+lMQy7j0D/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C33C52EF5;
	Sat, 12 Dec 2026 14:25:28 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 15:24:58 +0100
Subject: [PATCH v5 1/3] dt-bindings: pinctrl: rockchip: Add
 input-schmitt-disable property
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
Message-Id: <20261212-dw-hdmi-qp-bridge_attach-v5-1-7cd2428bc15c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797085527; l=761;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=jHkRB7OoK/8tXRFC1jtryilqc6xq3Yqf/IauMjlWxCA=;
 b=Kh1gxbJqcv1mwP7zsuqDe45i64Jcsq/u8xzoMOAIVouHNFMXKIRokZIcjm6TixGpouX9nh9pB
 Rxj+KCc1DhaBbWMDuETjU8WW+RZZdmp3Jpu9nAoJ18y0oPpqFpv8k2k
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com
Content-Transfer-Encoding: 7bit

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Property is already supported by the Rockchip pinctrl driver.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
index 81747bb530569..d3284fec7cf40 100644
--- a/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/rockchip,pinctrl.yaml
@@ -109,6 +109,8 @@ patternProperties:
 
       input-enable: true
 
+      input-schmitt-disable: true
+
       input-schmitt-enable: true
 
       output-high: true

-- 
2.56.1


