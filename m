Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126752;
	b=JXqIEvxdaM1VllOgt8KzbBaHUz491jjnp7Bb6K8kozvowKV4JnwHsyIOK05nefnci4wP
	 hQUEK98Y0pVBkCp10rWb135b2+xVAoYLyK9U/94lpFtDRTDBIkpYPp9eHZbX5czUoMKiq
	 O3/p9K2ABnalvIFiGkOEbxI6fX3nHSmAAM527KYIIYkSfoJZ/w4qxH3l1SErScf59RQHu
	 Xa5BqCR3Zav99BArcoNuQjtxwCSPNNiMBb/lzLdVwFKTUEuU9KYvebmJ82ixACwEBdThn
	 SW3X1gZndo7a9x2Z0Q6HApYqUBlTSAQh1YqJ2txQT6OeJR4rUpH1SrgNVlae0L6XljQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
	b=1rk23RBe0pA0LFcquMFDpeDMwFcVoMIxB3Bp0dRWk+e+ZqZLSSoT5ODTVXdT1iIO0MF/
	 X1uyv4HwLIV1tsM+m+UpSLoAw6y1MNguM/oE5n0wIvCyJoDr2jmLY7rcN3RsQVly57jiV
	 xOUG1olmybL2CdZZNVwLPeWOV3pOWDkHy4AW3/DRmQEgjWR4cGMBDMTUaQc6hAgrP77aF
	 XjhEum9etSybuxDEa7lKj+MDdMbMqlIOgooLwcK1YH2iklEheBJXNRsLz5wnyjTkokmIl
	 qVKEJP76hXkq/dYaeSOsiadY67hev1wdUlreX483cJGWc6WhohMaqEmikwirtwidFbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24697606A684
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24697606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD19Quq1847925
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=; b=Qz6CwIOI+1J7C3WJ
	o27hxpAXDQ1B/YBBoSsSHof2gXbgRdIdytjbSPvbeIKJh+qr5RW1ea5LsRG+OilQ
	+Dg5j5Pup2wr/YcAyYu31i+izSg7G1qeQz7/16wJk23SbuD9c2A13emuPh/YaunV
	xUh4cbiplaLetZ+/Od3WT28uW5ks7+wUqGpS8ZQpr9E6zd6EZeZ7AvCyWnxoV/Z0
	fe1ldvcDYU0IA6bu8S1XFY1wUI+HlENnsoFpM2s+zYPSbisshftetXfw487WMq26
	k5AwK6YhWw4yCsE0wJGuUP1n50exeBI49wPD1oi2y0hOqwHkbv6GC+g6rEYCyNIZ
	EB4jdw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9tap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eae7c48b3so10434601cf.3
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 17:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126750; x=1797731550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=fLszBnUPVD8dI4GiLcj/xoi1pGdnjMmQKr8G+xWa/C0qpjRWr2TNJ1WrLN9QqvORKD
         uj162xzvD0k39vdT5kyQ3zeH3OVkhu1G1+kwyYvZBLuhERdKeO4jreWrKBCw4PBAQu3I
         Kwjn0ULzPiD/eZKI4bajZGAQ/pYnUUBPG8dmcg5yzJY3El2IdDs8cFu2JPDBO6NFdIOU
         wP8yohTQv4qhBL8AGdM0BWk3hdQJVC1387r2a3ijwRhzb9cKfnIQO4ofilXZqdYxDHq9
         cLC3SUguTs/K0HqfAYYTsyJ5r7yEZs3hrlNldrDlghnl4eydvyP8vejNGIeb16WqAdna
         pFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126750; x=1797731550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=NOwMLljWHp/1o5KL0cT3cLHOfNJjY0GF0G75tUPvcLs+QA2ll1rDDiPAlWkKvUzy9w
         W/QjbFa+x93qpsV2mv04PiTLW21mHgW+RKsNm29crbg5stY4WpEEKsoaHvvOZp0wiaXd
         6DCP9W7oC3aOzhD8/f1LJb1A2Ke/M3qyDkGQffGjGEeg4t1UIDP43p8zLfFXXnz6s3Ei
         iX5e7GiH2rZnV+4bfP6acfepQU/ObmjfaEDNIA/SbfKbgQVOF9xrpVbQxINM2dam8iU4
         FLH1THwmGuIP8X6a/IqbywG2F3klWj2H9pFpZcoC9ZxCZIF0zsu2x7d0Q8e3DAnreUJ5
         CWwQ==
X-Forwarded-Encrypted: i=1; AL+hErH8kVXA220Mn3R/XGeYIHIPkyyOtV0nXWp4ijdN30unM3nqar83syW5HBqPESbj91CzoqUZbUGnugZR@vger.kernel.org
X-Gm-Message-State: APuU4Z8X+waNG17+INbk4bygcBtCAeaLSzVv+jvgbs1KoUKf2fOkgOen
	4Gyg9EiIpS2cJyFKlcinPFehaUIr+Q88tIVbiMu4ncyYmC8qpPhjEzDaqWpkfzIlJYnD6KN/8Aj
	IcO/OzMcJibhm4wr+ce61AgGaT1inQvxtjq7lsz/naBd/KPiaKtLgUlMu0uEC6IaG
