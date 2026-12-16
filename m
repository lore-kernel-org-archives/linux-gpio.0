Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426999;
	b=EV4a8zDeToSemKD7SJVZaA1sN3YeqiB9+JWEwq60blu2QB07irph27loSex1QtWlc5ZV
	 4RyyPD412EHLhN17/dh2CpoNymRi3OoXvsGZDZFXzNs6rOofn4u9uxyEDqUZxgDxjUsw2
	 sQo79O4qhS8Losg2Fc6xGHtCzH0VgsjxcgjocTVhEg9z54zYHVK4Y2raSz9Y97dE7vjc8
	 UpfUarjxu7NdzbshAHwMhy/lMqza05OjszQN/YkR1uvwZfVcEuNVOSrBJeRfbLZmoxW1D
	 UuUbKgDA5yO1vdgb7cm201CHkhhRXFdlR/0UFZNScctEIV5ZU5jcQiGufTsLJWWPaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=drgNlUtmhzNzjR9dgbLbwJP6/m3oRnhRt4vuJ3yyEiI=;
	b=cOoQPfO3gOkFEsdqkbPpFDJR389k3yER1uXzHF0KiyoNA+R4tLSn4lsJj6AkqlaHOOMZ
	 hmHDO1ASt8MdLGDvtFrH3PZbH1VbqohvJSEjYdHFk9Sb1h7VSYwLwcv8SaAzQzGTssQX2
	 TE1HwuDj+b7A76h0lb73P/gSWGwG41Lf8SjC+fLOBNcjnTS9RlwAV5yFoWZDMSOW1G9yg
	 DLEssgrXM980HNuWAic8q7KbSiDcqY8xCYmXj64Q+np+wwzn1+gJDAAZ9anOFk/jT5egJ
	 M/kGTgH7SEM9Xi9TXOelZAqpcU0sib049c+IfVQKlP8bwrOQQOgP4YRznP8r9HSx61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfrXU8gh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SARM0xHt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4358B606A326
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 13:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4358B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfrXU8gh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SARM0xHt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbfbl900131
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 13:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=drgNlUtmhzNzjR9dgbLbwJP6/m3oRnhRt4v
	uJ3yyEiI=; b=WfrXU8ghBRtui5AITvP9taGMROLg5NEbL5KnlYtJtfHuivEjbWY
	N0MM8XNAodbXrk8lD4O7xRaM9lGcM1ma/Pfr6nE/LwE+kyWpnqGzv8OpyXjtID5g
	sKxkMtmLachCJ9gzlGkv95scmpsJxt1wWJ8+dBi8AUo1F1WMVurmBXW/FkMDQngQ
	94rKUqoDoWP0m495X6Q4yOyP3FAyON8hsyjd1PYLcy0q1aR61Y3ICR3w74+BJOeU
	+/5Yc2SK6s/Z0GQEVb5XZaK0pXujiKqvn+Sl7cfA/tnplFYVtsyD3fcqKKKkNOGG
	hOlvTmCwRfaqlUIpVCNuyj8aGMd8CzxR+Mw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1syr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 13:16:37 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d6036854so4130607c88.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 05:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426995; x=1798031795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=drgNlUtmhzNzjR9dgbLbwJP6/m3oRnhRt4vuJ3yyEiI=;
        b=SARM0xHt1elY82DY12je53y3QNugGx4btmVW5+hV4AH89RcCTKgwixKjIrCEEZeo5K
         GvisMyhn+77qqiCDBqi3Xxywb1pfpiHTiBbsS238JIhTzdRLjglgp8JTy9nzLEI8VtWW
         zcl8ddycUYx1RCM+944asNq7B9BRRDix4O16Cq6EZ7pffgtAsGbK4IGQKnK62SRp07J5
         zdp+wz2Y92dmALcrrn7HpyU+tOhZr6PlBcJP26DMdanxi/KbGbRVGeIoueDOr5Ez8vij
         NPwJo5C2MvIygY6u6jcGpzQyJ/Vcwmzk6E3gbpwa3xnD8WdZYk0A400E3YfOQqss6uLc
         FNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426995; x=1798031795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drgNlUtmhzNzjR9dgbLbwJP6/m3oRnhRt4vuJ3yyEiI=;
        b=EEuV2QmklWeOYVlwhyA057lguqXpfIFj0QHiP069Mylfh3WYOGqf+fi1Fl15oORHVP
         DWDtTDAG2UQEc85cWwzXQJK8BZYaKN05oVzRfeHtpMYWK7Ml9uhF33ukg65AvW4lVP+C
         nMvgPR0DtvUy9d835fFtM710VGv5YVJbYqEaMzn6QO4dbPO/ZilL73nwJZeGg49EuauI
         ymHvu/p1YVVwSV+0Vy1C5Zhw2b7MRVTmX1rgOSSXSuKIFhuC4PazPh6hykzPGpukEIU7
         KPpO5/PlVYpIqfDyFcOXHcjAB48Bm426XoKOOHb97uWshn4m0Q9rqdnyfHXIzn5W6wv/
         EeFg==
