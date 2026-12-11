Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006547;
	b=T42SZcfk8qij3yv0D1/eDdGNXIhvjWw0uY1zrQrIC9HXHQrlif/xI0hTjqjW9EREKAdo
	 m/hZSK+9vsTv1VofwI3xoX0TT6iBb+5YtKCNOU5DMCIkWmg+Qu84Wh4WlvAsuSOCr+v2f
	 ZMCN0+eVqYgsAWAaAlf/lW9YyPN66uAf+9cdY2OVKjY68HJGdsDJi/vSIWbNB/ZZutGMV
	 QinBcRHbE+dgI6TTk00NOuCUqlBLx9WeLZOiXV9FdLjWiUiecz6y9sORq+MYIHRoTwuLl
	 eL+/Q3MB/OTvuFOk8zssbWE7iEyqfzHrWAWiksx1xHte9kQVSj/DQ5ZOdM92I0StTCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	b=ieCxZOkRSADOZj/i8LZlUHNWnZzzAEzumd0FV3xqrhIYO5sm+Uqdy/LftaSgKiCsEVkA
	 qTR9oxSEMKPtga677jNSaMhqhm2ed3LI/qAbRYAb1esFvvLsxeMdNZVA7Q/XR3sj2/IuT
	 H9Ld9oIUOUwd+1zZa8R1mlyj/VBa01sVLS6qNcoSqVQJAPvm/hLrxzo0lerIU8koOID/I
	 XhTS6wp0MzE6mzRdeH4uJHoPh1PWMu9sl+o4X2RnJsSh7pi3Z5cc4tySTshGaqitD0u4w
	 fOvh/mjBVrIVEwRtNPOUM6LIUPYPZNGdzW6C8rryxwcLeUlX7vxMA2vzSRrC+axDMYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkooUcoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC33606A682;
	Fri, 11 Dec 2026 16:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkooUcoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CFBE1F0156D;
	Fri, 11 Dec 2026 16:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006547;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkooUcoGbQ99tZHljVjVXAnU4v9nWtrjg0a6D9pI/HnENoy72gD1GzDMLriblYGF3
	 b2dhm9g8XlexUeYJ4uTSskPPb+F0oHPK2/X1jSc/+qFuzr70bytYw/tJ6KMglVIEs9
	 GJly3K3VxBgMebnvmtv9F7IArjJxhmwq4mMDnOGa3+yFHu/h5F5cttRtGlfw5IIkwy
	 fxslldBZrwvmKcL5A4lvBZI1Oq0aWiC7UN/ywCYKmzVfYJkaP60i4lCJ2FUrC2FUo/
	 /PghJWxz95eWVO4AYe6M1JtXrsolfT6Nii5Cilhg1wSN+nfSsTciph+zC7pP2loflf
	 ToWylToz2EEgg==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 3/4] pinctrl: berlin: suppress sysfs bind and unbind
Date: Sat, 12 Dec 2026 00:08:35 +0800
Message-ID: <20261211160837.9052-4-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211160837.9052-1-jszhang@kernel.org>
References: <20261211160837.9052-1-jszhang@kernel.org>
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

