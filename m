Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528656;
	b=LdOzfgNmFNFOJQx7a9YZlcEOtWopATvrwO7gHXruUX2WL8EDRkxM+wJPnlCUIofsqwhd
	 xz5CpWcK5YnJct9cXgVzMpwJxbzrumpmtqEkR7GR0J94GlWZLHz+Q0krbRIaqd4nVbonV
	 zpB7laZqmPEbze6a6NkVr+fXniamNddbIGNO2Ywu1+Yo8Oz4xUZaqxoWcqaEsbrH6glxV
	 qtbUXyoV5sHwFTPMJam4kBMzD5DLV9QETYLCmLBaUkS5nNfx0prTWbWaILltgOqUMMCMO
	 YQjmrnhpgK9wYY+PC2tyDWaK/bUiz5MkFrFXHXiRCWvGXB6QeSgu7MJ2YAnFaqgRVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
	b=s2iduAtffy03ve3jETAWoSYFNjYn0AC9vg5gCqpbKbElwbjJwa+InDllFvow8Lde93EB
	 CepWEF7E7LKL5KW2r16YH9Nw7MRtePZZ8ulM4CA8fyp5o/ftlfOcNxj98fx/6Ijpi9TmA
	 kfcNlMSuuUFbMlakgfnnAdprrSZhM6/RytlarP8hgx+z5MNmyzwedn5P4jz76OigengSM
	 KS7tQSedjpYcRr1zawWFuAqA75u2RxHYsGgtAFZHUt3ujFgRhjVO9QQWPq8mrGv2oCNM2
	 3X6xy+IJLot8ZDybL6HEam8ONsWoryskJqZVKoJZGZrqprsqCfZJD/g+Q1+O5qyVKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlE5I7cG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JElRP/0f";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5088D606A697
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5088D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlE5I7cG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JElRP/0f
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Pgg3696416
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=; b=hlE5I7cG/bHJGD3l
	YwWoljg18oN9ryntFE4SYpWjPlB+WFA2JAGdNsRc2i92s+a1kSSB+Y2LHsob9/Kq
	V68uO6uii9KsT9IvF9kkRSymRI8s6iPTHBJR2n73AmY9gJ5jfUM5YG6rHBr6G31U
	w7ZjtkzbpWYevZvNMTvO6QUOzEjWinlWQhTE5e3iXpLZZ/T9KyQOpf+sEW11hnJK
	HxLjtGNZAnkIHZPKsz9RWn9Ssew8S00FFs5IMNLrakPkpsgO4HsKKuzV4HrFORQD
	fLvK+aI+P665VADkyXlsXxN8YVkMi2Pa4jSOwzi2TzeMVSnpckbGFIEYmkPbQRcA
	SQBwiA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwrt6u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so271494385a.1
        for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 09:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528648; x=1798133448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
        b=JElRP/0f8qy5dOjGT8foIseEVvtZcxWimE+lIpx6FSWOqqQoxufEJozvKtzVfsBcTZ
         wdKt3oZ1GT7Utmmw7C1RkvtUC0y4tDIGIiXfYn6wdj6aEU+KDry8ssnMip5PCaxPbel8
         5btEr71z7Y0yJGwq2LAg+A/04suIlqfxlU3Okiw5fz3+cN30356lGkxpb9UqOLPYaBkd
         Vzarxg6CyG9sDniIaZFtT9eo/PSA2DUU1uV21MQPAwsLmTOFBhdKZ7YhK9Hj7XlACl7a
         nyeU70xLUJE9/PEjwW3B8DCUXATvMIgrifA9Cxv1vw3s9mHUmeInjVx26EFvQ7D1dGvd
         MpFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528648; x=1798133448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
        b=QbLm3TN7gx2VfhbRdCoxHMq9ZODRtQLfm5zW2zOPywuTZdfRA2kPBfqG0pOa2t+d2h
         xdC2AT2Nl6RZD0CF6ImZLqt7rjjE/qZO2MakAYd0D9Peb6bF+Rry50PIOtC5IaHyv6Y5
         OkXejlHPIso6lcQIWO20R7qt2Gee1r+wdLE0W6mt/LqnagRsSqNh1blPo5I8phUp8GiO
         Zrxzh/QLyXX2plXdZeBbJYh0KqN5RhyFpRUPnJA8sww/EYqUK3JIVZ8jW3hqwfVuZtDp
         15BP/sJ+mCG2A60SlcDAaM0dQZAQIo+ZhdhjQx6T+Uoa+qggKyVjI7t20sJM/fc00Fww
         /Cow==
X-Forwarded-Encrypted: i=1; AL+hErFgEEkJcAri2WUDs1yv+XT/ImZ9Dg42zOH3+q1bXif5uPmcMqyu5nq1sIaVw9EvVrJo6PQUV6F6EQ7o@vger.kernel.org
X-Gm-Message-State: AB4q+uHG24XHhHGGWp6LQ0UsQaJTZqqtgXU2eENzjYvx0Td2SnAkajez
	r1Zp7JKB+uWAp/XU6FEFTpSsLGD04Lx8ilxDVpRYjnPZTGrg9UPbjIdgqfo6a1VPu7ohAB56gz0
	Rnwuw4waguxlvKLZL30TbvbS0hCZbTccCTQJp4jkojHL3ry4kY2z5kebeG2Wzg9SiGr7vBpM2
