Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531295;
	b=0vx0FUxzKlk1IaWIRB2hZrqcn7/kgV1NJi4XXTtvte7pW+NhS3kFLqVDQLMMyHp3A1GA
	 b5Zru1ldjBy1TGKaa9QHzI9E52IWOcGKCJrL9Gtpd0CCYLL04abe5MoFxXM9MwujTjEbQ
	 8UPk3BzBeb6y1MYzX3eyXgxGebaFHCaZOgnnDt0JFNpz3olqt/M1jiGUkmLb+I3DxooYF
	 n80L2nmjm6iCScRuyRhIMCHh2q+o4xs8bcpiZmI2DNnmEQu5FFzgfniSsDHFSGqpfYRpW
	 9LGDuOzgh8RUEcGJin7jX6wQ01Y5a8Of6643MgCRIx4y3IkkC4rP9RvHEF2APjqB8BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531295;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TS/7mXU0DFm4j2x5PTtGcmX3JJ1nIjPA39DuXFn+1gk=;
	b=f9FN8ic64MgZyU8+Jy1/P0ZpYjGpsgAPXsg8x76A2W+QUUaD5CspiUKmwuCIbFQEy43X
	 kG/QMQrGXjYpnF/40CSOXHVJH/mewSq3Z8lWSicxLEauiok79sRMK31RF6XQNYyvKE8HT
	 hzHPnj34uGBPkrn+OvPz77Fcv9FP2um947cIqnhW90aGnFtNHOvd/NEHNryGyougnogp6
	 7Z9o/jIf4Ld2dU7LZXc/+Sl9cvVVGEEc5bUR4zjQtskhJW7CJF34LK12/phzfrKWTIcui
	 hYoini9nAnLjCqErR9xeFETJKvMsJQLvtxroWZ+itAb0FSBDwRPWl77BOT8VY9lz4Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnaRVfrP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EEA606A33F;
	Thu, 17 Dec 2026 18:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnaRVfrP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531294;
	b=XM7bsrSmVWQZMujvVusNSYgRfIW99P2nDDjipgDyMDH3C9/541yo2dtF62+p9kwyglkn
	 FLW6wqTxvHtvpGfHNmTm/+LAzpuSNASdLteQvgc33DpKWXlhorpfrfIpT+S1DmMxaaYm4
	 sH467ZxzfQkPAvYrrG+f5B8kpnfDlBNVjWPIbHJ83F9oGMmPHTCw28A9pKnDEJp7ig3fd
	 7X2VUuaMfqrYXUzadIv8yR+ch6AU8Gv3ON2FuzqyZgZrpEHAN5oJsMWkFMdaREwl3s7Wh
	 OiV1KD0sxdKjHjebuIlscu2OIECnjBfeP80jl4a7Qpa36KqBy4Klyo/Osl8gdxTTkVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531294;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TS/7mXU0DFm4j2x5PTtGcmX3JJ1nIjPA39DuXFn+1gk=;
	b=NKfSHRbsreDpDxznKmFelf/7wvAv34D2abULgPdCbNm3X67fPlNWbP5Q/EJa1a4QDiv4
	 JHVLdLr+FDWNuEn59JtPnBdvWTYrc/ujlk3GdvNRhlWQaEAtVXPMoPpH6Ajvb0AxgqUIf
	 lGAaGhOJOi5WIPKRATxQOth9qA47OuZ0DQOmKVZ46CHv19g5hkhAvLt19KCYAFZv6UPqg
	 m8VOenpZo3XokR3tnyNP49j6SBjzT974nIsEnSecYfsI+Zjcw84YozOc96HDc5Yu2APwv
	 VIPpjdMTzUfUKyFFVTVWxrV1MNKbe8j37Xg5lQcR/fW9DJkmxeJprGGHp/hEnZbW48w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2973B1F000DD;
	Thu, 17 Dec 2026 18:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531294;
	bh=TS/7mXU0DFm4j2x5PTtGcmX3JJ1nIjPA39DuXFn+1gk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HnaRVfrPpb/DeHZlWWu9RFhxTdfjqB9R8O8XGh5MSEDbzeTkuRgKEH9EBnbC2uk9C
	 O76zqjRTyJL+vFm/fgMaXR8urD/csX+fo1DpAJ2TmED2R7hqTUH7+dmZak7D+DG9xJ
	 j7AuGS8Q6zsNQFa2miB9EDUxYtjPLVh8SjqsQKw3/b3zwxR+/sODwYkwa5JxzXHFo0
	 fiKFE+wmI/ksaziU5CDW1xWkiofozD/ZBj06+oMDb7MQ6L8hRsnN5hRZ6qr1n4vYoo
	 bS3FXod7+q690nIfF3h9PbLnJJmdNILmvnW8il9yxVERY76BOecqbyPC6q52w/ZH4g
	 xvF+TfbeVVPpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF0BF411A7;
	Thu, 17 Dec 2026 18:14:53 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 03:14:54 +0900
