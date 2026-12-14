Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254262;
	b=foQt+cgoTAb7phK0BJqjiBt4wLkZK1Vbx+fVgkwuGNLW1IIgJvr7Q+8FQnVmmZrX1abT
	 rbPGKRij2bPev+69vFMZC0fsJJs6PqZZnX3+ULwAvkmrqX50rvLNY5KKi3RgVK2xgClGW
	 uj7cLVd9heoMR2oizwlK18VYO4SkmICyaJpgp2Rm1FVw+7w6Wtbm00uUe2ALyMbKWvg84
	 7J+fZAvfL/2qEZ4f3W4UJsD68sMlawNN6Iid1EccEn1XFOE8KHSlN79dYWbA1Uxzoe3VO
	 PvKtaejUQsVDflUbdEDECjorObnkxWjnr+999r6b9BHIX9Vk3RoXSktRzpz0fbyVj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZUZVTWJsgEJcR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=;
	b=p3W+HdCVKEr/hK3bQAicghM3zR6F6ykA+gyBw6gl+12sf2Aqb+Alnj9gZdGbYkSjCxDy
	 XinmD86+rvUUYXv4COpnBkaQJSSoJr1Tv68xJ5edHwi9gCSmQKblkKJSgxpi3fwOnT7Jp
	 H62xmkgiMI5YMiqJDgzVLnAxQBVxJ2ANPsI48eWkDHetktbTb1j2qg43MqIAJmkJqQQhs
	 SABHPs4AAe0OZIpYnzqbYS3OCANSAMkBA6dbMn+ruvMgUYQ5Tz9AwjyDxH4CE2/YoQCSe
	 lviCngvinv6g98L7QOibrS+6q3ngbefmf6ix+ppbCv5w0CMctFeVJqmvQgFJiTC+3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="axGn/q3N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UC4ZU2PL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDD1606A68A
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDD1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axGn/q3N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UC4ZU2PL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHl7Q3345591
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZUZVTWJsgEJ
	cR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=; b=axGn/q3NUpOmnOk1pBiUBN+e3Vu
	INLUb5YerCKfkKRwbJxAtPJ8b3aA8l6cAq+paUQNZ811n4vsZ35pLyZBTYO+I4S+
	2eHEVsQ0PdspGdTOXK5qoc0cyR10L6kg5y9jx+8oOgAixrMdnVyNA2xnzKQtvNEp
	vdjIqYNv1m3EPVi/iS99Z8eMzbAGjTEkHPvKuHXqlU4a+PJqdlmV91QnLSJdE8B/
	+LqNsKB/hxfdUuZAmvn/bwiSW2RSGSSWEENuqCS/5NrIaUI97eQN7+BIFTMYuIjP
	KAWCGsr0lkpG7/2J29VSluFkibMuikP1Fkk7iatNv3BBaGe5YGOCsTwcomA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krfs5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 13:17:40 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5560208eec.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 05:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254259; x=1797859059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZUZVTWJsgEJcR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=;
        b=UC4ZU2PLdtclX6iHuZG5Mtx2RlpHSnH1H1mLNM+P0dFS4Ly4gT14tNhX9/6nUGtYDk
         vYBoMih0LZzBb2dh4dciXFBWWkBQ/uA7tjAmdO89URcHdAUOZoeMDuGuldNxUYqMlcJb
         168UPdKXbxfoklxHXl9NUYMT4A/b6W1cn62rWnhhOy7dy7vw699pO4mNVQ6qcECgXNm0
         CJPP5Obxl+z3Iiag/rvy+ZLHigP37z3fDAVs79Ur/BXJqLyGVUdRprFbGVEUlITNaMKZ
         wVjbchjQuhBYnySdTxrynWIAjL1wO5GgEQKiXtY/W2D6nxTrLPPiPRs2MkjXHBbmJopk
         m3WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254259; x=1797859059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZUZVTWJsgEJcR75GlvzG1ByMg7g5N/7GpHuT61DGAK8=;
        b=WcczqEd4lNiLNuPDPYnGo3NrWxvrJHLqVyBEm6ZEBHD/SR023Rq2vwC1WgsdMfg/4n
         pYfvWSB9H4oueQrUKE+u3kRbYywAMVpsuoWlEEnNAniYoUzv+EtlCNH23NPWtEuzikZZ
         015rsTXS7voaYdsosINX6ATwDXpFbbf9C/HfKzieEHjWm9O7jmTVzls3Hb/kereuXaPy
         cGzmm5FJuS3IBX2eHcSQ3CZMCWoOAxPRforQ8QEdUD/ZAFVdlD/h5Y876EePwrZAciAG
         sIQjobHrp3fo6LqlIz1sJc7lusIkFxoWJIja1IGczyZtnydWbP20ADUR9UhE4uMyszmF
         x5Lg==
