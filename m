Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835288;
	b=m2BWi9X/E89lm7OiXBGX7z6L6qiaEP807llx4QmYm6210PBMWomEwPnh8YTyCiMuMa7Q
	 nyWQ22rZo1R/RPrKfKNguWLqWKbExNckQ9UEcaANKXX/1ba7D9EAZAcoKb5qa5H7Gf+OR
	 KG+GroPf/eJIggkNU3/nMxF4HKPc98zwgnpn6IoGBw9ih22KRvV8DjKQF5rWPooVP2ZVu
	 trSl630GKjL/C1M9NtWQ9ZjEiXlYhyE/a2uL57ErW77kOc/3O76eCXRhnsJ6SsFPgTG3w
	 gdQ8vZHzLo1W0e/lvZUAePA6bY0mDkCxB5Rf1v0pvjLRddCiUs6vP3bp8ouf7+X5Inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=X3c7wG+y2NqISFY+09Mg/4wfyfJzOlqElEG4RIdFMd4=;
	b=s36/ikIv2a/DPLebJ7AlBDTjyRNHncEHExd+418jaouv+Gs7RVtTd+lLPDyD5PSN54tI
	 KltW6ohRZwpJJMxtBGfO6GHf2Bn1WYI58MD2kOiZqmcQxGCX+V00gMtJda+Gf6OtNQJs1
	 BUtxqwkfjPkfFFbEdHyJ5W/wLY6MRQa35tH3L60p4f0NZaj24cyZTJhJK19FC2fxaQxEl
	 CCwBh3IKiZbgnk6bCSK/TOP4NWnF1V9xXwqiHi5CZveiM4ztZ7hmguZvveGWy/QXl45tn
	 pO4ap6q4hURceZr7FVi+VbAPeEBfuDz21u0MOd+ROmNBVCnLrxCGlCCY0i/ZTeWLsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eNU1/vmW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B2D606A68E;
	Wed,  9 Dec 2026 16:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNU1/vmW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017061F00A04;
	Wed,  9 Dec 2026 16:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835287;
	bh=X3c7wG+y2NqISFY+09Mg/4wfyfJzOlqElEG4RIdFMd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eNU1/vmW2Uph9i0L3MJlRxmFYDEBbKQWUqlmT927NEYBE2S7s4TtWXXQ26BDTBTxw
	 1RwD66ukIh2X9snMzL2AcqHZOYEUcO5x1jhvV2jwgZTYjWOdCiYDLGABtFmQJBLTbP
	 dUvyR8FYHpGzC6hh5OlMq16cOeGTsbhMlgFvNL536vDseEPjNVfhTNfbFbAos47jSt
	 k7plWF6uuulfk2LHlztHB1bgvj4XfTyBvZkjYvUycEnMQRUPvPDNzmXwFXlF770Q8i
	 eSevVLUL4hSPiCEuEPnYP5RzvNwrG42hHmWgwYnEllt5hOHCFtyylONdAJ86MNpvZi
	 7nQh/EZuueiKQ==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 3/3] pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin configurations
Date: Wed,  9 Dec 2026 16:53:59 +0000
Message-ID: <20261209165355.3775544-9-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
References: <20261209165355.3775544-6-conor@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268; i=conor.dooley@microchip.com; h=from:subject; bh=G5I7B9ywHGY95QK0kwWOZ9jUk7ykwxUI4ouvJGoHzwk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7YeaMnc80PiUotzyZ0108IKNchJxbzmnBzk2Cs/IX Pl13ssfHSUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZiI5DaGb7r72ndOWT7b+k+R 6qeYtMiFydcPn96+vl/cg+3YzpMPnzD8zzTvfii1cKJl7ybF8EJ5sciEkCtXZE4e0F52x/IuyyI 2PgA=
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

Bank lockdown prevents modifying pin configuration etc when enabled and
tampering with the device has been detected. Currently the driver only
interacts with lockdown when getting the pin config, but really it
should check lockdown before trying to set any settings, be that pin
configuration or muxing.

Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index eefc5755c32d..665a388c0c87 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -270,6 +270,21 @@ static int mpfs_pinctrl_pin_to_iocfg_offset(unsigned int pin)
 	return 16 * (pin % 2);
 }
 
+static int mpfs_pinctrl_check_lockdown(struct mpfs_pinctrl *pctrl, unsigned int pin)
+{
+	int reg;
+	u32 val;
+
+	reg = mpfs_pinctrl_pin_to_iocfg_reg(pin);
+	regmap_read(pctrl->regmap, reg, &val);
+	if (FIELD_GET(MPFS_PINCTRL_LOCKDN, val)) {
+		dev_err(pctrl->dev, "Cannot set pinctrl for a locked down bank (pin %u)\n", pin);
+		return -EPERM;
+	}
+
+	return 0;
+};
+
 static void mpfs_pinctrl_dbg_show(struct pinctrl_dev *pctrl_dev, struct seq_file *seq,
 				  unsigned int pin)
 {
@@ -303,9 +318,13 @@ static const struct pinctrl_ops mpfs_pinctrl_ops = {
 static int mpfs_pinctrl_set_pin_func(struct mpfs_pinctrl *pctrl, u8 pin, u8 function)
 {
 	struct device *dev = pctrl->dev;
-	int reg, offset;
+	int reg, offset, ret;
 	u32 func, mask;
 
+	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
+	if (ret)
+		return ret;
+
 	reg = mpfs_pinctrl_pin_to_iomux_reg(pin);
 	offset = mpfs_pinctrl_pin_to_iomux_offset(pin);
 
@@ -554,6 +573,10 @@ static int mpfs_pinctrl_pinconf_set(struct pinctrl_dev *pctrl_dev, unsigned int
 	u32 val, bank_voltage = 0;
 	int ret;
 
+	ret = mpfs_pinctrl_check_lockdown(pctrl, pin);
+	if (ret)
+		return ret;
+
 	ret = mpfs_pinctrl_pinconf_generate_config(pctrl, pin, configs, num_configs, &val,
 						   &bank_voltage);
 	if (ret)
-- 
2.53.0

