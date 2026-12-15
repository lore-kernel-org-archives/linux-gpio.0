Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326402;
	b=ghn6GfGC7SNVD6eMuPG6oe614CtoxFlBcGTDk65MVK66v1Di1JydGQd9RJZHSgE4LkAk
	 PFDvuTAieEsbanWMskIfzLwJ5D3gTlKilx/BZ+Igy3Gmk2uHBWuCGdHECqRjDT0csXNQD
	 JG/0GAORW6JUmSs1GBHVDTEjhja4d1bXEQiDc9w4l7vGYZ17QR3qBR39Oc40BcoAYxnw9
	 nHokxEkbV2mqbagfkTaxVycDzKZva8no8K29lXXagulDKIwNHxXc2mSD2PPOr0MXhVlM4
	 wi+eZAGZwMmbXDQ5Yt7hDw6pXAS4gxzzbS4GdbRi9SHYYj+PtlGJNYaiUVFr5p0DUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=;
	b=Ql3cNmyDqixPf4mdFanZo31ES2wW2XI7IufZRtLEMS4wOP16+GMkknFKnstiEqNEPjeq
	 xehupv+Rxk5+KpALBiGA0CAnYruECb/zZhI6FzWCOWAXZW1xAk/HP/Bd7s3MuUlrfVPKp
	 Ceblypax60KMVfiJFcpt9PbMYlTZKV0cGbeExeeShtbmhhp2RghRz7tx9Y+ATaFrGqPtT
	 dcvCNCpQkct1vaeXw1n22+SHN825VAOzPFa6HvS79lYX4ZHz4CjgujYI1QZPkX6w33d7M
	 x6LdvvZw4U6ZlBsWhuGYsqTieBl0jIzxVh8aOwPDAR/PR87e1HHUZhxrrYNU2Q5Z1UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PF3U29zB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmznAZmU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44D5606A33E
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44D5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PF3U29zB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JmznAZmU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF988kT2763030
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=; b=PF3U29zBzygljm3w
	uBh/ymGvThsRzXncwY3URWJKBRospqow+z6yrnQn7MNFE6zOe7Ixz3QtoZvcfJ5L
	KRe+QRNeEf0POIzEO8WHnBpG+4Ni85ZdIphki5tOch3fNjv9OeISXldEl7A6DjRg
	k8m+xNQe2mmdfLqXZSVtGX1Ocky9BS4Ss4lKtaiCwJ+pib/NvByqe7GOegthqd6E
	BSZx+Pbv/JIchimhKivi1aZWf3fz6GDkUQg72yvUFXJzPYdbhKpGEoPDkPUFlhx+
	waUgWsqRQ1OW4pC13TP9g6Pcnpv83j1UIPyNpKXt8uQy69OHa/oZNnkWM3psQMLu
	rO7lsg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saeg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:20:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55db3f05536so7951071cf.3
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 01:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326400; x=1797931200; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=;
        b=JmznAZmU3yezRYhg7TdMI1UpFdjXFSvbyR6yIWnI9A0q+ILXchhSXPSBnNgp5YXlZb
         3cvf3Pl5bQO4/QMgVhKtwUJmnrlvXhOmPiby+f4EucMiQ8mkowob3HZJzJl1X3/CR1vZ
         T12UsOfx1m2k3QfDKRAWfdli21YaZY3++8qUle/tCSf2zdPT4fzjURIk6p385NP8rXBl
         nkgRXLPrD8rOlA0s1ah5s4MLuS6/VbDS36czotQpxKC7Pq0hYm/99xSESRq7OMgySqj8
         zycEvegsx8K0L8QiGqevjpqCdO0mrq6aCvl0lf2Tjns0G7NVPAL8JRbTmvXRSC1ZTANl
         tBig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326400; x=1797931200;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KlYPUALPXVwcnMtOD9gWLEwRW4u3m6g/S8v3TOIB0ek=;
        b=Cd2KQjueLZ6zF7WX38XNGJQAMMNua5944b3IxNfG0wtug8leHN++H7XGFIIZ7as7Zg
         z3Ov6Vf8S5dCU6cbQyVsSw6IbDc6ZtZ7ay0sh0q+LN/55TnBeiyohsflYZGG+yiUr370
         q+GdpfyNB2QoSYHcwNuq4WmfOmo5ccTooKnkzBTsWanNEhyBc91m02APW23O/6n85qk2
         YNliQrkyGRBTQEaY57WZHH3J1VXb3Z+7tuLvvKDCLhQdf62144ObgUGVrdPbF3MQAYTh
         RFRWm0D0HLxyzhZmcKuKXkDp9rAxlc0pXTs/kwGwYShkh0dVNZrcIcSDRoGHkxL857kO
         YFsQ==