X-Gm-Gg: AZFdTZeYhcwf7rvPh8BCsMxETBxzWTADl2wEXLlb43QyuRzYgwmxseMzgRSA5vUIV54
	LZPoBAivTkLbzZs2XHfBclbvqGJ5Ct0MDL02UdmXPhO/e6w/VXdr37UXBYzazMd8KRbWs57EYpg
	WaqNcxF+UbNR81Ur2IrxLlcBoxa9YrlBjZRdm/fSVkYWp/aW6osiHgGerL+ivHOd6nXp6ZrhS4p
	aTxzmfk0UXz/6cBSsCtCZud2+AIfHC9ydkiRWHOvEujA4Ju2cCgc2ISf7De3YT0fR74yxWU5UhE
	OE0KRsbM3iCEI0W6kOqKSU8zUDIVMy3gDKxFk4JjHldXgjIOe1DRgzsnSeawByOj0w9PEs1SkVe
	Qxo90iEe0v0ipAMOOe9rjyO4Ro0X2YAmHRnTFTC++Rx7FBLjhXByhjCSV1oQ/x2FSUTmZvGF6Gh
	esK/T9bP8OLniwUJeCzRCsRCBLiVIO50wdr4gXwInTTVV0X5sYxVbJxGzMYvXgLw==
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101621cf.12.1797126750162;
        Sat, 12 Dec 2026 17:52:30 -0800 (PST)
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101481cf.12.1797126749676;
        Sat, 12 Dec 2026 17:52:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:37 +0200
Subject: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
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
Message-Id: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vb5ZDIMVwz28GSw5MU/Bopuc+h9h8RpLgiK57/kl0eY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpVsZtgtwifObgOr8843Ry6mM8OSUWfhgf5t
 3Lrx7iC3s2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VQAKCRCLPIo+Aiko
 1QCeB/9nVie1Nmr7SEp8St1jqM/oE9U8IUj9FBWsvTo+qgA1g2w2ps0Ot8abhCJsJ9N7vEPOmg3
 vwiftNdhBImcL9nOHc3X25rKvoKKtxo4R38qoL7NJKmkP/f1+kd8i+1ZB1OqVYgZSD2ZB2yTAo5
 68gW5VtbgdMmaVUbEqmB9omqYKmmxPu1/xYeIQgyIO0K+8ov1g34sDHqvrFXTOYqR0CHlZaoHPL
 xGJHooyDhSJuxGL4j4xPHh3u8Z2us21v2u+HKtf+z8+Qb+4bEgcKbS+CkNdh03xm6+enuNU5Ugm
 Kk5OZ10LXfTYiTaykAGS18JFWiaPqXzQk7bPeoDfEb/eIq/Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX17ZfE8s9xiuy
 YxoQBIz0OHhPjJkkWi/RqUIFWLgnGFN6jBYcTlIHe9ie9aGzk/4j7+PjyMOcTqHN3gUaVLkIA2V
 9tUs8AMm88vYwC7Ywth33yb5p9f8RXg=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dfa5f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Zr4bXQj9Xna1C1060eZ_sRUGOK4CZH-2
X-Proofpoint-GUID: Zr4bXQj9Xna1C1060eZ_sRUGOK4CZH-2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX2AEuN0ykYdXg
 ApWwvM8cbpfxiduyRCakUW/oMKW4S385Me4/Yozr8TUlaD4MO3755/lDsLB46/ePAyZXmnlI3S1
 Mn0W1XfrG3EQM+7WCLIKhUvawZIpQ87OItfNzt4s29GGBbqeQ7Hy4z8BhPw2Y/TK6FdZF3rozyj
 fZ8s6kufWSd6VhtbjmaNvAmGWUZCpV5aVViuCBe5cpvXrHrLPm34cOO7/PmBaRjNW4piJQFpZRs
 qtWMQkg4iOE/I4H0BLcd3sn0mrrlbgskCuZMCHq5Tz36doieJUBvq2+8TFPtJpYvPtnuXl7QBpz
 cZWymeeftASrLbk3kK1Wt28dn7M+/lgdOQiFqQnMlsUQg8+z3IhThyVPjfgCbb/fONMiB+/SFeK
 XeLzN7MnEGRni6TCguAr14BIlqE99SBu7o94vtqKe+Z32Ot4EWraQpVo0Yw+5AWeJh6Pt+Vb0HL
 pelDf0Pi0oO+AfwTruA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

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

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..35cf65c240de 100644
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
@@ -1995,6 +1996,11 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 		goto error;
 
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

