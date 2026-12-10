Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923616;
	b=xqh2K12rP3AlLNaXP33KbLMupz2wWGlGI2KIneLU95BT19LeqC0lP8gS0Xlk6KPW85fN
	 /YR7tSxKugHxEJyGekH1ZFHx7eHJK8etzSDvHKl8d8jfZ6nHG7fKudLfQxdWeIif2DyG7
	 RXb0VgI48Jxv+fSKcTQGWQzFZDinN0XtbhplqfaspGZA1zSNDvsOvzCln/WdO4+NuzjRI
	 biGMvHHl5AlpkPZga1T29l/fbKCgydFw9J195sYzzUc7Y7ALI78RQQm4yoEDUHMelH7bc
	 W1Gm8uCJfqlwpj/EyHxFbsRw4Sgq8zzpZN2BqEOF7GGUDgA+GlUKfPhcbZPnWPRSJMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dlyM8LZ8160Xk/WGiZ4OTZ6xlqG6xxxO9wME58yDA7Y=;
	b=IEnhy7imAt4Awv/Ynr6xHUoWMNTXP7QSBi5M94Ef8nbyCluKyy31OU9Fal3LA9tu/xQj
	 e+qxqsPsNi8Qmg6fAksOVU6vRADlY1I3sK3g06Obf5zNO5jfAM+AkbqNtZDptJOvphHHM
	 1Xxs4whRMQseej5K4bC/Srb6Nz/i0iaTystd/0duxFr85tt4wyDVRkdzSR5SiXGdH12LQ
	 t6KoeH8KiF1c7++gljCRvccdfi0dmVy8P+5+vPsJIIE64yDXSX91YK1rhr10eBsgF86yO
	 pBD8lJC20NH6FTzrfIi0kaH3I/J+s0bSSuF5V1fLlUaXM3HLdjCmlIuoBSIe+Z7oHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGL0ZPdf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374C4606A32D;
	Thu, 10 Dec 2026 17:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGL0ZPdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD421F0092B;
	Thu, 10 Dec 2026 17:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923615;
	bh=dlyM8LZ8160Xk/WGiZ4OTZ6xlqG6xxxO9wME58yDA7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eGL0ZPdfzU1G3LQgoH0tCUdq0szUAuLbyfI8dG1aiivtOz2fYqaa2dLVaAqhP/bWf
	 c8U1p+kBMGpGUKLCA0BcydPO1F44kr9DmP7ia5ZIT8nYUGM0HO6Y2S/VFZV0NMoazO
	 N6do1DDyLvKpn+zT7XUNbOYi5FYqciSf5Qww5hyv9sbstCjq8Kpx+nftUL4DTDci3h
	 LkilcBnx+kxtWP44AcUUmxIQ0S5Xfg+sZk4AbmYyj1Yo/vgare16ZQX36v3WMWQvLK
	 OJCZOMcvEdkwbtocPcjdHodUlxuVlrlRTwYvk8Phca0EPNtViwJ65JhHzaYeCEm2TT
	 vz16GGzWBZj3w==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 1/5] pinctrl: berlin: use u16 instead of u8 for the offset
Date: Fri, 11 Dec 2026 01:06:22 +0800
Message-ID: <20261210170630.7887-2-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210170630.7887-1-jszhang@kernel.org>
References: <20261210170630.7887-1-jszhang@kernel.org>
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

The u8 may not be enough for newer Synaptics SoCs.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/pinctrl/berlin/berlin.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/berlin.h
index 231aab61d415..7e7096842eda 100644
--- a/drivers/pinctrl/berlin/berlin.h
+++ b/drivers/pinctrl/berlin/berlin.h
@@ -17,7 +17,7 @@ struct berlin_desc_function {
 
 struct berlin_desc_group {
 	const char			*name;
-	u8				offset;
+	u16				offset;
 	u8				bit_width;
 	u8				lsb;
 	struct berlin_desc_function	*functions;
-- 
2.55.0