X-Forwarded-Encrypted: i=1; AL+hErH3+/MyD+7yAOjp64ZAtanZVxEbhHSH6+AZH8PpPc7Gt7+85IU9YIIXQ3Wf24m4jHuxg3XBuOm4eay0@vger.kernel.org
X-Gm-Message-State: APuU4Z+E8uAj0mbIeRdDhENQ9qAzHHTnXj4Yx8SYbznUOEeJvp6KrzyQ
	V9PribFUtyF4qWBn9TCdizMCXUmqC3HHq3X1uCWZ5uNoJANsC81JrexVIOcb20A9RCs2cf1wtxI
	mIf+8Wp+cCVZbrceT36q9PGWsW8/FBGXyY5IEdn50GEwfdomK4UQpN0IcKxcpnQ7E
X-Gm-Gg: AZFdTZe81PbLxUIPgfhdU3I0dqtsqKQY13T+C0kUdgeCj3acLFAIkoIb4AENuNgscIW
	L1gR3HhObHUUO1GZltZL0eWmW24RkXdXhKdweUVob+oHEWfzTOOlANPHMaRCZh0C3O0uARm/JFR
	PGHdgs7FYE6b2InhJyYC/MSCOUZbYCb5o0h79sDsU94dABagZ7EVsj7TpuTmdFMHaaiawDstbRO
	r/Yw+kcbxSWFFVMtqgRC772Rqf5LQqwXFIJFlhZXUFagHuPK50PCzYPOsRe3KFbsXrxLdNQ8RIP
	8CR6yug0HACYY9D3qICgJH3uHkTmll3qd+QCgE9LfoDrID9Zk7ibMVlZkSnAJ90K+n4h6SbsP46
	Z20cxxT4hvvrJbXoZhc0oCvs91AH/5FY6kNGv37Zmz2SoJW1G0SzBJf+6FFfvoFZ9Q+caqJdJLk
	mr1ZrFuCkGi9MPhfVtC4fh9QiXdaxMCiLGR4s6qfjZPhDbUnpIvTluyCbZ0mBJ2a6CtmRsHFmj
X-Received: by 2002:ac8:5e09:0:b0:537:59b4:3338 with SMTP id d75a77b69052e-5602fda3d02mr32775791cf.25.1797326399881;
        Tue, 15 Dec 2026 01:19:59 -0800 (PST)
X-Received: by 2002:ac8:5e09:0:b0:537:59b4:3338 with SMTP id d75a77b69052e-5602fda3d02mr32775121cf.25.1797326399163;
        Tue, 15 Dec 2026 01:19:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm308978e87.83.2026.12.15.01.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:19:50 +0200
