Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798120250;
	b=CCkwTQiLvkH5eRTofM0IGa1eYqSavsUw8lk8pPiHFBUHVGHjISGfsMUdYniMQwKmPGJd
	 AIV26QAvpGJZCS9hFvFcn4G2gIoe53do6enWaTLxZ1unW2NshOsQn5tY6/HnxGaige57a
	 JStuiGb3iR7e7pPQsJzQ4oVkeeotdW1H2BOEMs9Z3QqOtr8Byfs+glttgxKb+FrHptplT
	 cjJWCR6fsV0r1SnbcXP6IhUCC40zdRsOPcmbXiaGD3I3PvCPCTMOjHXPcYN7FD8AioxF7
	 nNfDKzY8weqAroEB0us51pfvajezlqgCLtENy5G5uXye6Fw9YUYXmC8QjU6UQUiJsUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120250;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=31IPmZuahEMR+KXZT0h51+dmNxcF5sx6635aXbfUSWk=;
	b=1waxSaZ0Dhlc+f//IkgYJZNXeqqDGdIin5juSubaqDyn2QjmyIamXE5CPMAcPmztSqVk
	 XCANguun5/RDa6WldsrkMCBrLN5sZRuIldm8Bx0ogxXjKskP7fMpg0/vXezY1LEoDVzY2
	 JyVdXkgLNVkf0kO7mGkiUV+NgUnChzA1MiUAXuhWSY7Rc3gr94xbv50viY2Qzk4BV27zb
	 EgOrOUSIq/sc8GYksPbpajjo+SGONffhSvTdI9CnlKlEgDTU+vfYvxUOpax5CSqAHROhl
	 XSdhr1MCzovy2G0oJsRb35vOS2OSufUGG74/T2kZBnw7w4W+4FAvyHKe6eaK4aQa8Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=K5HD1Irz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.53
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010053.outbound.protection.outlook.com [52.101.228.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B161E606A333;
	Thu, 24 Dec 2026 13:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B161E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=K5HD1Irz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Of8AywHhK358yXF2dGSTBP8fPODpmYWdCyKyVCeCqBCGXDzky4NxeV7eiE+cgQ5L+6PH/2IxsGIGC8k8WwjvIR+ceEwCF5cqUkM8RC/OFIn13ZRhcRiEv6mt37QhXsaWLNAZeslLrt9xhoYiDzsum3jHcI220IHVWPRlrBNoP/aRJGDuo0XT/HeZJNJaTk4crXmBJu1g/o9zEuEPJ3qEo5MV0RJ/99z1jQd72AluZZCAZ+iilUGhjYMog6BGxh8LZmVLgeKdOeN1ZON7OHJ+NSYsYf3t+/Hneoh8OOxG8mOHRP060yLFrF6f/PABZM7EVDNmzml4P1T+YD40g+8Q3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=31IPmZuahEMR+KXZT0h51+dmNxcF5sx6635aXbfUSWk=;
 b=ubzEhSjsxrlP1syJn4OQFpdWGoV4RGat77Ok4W3Mzq4CK2ORuiLdAKE5eBXOxCy0LRvenf0kulp/1GwtLrYwF2sS9iQrH0nuptTMDkYjHiZpZO+KJsIjdqxA/ObiM8Q8Mbmi44LkeAawRd3pBD5uxBrhh3Q8Sh0fFwE3MOKw2wKu4FrZNSQmb1xQa83Fl7IaQryN92/lFWRzcdYL0uRm0f4d6IElhRSQUHoKww59CkH5jS+tfElKqbRuaPcngmTr+SVicDrKteZZyOkyVetOF1+1Nk4zOvaTrnVr+SmaOV1p3Gf7HtW1zQggxlDt5EtNCBf0LUosBwSh3lchyPBP7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=31IPmZuahEMR+KXZT0h51+dmNxcF5sx6635aXbfUSWk=;
 b=K5HD1Irz5CsO0pZ/upXF5lVqk042THq6HSiOGue+4LUdaoerpYfN9Yl1yGY2D9VfWjxB+6U7jkQ3oNiM5C1KDmJnyCtR834NuRZ517BVJw4UK9K6Kfu7M+nc71p+SeUH5cZ+dyJJD0MbP9nWyRUFfQB+cesY/lKst1HX66KgcdY=
Received: from TYZPR03CA0014.apcprd03.prod.outlook.com (2603:1096:405:1d1::15)
 by TY4PR01MB14163.jpnprd01.prod.outlook.com (2603:1096:405:20a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 13:50:43 +0000
Received: from TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:1d1:cafe::90) by TYZPR03CA0014.outlook.office365.com
 (2603:1096:405:1d1::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.5 via Frontend Transport; Thu, 24
 Dec 2026 13:50:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005023.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Thu, 24 Dec 2026 13:50:42 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (unknown [10.24.8.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id CC88F3000240;
	Thu, 24 Dec 2026 22:50:40 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: geert+renesas@glider.be,
	linusw@kernel.org
Cc: claudiu.beznea.uj@bp.renesas.com,
	biju.das.jz@bp.renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: renesas: rzg2l: Do not cache shared power source
Date: Thu, 24 Dec 2026 13:50:39 +0000
Message-ID: <20261224135039.86458-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005023:EE_|TY4PR01MB14163:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e010de9a-dc57-4919-2053-08df61c4e734
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|261223233116899003|1800799024|11063799006|56012099006|6133799003|3023799007|18002099003|260925021311599003|260925022911599003|261022105027099003|261026140227099003|260925021911599003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	C939eXSw33jga5l8F+HExlnPwSReyKT4mwtkUxY6fbb1vQFVC/cARYdN0GpocOWbbNLDdDIFILa01xl1Tw7vDEcizLXOhxCb9ko35M8PP0htGxfx6jYIesFT024dZHR5pdE4SnzDT56xnyjUsqeNspuzdz5x4SKyyE7mD8snC/AkeNP1Rmdysa+k+/uNslzrheBXXui8qiAyp35dcDDgHn7H2kyaE9IPGPLh5/LavJ7oWnFs+hdYnT5FUOrwDr2Dl1FYGqMjrszBCG3vXxq4aKLurWlD6UeZSWgiJQEQVq6E4VgGHHAsRI6+r4+dQnsI6AOXXHLu0rtkDo6f5C7WcZLohnzEAauKcJmg2aJloOFUIaElGQrQylUNnuKkaoAb5dG/1iaDTQne+74bGQ0TftaZHTrm9XxS1so82Ui5iACNmVFclqqNgDlZ/bmpvISgJrVF4hZStWTRuFAQA88FyAU5PooZQ0INCvzUEnn1cGBO8yjR16Souk4ibmrEYnBZkAfINFyOiAPb11o5fTLIOtQsucawMVoYfU0jxHFRkCUTanEM5dXbWNWEo/ruPeJzyDeEsMylhR4gmUkmLUeFBOwBAQ1UqM0LIUk3k1yocyT5CQF9vX2LnDrym/CAaAbu7RomXRteudqNJn1Idk1DW4+IMGO4JQr2L6oEPQpJIwjoKmTxmLbVqWGF00iLkZlNq6WPseJfSGOgQdoqk8bRAg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(261223233116899003)(1800799024)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(260925021311599003)(260925022911599003)(261022105027099003)(261026140227099003)(260925021911599003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aUpSFHmnAa37aFXM0fHyMNE9pRZ7tFb5riF8qUvdZ7yRU/2aCW2Zka+f3g2TuExwAlX+PBGHAxBSEcvZLaeK6JB74LSPxjgUsQYLkgENtXiuuuUbwKzzmH5JHwnUGMFIy0jECXK31U1FtuhR7S1a7G0ETm1w8HAXxBlVP/YENdLMKComB3cFqIg8l+mtLtXMTC/smBnfVf6HTWg7TAx2ZBco63TRSO3jMhlEC++ctLufjjDhAyzxyJIG0y4kJ0yPM81mYn3wA73+/cXwZMnp+/UaGhkctiBGdmc3PoB4F3oFTcyBnBYOc266v9bGgDQteOVaOTg9w71r2oQMWNKZWAyRZ/rGRPqEgIVngKwTF0DKSEyf++I4uZkKu4X7Jk8XQuAx+FGobD318L7aZARUZpgqMNooRDvxuBeZGcAsgOQcRsvICRqg6h+mdIzmiO0k
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 13:50:42.9831
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e010de9a-dc57-4919-2053-08df61c4e734
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB14163

Several pins can share one power source selector. On RZ/G3L, for example,
one bit in the OTHER_POC register covers ports P5 to P8 and PK, and pins
PG6 and PG7. The driver caches the power source per pin, but
rzg2l_set_power_source() updates the cache of the requested pin only. The
other pins on the same selector keep the value read at probe.

rzg2l_pinctrl_pinconf_set() then uses the stale value and:
  - skips a power source request that matches the stale value, although
    the selector now has a different value,
  - looks up the drive strength in the table of the wrong power source.

This was seen on the RZ/G3L SMARC EVK. RSCI2 and RSCI3 switch the shared
selector to 1.8V. A later request for 7000uA on PK0, valid at 1.8V only,
is checked against the 3.3V table and fails:

  pin_config_set op failed for pin 160

The drive strength cache has a similar problem. The register value for a
given drive strength depends on the power source, but a request for the
same drive strength is skipped even if the power source has changed.

On the same board, 8000uA was set on PK1 at 3.3V and requested again after
the switch to 1.8V. The second request was skipped without an error and
the pin read back as 9000uA. With this change it reads back as 8000uA.

Read the power source from the hardware when the drive strength is set, as
rzg2l_pinctrl_pinconf_get() already does, and always apply the requested
power source and drive strength. Keep the cached power source only for
pins that have no register for it.

Fixes: ae5b425faf10 ("pinctrl: renesas: rzg2l: Add support for different DS values on different groups")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---

Hi,

Tested on the RZ/G3L SMARC EVK with next-20261221. A small test DT (not
part of this patch) sets drive-strength-microamp on PK0 and PK1, without a
power-source, from a gpio-keys node that probes after RSCI2 and RSCI3. The
DTB is the same on both kernels:

                              without patch   with patch
  PK0, 7000uA at 1.8V         refused         7000uA
  PK1, 8000uA, 3.3V to 1.8V   9000uA          8000uA

I also compared the pinctrl debugfs files with and without the patch on
RZ/G2L, RZ/G2LC, RZ/G2UL, RZ/V2L, RZ/G3S, RZ/G3L, RZ/G3E, RZ/V2H and
RZ/V2N boards. The pin settings are the same. In some runs only the order
of the groups and functions differs.

No in-tree DT is known to trigger the bug, because the RZ/G3S and RZ/G3L
groups that set drive-strength-microamp also set power-source. A new group
should do the same. Otherwise the result still depends on which driver
probes first.

Thanks,
Ramesh

 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 42 +++++++++++--------------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index ca2f36c46c39..4710f8979d96 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -376,12 +376,10 @@ struct rzg2l_pinctrl_data {
 
 /**
  * struct rzg2l_pinctrl_pin_settings - pin data
- * @power_source: power source
- * @drive_strength_ua: drive strength (in micro amps)
+ * @power_source: power source, only for pins without a power source register
  */
 struct rzg2l_pinctrl_pin_settings {
 	u16 power_source;
-	u16 drive_strength_ua;
 };
 
 /**
@@ -1295,8 +1293,6 @@ static int rzg2l_set_power_source(struct rzg2l_pinctrl *pctrl, u32 pin, u32 caps
 		writeb(tmp, pctrl->base + offset);
 	}
 
-	pctrl->settings[pin].power_source = ps;
-
 	return 0;
 }
 
@@ -1755,7 +1751,7 @@ static int rzg2l_pinctrl_pinconf_set(struct pinctrl_dev *pctldev,
 	struct rzg2l_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	const struct pinctrl_pin_desc *pin = &pctrl->desc.pins[_pin];
 	const struct rzg2l_hwcfg *hwcfg = pctrl->data->hwcfg;
-	struct rzg2l_pinctrl_pin_settings settings = pctrl->settings[_pin];
+	int power_source = -1, drive_strength_ua = -1;
 	u64 *pin_data = pin->drv_data;
 	unsigned int i, arg, index;
 	u32 off, param;
@@ -1797,7 +1793,7 @@ static int rzg2l_pinctrl_pinconf_set(struct pinctrl_dev *pctldev,
 			break;
 
 		case PIN_CONFIG_POWER_SOURCE:
-			settings.power_source = arg;
+			power_source = arg;
 			break;
 
 		case PIN_CONFIG_SLEW_RATE:
@@ -1840,7 +1836,7 @@ static int rzg2l_pinctrl_pinconf_set(struct pinctrl_dev *pctldev,
 			    !hwcfg->drive_strength_ua)
 				return -EINVAL;
 
-			settings.drive_strength_ua = arg;
+			drive_strength_ua = arg;
 			break;
 
 		case PIN_CONFIG_OUTPUT_IMPEDANCE_OHMS:
@@ -1888,38 +1884,42 @@ static int rzg2l_pinctrl_pinconf_set(struct pinctrl_dev *pctldev,
 	}
 
 	/* Apply power source. */
-	if (settings.power_source != pctrl->settings[_pin].power_source) {
-		if (!rzg2l_ps_to_desc(settings.power_source, cfg))
+	if (power_source >= 0) {
+		if (!rzg2l_ps_to_desc(power_source, cfg))
 			return -EINVAL;
 
-		/* Apply power source. */
-		ret = rzg2l_set_power_source(pctrl, _pin, cfg, settings.power_source);
+		ret = rzg2l_set_power_source(pctrl, _pin, cfg, power_source);
 		if (ret)
 			return ret;
 	}
 
 	/* Apply drive strength. */
-	if (settings.drive_strength_ua != pctrl->settings[_pin].drive_strength_ua) {
+	if (drive_strength_ua >= 0) {
 		enum rzg2l_iolh_index iolh_idx;
 		int val;
 
-		iolh_idx = rzg2l_ps_to_iolh_idx(settings.power_source, cfg);
+		/* Another pin may have changed a shared power source. */
+		ret = rzg2l_get_power_source(pctrl, _pin, cfg);
+		if (ret < 0)
+			return ret;
+
+		iolh_idx = rzg2l_ps_to_iolh_idx(ret, cfg);
 		if (iolh_idx == RZG2L_IOLH_IDX_NA)
 			return -EINVAL;
 
 		ret = rzg2l_ds_is_supported(pctrl, cfg, iolh_idx,
-					    settings.drive_strength_ua);
+					    drive_strength_ua);
 		if (!ret)
 			return -EINVAL;
 
 		/* Get register value for this PS/DS tuple. */
-		val = rzg2l_iolh_ua_to_val(hwcfg, cfg, iolh_idx, settings.drive_strength_ua);
+		val = rzg2l_iolh_ua_to_val(hwcfg, cfg, iolh_idx,
+					   drive_strength_ua);
 		if (val < 0)
 			return val;
 
 		/* Apply drive strength. */
 		rzg2l_rmw_pin_config(pctrl, IOLH(off), bit, IOLH_MASK, val);
-		pctrl->settings[_pin].drive_strength_ua = settings.drive_strength_ua;
 	}
 
 	return 0;
@@ -3438,14 +3438,8 @@ static int rzg2l_pinctrl_register(struct rzg2l_pinctrl *pctrl)
 		return -ENOMEM;
 
 	for (i = 0; hwcfg->drive_strength_ua && i < pctrl->desc.npins; i++) {
-		if (pin_data[i] & PIN_CFG_SOFT_PS) {
+		if (pin_data[i] & PIN_CFG_SOFT_PS)
 			pctrl->settings[i].power_source = 3300;
-		} else {
-			ret = rzg2l_get_power_source(pctrl, i, pin_data[i]);
-			if (ret < 0)
-				continue;
-			pctrl->settings[i].power_source = ret;
-		}
 	}
 
 	ret = rzg2l_pinctrl_reg_cache_alloc(pctrl);

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0

