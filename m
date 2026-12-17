Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479142;
	b=IUxyZfRovqQsn+xyOCHqr+m8lcaYrFXLZf3zqpbyxlVVpuonTkPqTWnLHMNxVpKupUPj
	 2n4Gc5HDfVVzYAIU/TEMeb6+SgQmbwYvcxxXPhQ27k5STPFuZMvvjh9r+Zhh8YIwQfmx8
	 u90czvqQHTLjKpadPKA4K8PwTXpiaKNPlYJQiCn7O2Mu37GZs8JfvTA4WdjxNzd0Nucne
	 K/ErTHoPM837VhqChvvmyS0uyrzzRL1KX1GNjjAKJMdMjmbbihGD0O8ZpWhj95Q/J/I/P
	 BsSzlJ3TUL1uqN2YWTVEfnWrtJc8RKOvUwC0mhETNpkizl2E/mCQ+mHjgcF4REPwPhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479142;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
	b=sWVuODhZf1Z/ImQCdV8ig4A/1CTTDU6XId6htIjfYGaCLhGqpP4W2M5tUOzP7mUlE0hN
	 gC1Oybd5pPeWEaRU4gy9pldFva/LqiN6lpgm/0wJ75XWSMWbV48d1JLLD8Euo3XQ5RHrN
	 /GyNnRyZfxsHqeBd9B3NE4Z3wfj9hVoIQk7y8ZFm5TXBYrtLlymrOeVDhP9ZdOPmiM+bt
	 pvM1hg6LCllgUhUsAMvds6lGOVY/9vdTnANYYhYg0dFdG4VlvjEc6G3HubcHl8GCiD5bz
	 oXWm8IcBT/YZPVU7zOfrjY7u4g3s3p4xS+JzC2M+lNdHHkS8i6wUVJl8VTaWIByqIzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BCAENsGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYPhRYJs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AED606A324
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 03:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AED606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BCAENsGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYPhRYJs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bCT21849594
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 03:45:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31
	bmJAnHsg=; b=BCAENsGfrdUkZrpvQlOgBkX8OQc4BE8X9VHBYmexqDFNT4k/BdY
	dA7xoaaN/q4E65kASFqpz1Zwnf9G/mgFuDSWj9R/PhvR1Gf4mO0GsuJPle2LFbOt
	UW0yzMo2dbnCEOkdj437AUC9RPnUdiVeCVFsN06+JsDnSHlFzq519+flQKskKewD
	qrBMcA0LUrKIEs5QKIi+maqrn4ujZ9CSPpaZYbiI/+7X25Z/zTpkITl4XbEotTzj
	qep1R0+9Dim8C96t+poPa9kj6/GVsY9LYbEM0sWl6/XsZ8A/DrruAXcYLbT8MBLM
	jRr1gkaOJQqQtYLaxIcF2tU7KCax1awfn7Q==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjadu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 03:45:40 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87860so401796c88.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 19:45:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479140; x=1798083940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
        b=gYPhRYJsMYqGPnsF0H5Sd+L4yqiLnJcxP71QdPzPk7YFwIWNVaG9fEMeLSBZdnKCS7
         mCgiQIptLumM+8VvcJL01B3bv7tSX83DxST2cqFLapMlOD5sBOmAJkukNrb6oyjdPNo5
         LWZSISoS/Ncy5VQYJrpnWlbjHApdYor4+Ttnc6OKdGJs5CUrSo4gNcupt/RXbmLZUGrP
         yMDWXul4TZGaIdfCE3RQ98Oumqxc4pD9oLYZ4x8Zcp61wxb5vXhW82K8lmU4gS587p8R
         OnsnuxntZYVQUSqTd6R57s2NqhgoGdQ5VNZKYUCRQApQmZYvqR66+IGHH5QYdqFvSzIh
         yvOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479140; x=1798083940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIEXBPexfLOowqZH+GIJsp9o1gfD7FBIc31bmJAnHsg=;
        b=wg/MZWwgDSqJIKsAnW+Z4eC5vVR8ypNoJwutr5FUEVLUlqXJdXHxj+aUpeVEwGWWYr
         U9cB1VsIKPFB8gEklI9XNMofA2YqoOzGhYRu4rV4/HkDKXmKxM58UNXgst5YejT61Z6w
         0iu4Wwhm+Lxn+E//H2RHuMl8y4Ve0bFMNTeG9dGVSDbl1W4Df2xXXlNdGD8wxmJMS3xq
         JuWg4VcLofzAxKoQj3QXYxAOESw94iZD8QLk7LnGeCCe+1MZW9THDqDTjqOOVBm7Au+o
         /2FbveHTSAluaoRQWQyBiJxJBgQLQBKt+zzy/7VE/2LC+zDsV8xPsUbiRkJWpj1oeVfe
         ziIQ==