X-Forwarded-Encrypted: i=1; AL+hErEubAbOAPKutXsSxsB4jT95DcMt7U439Uw+nbnMm1iSdiqGigKHZhdci3kBnn8P2eZ89y4/qM6ztrbM@vger.kernel.org
X-Gm-Message-State: AB4q+uFL+uHqGi3z3VURXBeSur2WLsSG5uGOPhMvQw8eufsIv4Im6dEI
	z9N69cFH+tJS/ZStk/N559Ow2YA//3J3/z6j7wK6F9s8QuXq3TXj4LeA4yRQSjjP4F+VeU7deNC
	eAO31txvY1+N3PSCIB327SHxjGnwnyqZFbRqQHYtwbVNjkSyog96jGfxTKl3ZEggM
X-Gm-Gg: AZFdTZfGYedaWCfoVW9UmvK+UzIo17cvGPBlEQ+j86jpy8hyr2MWp/o3FiT++ME/ueF
	bIigp+PsBx4nO71dobeY5npt7LJHKBA89AAL8/qoiPyu/Y3zTDBG1uaX+wG9GP1adUc/WcwBPlc
	sa7+YDXQxOewlhAMV/m3blxLJxUuqqhLJNlWrLUpbaO1MobCE4UhnLu+BW2wVwAScQnHUjEBcBT
	jToFY0ATV2om/hKLTD1Th5FH12ZeQhG9LpOeZrFXQzdsw7zRpdAcYQOhsqdjJdcV4YN9QFg7oYW
	IDDwski3X+/NW1opDjH75oWKrjuprALgvazzP6W2ZH/n6LdyvHpy/jCaGEvCICISNpAbil4V+tm
	0MGvs5bRq0fg/p2w0j8wn1vt30nmFhL95fMaHOnWzr7jqweEQWnQ3oomtGavLEiykoWgNAAeYAR
	gajGecZXDonB4aEKpMx9TxMAcOFSKxQV1pmyeIdrVP4aDH
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr10002757eec.20.1797254259126;
        Mon, 14 Dec 2026 05:17:39 -0800 (PST)
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr10002705eec.20.1797254258441;
        Mon, 14 Dec 2026 05:17:38 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm42541164eec.6.2026.12.14.05.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:17:38 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse
Date: Mon, 14 Dec 2026 21:17:20 +0800
Message-ID: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX7TXuDV3ADc1I
 i/PmIHlJtU04YW3yAyb1J2KAcNXYR/Fx1VPB9BMmTyDE0DAejlFI/lDI4LPMQqtpTgUJCcvsClC
 IDorY8YckdPXSjAhOdznywYEA1e5W8A3Lx5NLhlA7nFmHLbhfYkZ6HDfxsVEpZWE3kmKLMoPKYa
 eKX77cVFFGh/rNFqisqd2Z/awRwq1I8hqczFv3fmeKiFwNRFBFiZ439j3BNK39JLj64aQtCga+2
 X6R1esMD+5JKpKk4jIfA3IqjK2yPnScKCSgVyOTnv1VlyEr8xo7T8dVz8gOW5dZzpCHAR4nq+oj
 XWgST+ob1q4aUrk6m0LAGuRlBbXf+YECFMVja/Of5k2Qveu+8Ql50+uBR19r7BoR/ScPVcGE25X
 om8ZJ7y0uQppjlreMklLb3P0wjmGwAAOTFhV6esUWBAtwnZZzTYnYLmVNSz+BHUv/TDeXNeMnAJ
 WfvWdwCn9KT8N4ei0Uw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fec74 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=CoUC2fWvuFJhJFx_u18A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 05U1BZ-MNlJr13vS-kGiN9Yk-y3L0mm9
X-Proofpoint-ORIG-GUID: 05U1BZ-MNlJr13vS-kGiN9Yk-y3L0mm9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX29ntW4t4OhiB
 MHZ5aFkV0fJJXmGCYksmE3SGBZzvXMDyrWG3Cn6whPbsSgh3SYtwrlvZQMCvMVu7zNAWPmUEmF1
 +N4hnMsgh3sqAHeg13YD0wV6qGFUthk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

The LPASS LPI pin controller loses its register contents when the LPASS
is power collapsed, which happens when the ADSP restarts while the audio
blocks are idle. The driver never programs the pins again, so after an
ADSP restart every pin is left in its reset state: an input with a pull
down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
the clock and data pins of both speaker SoundWire buses and drives the
SD_N lines of the four WSA884x amplifiers low. The amplifiers never
attach again and playback stays silent.

Keep a copy of the values written to the pin configuration, pin value
and slew rate registers. On runtime resume, compare the configuration
registers of the programmed pins with the copy and, if they no longer
match, write all saved values back. Write the value registers before
the configuration registers, as lpi_config_set() does, so that outputs
don't glitch.

The consumers of the pin controller resume it through their device
links before they resume themselves, so the pins are restored before
the SoundWire controllers restart their links. Pins are not restored if
the LPASS is power collapsed while the pin controller is runtime active.

