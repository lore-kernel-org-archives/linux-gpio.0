Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982561;
	b=qF621eGPn6hUwAIBMgMRD1z/iaB1ZjYM5ontz33SmtoojLlQ9GfGBdLkn8jkCrg50Izx
	 fMHHNqoNlJBJxUStRj/ATpSBuRtj8E3TR/HlHr77TLVio0hJUoYKIrcy3jrPuM/zO5TFg
	 +sQ1hkSqpTemwrO+huNekH63JeDHcvWm1H2M5U8gciOCQRZmhbM6kz4FkveHBy3uZvt5B
	 K53UWJ1DpUl7+BDdc7lmPgqK7VcMRiC6Ll7GKAlAp0o/2VN3Emxz5izlZHdKW+P9gMz/U
	 v5qiuLq0CnkMFeVisN7C5zKcdtRJ+UByelf17fYwku7aFZJVwo3Efb/e9DKblVtA3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vw1HFw0caVK2F96bdOvCe5fSnuowZVneEsFPjDKOXRA=;
	b=WAj1gfkDOOerlcEQ5kmyo+WIkPdjFY4myL3+9Xz0Im0AYHRK+ohGNVJnueuo3PnA14UV
	 pVlJwBLzadeMu6jSnrNCbZgKIEd8RyAgNoCkaFKq19BH1iR2YThy2rOQbdL5CDPuGYzEe
	 HHf9C61KBETaTkDgaoHpIQ7cWduuKzn5ED8bCNSzPV0itc3ya+4Ltz2eyYcCiUBHI0tY0
	 zLI3BaF81eDsK0zKovVsJLLy70Ce9QwFkP9qUD/YIAgbkxKvTH+9SIAy7cM7Ya3imJczy
	 lpPJ+oeBnuP2Xj871/Ld0BWY4r5NSMRQqGVwmPYPTMlAwOMzzVukRuGKwvU1M8vfsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMpDDxzE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7uQ88j+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB2B606A690
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 09:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB2B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZMpDDxzE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7uQ88j+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSq03405971
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 09:49:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Vw1HFw0caVK2F96bdOvCe5
	fSnuowZVneEsFPjDKOXRA=; b=ZMpDDxzEn+ymRdnlptpdYTSgVLZkdObutfXv2v
	7Tn8veD6GW0LiYt3jxZUbuyzaXCjZDkuDgH3O8n4rkNFGy1bmQWMIrB0zD9d27BX
	BBwzTADc59rSgvoHwXtJ/+TKigzgoTUh0DF8nbFa0mfmdckrm3RVZE8FV3Wz+DvQ
	oELzPMi1S9ssOYXtwC7qH1LyDq974TWJJv9jwEWWo9B5ZXF5MV8WVQnP1Z02hMyv
	Ra0yU1dEzs8or8o5F1eJEHJi9RyE69nJV8/jBE06GhO3IxvM/jLLJqJXLS4GpfzX
	RnqjBhmVqblcdL0Rp4HH7nB+jWFBw29Q2Onuvq/FLMmDe8hQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9ypc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 09:49:17 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso14290291cf.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 01:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796982556; x=1797587356; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vw1HFw0caVK2F96bdOvCe5fSnuowZVneEsFPjDKOXRA=;
        b=O7uQ88j+qZwacS2yvP4DN7RfjzlZSLfftYA3Xq/EmeANJmC98ETYTK0eDXO/3BImRm
         cxzgsD/6Mwcayz2xzisccDjL8S6duS4dN4dE/Y0KpH5QcGxGwNLo2QTcdnuf8M43+897
         IhdHJZ4QnJWlpkl+nJnO1mzCC3B9QJ7sw3aHNgQz+4ZnJqpV+8p9vyaEwr2F8zuSIkOs
         CW9wqFeYpZySOdHyhQEh93Y2PoW/eVc7EsgqapweOONYgBFzND2G+eT6UPBCKwSRTuxM
         q8+XWlFVx40R+x6Otfrp1wzqLMKlJJP5H53DFSAZYFFgWlgzDTPx+a8N7esmDlrDgbJZ
         Re3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982556; x=1797587356;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vw1HFw0caVK2F96bdOvCe5fSnuowZVneEsFPjDKOXRA=;
        b=jr2RPryxmOEXNhoBu2XJNYFlB7XI7DrF33h6R7nFSASaOosSPawghbGhWCJp2Bgrq3
         64zFc0Oa7/TV4r/rlWXnOgjsSg6cnsvJ9qAeRiKcnDCmtKi7zzbfamDDrrsTLD2IGTVq
         e3QxzYfs3BdLzNQooWwHNeil2GtMtObPEdfegWpreawPc8i15wWDLNtx4GqOD4N/LxvU
         JUc8n5k7Iib/zqbeb8LpocCj3TnHnhe/D319A4IIr7HFHlX6lxHzXV/DYvDOozr+ZNNm
         noQE0DwQqKyeGv2ho+j9lQZ+UZMwMg+5k+bIqS+s4SNZ7GhC0TuCVlDFuaX6GNaEA18x
         TymQ==
