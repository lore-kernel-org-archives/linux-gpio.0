Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430363;
	b=QPmPPUvbqTNXLSzMqEfZRijymefV1vtVzHQQx1WSWrHFI7cBymrMEYx72FkA0Oz8wYcs
	 k2ajAoNGu+b08fAegNb6+FFSoBCN4twxO/ASL1YJKx/0W6Ao6LlAmm8EavTQcslbkGC/f
	 HC2TpZn7DyEBht3kdcFCMa/o/PbRZwF9qDvZ8KoigdqqbT1O98t01igSsg1VVnUOm1XKZ
	 WlFa5m0nE8Pj7/bhhZhPZ7obEfIdGT+0xvVd8qbf6otsAJiXk0Xz9pRAYR4nQWD/HnJV6
	 kg71+aut7bweB+oh7zDoh8zrCheJUT/hL9uMOJTJ5zumhUYZChUdOkW7CAcMbqzjrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	b=bTGHvBlxWa3vMLPSVLifP0q518KpraN10ilDcLNo/O8IuFUjoizVTHqHsqvoVXB1+UHB
	 oARtClft9zQ4FzRRlWx2wcfmqIzfJhiJZkSfyuqs/BazSwkP9zKurTUslHSjotIBkmZuR
	 iMtoEdngB2hAiO6UdeLGNR+x8+8DX5d5NueC0ZhzFAp/qjSMMJHUZQ4drNrFJ4cjvnd5V
	 iOOqIkDq4iDw4BH3jZs0SPGDLBljXvOeH5MV0cgoQEk3fw+FS37au9fAzPv1jiribfq7Z
	 EYKeOVvAskyzlUTGOnKMVUoCMTMDevT1atASIktgJXGo4dn+ZFuFVi/IzbcIHu5cRIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ji9B0jOR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2251606A33C;
	Wed, 16 Dec 2026 14:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ji9B0jOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CED61F01566;
	Wed, 16 Dec 2026 14:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430362;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ji9B0jORspmPkEfxLgFn7JMmxh2it2MCZpjE2/7fy8iYEVOVHVdgId5KwXqloVKea
	 CvvTncCJYyXnplt+R8+9VlnkaCzXRB1Ws6kdU/xfbC/ok/4A68qnwGn9HVYZFEDxKP
	 XBBCpm1HqwcI7+8RwZF9O0TQsVfJY8VpJzqInyXL4sf/pQhieb294zTryLnehnbQRV
	 mTrAYTY93p14o6jw7dq58RGdDqUMcBvtluf1/T+DsB5iOlttWTPqsg0eJmZQ5atrdR
	 l1R6GodL+BVTtoiyrkl2g3PFA+xEqJPyz5Q9OWKswcSEzpSlgIPX3IEGt11hHsY2p2
	 hZWG29/476fQw==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v5 3/4] pinctrl: berlin: suppress sysfs bind and unbind
Date: Wed, 16 Dec 2026 21:52:05 +0800
Message-ID: <20261216135207.18344-4-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216135207.18344-1-jszhang@kernel.org>
References: <20261216135207.18344-1-jszhang@kernel.org>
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

