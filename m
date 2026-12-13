Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180642;
	b=yv5I1uf+eZI6Tmdrojx/qc+BUtcUaibBW+CLfMTr+eD6SAWlEPO94WYRZZVChQ+WS8vR
	 rhB9MzJoau/Teh35mb1bR2HBlQmgOlihMLTlbx3BCOxOQ/Vmr1TtZAsYor16P/U3UyI5j
	 ywsbtnwhBoCOunEUwZGzAg68ChSXHxNVEBUtuhBggII8I6F3MrwWgjzxmQGHFUzUP1sg4
	 eTRUoB3qQx00EciCTgfJH1D3cfZ/FYDmliTviH5NSN3vJzqRiFRiklSzEkWzI8w9LgXQ2
	 XPuLWJ6H8RFNbGsPtgUnQqBcZiUNVhyWJSulQbXKYfR4nWDRKsgCMxFl83fvLU9rJJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180642;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0TocoRiH49m7ADxeHii1/HSUB4Dj4RdlGwfyx4UQibA=;
	b=TeMwV1i5uHrzKa1puAXMG3PylpcvBejxEFHM+0gY5jQ8klHbr+POdhG9SZPwY2WLpELB
	 dQ5elnG6Os0aIvJykeux45AYrwc93BcBfuMRbtIhUnKbIrtCKqNt1fr43k8lstET1pSTT
	 FR837tD5fHJHVFesluI2mOu3yGgdBWYQQiYKI1DMj+jUMKMNGAkyiHr4qezSXpk6/RX8w
	 gwpBGO75fylw3HAVJXcQKO5WMoWAeO7LFBx75fiVm7jqg5WGr4INv4yk6dM6/2Ss2JPtd
	 b3+5nxCJTFqgCDtdu4t/SbwQk7YwGL+dgTJ14hN8g+xk88FKTeFcp6mNCUnVwhHasNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOwPNRO4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726F0606A6A2;
	Sun, 13 Dec 2026 16:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOwPNRO4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180642;
	b=2n/LM53K9DM0XVHTUlCw6xsrxjIB/lmOmpeI1WjEj69uGs4UoyJs06M/AAno6t9/uvZB
	 UkwetsVAC8szZ7ACru0D/FHF99a2S9dhZOYTe8v++0Y02CvbqPYD9RlAYntOJkT6TlvEv
	 L3ldiZMtt4b9PFyqVua2z9y2Az8uPf7emNyOt2Qdr8EH1DL4whPxANHT5x20DPv7SZpUR
	 SzWgfA9HigyM+qy5Sksy4NtgKJanTebqmYzXQVRYLZ/jvSKx/9phRd/2CZXFpVsvACT7o
	 PkjJOzCghsQjj+Y+M6r1WIvKmRcwl822TVGyuqS9FEt4lrcIPWy0cKaZN+tnnqvBYuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180642;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0TocoRiH49m7ADxeHii1/HSUB4Dj4RdlGwfyx4UQibA=;
	b=EbWkJAGtbDx4Cn2AkvJ76k7651uRZq7SWIC5UUng204FPfMhZYt+pD+CEqeoK46livzI
	 ExcyPNnLcIHPJ6JHzMfgv+PXTyWVjtXls4SO792U6F7h+SR+7jg7+v87d0w5y6IFwnzha
	 TZct+nf7Ye1hlxPzPnUVUBveXjwq6hjKoo2QI58kemREbwqoLJY/lltDFEv9CKvJrn0vB
	 jZ1cEioFVbNkkbg4HFitIs1m/jI1Xjx66Imoect6HkiU0DDvZElfR+lcPECZonqBKgjQr
	 9A2UNyyiNZZ8Pnp0UTJZADRECEXztC/P6cQPMh5VzttjWYjBMPGOF6kDVwzBitXMUUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47B501F01567;
	Sun, 13 Dec 2026 16:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180642;
	bh=0TocoRiH49m7ADxeHii1/HSUB4Dj4RdlGwfyx4UQibA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iOwPNRO46oXS+RQnxFYkeVkKhH1TbPF1lx0PbBH/1dgpTrH5H5EH5gzYfk/UvXEPr
	 NIc7k3PX4vJznz+nc5oSv9kcPWhpcvVbXOG3SBztpSLuOGvZoLw2EU31pDCgW4+uqC
	 rOx0w9PYI/9awV0Qo1cxslo8yILF2bf/mKT5upR2XUMjV3u8mInM43Yx5jy4RFxa7Y
	 U7yg6wLFPlT/ST7pG2ZIfR1xn7o1ifTsrt3f0n0DzzdyIVSkWEU+uZDtIP9WL+e2np
	 YyClvL+RTJ4dmJZZ3GwM3P6+h6wOkJNw3Rifz3RQWYZgiykUDkZmnsRsCH51Ig/1dD
	 csT7QiGs2f0rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDA7C5359B;
	Sun, 13 Dec 2026 16:50:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:40 +0530
