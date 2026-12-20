Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.90.198.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747098;
	b=YzZbCpVAA2sMcM1CJtu08upxeYoASYPlOxFfRHXrgTNg5PS3rCV1ND1xXxTIkamEoXwl
	 ctorwAv+ViWqL0XRpFcnrQq9B1Lt1pkefWrcUEyl9vIf4q7AlZ2j6DgmDCDl41XaSEkuM
	 s6vx26sMg8slS/1mzMrtn6nBG4N2/M5z/p+TfG8jZQThaysdRkBAefVh6DeYSygQxqk5M
	 T5ZvD0JCdTM137kgn1nbxXLdN/4PsqfZJ8Ut5m/pn1Wbai6hJGc9xCvJ+bN91AyYiZYpe
	 REy57uldMe/SIj/O/Wb1f6B80LF7cWgczTJH9IFFihSZ6rc8CAUhbvkDj2bKS614JrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747098;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gaZkFzOJjo2c6KjOtoPSGNPkPi2zx7PlD9plTJQWKEI=;
	b=CMfykK2UDhIRn2o73RZ24Icw8qPiJ2CMc0EK64Y3wl55wANsQjfRqSdB2Zcmhtc2bWv0
	 yPdTvHSAEgQ952B7xLpygeeXgixJGFKTgBmGWuB1qO+dULYXGx1RIKpgPcVT9NvQ/IlVg
	 hf3/WPt0kQddLFRGUSGJqjqqPJhV8w0fzHBbBGsOJIj3ZwInb8d0/bPPp9Y9xq8fbL/qy
	 ptW/gP/4qTHWgbsVxUqM6/J3Y+ZcPEOz0FCsMQ0OA1N1+BoDOhbU3YPY4oCup6Mqmxz5k
	 9w/X9cvgN5l3HR5d8/WcGfis7S+3kMOn3qGrMx4N5+fGYHQqCOlUdmjODwM8V8i4vWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="fIZZ/y6D";
	arc=none smtp.remote-ip=47.90.198.27
Received: from out198-27.us.a.mail.aliyun.com (out198-27.us.a.mail.aliyun.com [47.90.198.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BE3606A31A;
	Sun, 20 Dec 2026 06:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=fIZZ/y6D
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747077; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=gaZkFzOJjo2c6KjOtoPSGNPkPi2zx7PlD9plTJQWKEI=;
	b=fIZZ/y6DTGZKNh5lbX5HcF0ttgeLLj3D1z3iYl4JGErI33VmVPjrq71eOEoNmoyuJmSLCYpMVXX2MtS/w5bB8uhaHYDu6xvQJfEH2+wJeGuKCvYdf2CTOOgkP42iCnzI2PBJwohv/DzZfu21t+C7QzspzF3RUIAVGbyX+q0tEEU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08442447|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0102101-0.00403812-0.985752;FP=16744094977222399719|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kS1cKdl_1797747076;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS1cKdl_1797747076 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:11:16 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: nomadik: do not build a map for a pin without a name
Date: Sun, 20 Dec 2026 14:11:16 +0800
Message-ID: <20261220061116.1712013-1-liuc63@xiaopeng.com>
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

nmk_pinctrl_dt_subnode_to_map() looks up the name of every entry of the
pins property and stores the result in the map:

    of_property_for_each_string(np, "pins", prop, pin) {
            gpio_name = nmk_find_pin_name(pctldev, pin);

            ret = nmk_dt_add_map_configs(map, reserved_maps,
                                         num_maps,
                                         gpio_name, &configs, 1);

nmk_find_pin_name() returns NULL when the property does not name a pin
of this SoC, and that NULL is recorded as the pin name of the map. The
pinctrl core later rejects such a map in pinconf_validate_map() with a
generic 'no group/pin given' message, so the whole state fails to
register without identifying the offending pin. Fail the subnode early
with a descriptive error instead.

Fixes: e32af8894588 ("pinctrl/nomadik: add device tree support")
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/pinctrl/nomadik/pinctrl-nomadik.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pinctrl/nomadik/pinctrl-nomadik.c b/drivers/pinctrl/nomadik/pinctrl-nomadik.c
index db0311b14132..fc927b14029b 100644
--- a/drivers/pinctrl/nomadik/pinctrl-nomadik.c
+++ b/drivers/pinctrl/nomadik/pinctrl-nomadik.c
@@ -795,6 +795,11 @@ static int nmk_pinctrl_dt_subnode_to_map(struct pinctrl_dev *pctldev,
 
 		of_property_for_each_string(np, "pins", prop, pin) {
 			gpio_name = nmk_find_pin_name(pctldev, pin);
+			if (!gpio_name) {
+				dev_err(pctldev->dev, "unknown pin %s\n", pin);
+				ret = -EINVAL;
+				goto exit;
+			}
 
 			ret = nmk_dt_add_map_configs(map, reserved_maps,
 						     num_maps,
-- 
2.50.1

