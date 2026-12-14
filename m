Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262753;
	b=TfuioBbvNYSkqIQaWazMOPghoFeg9+yAPy9e3BR54Dyd9OQwl/QQQTpQeOVW/OO2iLw9
	 hZXgsaaKp80BsopemhQD+COcLogT6jOnTlO/C0b0BCFpiI9O5B2L25C3eZPwaTRdlcPy/
	 hiJsxhejvc1hgJBLZLMK7bGfwdfAMjGyiCtbfLzRdcYDAgRE3Thnjwsy0oTU+jiyORgRE
	 pcXjDC528o3B6goomRHldx6w+yNAw5iHMzIdEuCdxix7Vp4DyuTA7wORJipdrMR2CRmG9
	 GGcEMwRL1eWmYcynIIkd7IydVHx8mw7VKPjkgAQDiVspwxfRugFy7ltGy6BBYiHvPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	b=mxgT3p7UghUAi3n4H42s9SZGaNyynNppmUCl/GmCoDS9CVKHtJAY/ubfvX1ysqhEZ02f
	 yuuFOvDfSj87EIqjxzKGpW1pffAPp4eF55saSxgNR84ha9b9lo79Gr2yihhK+msqsEZC7
	 apsUonf2DsoyL0mEjfmbQqCOq/yKvOlEZQCav9t2tk27KSnddvdEefeVbxrNDN54wMUXO
	 bcXwtPeRaG+5Raj8WGr+nyRrGTX4CNxY84nug5xG7aI1wFu+BcLYosQeNn87BFFS8pmH4
	 9snE5Qcv8dEoXPrE7qvc6lHBCcYwvq4Jyncn/WuVowORjX0avpzRtuk/34ZvpQzlatg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfwYPLAS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476D2606A339;
	Mon, 14 Dec 2026 15:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfwYPLAS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0811F0156B;
	Mon, 14 Dec 2026 15:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262752;
	bh=XUnHP9Ebf6DJf5ftRizLAmBslu2EMJwU9levfrYJqxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jfwYPLASagR0Gn7FiSwssRpp9eCHJWCbMzRbRQyE6xnBDlFxi7JcsfdmTSbZWCA+u
	 5OsYHl7rsT25c+oi1uTVT4CaLxLyQyzxERXtAz/Mj04+gW8vRuxtR3dCbMAWgJRWfy
	 jpOhfShRX1rieIBmeJSVI0VwQyhKJc7WQjmvSjdc2QgLxOyAjRgEhkNByyCyRzlNaP
	 x+R43MePgMby+daShui8FY+efjUSUDBEPxpRVAtvGkvYHdDwM8Xu2btOf5vqKJOK7g
	 jI4aRY5FSW91NWC/pNogwBPX36KZEOiEqIpo2Hwm1rheRmb1Xipc1vmpo3M3S+orFd
	 XsOrptyDBysPQ==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	David Laight <david.laight.linux@gmail.com>
Subject: [PATCH v3 3/4] pinctrl: berlin: suppress sysfs bind and unbind
Date: Mon, 14 Dec 2026 23:18:37 +0800
Message-ID: <20261214151840.16672-4-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214151840.16672-1-jszhang@kernel.org>
References: <20261214151840.16672-1-jszhang@kernel.org>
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