X-Forwarded-Encrypted: i=1; AL+hErHtn8euvsN/hqL1lmsx11CYb7jLNXUpxK7/P/mhPPGKIrwT/Z4IBUO19G0NsGq4nqpmxHWL1Tosc0EL@vger.kernel.org
X-Gm-Message-State: AB4q+uE7jvFHplfwtYpFgLYjMC7t7XKNjUC5I5731DJ44OPfm3P/GHgQ
	awFRKziJFqIzuASYl50vPVXoDZ2NlbpTsw0oYMV2msBioAmlvNH1b7fuAWEbQ9raSl3D9/Pk+Ra
	QX6zGQqkjFbDF3weDC1o/hK5xrVSL+neCuNiW3kRMRDVPaKMDUnS16gqrA3aW50SY
X-Gm-Gg: AZFdTZc9v2JAyICmMcpMi8uiIaAjHx6gUovZReh7BIzp+VLC5DmVYoTIte1vaN45aZ3
	lEFKeP5vynfkCCBXRBRiAqcITQ65q3X9nZ1pz7T4mlkg5RU/41pjADGq/dSZwizTouGdnc5ABCE
	FhWTok81YKbNiv8tHlTZf6sGRew1F6TPhWcycQU9ZwtDkNukEAJwA8srOAhxwCHtChnQ8UDDR2t
	H+OBnFYI1vvylOmUAunTc8GB1XPNxo3pGYBq8H44LRjcfdgNYRql3Pd9OwEHCwDQDMZUPi1Fj7L
	4lQTq7v2doCN9Z6mVIGp5Vbz9xw9CATPzL1bYOEAmDdC0vprIemlnvMnVoXW76j6nF6CkbYwlwG
	TzbuEf62NZZPImaPfuplmUaTp72pJrkWkfhR2ubC19oNcGAc3E406arAyJuHlBOAbucEfaRDZMf
	+44gOUAlDqYXZ0zye3LnqTNP8dmBD3FGUAs+uiH3awbQI=
X-Received: by 2002:a05:7022:b197:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1bc0c2fa250mr441811c88.32.1797479140026;
        Wed, 16 Dec 2026 19:45:40 -0800 (PST)
X-Received: by 2002:a05:7022:b197:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1bc0c2fa250mr441797c88.32.1797479139501;
        Wed, 16 Dec 2026 19:45:39 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm15262244c88.1.2026.12.16.19.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:45:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