X-Forwarded-Encrypted: i=1; AL+hErH0XY6kxR1rB+nDu4ZNptL9G9RCAIbzPRn6LDLsceBczrLvN4O/X5PItbn51oU5O8qOsxVdjU00+3YE@vger.kernel.org
X-Gm-Message-State: APuU4Z8V8vNMDQdiOtkftFLfvSU0nQW2cb2IT8709xMMWHYWW9RBhChP
	X0PELD440m0moesoF6Zk2m76m/mvlChS+7M/7yxW9l7RAhaY9sEv9fkpokNBOxlbRW2WMHnIfKh
	fQiTwUAHtJU5lljNh/9w5zPGGBjs+KX9mlXsB+6IvZ2oMXx3RgljUPNidopKT9nYT
X-Gm-Gg: AZFdTZf1cz81RnUUdyr1j58D5bhjpYeb3Wka+50cLD2gz+A0cWdv9RzilA+wukjIFBF
	TX7i/7ag0gPFg9pY8PqtzhQxpaOPUSku8w9LOLeTCRZpUALotC777m1yyyyaHynDGVioD+yjE83
	FROfMF4uknVkDIy3vW0IRww8FfgyYj09Qv/zK3xybC3GoW0c8oLUQt5at3dHS3GZZrwPVkKwUoK
	a/Ad+ooSG21K5X1Doomkfsdu/YxGV4gx4cRk13Deb/6NL1MUfQzjW9jU4cDguR7fg9ozd9xkaFM
	XPqlcMfeLiMZUH7TPegwNXX5dfvDAho+fCVZJ50w9Io7avc31ap4AvAN4dV0tDALPN7gDTbET8t
	DJElgqBU07TxUZaudjwB/AAMjFdv/mhxKI7HOGTW0hn5cFOCUi1R6UW+2peiSWZQhB+oL+QkfnN
	8FZVXRhM8hqqa/60C1iDaWres3jf2RhNohJC/7+vrxGGHTasvIWFSs3PcMb/1rs4p47azqtrP6k
	w==
X-Received: by 2002:a05:622a:1652:b0:55c:d707:598b with SMTP id d75a77b69052e-55e9912b742mr36216571cf.44.1796982556410;
        Fri, 11 Dec 2026 01:49:16 -0800 (PST)
X-Received: by 2002:a05:622a:1652:b0:55c:d707:598b with SMTP id d75a77b69052e-55e9912b742mr36216411cf.44.1796982555835;
        Fri, 11 Dec 2026 01:49:15 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4c5fa8sm33261115e9.13.2026.12.11.01.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:49:14 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:49:06 +0100
Subject: [PATCH] gpio: pcie-idio-24: mark FET outputs and isolated inputs
 as fixed-direction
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABHHG2sC/x2MQQqAIBAAvxJ7bkElovpKdNBaay8qahFIf8+6z
 TAwBRJFpgRTUyDSxYm9qyLbBtZDu52Qt+qghOqlkhL3wB7Dyl+opDq0lNGfOZw54dgNlozQ/Ug
 G6iNEsnz//3l5nhe/9HE8bwAAAA==
