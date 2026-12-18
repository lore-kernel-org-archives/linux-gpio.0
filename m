Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562501;
	b=njzYORqynXYJRiNs6T8P+ylHtAxa/HRhW5ktl5LJIFL9kTkMinNEIfQ4qY3YL8sGK7Yr
	 NIgzxcrCu32m2pjEktstRGSW4vbcAsAVDznBYYaQs4jPea8YyueZU4UUtFqeNlP58A400
	 nTc3bRRpNF0VQjaMy72F+6AwIACqpoXunFqM707DOzCYqr78r0Vbvybdp7w0g+3Enge8C
	 03B5E+MwpPunaIqelWrqd4itOgbDyAx3s++w7MbWA7AhxcfjPN9IrSDSwLTkIE8QTooKr
	 5f8ZqPacTkrX0oItuC213+OmjI2TCTgineykv1kQ0apkyyktV8iFQQui+mD68DJvKeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562501;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=evJP352Nug+G86s0PXqj+FVIGxpBmKa1Z9AbXgDJ5GQ=;
	b=s9qcUiOO/g5h4bQK0W1iFPAurma05F88+gyC4Lh1lGtZIjoOIR/nM5fITemO1lXMjsNf
	 Dx+CPDrL4oFmt8+R/x50dyvClxBs7sO1sYVGm6MMwWqgbSU+8UrWH2J13++N3Ez79wo/T
	 8TQ5aborUnkdUC29FdqDlHkxaSbURqbwHl6cLIowLKdkaKw0w9maBWuw97F5A/X0MgvK8
	 nxdTA2BO3wd73v0LwVvLNvOuIuT2vt5ebuJba6KnOJZOUtQlSgyOFup0BfzrW3DhRYBlo
	 SYS5QcjScCw5ieKtLQNiTL/TLO0jQyToSfNZ1EfjeWFCwAxHhnntZyT55+GhfPN+xRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8XcFFxG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E946A606A337;
	Fri, 18 Dec 2026 02:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8XcFFxG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562500;
	b=grP84yJ+Wgx/J9mS+TVyJGVyA/t/3bm8MK5/E6s/UqtKC9O7zXGkUk7d5kC05fIWykJ0
	 5qxq6+okkIjR1SWdG9onniSDnlTmHtNkqdjna2vD072pYx4F2noQCFv+5kkxutUI6lnzs
	 qgAffGi4Chwm4OS+1xVfW39Ur9+UAE/luydvWUNIJBj46Ao6gGRUnQqngS84EIrl3o3sK
	 ooDi3fFwMCUluww+KDZEsYQSf1vC5BbaescZ4ZPAR2RpcD6oU82UcXf5OQ0ZI08d6i+TN
	 12eex1QkBH1222C8ZGEyYrV9EYocMzpCok2pDlST1PGt3Wy1XZc0XztG0hAOhQzUhCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=evJP352Nug+G86s0PXqj+FVIGxpBmKa1Z9AbXgDJ5GQ=;
	b=uhn8QwEUhhexsn1YS1DKu3sOC58p0+1Xwc+W9BWIz412gaVjuZQSCP82cXsi6MPuv71f
	 iTeO150OczVqw9h4OtuANvBDanXAlWZZngN6ZJVHaCEtKxw4S4hAUrW87L0NrTqktnbpn
	 Kc3f9Rvpj5qq0gLnEtoe8eX1a2FhAdzCcSK5LgT//ywTbIye00YUwQoOXvRPXmSslwKEY
	 KA1fbm+0H4zd4qQnpVU6hsqxqPUjF+CEtzYqhwMNKR4i4S+AZ8Z8c4/VVxsIw61WwlXqc
	 oOh4rpllBKaPIJEEWfzxMyAEbLZiId1w9w0qeP3fdsQeiXWdWjtgDlOdbVmg9ByMcTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1140E1F000E4;
	Fri, 18 Dec 2026 02:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562500;
	bh=evJP352Nug+G86s0PXqj+FVIGxpBmKa1Z9AbXgDJ5GQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M8XcFFxGLNLJmn28mI5wzXrgqED+zQi/TCyYJHDmij0x9wQjAeLBzdFhj8psaeknX
	 rCecbs4jwwyBtpTbl9zgAk/eLO+nytgOrgptSEGS2bOk7qoUem3ZmA6/rxxpjjQo4o
	 gmAofYPTxNF1aAWFQyrtX8pC5yvHxpB6Qd48mnw4BZdQBqfvdfTylqmhqhFW37sVdC
	 dUpWiHs+EznQlteQsWqTHPbRFwHEg+fYY+I6CEb7iHqlS0tEDTt4DDmFknuVgBhYY7
	 rUqVlBFCsK13O3RpIGHSJ8TFYhJmqiQ2t9n4bKBb0nzY+dKHXvnKLU0KjiynePasbZ
	 IWHK7tdQ5nK/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9142942652;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 11:55:01 +0900
