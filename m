Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341216;
	b=kyO9XotkxyPNOXeRg+av8M/CybqL6yG3C4F2e2MU98lwll7f/+AKTrTrrmW29U5g0Z1M
	 +X0SGVb3lL8CDCZWm0x5W2J5SKZrystrSiawRtIi5134DY1gEDOqZOrBAC5iEOj1HmEU3
	 D4fs4xw2smtUYaVpYAGQ1XO97fejC3WKgeS9XR9tpLLoS+ibLhq8FcDi7VUuhlqWz8wvK
	 9KWgPz/sc9AZMG9bvhl7mr/p+U8FDqoTG3Tm95H7mQw97OEUbiR5VXvJzSMYvxWcskXo5
	 JnXmVgqeeOXsvYvWu27Fm49Kjfp/gQhpoDYIilv/a6i8CJBbIyadqmGCsx+zjfE8xTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	b=k0kb1/iH8f5ZWrfMPBgzMTGlLUQM3r9Lbl15xytKMXgfPyoxUgn4G8Y73SUEFyYM5Ftq
	 q6XfT56s7kKtBmMRes64tQA9vR0QWzKnhPVq7t+XMfey8f3unSja8Gt7giSjNbQYSxY8F
	 bMqdPzBDPJeweLClUd+9khJ48kmMesHWZnTaBT8HMLzoUvM8NLilEgq8hgvjyiVT0CeBW
	 SgREXO7Y0+c5fM0djqQnoL/5p84fPtJjY2HHHClIZahW+8s3Auun0KlHaQTN2qelIikCt
	 p2jNrQPmJ89A8+WLmGfORq7xeDHe8tUfz/WsgZ7rrMvnLGmSNMDbVTQ7rr1Li11DTQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heg2fk0X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6C0606A33A;
	Tue, 15 Dec 2026 13:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heg2fk0X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D48591F0156B;
	Tue, 15 Dec 2026 13:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341216;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=heg2fk0XPn89a7t9F1ThJ7B76AGF76lawJlCYfx/tqQe7Lot7w5uiwVlZHraP5GXc
	 ZSXRRzr2Fw3c2KCRCNXobEoV2gE2SoBpjglSsAeI/4psKtCnbDCL/13Vqkzgt0YgWh
	 cp6IbeHhVUwJw9pHFZq8VVsCj4mxe89rj7VXGMJsx0TlkJ08gZXXZzsIAX7tOMm/E7
	 KG4XPvKpwsaOMM0loMql6L/QQ3dwnI5wwjmn4d8ZzX47kVEH8CKCHek1VVstsy98M6
	 DdSUTXuI/Ds8KHx8wxlMEvYP63p25EHtw6ne2BcyiXXkOv4EqCzRP9ufqtMybbboBW
	 8eyezSFdh7R7A==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v4 3/4] pinctrl: berlin: suppress sysfs bind and unbind
Date: Tue, 15 Dec 2026 21:06:20 +0800
Message-ID: <20261215130622.17101-4-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215130622.17101-1-jszhang@kernel.org>
References: <20261215130622.17101-1-jszhang@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Manually unbinding a Berlin pin controller can unregister it while
consumers still hold references to its pinctrl states.

Set suppress_bind_attrs on the Berlin and AS370 platform drivers as most
pinctrl driver do to prevent manual bind and unbind through sysfs.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/pinctrl/berlin/berlin-bg2.c    | 1 +
 drivers/pinctrl/berlin/berlin-bg2cd.c  | 1 +
 drivers/pinctrl/berlin/berlin-bg2q.c   | 1 +
 drivers/pinctrl/berlin/berlin-bg4ct.c  | 1 +
 drivers/pinctrl/berlin/pinctrl-as370.c | 1 +
 5 files changed, 5 insertions(+)

diff --git a/drivers/pinctrl/berlin/berlin-bg2.c b/drivers/pinctrl/berlin/berlin-bg2.c
index 15aed4467627..a62eea3edc5c 100644
--- a/drivers/pinctrl/berlin/berlin-bg2.c
+++ b/drivers/pinctrl/berlin/berlin-bg2.c
@@ -235,6 +235,7 @@ static struct platform_driver berlin2_pinctrl_driver = {
 	.probe	= berlin2_pinctrl_probe,
 	.driver	= {
 		.name = "berlin-bg2-pinctrl",
+		.suppress_bind_attrs = true,
 		.of_match_table = berlin2_pinctrl_match,
 	},
 };
diff --git a/drivers/pinctrl/berlin/berlin-bg2cd.c b/drivers/pinctrl/berlin/berlin-bg2cd.c
index 73a1d8c23088..fbc0e8ff7ce7 100644
--- a/drivers/pinctrl/berlin/berlin-bg2cd.c
+++ b/drivers/pinctrl/berlin/berlin-bg2cd.c
@@ -180,6 +180,7 @@ static struct platform_driver berlin2cd_pinctrl_driver = {
 	.probe	= berlin2cd_pinctrl_probe,
 	.driver	= {
 		.name = "berlin-bg2cd-pinctrl",
+		.suppress_bind_attrs = true,
 		.of_match_table = berlin2cd_pinctrl_match,
 	},
 };
diff --git a/drivers/pinctrl/berlin/berlin-bg2q.c b/drivers/pinctrl/berlin/berlin-bg2q.c
index a5dbc8f279e7..3353da39e197 100644
--- a/drivers/pinctrl/berlin/berlin-bg2q.c
+++ b/drivers/pinctrl/berlin/berlin-bg2q.c
@@ -397,6 +397,7 @@ static struct platform_driver berlin2q_pinctrl_driver = {
 	.probe	= berlin2q_pinctrl_probe,
 	.driver	= {
 		.name = "berlin-bg2q-pinctrl",
+		.suppress_bind_attrs = true,
 		.of_match_table = berlin2q_pinctrl_match,
 	},
 };
diff --git a/drivers/pinctrl/berlin/berlin-bg4ct.c b/drivers/pinctrl/berlin/berlin-bg4ct.c
index b9ec9be42a17..c99875527760 100644
--- a/drivers/pinctrl/berlin/berlin-bg4ct.c
+++ b/drivers/pinctrl/berlin/berlin-bg4ct.c
@@ -481,6 +481,7 @@ static struct platform_driver berlin4ct_pinctrl_driver = {
 	.probe	= berlin4ct_pinctrl_probe,
 	.driver	= {
 		.name = "berlin4ct-pinctrl",
+		.suppress_bind_attrs = true,
 		.of_match_table = berlin4ct_pinctrl_match,
 	},
 };
diff --git a/drivers/pinctrl/berlin/pinctrl-as370.c b/drivers/pinctrl/berlin/pinctrl-as370.c
index 676194b38d76..7b4412929956 100644
--- a/drivers/pinctrl/berlin/pinctrl-as370.c
+++ b/drivers/pinctrl/berlin/pinctrl-as370.c
@@ -362,6 +362,7 @@ static struct platform_driver as370_pinctrl_driver = {
 	.probe	= as370_pinctrl_probe,
 	.driver	= {
 		.name = "as370-pinctrl",
+		.suppress_bind_attrs = true,
 		.of_match_table = as370_pinctrl_match,
 	},
 };
-- 
2.55.0