X-Change-ID: 20261211-gpio-pcie-idio-24-fet-outputs-948feb0a69eb
To: William Breathitt Gray <wbg@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Michael Walle <michael@walle.cc>
Cc: William Breathitt Gray <william.gray@linaro.org>,
        linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2472;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=MlY+uJ51qFUJcxXnbzwwrHfsPXS4sHGbJM6dPjhafKg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG8cYEIQOe+ZHGPi/E/Gg+v0xnotrT1WLg2GPb
 h7LiZxoaIKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxvHGAAKCRAFnS7L/zaE
 w1x0D/0TagGsoPfGzBX6DqmVgdWcUoCoe5PhG12y5FIU7vYgWRog2DT9MtHtK+GZHaLrgg0fMqq
 phZcrumduGClCpH2DJ9+nMIumAhL0vy7ShLiI46qwZcQzZqtTDMv0jaFRfNIF8PqN81ILgsRKA+
 m7bdMY699vuAjfw1qiRxqcRovz8M0w9Ewys+BVjEtNMHKxQKsILgpjsiAGhp4TZ8/qIfwLqSw1k
 wqGvg65VO6gLL+VX82J/S/6TNNo5cR0AFTP5wILQgr79HTS1lHT5Z1gKlImcf55tfRPCeBwDnK7
 TBiIqWdgB1IIXAUwRvxyGxokhlQ6XTtF6NrMMEKUAP8KMVQumLMvF0gaS7PsDuURU5kQXRdSux4
 Q63wGqvJmbeT8dyCOXyUpx2Rh+dqFpz+TzMfZj5Lew7PnnnBjarfziDuUbx6lknlC6szweoty00
 iPM4SGzTPKN3seE0kpaE//KH2nvx0jk2VM8Kx7wkFinAkI9Y3ua9dH8A5KQrLGxF2G3AjKrNNQG
 QwEMLI2vNmH5iGYWelVPKzK4Zmc8tgQM/8AXZrEjRufx6R/WNcc+r+vGBZHlhTOM699m/CSuT5I
 3pHK0k7LxJVlJ6flRNuBNhLPbIjHHg13DE2kkgnh1safuVo/en9P0k9OJfjXOL3djkoi+swzO5D
 yuSFHb09n61iDYg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: ePwjW0_cc6Pc3cSo2LqjoPdU4noGGjso
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX/RYAmf1Tc7i2
 8UoA0tpKT9kUCgUr50BDwrbNWtlimV8mkHKVUmfZMUx+02qrPTl4jYcqCE1+a7Jf5/PZTscGZBL
 5mxv/BdZxfjKOvai/ubpYmWBQJ0OJiySBIocUdUD6Q62oP13+GwBX75Vpk5jV1gDCPuuVdTND+d
 lybasdCIgryAsq3/NfIkOxZgJvCbfoteSVuaPb106QEQW96z3MzdEZfu2dbd+LpbgYYcXfcHnLW
 U8cIofFkOFCE9otAhll1BFhNl8dRJa1BhJqmou4pIv9gswWbIax1xbJQcATEUajgSl8IKlT4rvq
 mECJ5s3cSsm/b+XGRxnXXOgUVupfdZFcKsxyGUvmpT0BoDiEQwPZdj0tSKkEp8QUYIso0VSAny1
 jQ8t/5ab+ievynXeUpGWqea4QI6nYrniDciexe+VGW5gQ3e3eTWIyl/o2GxrntPTXxLBR0bVxwi
 zhb1MetABrEoouvsfWg==
X-Proofpoint-GUID: ePwjW0_cc6Pc3cSo2LqjoPdU4noGGjso
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bc71d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=TgOsCUjW9Gjyo77hXIwA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX40t8wBsRel+j
 zyl1y7qI9TQW6jEqO/Wylfx6sRM3um51j1MEWVZSlC/Cw7EcM5RR9g6rgBszz2raHFd/YfbAS7P
 rJMhzq1j/0hdOlqdwFCIiso0mUL/I+Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038

Since the conversion to gpio-regmap, getting or setting the direction of
any of the FET output or isolated input lines (0-47) goes through the
control register translation which only supports the TTL/CMOS lines and
returns -ENOTSUPP for all others. This breaks requesting these lines with
an explicit direction.

Declare these lines as having a fixed direction.

Fixes: 1a200a396617 ("gpio: pcie-idio-24: Migrate to the regmap API")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
One of the problems I found while inspecting drivers/gpio/ for possible
-ENOTSUPP returned to user-space.
---
 drivers/gpio/gpio-pcie-idio-24.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpio/gpio-pcie-idio-24.c b/drivers/gpio/gpio-pcie-idio-24.c
index 8fb34398053dcc480c15869dee1e4877e1d8fbdb..b1667a7975a52e85483769ae3b612eea82af442e 100644
--- a/drivers/gpio/gpio-pcie-idio-24.c
+++ b/drivers/gpio/gpio-pcie-idio-24.c
@@ -6,6 +6,8 @@
  * This driver supports the following ACCES devices: PCIe-IDIO-24,
  * PCIe-IDI-24, PCIe-IDO-24, and PCIe-IDIO-12.
  */
+
+#include <linux/bitmap.h>
 #include <linux/bits.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -298,6 +300,8 @@ static int idio_24_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	const size_t pci_bar_index = 2;
 	const char *const name = pci_name(pdev);
 	struct gpio_regmap_config gpio_config = {};
+	DECLARE_BITMAP(fixed_direction_output, IDIO_24_NGPIO);
+	DECLARE_BITMAP(fixed_direction_mask, IDIO_24_NGPIO);
 	void __iomem *pex8311_regs;
 	void __iomem *idio_24_regs;
 	struct regmap *intcsr_map;
@@ -378,6 +382,12 @@ static int idio_24_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	gpio_config.reg_mask_xlate = idio_24_reg_mask_xlate;
 	gpio_config.drvdata = idio24gpio->map;
 
+	/* FET Outputs and Isolated Inputs have a fixed direction */
+	bitmap_from_u64(fixed_direction_mask, GENMASK_U64(47, 0));
+	bitmap_from_u64(fixed_direction_output, GENMASK_U64(23, 0));
+	gpio_config.fixed_direction_mask = fixed_direction_mask;
+	gpio_config.fixed_direction_output = fixed_direction_output;
+
 	return PTR_ERR_OR_ZERO(devm_gpio_regmap_register(dev, &gpio_config));
 }
 

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-gpio-pcie-idio-24-fet-outputs-948feb0a69eb

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