X-Forwarded-Encrypted: i=1; AL+hErE0ddee4ooWJfTGADlke8kLFXr876OO95otYUXjA3bpOpFhmFobZOrvQewtjwUf60unJO2bp4NtpRem@vger.kernel.org
X-Gm-Message-State: AB4q+uGmnOSXHAfvLdSfoHWx2T9P+BM6qAcXYKd0nuPSNc8ewXy2psx0
	Wq+pv76Yl7a93y0DPaf42+j9DR6y4XqphgSMkNc1a/p12rEuONYbaIlCmLOfiEEDqGVTJB7yarg
	VZCvzbHpUW2cAzizLepuh6pb6RBucqlqAbuzi76gau4nTAREa3/b4lXHdL4Noj+0j
X-Gm-Gg: AZFdTZfRBotIVBLXZ0r40KWNZoDs45QINfqd3Vdqsk5WCx/FIrtOGeWjh+f9HvFt/xG
	Pi1kQ1EIpbew/OKL7amJSMoJq2QAUHBwq1JJbrGJjXGuI4G6rEbZy52FC5vaiF9IyUxlLMJ0ZiU
	9K7zLhOPiugc+3vjpyzxX+Wgov0yilEKbn8jLnbFhD9kgJshG5xOYvLa/6RsNUAKHlCIMFRJ832
	6bZ5zs0FH6IwM1r3ZqPRAB/G4T/ChMFZJXm8Qk5rQFHtbHRTi2tkNXcWLyI3uRA0m+kiJvL4z04
	Bg8NuzkFw/4GizAWGSSmemQu7CZ1ncK3DVqiwVApoDCoYWXTrD21uHNam4gSRrVRsvyV8M4RjBe
	Oc8owiX2+AOV8XNanDq+O5QFnkEkPygbt4Nnqi4SOM4Blyt97WahcpJFuDzDKOrrGyPAJjFCYx/
	sGPPh6RtxAWI1rvG0ze0LjbFLwUNcjyNlujiTpyuERpJ0=
X-Received: by 2002:a05:701b:21d3:20b0:1b7:8424:f657 with SMTP id a92af1059eb24-1b8ee2d2b57mr1996903c88.32.1797426994935;
        Wed, 16 Dec 2026 05:16:34 -0800 (PST)
X-Received: by 2002:a05:701b:21d3:20b0:1b7:8424:f657 with SMTP id a92af1059eb24-1b8ee2d2b57mr1996863c88.32.1797426994162;
        Wed, 16 Dec 2026 05:16:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm10829661c88.13.2026.12.16.05.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:16:33 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse
Date: Wed, 16 Dec 2026 21:16:07 +0800
Message-ID: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX+KwSWl+yzrmS
 ZY2cYmz8G1WfazK79Js0XlapfZwEgvXqKcS6S8AMMTKToWodcj6i00ABSMRPwR5Ub7MxB8dsJft
 8AUcd/X7PB8Nci49wt/v/LF3uXmqr/3nZ+Zi7H5D7d5sCR5XAFqrhbSK5L/4gYUK840mwgTug/B
 9eoBX9AQw4TdM3jGJs6WXiMJQBilD2oHPn1TDXvreYpapgoP9aD6Av1CzziZ52euQ4MwWdgRUx7
 jV/wWzLorNky9ySxqoHaGlUowklNOJpUCzaMjFo5PfN3SkhYS8Gky+vvaSQnNSSZjezn69tKKDM
 nCS0OyWcGgnec85VTwyZ3b8jRwY7EBIBzEvzcNhwjoPakfXuA1QBTjLgZRzUpln3RSvN+rYvQBF
 4wxcEV19BCJ+FaDBvXGSvsCsiL5dK6JqOzMH/ZoF1eqfxs87kUb0QqY84aTfrokrkZOI/8efXLQ
 hCn2aRxcOGPN2nNlhsA==
