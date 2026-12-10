Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923620;
	b=CN73F8KcAr1VwFITDpw4Nyanfe7aw/IV9MILIQBoDgoqq8GSdqZZEebZj3WOV7oqJzIy
	 NI/zt/wK3cWm07y4XZ5Gww+Mr97Z9FoLkvfKHeTl4bGujCpD1dKQdrxym7imEwAeiv6+G
	 Tju096vEabtcEpR9ejOhT4epAIKhTuiPtjA8BqGw6/Ftifw3PEeaaw7fvbNy6uR1MDI5j
	 T2A6rw9lEMoZW3522B70nYNkGMLNt/31yrYOMODL4gddjafiUqGmczdD+BnOKLWOWYT0P
	 NJTi1FnPH+yjGSpbsMgrm5pKYyC2gpZRkfQQuA2XOzPwbWdA6C+zNzdzauFWqKt0/ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HF6mgCWMavokDr++TjRs67dUn1+66jgzPsz+3EiqmIE=;
	b=o/Z9MZLXC9qTKThkTquyCFOyXLhm+3VomLIFTGbFH3v8KWzNeB1hM9voAkyU4MDn0E9O
	 lLMPu7u/SUZCzrtqa0aKElsqVf5sHOBTpo5h+YS5idTW7aCmIXmzy2yIMhlrc7hnml7Wr
	 L8XlgZtSd2SdYp9yQDkG2SIdMblsqRC5GjDJ3O7FReC3amV4pbrinZyGl1Ym3U2ZmpO2H
	 UcTANpKD+99tTkmJ9/mHm+mpO/G5bb+ce+jmg1Xbx3279JIx0X/pC2D9eNk5FHuNBQH1n
	 YBIMv+JKwQBzbmFLrkBH6zFKQnjU4Egn2U+I8SAUxx7jBUx7/2kguE71KBvccWf0sbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkPNdvhm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1185A606A69C;
	Thu, 10 Dec 2026 17:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkPNdvhm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0780E1F00936;
	Thu, 10 Dec 2026 17:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923619;
	bh=HF6mgCWMavokDr++TjRs67dUn1+66jgzPsz+3EiqmIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OkPNdvhm8q90buONAgiUkGZi8/J1sYpGEoYg5LjDQjaTUNU0QaE2LCQV3yO3p8MR1
	 nIvcc0u+k/lkUTMDVLIPU6uCfi51bGTRd8GbWk1/C55vQUo68CqwwTcD+oefg5JqZG
	 10LUYD3y/atxWBRQ94pzNE+f5EMHNoOMAsG+B+TVCe6j+F3GEohvIntOC1RzvaLoCZ
	 G3UK3ge40K1vRnsgeodePs9l/B+a7uBkpwnup1KsjUNtvhB2daZKHGMG+vKBgbckPe
	 q7mevNz7hYmnkRwJFZqHHB0lvwdAgNlGVmSk66XDSBBrAH8jHlWupRKaqM0DAECpJS
	 JcLLAOluxGgVg==
From: Jisheng Zhang <jszhang@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 4/5] pinctrl: berlin: link consumers to their controller
Date: Fri, 11 Dec 2026 01:06:25 +0800
Message-ID: <20261210170630.7887-5-jszhang@kernel.org>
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

The Berlin drivers describe mux groups without registering individual
pins, so pinmux does not acquire module references through
pin_request(). For MFD-created controllers sharing their parent's
firmware node, fw_devlink also cannot establish the required dependency
on the child pinctrl device.

As a result, unbinding the controller or unloading its SoC driver can
release the pinctrl device and module-owned group data while consumers
remain bound with references to them.

Enable link_consumers so the pinctrl core creates managed device links
from consumers to their controller. The driver core then unbinds linked
consumers before releasing the controller's resources.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 drivers/pinctrl/berlin/berlin.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/berlin/berlin.c b/drivers/pinctrl/berlin/berlin.c
index e6fd2092b29b..27b401e0c7f1 100644
--- a/drivers/pinctrl/berlin/berlin.c
+++ b/drivers/pinctrl/berlin/berlin.c
@@ -453,6 +453,7 @@ static const struct pinctrl_desc berlin_pctrl_desc = {
 	.pmxops		= &berlin_pinmux_ops,
 	.confops	= &berlin_confops,
 	.owner		= THIS_MODULE,
+	.link_consumers	= true,
 };
 
 int berlin_pinctrl_probe_regmap(struct platform_device *pdev,
-- 
2.55.0