Subject: [PATCH v2 2/3] pinctrl: mediatek: eint: Size the instance tables
 by the highest index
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
Message-Id: <20261213-aries-pinctrl-v2-2-73445c27e3f6@yahoo.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
In-Reply-To: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180638; l=3586;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=azj4idgp518g9ml1lZQwjEbMynYstgakmWi3VKphDl4=;
 b=XVfaGljf2cXEA712yu67snX4d1FbvxBnZVjNHzv5zguCVoiB7DqRFW/MlwADIiGywdzm/EPJp
 asH1hPS9hF+CbePcRyX2vAGRyOhb7NdAaE5uKn3X5VBCkUynJ9xkxg6
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

mtk_eint_do_init() sizes the per-instance pin tables by counting the pins
of each EINT instance. That assumes the indices within an instance are
contiguous, which they are not on the MT6983: its instance 4 has eleven
pins, with indices up to 17. The pin_list entries of the highest indices
are then written past the end of their table.

Size each table by the highest index used in the instance instead. The
indices without a pin are left as holes in the table: mark them with
MTK_EINT_NO_PIN instead of the 0 that kzalloc() left there, which is a
valid pin number, and have the interrupt handler mask and acknowledge a
status bit with no pin behind it, or past the last pin of the instance,
instead of handing it to EINT 0. Nothing else changes on the SoCs whose
indices are contiguous.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pinctrl/mediatek/mtk-eint.c | 35 +++++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/mediatek/mtk-eint.c b/drivers/pinctrl/mediatek/mtk-eint.c
index 1ee1ec309f38..43d8c470ce33 100644
--- a/drivers/pinctrl/mediatek/mtk-eint.c
+++ b/drivers/pinctrl/mediatek/mtk-eint.c
@@ -73,6 +73,9 @@ const unsigned int debounce_time_mt6878[] = {
 };
 EXPORT_SYMBOL_GPL(debounce_time_mt6878);
 
+/* pin_list[] entry for an index with no pin behind it */
+#define MTK_EINT_NO_PIN		U16_MAX
+
 static void __iomem *mtk_eint_get_offset(struct mtk_eint *eint,
 					 unsigned int eint_num,
 					 unsigned int offset)
@@ -371,6 +374,23 @@ static void mtk_eint_irq_handler(struct irq_desc *desc)
 				shift = __ffs(status);
 				status &= ~BIT(shift);
 				mask = BIT(shift);
+
+				/*
+				 * An index with no pin behind it, from a hole
+				 * in the instance or past its last pin: mask
+				 * and ack it, there is nobody to hand it to.
+				 */
+				if (shift + j >= eint->base_pin_num[i] ||
+				    eint->pin_list[i][shift + j] == MTK_EINT_NO_PIN) {
+					reg = eint->base[i] + port * 4;
+					writel_relaxed(mask, reg + eint->regs->mask_set);
+					writel(mask, reg + eint->regs->ack);
+					dev_warn_ratelimited(eint->dev,
+							     "spurious EINT, instance %u index %u\n",
+							     i, shift + j);
+					continue;
+				}
+
 				eint_num = eint->pin_list[i][shift + j];
 
 				/*
@@ -557,7 +577,13 @@ int mtk_eint_do_init(struct mtk_eint *eint, struct mtk_eint_pin *eint_pin)
 			inst = eint->pins[i].instance;
 			if (inst >= eint->nbase)
 				continue;
-			eint->base_pin_num[inst]++;
+			/*
+			 * The indices within an instance are not necessarily
+			 * contiguous, size the per-instance tables by the
+			 * highest one.
+			 */
+			eint->base_pin_num[inst] = max_t(u16, eint->base_pin_num[inst],
+							 eint->pins[i].index + 1);
 		}
 	} else {
 		size = eint->hw->ap_num * sizeof(struct mtk_eint_pin);
@@ -589,9 +615,10 @@ int mtk_eint_do_init(struct mtk_eint *eint, struct mtk_eint_pin *eint_pin)
 		goto err_cur_mask;
 
 	for (i = 0; i < eint->nbase; i++) {
-		eint->pin_list[i] = devm_kzalloc(eint->dev,
-						 eint->base_pin_num[i] * sizeof(**eint->pin_list),
-						 GFP_KERNEL);
+		eint->pin_list[i] = devm_kmalloc_array(eint->dev, eint->base_pin_num[i],
+						       sizeof(**eint->pin_list), GFP_KERNEL);
+		if (eint->pin_list[i])
+			memset16(eint->pin_list[i], MTK_EINT_NO_PIN, eint->base_pin_num[i]);
 		port = DIV_ROUND_UP(eint->base_pin_num[i], 32);
 		eint->wake_mask[i] = devm_kzalloc(eint->dev,
 						  port * sizeof(**eint->wake_mask),

-- 
2.56.1