X-Gm-Gg: AZFdTZdk904bHaJzwneNrER0adBsrtoedVaSK7qYYvBhsNQXKIF3+xvIbV3s4zi8Uue
	JMtvq5jZcvcaR+AqZVFcd3MyviPCRs6P3eXZZno0iGfxOEe4uT2MHKuDP/cXW5mUPbwxuULnKYs
	Z017/JGoE8jVv+ZQsLN6dSaAGI9f4oz55VbjfDGNxnhmrTRuK6olgNvs/UU9bNDgsNAXNHK7uh5
	RJfF+tXZxui8LWXJFFl/O3PdxEG9FfLgm240fPLXl+4JPl95E9rAl7L7d6hc4GRmkBvXbvYp/EV
	/AfFPy6Z3FEC3jzp68RhjB4nC1yk1LfP1WTkH51XB9uTtBbnZeXo0EHykiWthDUXdkGcx9wN4mB
	SPtcufDw+u5sFiRszT1EHv5u1CpDaWEo6pnVQChtNtGpVSgnGJ66QKP3lXRVSqPFeR2IORMFZ8u
	VwuhmFzfNIOZWvQ+ok9uDvMDXAQu9CluI5bkfZS/JpExqOAsFj0OUd8HNFnyAVYemtoMPvuY3r
X-Received: by 2002:a05:620a:4005:b0:93e:c12c:fbc6 with SMTP id af79cd13be357-94f14208d75mr432369185a.83.1797528648154;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:93e:c12c:fbc6 with SMTP id af79cd13be357-94f14208d75mr432359885a.83.1797528647540;
        Thu, 17 Dec 2026 09:30:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:10 +0200
Subject: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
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
Message-Id: <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+kEZ4XOXWbtXGm8SaBjLmpjuusVrsczZlttc6wMxPt4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw9QV9R2JzVwnMfHfEsl8JYnsykSMYso4spA
 aVKF8984h6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPQAKCRCLPIo+Aiko
 1WxTB/oDjFJiBx1U+ZMncwfD7xnBajsazxKa/MCXF0RAhRF8Bog/c8OYUp7ynhlmGn67YYFozMg
 FX1riSxcysmYGrbr3kj/Gd0kGFz0luyn2avZ2NCzGWqBymxTtLDMvWAIKRPcVrpU2Y0v3LqUjMo
 /vlIPYPavdueK1KuYrqoT5ZLQq3wbKVwNrdkZPAp7AXG++AvjyGYIoUGucKFwhASUhvwCNGaG8y
 /AecQqk+fVFjPC21dC/pkM3pQoTgYIKevLNYLvd9IJBM+oeHE1U2Gqg2G/LppElKMLpiiA/3wD+
 iA4Lf/qXOHVJ0laMlBMJHLGGkBirje5ZV1frtS/rTdwgvmj2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX9xBOWQmlMBGp
 Q00T6jGFzfnSvITHqhgHys0HDvtLCTlgeCPoKKJuvpgZzDALkeDsP+s92U0ri8JpUsbo3lyozj1
 K51coj6p/NTfMhctkrkTN1mA/QS/KQI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX0Ij6Utxzq0RL
 Zreijx7prMWOkgJPrZIEJC/djNbwmSfDEd2Zjm4R/tWgx0S9tji9y7m1bLXjWy7rNkfXKZjH2Ap
 HzT5iR+8zFnpPHqDPtFRKwLzrUaAbUkAR//Q07epCkSFmN5Atj/hHkLLBg5nBuzKX73nieKC960
 qT4+iJe7M/pDPwsTWZxXr7WORWhE0xPDi9KDHy89L3DQULq3WirTVbWXoGBaDwNJwO0gFRc/tNR
 Q9Sci536rPmmlQttOdv2dd/Ilzk3uZBtCAfnA+mDS0xhF5vmgSsPjli66kJBSS5Ooxa5cRJBPsz
 QBvi0Wg5gp1QB+w+SioW6BIjsgLU4x3p8wk6u+d8iivOKxFd8Kqz3yXLo9pLDbv+RgEfg5kMFu6
 9nsvKA5gZvDU1m1rBVbMxoyjcIDDLZq7PYTMf0NjZywttggfzBxB47PIXvCw3ItmTjaxLleqM8H
 gE7VMUPAFNImCyQCKwA==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b241c49 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: qskNTqHKdhXqH2YGkFqyd6bOajYx-DXe
X-Proofpoint-ORIG-GUID: qskNTqHKdhXqH2YGkFqyd6bOajYx-DXe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170069

Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:

  Bluetooth: hci0: command 0xfc00 tx timeout
  Bluetooth: hci0: Reading QCA version information failed (-110)

Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.

Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
considers the default state to be selected. Selecting it again on runtime
resume is a no-op, so the UART doesn't receive anything until the port
goes through a runtime suspend.

Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
platform") depended on uart_add_one_port() suspending the port before
registering the serdev device. This is no longer the case, as probe now
holds a runtime PM reference across that call.

Select the sleep state, which has RX muxed to GPIO, before requesting the
IRQ. The following runtime resume then switches the pins to the default
state.

Without a sleep state this would silently change nothing, so don't use the
wakeup IRQ on such platforms, warning about it instead.

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..6b476b0471e3 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
+#include <linux/pinctrl/consumer.h>
 #include <linux/pm_opp.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 	if (ret)
 		goto error;
 
+	if (port->wakeup_irq > 0 &&
+	    of_property_match_string(pdev->dev.of_node, "pinctrl-names",
+				     PINCTRL_STATE_SLEEP) < 0) {
+		dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
+		port->wakeup_irq = 0;
+	}
+
 	if (port->wakeup_irq > 0) {
+		/* The wakeup IRQ requires RX to be muxed to GPIO */
+		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
+		if (ret)
+			goto error;
+
 		device_init_wakeup(&pdev->dev, true);
 		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
 						port->wakeup_irq);

-- 
2.47.3