Subject: [PATCH v2 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes
 the pin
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
Message-Id: <20261215-rb2-bt-fix-v2-2-4917e6ff4a5d@oss.qualcomm.com>
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
In-Reply-To: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zR3Ff8++ccaJdY6DuUxLZKjQosHTjasN+z4Rc51snvQ=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Yim+WdhLz3Uj7JzhqizgnimrVHPBk996vM/K0jsGxx/
 9Pi7d6djMYsDIxcDLJiiiw+BS1TYzYlh33YMbUeZhArE8gUBi5OAZgIZwgHw1y70hQ3c53HK1pF
 H1kHPyr2fDx7n+9CkUPlvI+O8a+VnHxjV4TcCcs1/gYMzl82ztzOHjFhC+tFtfQZv/2jr538Lzn
 xRuzO12W+Rvlrnhku42pvYZz/WvFSnPTfgrc5Go/+SPu2TPo46cdrXdOVDtoMNYKCqooVvhKciY
 YsXG9fF50OPfOjLUGibFni8xbb+qtnbih/Pfxrn23cG9dXYgpVZ58IT5cWipRhvPrX8cCPDp3Og
 qN7Xt8VmKm+Uuzj9Pce7qE3K3OKVdSmBvjme71ptVN7zdy5vfzjgYUO5YXd6hmZ3JPLxMU2W4gG
 R/Ylv08NuLZj9Qw2+a47TgWtLXJzX7TxzZnNvZq5XywRAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX+bFi+1kGCYn2
 ryyUI6KkC7QLLWJtrX/Xp1VlaSwae10LrRmz+EgJc7CkTcJsMQOkEgBXQD2mslr8mo22Hlalsi8
 NwrSE2/fRkjEhGVoM1HzqONSJKsItPk=
X-Proofpoint-GUID: yEMgw1f-fJwavOv44vIx3_KLRCnvOhnG
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b210640 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=r289kPQgLYlRFqxxtFcA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: yEMgw1f-fJwavOv44vIx3_KLRCnvOhnG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX1ZBZWc4R+9uB
 OfqI4Wjw4nDsSTxwfhFFjtbb76rrQgnvDM/eAy5YeZhcxxE8qHPqQegdoXEY00iWIBmgUMcGlXH
 NMLlgGNVsolj9FQk8OrEsLDsAw+jKEbj9saHgLM6whyIgisZPfRbQymLHgEQlPSsawUnf9BwnM6
 yySBD40lP8moEriA2Mnix4NDFRPu5P2DRldUdAAulpH/VMUvcxGhsRJ6hLGfVXN/lhkkYSlxIty
 cdVBniTJasrz7tApUHNunZCBs1hfZugJ6vVjttfXZGHuq8mLdk47Cks3Oqkr3RwLBFJIW9y16P2
 UgmmTg3cke3yhfmwbaxmqXGSOiZ2nnLR7hikZqQzIySrCbhAmKHuimQy/vCzv54SuDMGbDbCRHQ
 ctW0m+X0/a255AxmFqx3ClkSwnMJJRJT8IT1RYiRi6LJ3Qj+13bJegU+nSLq30ZYMvIaayxbKYN
 Krr9nTodFBN2+nz9V0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
it to another function. The pinctrl core isn't aware of that, so the owner
of the pin silently loses it and can't get it back by selecting the same
state again. This broke Bluetooth on the RB2 platform twice, as the wakeup
IRQ was stealing the UART RX pin.

Track the pins that pinctrl has muxed to a function other than gpio or
egpio, and warn if an IRQ request remuxes one of them. The flag is updated
under the same lock as the mux register, so the check can't race with
pinctrl changing the state of the pin. egpio is treated like gpio, as the
pinctrl core allows such pins to be requested as GPIOs too. Pins that
pinctrl hasn't claimed aren't affected.

Once the remaining users are fixed, such requests can be rejected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 63 ++++++++++++++++++++++++++++----------
 1 file changed, 47 insertions(+), 16 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 7230780ee8d2..793a525d61db 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -64,6 +64,8 @@ struct msm_pin_state {
  * @skip_wake_irqs: Skip IRQs that are handled by wakeup interrupt controller
  * @disabled_for_mux: These IRQs were disabled because we muxed away.
  * @ever_gpio:      This bit is set the first time we mux a pin to gpio_func.
+ * @func_muxed:     Pins that pinctrl has muxed to a function other than gpio
+ *                  or egpio.
  * @soc:            Reference to soc_data of platform specific data.
  * @regs:           Base addresses for the TLMM tiles.
  * @phys_base:      Physical base address
@@ -86,6 +88,7 @@ struct msm_pinctrl {
 	DECLARE_BITMAP(skip_wake_irqs, MAX_NR_GPIO);
 	DECLARE_BITMAP(disabled_for_mux, MAX_NR_GPIO);
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
+	DECLARE_BITMAP(func_muxed, MAX_NR_GPIO);
 
 	const struct msm_pinctrl_soc_data *soc;
 	void __iomem *regs[MAX_NR_TILES];
@@ -178,11 +181,9 @@ static int msm_pinmux_request(struct pinctrl_dev *pctldev, unsigned offset)
 	return gpiochip_line_is_valid(chip, offset) ? 0 : -EINVAL;
 }
 
-static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
-			      unsigned function,
-			      unsigned group)
+static void msm_pinmux_mux_pin(struct msm_pinctrl *pctrl, unsigned int group,
+			       unsigned int i, bool irq_request)
 {
-	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	struct gpio_chip *gc = &pctrl->chip;
 	unsigned int irq = irq_find_mapping(gc->irq.domain, group);
 	struct irq_data *d = irq_get_irq_data(irq);
@@ -190,20 +191,12 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 	unsigned int egpio_func = pctrl->soc->egpio_func;
 	const struct msm_pingroup *g;
 	unsigned long flags;
+	bool stolen;
 	u32 val, mask;
-	int i;
 
 	g = &pctrl->soc->groups[group];
 	mask = GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
 
-	for (i = 0; i < g->nfuncs; i++) {
-		if (g->funcs[i] == function)
-			break;
-	}
-
-	if (WARN_ON(i == g->nfuncs))
-		return -EINVAL;
-
 	/*
 	 * If an GPIO interrupt is setup on this pin then we need special
 	 * handling.  Specifically interrupt detection logic will still see
@@ -220,6 +213,8 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 	raw_spin_lock_irqsave(&pctrl->lock, flags);
 
+	stolen = irq_request && test_bit(group, pctrl->func_muxed);
+
 	val = msm_readl_ctl(pctrl, g);
 
 	/*
@@ -254,8 +249,16 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 	msm_writel_ctl(val, pctrl, g);
 
+	if (i == gpio_func || (egpio_func && i == egpio_func))
+		clear_bit(group, pctrl->func_muxed);
+	else
+		set_bit(group, pctrl->func_muxed);
+
 	raw_spin_unlock_irqrestore(&pctrl->lock, flags);
 
+	if (stolen)
+		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%u to GPIO\n", group);
+
 	if (d && i == gpio_func &&
 	    test_and_clear_bit(d->hwirq, pctrl->disabled_for_mux)) {
 		/*
@@ -269,6 +272,34 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 		enable_irq(irq);
 	}
+}
+
+static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
+			      unsigned int function,
+			      unsigned int group)
+{
+	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+	const struct msm_pingroup *g = &pctrl->soc->groups[group];
+	int i;
+
+	for (i = 0; i < g->nfuncs; i++) {
+		if (g->funcs[i] == function)
+			break;
+	}
+
+	if (WARN_ON(i == g->nfuncs))
+		return -EINVAL;
+
+	msm_pinmux_mux_pin(pctrl, group, i, false);
+
+	return 0;
+}
+
+static int msm_pinmux_free(struct pinctrl_dev *pctldev, unsigned int offset)
+{
+	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+
+	clear_bit(offset, pctrl->func_muxed);
 
 	return 0;
 }
@@ -289,6 +320,7 @@ static int msm_pinmux_request_gpio(struct pinctrl_dev *pctldev,
 
 static const struct pinmux_ops msm_pinmux_ops = {
 	.request		= msm_pinmux_request,
+	.free			= msm_pinmux_free,
 	.get_functions_count	= pinmux_generic_get_function_count,
 	.get_function_name	= pinmux_generic_get_function_name,
 	.get_function_groups	= pinmux_generic_get_function_groups,
@@ -1241,9 +1273,8 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
 	if (!try_module_get(gc->owner))
 		return -ENODEV;
 
-	ret = msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);
-	if (ret)
-		goto out;
+	if (g->nfuncs)
+		msm_pinmux_mux_pin(pctrl, d->hwirq, pctrl->soc->gpio_func, true);
 	msm_gpio_direction_input(gc, d->hwirq);
 
 	if (gpiochip_lock_as_irq(gc, d->hwirq)) {

-- 
2.47.3