Subject: [PATCH] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-mt7623-sort-pull-tables-v1-1-972332186dcd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJO0REr2JYlHbAMRVIpxATw
 t2tunyL/3dQTsIKt2qHxJuozFOBPVXgH24aGSUUAxlqLNkWX/nSUI06p4zLGiNm10dW5DO5YIP
 xrblCqZfEg7x/53v3t679k33+7uA4Ph876cF7AAAA
X-Change-ID: 20261218-mt7623-sort-pull-tables-e52ad1d0c809
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797531293; l=6738;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=ertVcDqpPGndjBOROeAcQAoaYHxQ7gbediBouf934P4=;
 b=L6xKyvj1WTkw27dyhZOo0uisPBoMDdQenrRPh2PvCFMrirw5EXVGCYcCWXei5PGSMrfcUQvGB
 rvOFXMZXn57AiV4wH4o7NfrAwOSlpU1rI8C2T9aOMi+7HMQ16FwC5wF
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

mtk_hw_pin_field_lookup() uses a binary search since commit 3de7deefce69
("pinctrl: mediatek: Check gpio pin number and use binary search in
mtk_hw_pin_field_lookup()"), so the tables must be sorted by pin number.
The PUPD, R0 and R1 tables of MT7623 are not, and the lookup has failed
for pins 105 to 121 since then.

mtk_pinconf_adv_pull_set() ignores the error, so the
mediatek,pull-up-adv and mediatek,pull-down-adv properties silently have
no effect on these pins.

Sort the tables. Also fix the comment of the MSDC2 pins in the PUPD
table. No entry is changed.

No device tree in the kernel uses this driver, as mt7623.dtsi binds to
the MT2701 driver. The bug was not seen on a real board.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Only compile tested.

Fixes: 3de7deefce69 ("pinctrl: mediatek: Check gpio pin number and use binary search in mtk_hw_pin_field_lookup()")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7623.c | 84 +++++++++++++++----------------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7623.c b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
index 26fa489db..c2f89729a 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7623.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
@@ -272,6 +272,20 @@ static const struct mtk_pin_field_calc mt7623_pin_tdsel_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 10, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 4, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 10, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 4, 1),
+	PIN_FIELD16(110, 110, 0xc60, 0x10, 12, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 12, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 8, 1),
@@ -284,20 +298,6 @@ static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 8, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 4, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 0, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 10, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 4, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 12, 1),
-	/* MSDC1 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 10, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 4, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 0, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 12, 1),
@@ -314,6 +314,20 @@ static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 9, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 9, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 1, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 9, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 5, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 13, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 9, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 9, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 1, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 9, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 5, 1),
+	PIN_FIELD16(110, 110, 0xc60, 0x10, 13, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 13, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 9, 1),
@@ -326,20 +340,6 @@ static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 9, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 5, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 1, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 9, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 9, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 1, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 9, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 5, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 13, 1),
-	/* MSDC2 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 9, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 9, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 1, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 9, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 5, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 13, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 1, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 13, 1),
@@ -356,6 +356,20 @@ static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 10, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 10, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 2, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 8, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 6, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 14, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 10, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 10, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 2, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 8, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 6, 1),
+	PIN_FIELD16(110, 110, 0xc60, 0x10, 14, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 14, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 10, 1),
@@ -368,20 +382,6 @@ static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 10, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 6, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 2, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 10, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 10, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 2, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 8, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 6, 1),
-	PIN_FIELD16(110, 110, 0xc60, 0x10, 14, 1),
-	/* MSDC2 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 10, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 10, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 2, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 8, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 6, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 14, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 2, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 14, 1),

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-mt7623-sort-pull-tables-e52ad1d0c809

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


