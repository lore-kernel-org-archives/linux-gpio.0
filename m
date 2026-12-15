Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326400;
	b=v7xb0u9O2f7A+Z7yNJUUoqB5kXs/RWxopv8ysqf3ldGSykzf/9cGwM7DbTuv2kAYdq6Y
	 l6x7TiAvE7ImME8kvcGB0Ek3m9s/23ACaGpUM0OndAsa/e/BxNZDet/m+B5D2kjnnJxFw
	 SjKFOYy3POB8Z+qj4BSSywfIeDXjZHisKXw/TEEio+9mK137lMvXOtWNYAB/r5senkkAv
	 FPuBqNCbxB1vmIBPT0ngOcX8MqLjfiSjs6YfE0x02m3VYYdbkwkNBI9B0jx6GCKYNt5JR
	 LPhC2Qf2sTDerHTwePRS1PSPgf6Voc1kWednjFGh2WHi2+o5J6Ug/GqH50ypc1ydp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
	b=5ULGiStY2j3JNPDmrqe40scH3D4vwbnQ7AL2JOhZ1OC51i5h9GrladibW9msKPeQID0g
	 TgCfbN/KXU7ZiTVP4daVgMCWKooPldr6Zb0CQAEQk6JAoGosRbtP+rWAbS+Da/9nVOZoh
	 +5f2HRhSt0/oP2n57kSdJzeWDNaxnkxheQ7TIku9SjJogtGrgp5QGLBjIEIIIvhwqPJgg
	 1CKKLE54siavS8Exiwb5laF7bFRN4mC5GMCFl6JiNTeS2fniGKpSYejIThifGNh7wVyEk
	 8slSN3FMWyJeqBfgD5aZn8L1D5Bdy6iHjaKro1phTRZWmRwl5tJT/3DkpvKvrRJMaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WtOpscv7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Soyt2ckJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB44B606A336
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB44B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WtOpscv7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Soyt2ckJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y2qZ4029563
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=; b=WtOpscv7WSPpTxzR
	1cfopEJUIh+WRYVrvX9KbRtv9MRS0UYha4ugJ/SaIsahBmYD0bL9y+l8qJ3ULtZx
	gPzN80XIYGiJfupuwyu3LuoHvXc9fM/95gCbIjlns+SDcQtF7+KeyoN0gqWkhNh3
	bliQN1wii0zYXRkPuBPea+ByLw98zz4YpZekDAOcJfMFI9RncYrimts6MkxXR0mL
	tTVeNMT94MrpKXkPY3qZDAApEEY1YnLE2CzEweTCpzkl3tb3/D3LwnGWMj7YPQYj
	7QrC2GzGxfaNucuyOnrU18ByV/OD/CRZGPRbYDrfIq8hpZcF5LBwAzHjDwLvMrzY
	u5m6GQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08w07-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 09:19:59 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602bc25cd4so7370071cf.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 01:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326398; x=1797931198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=Soyt2ckJW3BN5OfmFkG4urWcDQ5TOhCfUwPJWwxlw3SEbrRYHZWXinV6K1uWLynEwz
         qc0s9f8lFFNUU5Z0ZCY3MVinQYxz4Shf0twIMMAU3SmCjfDXNAjjRdWAJSs+4BMKdCdd
         Bcs31/m4OB2nz+NtK4SRGUrsojBzj/wM65Jwr/VSrml1VRXwMAIJSPURWXA7XBgjinCZ
         AiGFmKCoCMB5DTsrE9U+Z00kA/uvePIDCxGQx53kkL8N7GNRBjCVwdL3Z6yPqjz0d6vQ
         sIIUfOt+0/7cI6VzSr42LygA49rC3fJYgvYK8OdRt7bPzm1Wq9XA+8VuOJkvFpDtvCh+
         +ouQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326398; x=1797931198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=c5deKouf4KEmvvxEzfSwaTBiDKHgvCJwu1kqqKEvgr09jgc6dSSqiLovcSsxU1h86i
         +Ejh9B9AOIQlOPXPK1/SCKFMFN5f3mthgTyjT5BwfyLxnpNeim2gFJJGs4xpKizhbVUh
         aDTE88UWPIfPqZaKB0lvPwZqlZaI+BI/8GFH1CeZcxpHYrU6A5iPG1fl6tHiuwHEpWIZ
         yT1UR5mBJ/PuJ3MgQgBDpbXEIpKWI7BhGspMIGFFL3ijC69y64Xk+4cEiR0Fl/AX+sUL
         Qk1JyJPhonSxKrsE5mmW+eDIWD4NeOvCwmI8gm6qwwRfBz1CsRbhD7e1Y6lyyZNAOFo/
         rFBQ==
X-Forwarded-Encrypted: i=1; AL+hErGYkgA0sDi0y9aSS950D3TNW3IhsETnoWu4EJsoCDSiYm2HC53xMiCq/ITxQGAMcw8vtL/v0c7ygQB7@vger.kernel.org
X-Gm-Message-State: APuU4Z9ouDQM/ziEKgHUAMDYjyvH40qupHM9dmUqFHe7t45pR//rmQc2
	d0bOeNxnaFsowTKqe0m/9Xy1w+bDoJmgaBPN8FV1i2U770t6foGv0fE7qlNShBuBAhU2U4dVO6F
	uxVLiWoFyk3EJpkkNDDsBcbOkC3gX5YqYxpJtZ8QNHtTDHWKHnKJygZN0x+OvJPaK