X-Proofpoint-ORIG-GUID: jMHCgIX2u8fCaxn1rYeJagvxMltTWoaT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXyvIKxTFOirQu
 MvPybN7jNCCk3HaXqC48J/cVjJPchodhWzmf+snpOlqlWLJ8Nx+uJbz7CB/a7sOGYs7XAm8D81m
 s9yn3uCkwCpEncXVd8Y/IjHY+px2P+4=
X-Proofpoint-GUID: jMHCgIX2u8fCaxn1rYeJagvxMltTWoaT
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228f35 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=sEz2HVmmql3_qO-lHyoA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

The LPASS LPI pin controller loses its register contents when the LPASS
is power collapsed, which happens whenever the audio DSP is stopped or
restarted, whether audio is playing or not. The driver never programs
the pins again, so after an ADSP restart every pin is left in its reset
state: an input with a pull down, muxed to function 0. On the Lenovo
Yoga Slim 7x, this disconnects the clock and data pins of both speaker
SoundWire buses and drives the SD_N lines of the four WSA884x amplifiers
low. The amplifiers never attach again and playback stays silent.

Keep a copy of the values written to the pin configuration, pin value
and slew rate registers, and write them back when the registers no
longer match the copy. Write the value registers before the
configuration registers, as lpi_config_set() does, so that outputs
don't glitch. Also keep the value of a pin that lpi_gpio_set_mux()
leaves driving as it was without writing it. The separate slew rate
registers are shared between pins, so only compare and restore the
fields set through this driver.

Check this on runtime resume. The consumers of the pin controller resume
it through their device links before they resume themselves, so the
pins are restored before the SoundWire controllers restart their links.
A pin controller that stays runtime active across an ADSP restart, as
during playback, isn't resumed, so also register for the LPASS SSR
notifications and check an active pin controller once the DSP is back.
The pin registers stay accessible while the DSP is down, they only lose
their contents.

Since the runtime resume callback now takes the lock, initialize it
with devm_mutex_init() before enabling runtime PM, so that it stays
valid until devres has disabled runtime PM.

Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
through the remoteproc sysfs interface during playback and while audio
was idle.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Also restore the pins of a pin controller that stays runtime active
  across an ADSP restart, from the LPASS SSR notifications (Konrad)
- Reword the commit message accordingly
- Use devm_mutex_init(), so that the lock stays valid until runtime PM
  is disabled (sashiko)
- Keep the value of a pin that lpi_gpio_set_mux() leaves driving as it
  was (sashiko)
- Only compare and restore the slew rate fields set through this driver
  (sashiko)
- Drop "soundwire: qcom: Reinitialize the controller after it lost its
  state" in favour of Ajay's series
- Link to v1: https://lore.kernel.org/r/20261214131721.52837-1-shengchao.guo@oss.qualcomm.com

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 240 ++++++++++++++++++++---
 1 file changed, 217 insertions(+), 23 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index d855fa3bb3a6..4b220244a6ee 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -20,6 +20,8 @@
 #include <linux/pm_clock.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
+#include <linux/remoteproc/qcom_rproc.h>
+#include <linux/workqueue.h>
 
 #include "../pinctrl-utils.h"
 