Subject: [PATCH v2 3/3] pinctrl: mediatek: mt2701: Fix pull settings of
 some MSDC pins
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
Message-Id: <20261218-mt7623-sort-pull-tables-v2-3-c82592633af8@gmail.com>
References: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
In-Reply-To: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562498; l=2868;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=rYeyAwgi8q1Jm0u5iT/28QHHglbJAkGUZqVc+UqlQdE=;
 b=aH24O8q7UPXk9i8Z6oRdCO40jAoSPP1/BUwhuD3e+Aaoy7PBNzz7sXOAOVN6CIEY1ltjN3Bwb
 eSh5Ny24ZqDBPD+tzH8Li89JWw7MEG/psSm1571x5nOImCUNqBqn7mt
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

The pull settings of some MSDC data pins use the wrong bits:

- Pin 110 (MSDC1_DAT3) uses register 0xc60 instead of 0xd60. 0xc60 is
  RDSEL_CFG4, so setting the pull changes unrelated bits and has no
  effect on the pin.
- Pin 108 (MSDC1_DAT1) uses the bits of pin 109, with PUPD and R0
  swapped, and pin 109 (MSDC1_DAT2) uses the bits of pin 108.
- Pins 88 and 89 (MSDC2_DAT1 and DAT2) have the same problem in
  register 0xdc0.

mt7623.dtsi binds to this driver, so boards with MT7623 are affected.
SD cards still work, because all data lines get a pull-up with R1R0 set
to 10. That is the reset value of pin 110, and for the other pins the
swapped bits end up with the right values.

The MT7623 driver has the same wrong entries and is fixed by the
previous patch. The values were checked against the public MT7623N
datasheet. No MT2701 document was available.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Only compile tested.

Fixes: 148b95eea00b ("pinctrl: mediatek: Add Pinctrl/GPIO/EINT driver for mt2701")
Link: https://cdn.hackaday.io/files/1598986841076032/MT7623N_Public_Datasheet_for_Development_Board_v1.1.pdf # MT7623N datasheet, pages 208 and 212
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt2701.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt2701.c b/drivers/pinctrl/mediatek/pinctrl-mt2701.c
index 9e04f5b7c..f1af56bd5 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt2701.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt2701.c
@@ -244,15 +244,15 @@ static const struct mtk_pin_spec_pupd_set_samereg mt2701_spec_pupd[] = {
 	MTK_PIN_PUPD_SPEC_SR(105, 0xd40, 8, 9, 10),	/* ms1 cmd */
 	MTK_PIN_PUPD_SPEC_SR(106, 0xd30, 8, 9, 10),	/* ms1 clk */
 	MTK_PIN_PUPD_SPEC_SR(107, 0xd60, 0, 1, 2),	/* ms1 dat0 */
-	MTK_PIN_PUPD_SPEC_SR(108, 0xd60, 10, 9, 8),	/* ms1 dat1 */
-	MTK_PIN_PUPD_SPEC_SR(109, 0xd60, 4, 5, 6),	/* ms1 dat2 */
-	MTK_PIN_PUPD_SPEC_SR(110, 0xc60, 12, 13, 14),	/* ms1 dat3 */
+	MTK_PIN_PUPD_SPEC_SR(108, 0xd60, 4, 5, 6),	/* ms1 dat1 */
+	MTK_PIN_PUPD_SPEC_SR(109, 0xd60, 8, 9, 10),	/* ms1 dat2 */
+	MTK_PIN_PUPD_SPEC_SR(110, 0xd60, 12, 13, 14),	/* ms1 dat3 */
 
 	MTK_PIN_PUPD_SPEC_SR(85, 0xda0, 8, 9, 10),	/* ms2 cmd */
 	MTK_PIN_PUPD_SPEC_SR(86, 0xd90, 8, 9, 10),	/* ms2 clk */
 	MTK_PIN_PUPD_SPEC_SR(87, 0xdc0, 0, 1, 2),	/* ms2 dat0 */
-	MTK_PIN_PUPD_SPEC_SR(88, 0xdc0, 10, 9, 8),	/* ms2 dat1 */
-	MTK_PIN_PUPD_SPEC_SR(89, 0xdc0, 4, 5, 6),	/* ms2 dat2 */
+	MTK_PIN_PUPD_SPEC_SR(88, 0xdc0, 4, 5, 6),	/* ms2 dat1 */
+	MTK_PIN_PUPD_SPEC_SR(89, 0xdc0, 8, 9, 10),	/* ms2 dat2 */
 	MTK_PIN_PUPD_SPEC_SR(90, 0xdc0, 12, 13, 14),	/* ms2 dat3 */
 
 	MTK_PIN_PUPD_SPEC_SR(249, 0x140, 0, 1, 2),	/* ms0e rstb */

-- 
2.53.0