X-Gm-Gg: AZFdTZd0zdOyf64kgRwG5xsfSaYDPGadeUdQLebeT9cxNQ54piQdW6TW5iaEmQ5WvVe
	HAAFL5W4O5u192EIkCOZfhWLgePR/6mjfuam8vDZORaVMd90p2ZggQUNFsDmAQcGYO/sLPjoOjq
	AFRSI4sAPeT5ufbMOcaTW1bQjvawlx/8g9M6krCOr55cZ8WtXiW7Tf5H3EUgauv6kc8V6ugU90/
	NiwwYhNO0mAgDhBUIfNF9jnR5E/or0U4MyBHRjmdIV8K4IMRmrGn1/hgbX+aLNvaExCp7tSI4Jc
	2oDDlB6CuH122dbrA52dRxv+Sdzm1lrzmQv4GETh/mrpi66/0lUf+bmsns7h3Y09mtU4NQZx7+/
	E+e/8scPKeyPsY4N2lebY/qMOgT0kZp4NDGEdfNfv9VF6H7BsdiHLy8JZLBnUfR50GE2a+kVEOV
	Mu45Shm4fZUJ7tu+lD4wsYuFzRefvyh3IQheIZc5tbglPFR7/fd+72l48IuMNXYHfJh3NfInNv
X-Received: by 2002:a05:622a:38e:b0:55e:c53e:6b5f with SMTP id d75a77b69052e-5602fdffb1cmr32986231cf.27.1797326397828;
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
X-Received: by 2002:a05:622a:38e:b0:55e:c53e:6b5f with SMTP id d75a77b69052e-5602fdffb1cmr32985901cf.27.1797326397271;
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm308978e87.83.2026.12.15.01.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:19:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:19:49 +0200
Subject: [PATCH v2 1/2] serial: qcom-geni: Select the sleep state before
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
Message-Id: <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vb5ZDIMVwz28GSw5MU/Bopuc+h9h8RpLgiK57/kl0eY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIQY5CFQYyPhG0ZLL76G1Hs72Bjyn+gmSYTxC7
 26jGgogYQWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayEGOQAKCRCLPIo+Aiko
 1fYfB/4wanVJQfGjnmAfAsyYf1p2AWf7MRAx4eOBVYTIiVeM49biuogmOQMxrM4vKmutpskn1iC
 b/TYXo6ujmzB0bUOM4f0VCh6xlvvWzesjGk3opBY4rcxNLNh+k7miiaoJaVgzLuNUk5fN/iMAgN
 xCz6lpo7Evncpi3o9yCPmJV2kSUzv4gSz8F+sqOpyyZq1oJyUNO+vUuJ1ZwzZT3bhSQ8vXghEbn
 H5kyP/LLKmsmXGGB5oEAMMRAcoLQ72QCARaE1+hH1K6CjQ0N98oPiPjqovYdwJOfQSLQrtl3jCa
 ZSXw75p451hhtYEvLyjsNAjdlyHqbHmmDtiReJDfShhDJCAF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX5fVjTXAbRPCA
 VKd7NvVjHDxqZaPHXg+5CE+f3ynK4cPds7e3XiMIpy92XEM7LWEBFBNnUaVMPCRg4r0LklbM9x+
 usnrEoNz3MyxR2W1uZjikB00eng7dwAOPlw8a1y/NHL0XyLX4LCqhteNsA2+xrshboaspNMPVTD
 H1TBPEgWbKx5bTlcU2YWMTZ3ECLT9vTZiLWe2hYfQKjTF1Hb3XHOUiDVfQIYovxfKnkwHjfMT50
 q327BFkEQ9FgvwsPQf7GgGLDMNici3OtM1M35J7SI+/9R2NGZXCzXkMX8ftxConJ3H/4DV/hKKC
 NZ8QUPooBf7Vfz4+WAbL5qLX3ZCVgf3P9xe/WG5L8KTCtvAYhqXjpcdebxmjP7MwRyzFMVvHmW3
 K/aYt42T00poNICryRtE22O+GH5ihQ+4eRbPcyb6VVF70m6qs8G9UQpeqk0uTQVkQ+MEsmftQ41
 zGo6lQzHfz7IAaPDpuA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21063f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX7nxeZwRKySZZ
 PKeI4q2HqycHxymjqFK/Yqwa2uhi17IIv6s/ekMZ9LUnmoFc7Cz7Dokrj1ysoO1HRO5YENOdmWU
 o3kVY2lJhhLxTMu1BYuIlcwJC1fTti8=
X-Proofpoint-ORIG-GUID: qUK_moeGEy73qntnxmFR-aCwZ3dhgPuZ
X-Proofpoint-GUID: qUK_moeGEy73qntnxmFR-aCwZ3dhgPuZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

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