@@ -40,6 +42,24 @@ struct lpi_pinctrl {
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
+	/* The slew registers are shared, only restore the fields set here */
+	u32 slew_shadow;
+	u32 spare_1_shadow;
+	u32 slew_mask;
+	u32 spare_1_mask;
+	/* Restores the pins after an audio DSP restart, see lpi_pinctrl_ssr_work() */
+	struct notifier_block ssr_nb;
+	void *ssr_cookie;
+	struct work_struct ssr_work;
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -67,6 +87,14 @@ static void lpi_gpio_write_reg(struct lpi_pinctrl *state,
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
@@ -126,7 +154,7 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 {
 	struct lpi_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	const struct lpi_pingroup *g = &pctrl->data->groups[group];
-	u32 io_val, val;
+	u32 io_val, out_val, val;
 	int i, pin = g->pin, ret;
 
 	for (i = 0; i < g->nfuncs; i++) {
@@ -154,16 +182,18 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	    !test_and_set_bit(group, pctrl->ever_gpio)) {
 		lpi_gpio_read_reg(pctrl, group, LPI_GPIO_VALUE_REG, &io_val);
 
-		if (io_val & LPI_GPIO_VALUE_IN_MASK) {
-			if (!(io_val & LPI_GPIO_VALUE_OUT_MASK))
-				lpi_gpio_write_reg(pctrl, group,
-						   LPI_GPIO_VALUE_REG,
-						   io_val | LPI_GPIO_VALUE_OUT_MASK);
+		if (io_val & LPI_GPIO_VALUE_IN_MASK)
+			out_val = io_val | LPI_GPIO_VALUE_OUT_MASK;
+		else
+			out_val = io_val & ~LPI_GPIO_VALUE_OUT_MASK;
+
+		if (out_val != io_val) {
+			lpi_gpio_write_reg(pctrl, group, LPI_GPIO_VALUE_REG,
+					   out_val);
 		} else {
-			if (io_val & LPI_GPIO_VALUE_OUT_MASK)
-				lpi_gpio_write_reg(pctrl, group,
-						   LPI_GPIO_VALUE_REG,
-						   io_val & ~LPI_GPIO_VALUE_OUT_MASK);
+			/* Not written, but needed to restore the pin */
+			pctrl->value_shadow[group] = out_val;
+			__set_bit(group, pctrl->value_valid);
 		}
 	}
 
@@ -279,6 +309,19 @@ static int lpi_config_set_slew_rate(struct lpi_pinctrl *pctrl,
 	sval |= slew << slew_offset;
 	iowrite32(sval, reg);
 
+	if (pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) {
+		if (reg == lpi_gpio_reg(pctrl, group, LPI_GPIO_CFG_REG)) {
+			pctrl->cfg_shadow[group] = sval;
+			__set_bit(group, pctrl->cfg_valid);
+		}
+	} else if (g->slew_base_spare_1) {
+		pctrl->spare_1_shadow = sval;
+		pctrl->spare_1_mask |= LPI_SLEW_RATE_MASK << slew_offset;
+	} else {
+		pctrl->slew_shadow = sval;
+		pctrl->slew_mask |= LPI_SLEW_RATE_MASK << slew_offset;
+	}
+
 	mutex_unlock(&pctrl->lock);
 
 	pm_runtime_put_autosuspend(pctrl->dev);
@@ -563,6 +606,10 @@ static int lpi_build_pin_desc_groups(struct lpi_pinctrl *pctrl)
 	return ret;
 }
 
+static void lpi_pinctrl_ssr_work(struct work_struct *work);
+static int lpi_pinctrl_ssr_notify(struct notifier_block *nb,
+				  unsigned long action, void *data);
+
 int lpi_pinctrl_probe(struct platform_device *pdev)
 {
 	const struct lpi_pinctrl_variant_data *data;
@@ -619,6 +666,14 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	if (ret < 0 && ret != -ENODEV)
 		return ret;
 
+	/*
+	 * Taken by the runtime resume callback, so it must stay valid until
+	 * devres has disabled runtime PM.
+	 */
+	ret = devm_mutex_init(dev, &pctrl->lock);
+	if (ret)
+		return ret;
+
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
 	ret = devm_pm_runtime_enable(dev);
@@ -639,31 +694,32 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	pctrl->chip.label = dev_name(dev);
 	pctrl->chip.can_sleep = true;
 
-	mutex_init(&pctrl->lock);
-
 	pctrl->ctrl = devm_pinctrl_register(dev, &pctrl->desc, pctrl);
 	if (IS_ERR(pctrl->ctrl)) {
-		ret = PTR_ERR(pctrl->ctrl);
 		dev_err(dev, "failed to add pin controller\n");
-		goto err_pinctrl;
+		return PTR_ERR(pctrl->ctrl);
 	}
 
 	ret = lpi_build_pin_desc_groups(pctrl);
 	if (ret)
-		goto err_pinctrl;
+		return ret;
 
 	ret = devm_gpiochip_add_data(dev, &pctrl->chip, pctrl);
 	if (ret) {
 		dev_err(pctrl->dev, "can't add gpio chip\n");
-		goto err_pinctrl;
+		return ret;
 	}
 
-	return 0;
-
-err_pinctrl:
-	mutex_destroy(&pctrl->lock);
+	INIT_WORK(&pctrl->ssr_work, lpi_pinctrl_ssr_work);
+	pctrl->ssr_nb.notifier_call = lpi_pinctrl_ssr_notify;
+	pctrl->ssr_cookie = qcom_register_ssr_notifier("lpass", &pctrl->ssr_nb);
+	if (IS_ERR(pctrl->ssr_cookie)) {
+		dev_warn(dev, "failed to register for audio DSP restarts: %ld\n",
+			 PTR_ERR(pctrl->ssr_cookie));
+		pctrl->ssr_cookie = NULL;
+	}
 
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_probe);
 
@@ -672,16 +728,154 @@ void lpi_pinctrl_remove(struct platform_device *pdev)
 	struct lpi_pinctrl *pctrl = platform_get_drvdata(pdev);
 	int i;
 
-	mutex_destroy(&pctrl->lock);
+	if (pctrl->ssr_cookie)
+		qcom_unregister_ssr_notifier(pctrl->ssr_cookie, &pctrl->ssr_nb);
+	cancel_work_sync(&pctrl->ssr_work);
 
 	for (i = 0; i < pctrl->data->npins; i++)
 		pinctrl_generic_remove_group(pctrl->ctrl, i);
 }
 EXPORT_SYMBOL_GPL(lpi_pinctrl_remove);
 
+/* The bits lpi_gpio_set_mux() and lpi_config_set() program */
+#define LPI_GPIO_CFG_MASK	(LPI_GPIO_PULL_MASK | LPI_GPIO_FUNCTION_MASK | \
+				 LPI_GPIO_OUT_STRENGTH_MASK | LPI_GPIO_OE_MASK)
+
+static u32 lpi_gpio_cfg_mask(struct lpi_pinctrl *pctrl, unsigned int pin)
+{
+	int slew_offset = pctrl->data->groups[pin].slew_offset;
+	u32 mask = LPI_GPIO_CFG_MASK;
+
+	/* Some variants keep the slew rate in the configuration register */
+	if ((pctrl->data->flags & LPI_FLAG_SLEW_RATE_SAME_REG) &&
+	    slew_offset != LPI_NO_SLEW)
+		mask |= LPI_SLEW_RATE_MASK << slew_offset;
+
+	return mask;
+}
+
+static bool lpi_slew_lost(struct lpi_pinctrl *pctrl, unsigned int reg,
+			  u32 shadow, u32 mask)
+{
+	return mask && ((ioread32(pctrl->slew_base + reg) ^ shadow) & mask);
+}
+
+static void lpi_slew_restore(struct lpi_pinctrl *pctrl, unsigned int reg,
+			     u32 shadow, u32 mask)
+{
+	u32 val;
+
+	if (!mask)
+		return;
+
+	val = ioread32(pctrl->slew_base + reg);
+	val = (val & ~mask) | (shadow & mask);
+	iowrite32(val, pctrl->slew_base + reg);
+}
+
+static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
+{
+	unsigned int pin;
+	u32 val;
+
+	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
+		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
+		if ((val ^ pctrl->cfg_shadow[pin]) & lpi_gpio_cfg_mask(pctrl, pin))
+			return true;
+	}
+
+	return lpi_slew_lost(pctrl, LPI_SLEW_RATE_CTL_REG, pctrl->slew_shadow,
+			     pctrl->slew_mask) ||
+	       lpi_slew_lost(pctrl, LPI_SPARE_1_REG, pctrl->spare_1_shadow,
+			     pctrl->spare_1_mask);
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
+	lpi_slew_restore(pctrl, LPI_SLEW_RATE_CTL_REG, pctrl->slew_shadow,
+			 pctrl->slew_mask);
+	lpi_slew_restore(pctrl, LPI_SPARE_1_REG, pctrl->spare_1_shadow,
+			 pctrl->spare_1_mask);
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
+/*
+ * The LPASS is power collapsed while the audio DSP is down, also when the pin
+ * controller stays runtime active and is never resumed to restore its pins.
+ * Restore them once the DSP is back.
+ */
+static void lpi_pinctrl_ssr_work(struct work_struct *work)
+{
+	struct lpi_pinctrl *pctrl = container_of(work, struct lpi_pinctrl,
+						 ssr_work);
+	struct device *dev = pctrl->dev;
+
+	/* A suspended pin controller restores its pins when it resumes */
+	if (pm_runtime_get_if_active(dev) <= 0)
+		return;
+
+	scoped_guard(mutex, &pctrl->lock) {
+		if (lpi_pinctrl_lost_context(pctrl)) {
+			dev_info(dev, "lost pin configuration across audio DSP restart, restoring\n");
+			lpi_pinctrl_restore(pctrl);
+		}
+	}
+
+	pm_runtime_mark_last_busy(dev);
+	pm_runtime_put_autosuspend(dev);
+}
+
+static int lpi_pinctrl_ssr_notify(struct notifier_block *nb,
+				  unsigned long action, void *data)
+{
+	struct lpi_pinctrl *pctrl = container_of(nb, struct lpi_pinctrl, ssr_nb);
+
+	switch (action) {
+	case QCOM_SSR_BEFORE_SHUTDOWN:
+		cancel_work_sync(&pctrl->ssr_work);
+		break;
+	case QCOM_SSR_AFTER_POWERUP:
+		schedule_work(&pctrl->ssr_work);
+		break;
+	default:
+		break;
+	}
+
+	return NOTIFY_OK;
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