Date: Thu, 17 Dec 2026 11:45:27 +0800
Message-ID: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: zQdOHwIrKHWskK8yX12kp2BDgyN39q7o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNCBTYWx0ZWRfX6j7kwPYGQo3k
 WcJuPgIsBOGv59hEy2fFQhMUVid9dzLENdegxjLkkxIXyoRzlPTDZLsG8/TykWSbJd1ACPa0ai+
 vNZz9WxkLI0lGtBeR9awwCve6pTodyA=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b235ae4 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Sa0itzCnNq9i3QZJeSoA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNCBTYWx0ZWRfX62fv0/n5Q545
 jTa77CcwI6T6etiVi+I3r1W/vZH7OOEkPxi2wNDsEp/qu9b6mfeqHCBkSKgALyPmldeCMadfu+o
 aNajGnelL1E7be8B+aOsrl2Vi9qNKeaueMb0h46dsVR6oyrUULVYOowjc035TFvJy+JGwf0noIB
 k3jzVyqkv6Ec2PqJPciLH18v4VPu8MC3RZFDsprkowq0IvyvAPAXuB3+AQcQpacydWb4qvAAP36
 zZeG7uKPxTYZo7WK94YBh+VL5PgDmcQ5SfbRFGmxyjD7AGIPTFhDwSOCf8XSV5kUCwOWhjW+4c7
 fBb6GkMwHMx5f/oeetQJ/MkgQ7xe8eNtT8L5G7Xpr8Dn560Y/nzE6gumzFFapX86tXd1PSoK/Y8
 mvOKd2YvBYeuj2EsGTHCrx73XD2fOOEEvBDSoTGdnQ6yQTWoLth5Zr9oSoN9ZrIlTMqSyqJAJcB
 mXV8YEPEIas7l6q/P1g==
X-Proofpoint-ORIG-GUID: zQdOHwIrKHWskK8yX12kp2BDgyN39q7o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170014

Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
framework for runtime PM"), the pin controller drops its LPASS clock
votes whenever it is runtime idle. Its consumers being idle doesn't mean
that its pins aren't needed: an idle SoundWire controller stops its bus
clock, but expects the peripherals on the bus to keep their state.

On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
data lines of the four WSA884x amplifiers are LPI pins. Once the pin
controller has runtime suspended, the amplifiers are found reset at the
next clock stop exit, with their device numbers lost. Enumerating them
again doesn't always succeed, and when it fails, the speakers stay
silent until the next reboot. Keeping the pin controller runtime active
avoids this.

Hold a runtime PM reference from when a pin is first muxed or configured
until the driver is removed, so that a board using LPI pins keeps the
votes as it did before that commit, while one that doesn't use them
can still drop them. System sleep still forces the pin controller to
suspend.

Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..b368045102f7 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -40,6 +40,8 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/* A pin was configured, see lpi_pinctrl_hold() */
+	bool pins_in_use;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -121,6 +123,22 @@ static int lpi_gpio_get_function_groups(struct pinctrl_dev *pctldev,
 	return 0;
 }
 
+/*
+ * The pins need the LPASS clock votes even while all the consumers are idle:
+ * an idle SoundWire controller stops its bus clock, but expects the
+ * peripherals on the bus to keep their state. Keep the votes once a pin has
+ * been configured, by holding a runtime PM reference. Called with the
+ * device runtime active.
+ */
+static void lpi_pinctrl_hold(struct lpi_pinctrl *pctrl)
+{
+	if (pctrl->pins_in_use)
+		return;
+
+	pm_runtime_get_noresume(pctrl->dev);
+	pctrl->pins_in_use = true;
+}
+
 static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 			    unsigned int group)
 {
@@ -169,6 +187,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 
 	u32p_replace_bits(&val, i, LPI_GPIO_FUNCTION_MASK);
 	lpi_gpio_write_reg(pctrl, pin, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -356,6 +375,7 @@ static int lpi_config_set(struct pinctrl_dev *pctldev, unsigned int group,
 	u32p_replace_bits(&val, output_enabled, LPI_GPIO_OE_MASK);
 
 	lpi_gpio_write_reg(pctrl, group, LPI_GPIO_CFG_REG, val);
+	lpi_pinctrl_hold(pctrl);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
 
@@ -672,6 +692,9 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 	struct lpi_pinctrl *pctrl = platform_get_drvdata(pdev);
 	int i;
 
+	if (pctrl->pins_in_use)
+		pm_runtime_put_noidle(pctrl->dev);
+
 	mutex_destroy(&pctrl->lock);
 
 	for (i = 0; i < pctrl->data->npins; i++)
-- 
2.47.3

