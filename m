Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747131;
	b=u3e6Ttyz2CRZ5lQYp1UmBoh8rRGAPEe9AWrd23PPbPyLtgDA+LEbwlJwREHXCkKPw2Gr
	 WYD7er3pCRYfuwkSXBjkj+Dak6iVuXQ2MXx+/Gvn3NpHsTQHtz6/cBlSHFz/xBex4Wsdg
	 n+qFk254nBSnJZQYMfGoQ0mWAuWeSAbwk1Q1KeoAGmtUUvon6VjtZ9Y7jj2CoPPMOcwY4
	 28qiDDYvokza3bje335NqOvX7lcggI87AOkvoVwTnzWKJOSjgUiDmuakhx+NO7MmPw5Gu
	 uChlrhDK1nGHEJIgLWtgVjjJ4silQCNg65LDz8JOai0PbxhNzhnht3+2JONhidTtySQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747131;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5xt89KRKySbHb2VG9y1NESy4R+RiqjNvoKsk9rYpBpM=;
	b=TTYhDpC/MJEI7qP6Nx2+6kMhJkiUvEt6+PhegDzQidxXAjaOQ3k4OAhtnFLNgZy/v5e7
	 NXXwFcEWzqMdRjqi/vYKO+94BwzKROlrsKkAq9uFhFqTgqZcRHF9rbC8hXzNCQzfc7HZ9
	 ELVjQo3N8QYTj2SV3sF3uq6m75JlCxpDsCnXjLrlnGs/rVfjqOOWzmhWpIUZCqCQ4lff0
	 /ZA2zNpYiOYRaxxNdzUOuvhCH2+c2Vviiz8kOOkRChISqpKVR/r/mngRttx4jMkXv/Zkn
	 RIpP2c9FflDaeoBzDLqDRULgHC8Uj6optSJK/2RfII1Qurn+/cwcrErRreFdk11Vdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="nNhO/os1";
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC45A606A31A;
	Sun, 20 Dec 2026 06:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC45A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=nNhO/os1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747100; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5xt89KRKySbHb2VG9y1NESy4R+RiqjNvoKsk9rYpBpM=;
	b=nNhO/os15fx5Ld3l7rZpPR5ia7HqGOk8Sq/1hbjA0YZRWgcVd/xBRm+K8dg++tCbCnL7c3hvGn2oFwvmbmTTjUU3pz/7oyQelXbqNsmOtYXsMLrX24n5S28G5AgOnruYjj+vwbeq9rae2giOHC0eMb/chyeueNVgEMl3+e+B8Tg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09085422|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00407674-0.00124947-0.994674;FP=17315198375742559911|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kS0wNTr_1797747099;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS0wNTr_1797747099 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:11:39 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: ma35: check the pins of a group before building its maps
Date: Sun, 20 Dec 2026 14:11:38 +0800
Message-ID: <20261220061138.1715583-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

ma35_pinctrl_dt_node_to_map_func() turns the pins of a group into
configuration maps:

    for (i = 0; i < grp->grp.npins; i++) {
            new_map[i].type = PIN_MAP_TYPE_CONFIGS_PIN;
            new_map[i].data.configs.group_or_pin =
                    pin_get_name(pctldev, grp->grp.pins[i]);

The pin numbers come from the device tree through the group parser and
are not checked against the pin space of the controller. pin_get_name()
returns NULL for a number that is not registered by this controller, and
the NULL is stored as the pin name of the config map. The pinctrl core
rejects such maps at registration time (pinconf_validate_map()), so the
state fails to register with a generic message instead of identifying
the bad pin. Validate the pins before the maps are built and report the
offending pin number.

Fixes: f805e356313b ("pinctrl: nuvoton: Add ma35d1 pinctrl and GPIO driver")
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
index dafa85c105a1..6e1102f9b486 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
@@ -201,6 +201,14 @@ static int ma35_pinctrl_dt_node_to_map_func(struct pinctrl_dev *pctldev,
 		return -EINVAL;
 	}
 
+	for (i = 0; i < grp->grp.npins; i++) {
+		if (!pin_get_name(pctldev, grp->grp.pins[i])) {
+			dev_err(npctl->dev, "pin %u of group %s has no name\n",
+				grp->grp.pins[i], np->name);
+			return -EINVAL;
+		}
+	}
+
 	map_num += grp->grp.npins;
 	new_map = kzalloc_objs(*new_map, map_num);
 	if (!new_map)
-- 
2.50.1