Initialize the lock before enabling runtime PM, since the resume
callback now takes it.

Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
through the remoteproc sysfs interface while audio was idle.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 99 +++++++++++++++++++++++-
 1 file changed, 96 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..51783ee80830 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -40,6 +40,19 @@ struct lpi_pinctrl {
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
 	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
 	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
+	/*
+	 * Last values written to the pin and slew registers. The LPASS can be
+	 * power collapsed while the pin controller is runtime suspended, e.g.
+	 * across an ADSP restart, and its registers are then reset.
+	 */
+	u32 cfg_shadow[MAX_NR_GPIO];
+	u32 value_shadow[MAX_NR_GPIO];
+	DECLARE_BITMAP(cfg_valid, MAX_NR_GPIO);
+	DECLARE_BITMAP(value_valid, MAX_NR_GPIO);
+	u32 slew_shadow;
+	u32 spare_1_shadow;
+	bool slew_valid;
+	bool spare_1_valid;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -67,6 +80,14 @@ static void lpi_gpio_write_reg(struct lpi_pinctrl *state,
 			       unsigned int val)
 {
 	iowrite32(val, lpi_gpio_reg(state, pin, addr));
+
+	if (addr == LPI_GPIO_CFG_REG) {
+		state->cfg_shadow[pin] = val;
+		__set_bit(pin, state->cfg_valid);
+	} else if (addr == LPI_GPIO_VALUE_REG) {
+		state->value_shadow[pin] = val;
+		__set_bit(pin, state->value_valid);
+	}
 }
 
 static int lpi_gpio_read(struct lpi_pinctrl *state, unsigned int pin,
@@ -279,6 +300,19 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 	sval |= slew << slew_offset;
 	iowrite32(sval, reg);
 
+	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) {
+		if (reg == lpi_gpio_reg(pctrl, group, LPI_GPIO_CFG_REG)) {
+			pctrl->cfg_shadow[group] = sval;
+			__set_bit(group, pctrl->cfg_valid);
+		}
+	} else if (g->slew_base_spare_1) {
+		pctrl->spare_1_shadow = sval;
+		pctrl->spare_1_valid = true;
+	} else {
+		pctrl->slew_shadow = sval;
+		pctrl->slew_valid = true;
+	}
+
 	mutex_unlock(&pctrl->lock);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
@@ -619,6 +653,9 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENODEV)
 		return ret;
 
+	/* Taken by the runtime resume callback */
+	mutex_init(&pctrl->lock);
+
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
 	ret = devm_pm_runtime_enable(dev);
@@ -639,8 +676,6 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	pctrl->chip.label = dev_name(dev);
 	pctrl->chip.can_sleep = true;
 
-	mutex_init(&pctrl->lock);
-
 	pctrl->ctrl = devm_pinctrl_register(dev, &pctrl->desc, pctrl);
 	if (IS_ERR(pctrl->ctrl)) {
 		ret = PTR_ERR(pctrl->ctrl);
@@ -679,9 +714,67 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_remove);
 
+/* The bits lpi_gpio_set_mux() and lpi_config_set() program */
+#define LPI_GPIO_CFG_MASK	(LPI_GPIO_PULL_MASK | LPI_GPIO_FUNCTION_MASK | \
+				 LPI_GPIO_OUT_STRENGTH_MASK | LPI_GPIO_OE_MASK)
+
+static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+	u32 val;
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
+		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
+			return true;
+	}
+
+	return false;
+}
+
+static void lpi_pinctrl_restore(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+
+	/* As in lpi_config_set(), set the output value before enabling OE */
+	for_each_set_bit(pin, pctrl->value_valid, pctrl->data->npins)
+		iowrite32(pctrl->value_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_VALUE_REG));
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins)
+		iowrite32(pctrl->cfg_shadow[pin],
+			  lpi_gpio_reg(pctrl, pin, LPI_GPIO_CFG_REG));
+
+	if (pctrl->slew_valid)
+		iowrite32(pctrl->slew_shadow,
+			  pctrl->slew_base + LPI_SLEW_RATE_CTL_REG);
+	if (pctrl->spare_1_valid)
+		iowrite32(pctrl->spare_1_shadow,
+			  pctrl->slew_base + LPI_SPARE_1_REG);
+}
+
+static int lpi_pinctrl_runtime_resume(struct device *dev)
+{
+	struct lpi_pinctrl *pctrl = dev_get_drvdata(dev);
+	int ret;
+
+	ret = pm_clk_resume(dev);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&pctrl->lock);
+
+	if (lpi_pinctrl_lost_context(pctrl)) {
+		dev_info(dev, "lost pin configuration while suspended, restoring\n");
+		lpi_pinctrl_restore(pctrl);
+	}
+
+	return 0;
+}
+
 EXPORT_GPL_DEV_PM_OPS(lpi_pinctrl_pm_ops) = {
 	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
-	RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
+	RUNTIME_PM_OPS(pm_clk_suspend, lpi_pinctrl_runtime_resume, NULL)
 };
 
 MODULE_DESCRIPTION("QTI LPI GPIO pin control driver");
-- 
2.47.3

