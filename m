Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959872;
	b=z3214AUY7meV4thvnGqg2/4Ayy3LXVsvR8xQpGsC2t11vosRvCImnOnAlVlOoQHvOl/r
	 kLp/Xweto6VKinknodLRIxCCR+38BCTQiihwNcCifWjMrn3KkRqfg2/HUugnYtrT3DvU/
	 2Gor5zWSjZh5ohI1rfMBiI5M9mWAyNfArr5DBn6h4tgjJKDvTI+jG+Ec4NO+j65v3h8rp
	 9O5iP5Yoc1ih2b/RXG/sH+UXJu2L4ckHaX3kPUREhghVWXQGVpF5zR7LI+MtWl/RQbmei
	 PUuPgvbHwrN9klKXt6eOqjXe3v7uWE8czl40/OJn6wCaeircyWYKtg93MjG9L6XwEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959872;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AfPfqwJmE+VxJR2DMrYNC4c/MYRmftOC6M9e9JelxwI=;
	b=DI1KkBO3eTsQ+LRqE0+V1SoGEpCw3k4QzSsZXOLyJRGFgTFbTr4iVrDmM04A4lYi9TSn
	 RrhqG/8ej/LtZvLNoXX3s+fBjDXZMZZd0bv1xLMwqkJf/9D5TNFNpBnkNhzb4plVhkDP/
	 Vt31jYXdfMzzxBCu9eww6+o3IpgNlafKIUsaNUyW7Cbmhzdkuf1x1p81na3XKe961z3kv
	 +6DbGIRaK8ODA/C7DJladMnV6LfczsIHTxBFuZuxrON8vHz5BEAa/43k3NCKg7BRm5/lF
	 RekOQM00agrssWl4iSS6/vAerooiZjImduV6qQvhUhT9fPlX2O9+XIcIzn7CmNmnn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UB0V0ktO;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA696606A323;
	Sun, 29 Nov 2026 13:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA696606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UB0V0ktO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959867; bh=AfPfqwJmE+VxJR2DMrYNC4c/MYRmftOC6M9e9JelxwI=;
	h=From:To:Cc:Subject:Date;
	b=UB0V0ktO8PZj+ASeeZZn8FA/gLI35+/5XcdgL8dBRstFchHfT94t3wL6GNrZsVb/V
	 peOnwsTdWAQXjT9zQHM4XQZ8ntnILl4lgsb3vDi+t0n/6qm7Z0XWcccgZ40yEbrInb
	 C5JypG9tOcBHMRWpRGepHZzO1Sh3IbCR4TNmqAmI=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id B17260F5; Sun, 29 Nov 2026 21:44:23 +0800
X-QQ-mid: xmsmtpt1795959863te9fxb9az
Message-ID: <tencent_99826EAE931660C42F52657EFD51112EA406@qq.com>
X-QQ-XMAILINFO: OW+Aa38L0qVBK7nFk8NFxZxYVjfPCRwB0WcnV1AeANYt7R8ZcColENu+njMn18
	 5W017BkxMbVOCamP971swYFYFCcDsSPW1QkQh9wiHn7FmumOyi5QStK+GVgvEKalOae5hM3C1HxQ
	 htXPtJzVXM5CLT1ls9CM/A9aMx8h/EO/I3ekuMp42gi5fl4SEVN7pH/8TlIHBHOra3YUG7YlQGUt
	 lPt7FuN1edY5GlC04bASZLz64aVr5DjPAVSwscnVL1U+/e3Q5DGuBShfG+LHQsyP/XV21HM6wY+k
	 2EYpcd6GVFCTjT607KFcOSCuWZNfxJMFeLaIZmvzQF9uZ01BIBw+pxVMdG0nN/epQVImXw4Aav80
	 ZXK9eJvC/6y0TKs2lr1L6lev4cKmtbyRj0LSLeRP0gadJk9MzGlM9fHd9nXnVygH8rwsauCcNV/d
	 mZBUn/A+dvfdxLCJgcBGT1aZpNnEplzF7y0WFYr8tKZ5ujlbEdtNPzR5RqUxRrgYNd/mG/7Q9EUU
	 bI+rhbvLbJ4MdyIYmIfjLYtcjcQXhlKD0VE4elXEcZtMm4BsKGWrIOfZOPRa8O4CWT9ZvT6EzYJh
	 qEzNKhesGBDNXefFVNP9GBhFhW0sLRA57DnbLjD1lz/kM+tPQ0yzY3SGr5F3A4WUpd3I7Mett012
	 IWi1me1xQJadX96mo4kxVjzKvzAPGIse7Bx7gpSvaahhPCC4bZUZGrll2uAwnBWtJJoMkhx57VWF
	 ctRL2g9nhzK+lx9Ih+58nBG8kld2hF8BPY6WTQcVQ1Y3DnIw7iZHU9aqDhZrm4Lu2rJbmmgy8/Go
	 wKAxI41Q6quVR4+AzBVLbzHvd6qqaM59N35VNp5XrkGIGylpsyc7yJXxw3hK2Ek1+ABVBxF5VBFZ
	 pIENzJo9Nvw7PTtQrnnU8nW92MD3AlcxIKh8LzPekH/DigHt7YYZGbzSDmgLmlrrHy7Ak4puUGzZ
	 GoKmNBNBNebTb0ylzITW5POgoLt9UPK8Em/YExTXeO5CEs1JS1Ni3Nb07Lz3Y7alOuR6IC0N46fG
	 scyZ+k5UsO9JwP6VRR8fZ6aJ4x25IAGCcW2PmQNQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jiawen Liu <1298662399@qq.com>
To: David Rhodes <david.rhodes@cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-sound@vger.kernel.org,
	patches@opensource.cirrus.com,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: cs42l43: fail probe if runtime PM setup fails
Date: Sun, 29 Nov 2026 17:44:22 +0400
X-OQ-MSGID: <20261129134422.1568227-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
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

cs42l43_pin_probe() ignored a failure from devm_pm_runtime_enable(). The
helper rolls runtime PM back when action registration fails, but the
probe could still register pinctrl and GPIO providers that require
runtime resume for hardware access.

Propagate the setup error before requesting runtime idle and registering
either provider.

Fixes: d5282a539297 ("pinctrl: cs42l43: Add support for the cs42l43")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/pinctrl/cirrus/pinctrl-cs42l43.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
index a1c839b355578..71fc493de83e2 100644
--- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
+++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
@@ -585,7 +585,10 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 
 	device_set_node(priv->dev, fwnode);
 
-	devm_pm_runtime_enable(priv->dev);
+	ret = devm_pm_runtime_enable(priv->dev);
+	if (ret)
+		return dev_err_probe(priv->dev, ret,
+				     "Failed to enable runtime PM\n");
 	pm_runtime_idle(priv->dev);
 
 	pctldev = devm_pinctrl_register(priv->dev, &cs42l43_pin_desc, priv);
-- 
2.34.1

