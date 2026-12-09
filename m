Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829521;
	b=lS923jBdKbGs4yFy67pUhCj9sinkBnJ7U0ylr7NHjobtZtYIVEnlBDUqhEBYfIqeIOkO
	 ckegoGLFAObz2he0BpWYqJRqJQr0EjlE/53No8zRcT6gUH2IwZ7O9Gmi4maW8tZm9iTmj
	 UoKDOGC+dzHsYAX8Ym1eLxjxfmr96hjkCvUL4ZRbiTPIVoh678YY89Kj6i6mcS9xXX8r5
	 X7Fo67v7YIP+qJx4qAOPopkcg2f9ArNJEAVycCdEfoKQt9tBXzJ1TBQTbHaD+MW8Lk/Ep
	 R/cvTMQtBAeEi6Qw4FBas62EiQ1q6qdf8cZ4I3K6NfEs5uqG5X0T2jzZy6zOKd92Mdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Naoz8Dxuz6jPuW7VcJdaTUWMuqj56aeGhhrbLCUdu6k=;
	b=Puh/ZGwBnFzHXXOpXKmafHJPjfQwLBW3YS4904CY/2L83b4ee9ITA8CogtZFy7B+IQ9O
	 IFXMxqfHReCRD0C49TWPvZQ0OsvxMvTKcwE3qAd1sUvqe3Ng8uTSci4/ByfRbWUL1ALkx
	 uT0bFUlAiIvVoiEyNHqp8bFNjGsXUaKWkmvMHwvRniZ6W0YGjoBX0IlrapdrC15qiOuAT
	 D/hIzb3U+2Tkq5yuMNXftRT5eSWvaC6q+UI/HCdHe5expPr6TMcMHcaNPhHKNbp519Etb
	 Iqbyu3B1SkWQUdh1/2dEM4j9Uy+/v4/f4izoeGj9qTDAWgOR3Ek4R98NUs55/ry/52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pILAXhZb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TKnOLZte;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A3E606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pILAXhZb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TKnOLZte
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGii2019493
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Naoz8Dxuz6jPuW7VcJdaTUWMuqj56aeGhhrbLCUdu6k=; b=pILAXhZbJNp9j9St
	J5C3+1z6XVoEe0mQEpqNr1STu7MoMArR6g1PK3Mmtqx+KmGdWct0uGb7ZUEsMDKe
	5YGeGpJrdrPAU3FVfS4KJuDVR2YGOGagIYjt1ukdqAf36U9eJJOlWDKSZHp+cVui
	3+GdZoncrymgZ4uDJBhP62Hq7AWAi3wFMXKONrGSNCtHVNR+4RzBKK/aZ0EHTjh6
	CM/jzFGFZravLwSW5Dh24riyKv9m2GngACYXdVBD25kE6VAHXdMex2bKyj19+pOo
	GAMQVSegpxOoL3Yxmwar6/2A/GCh+yzlILsNihMGm/KjfdIEknsW0k8jsYzEUIw8
	uoJTwg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn89mv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:39 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f039529bc2so573666e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829519; x=1797434319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Naoz8Dxuz6jPuW7VcJdaTUWMuqj56aeGhhrbLCUdu6k=;
        b=TKnOLZteoXD+XI4GEVCCegvWpbR3xEiKyeTA1YzySp4OGSuI220TGr9jtECDkJ+mah
         MSIi7MwYm0agvhqUwcOxfOuufQXHfi2LmdQGPXL45L1mrF/Q6Gsf0ZWTRYx41UU4/9GA
         nsd/c5a3/09AJbMJ/nDObsdvS3gulEUt4fGmNglHGXKf8TRk2xSBd0PRbdwgYpPvY8WJ
         lTAxcTkeixj2/pLci5xBGPwvSB0S10WTZ4paAH9FwFkOHXZYoTrGhSy1SlH7+mJ2XygV
         WtiXp0xTsbt9O2kJPqqzh1KRF+JGd8Xy7dwW/ZYpC0Z1Tw4xrnwe/w/JxE3uGPp/LhdW
         d/4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829519; x=1797434319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Naoz8Dxuz6jPuW7VcJdaTUWMuqj56aeGhhrbLCUdu6k=;
        b=dp8J3TK29haAA4keuhpUQZnU5MScGV4kPOFuQnRkhG4jXvG5WaMeMBnq24r4IO+ncM
         vfqhb9zgNFV6Gzmk41kwtIQv/YCTSx5ECWRvKWeMw+s2+Zd4DwwZoI1E6ZQBQt1fEUQf
         fY0wz0aYUVC159aSDJBX05MvXnWQfYJXB/bScll5gFx8t/x47cqkPJCYABr0o+B0zyBB
         2OhU44SZLGSCteXTl/iQTqetQWawzb03XBsuBwQMNz4CqZuElcanRBXIJdz+kMjOsq1D
         /NsjcRldj58VI79Pcu16P57XylJ39YhVROMiEN8z4eVS0CHey7JCbesrd7p0ViN/nd7W
         Uocw==
X-Gm-Message-State: AB4q+uG6GIIjbNqc374l1N30gkxgC7y9q8qQgf/lVQCIMIhzc02NG4lK
	K0wTvg++GQ7p89YDr2yn5n2hFiCR9Koph4ttiE5GvwmM/GdVPX0IotGcUboT1Wc/XXJ1Rv7FbBM
	FoDBH4/W6CYXSWZKIe8L940rNk07Tsk/sndIhLAaGI6wxXcuCLrLCyr5+MtEx2iiv
X-Gm-Gg: AZFdTZfhs0NBez212TDGGW08ujJQW5A4ykvM1a6ZcL1a44vThaHNGkOwrPIwNDXpGNb
	gJpABhJIZLnSEs1jQdCmrpSK5gVnbNmF7owANuv8fIWJQPpyWbKcmYft8tmNNM65Eg8BdHujoz9
	uuJXog7eAs0aHjvPFUbsdBKD8YC1rz/00t+b3bSd92ZDcUmgrdDBTjmHlKR9NGh7zcEDtqdw42a
	S8rgGjMt3xw22XEzXQEkWGdzSkCi2P9+yiuyzroYpUHM4m72Fvdv78C7IDYZA3RZxNmTVIjbQiw
	oR1VcLp8s9jONrtAECx0hjsuVY2QR6iLS4NGPDO0rigHAYjiBtlVRB64DOZEk9Fkuuu2NGOdb4J
	uxBsV/X9flzVLEWEjUqPouu7lyUaVN6X/+iVVi8C08S95+cWfIS99wvQVK6naJN8clGp759cau1
	JYzNw5Nh+IrJJE2GUUQlZfOZeclRuz/IwSuRFZ1vYTGJnAVl/3MyO43YLnw9v8Ktk=
X-Received: by 2002:a05:6122:2093:b0:5f0:46f8:57de with SMTP id 71dfb90a1353d-5f0532e30bamr1203101e0c.14.1796829518574;
        Wed, 09 Dec 2026 07:18:38 -0800 (PST)
X-Received: by 2002:a05:6122:2093:b0:5f0:46f8:57de with SMTP id 71dfb90a1353d-5f0532e30bamr1203078e0c.14.1796829518116;
        Wed, 09 Dec 2026 07:18:38 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:37 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:17 +0100
Subject: [PATCH libgpiod 07/38] tools: gpioset: exit with an error when a
 chip goes away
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
Message-Id: <20261209-gpio-tools-fixes-v1-7-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4690;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=c065NJshfTo9Zy2/dxgjC4alVU1h/zXETwno36LE5S0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE7pr0XL6s+JD2scnSqblDKJ90DOON8av+8l
 GozsapyjeWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOwAKCRAFnS7L/zaE
 w0+PD/9yUSn+JP0aQRx5rHKYNVuK9Pe7h0oZsWcYQBnvdNDdy0UlvWUCJM0Q0gQmVvITA6u3j66
 5+qItSOqTIRIKbb6UY9kXmybIUyGNznVHbrIHVjZpNp4CfOjT8Ot+crknBDkrOVSbFaPn9eygtv
 a9dL2VJfmf0/z8b4IcyO/MB67n6t/2QcL5c0LkH2ZWkxuGsmVQqDGtZHjizIQFmqoum71gZrP3B
 bJVJwu5diKn1z+NP1lwaMbrl4hFDpxFKPtDou2ftlEA5GhRgKFORGwjnD85lWVubExt0g9mkUMI
 vU/LWqYtjTB4QiAugKuuzhI2eTLwmNDYT9lDsIPHwe3dK8xnUVhP+Jn0sbfUPlBxxOr9K8PTtrF
 FdaD5KLZpggiGHzBUXlaQuYq45lW13tfJ1W4+OjAr2rwAXPAddR1vPhUerBkWYipravVuBFpe4I
 i0jfWJ3KNYw1vVMxhNHpqC5GYpQScm+9oMHrKicueuoyz2qhiKFbHevx0JxZERy+m415laP2npX
 2e5ghG4V7vdCUdSYEDN+n4xTmKpCsMH7YYZH989QJcpd9emAp2J6e7Gv9E+OwZV59Hkpd6KpD26
 3AWuZTL954g5d1C1yW452dS8ccSGQr6SCDx5NeBsPARaYHCjec0eJiFE3XJHZxSdv00WxOtntvm
 TXhSlnMnh/EjaXg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: 2hgjOT8b1hWkc4qpcXJ1SAt73e5teF5T
X-Proofpoint-ORIG-GUID: 2hgjOT8b1hWkc4qpcXJ1SAt73e5teF5T
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19714f cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=nofsqSuU9mzmvlGM:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=MKOGK75dlj2Fl_B8xdUA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX4yHXqThoKDpA
 x5JRY1sNe+79ScTTr8XanoIFOrviTG5U/3mSDKGPVs6S+dd7sh81AAFvoOgT4L1GtalhguEnR7r
 TxU5V/eI6lSLprFu7IsIb83k667Jyh8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8hn1Flu2hmyP
 qxB1GS8lOdsfdFe+54QFrtB4Ghz2pdhBDO+k54xIapjPV3C1mdraQBUWABcwJECZ341Y3laWkxg
 kDzD7QgP65pjlIacYTMU2OjKY6e8HH28u4k6lPjUROKv85/6P0IqF0ksFtPHx7kQw8bh7p+Rjv1
 uB1wSJfKQHd42TQTs+9RgHIxvvPuVliLZIUhKlH9gdFwq3Clh/teLPHNUISRgHHaD/EgmC1Hzmi
 i0JwkRlWlSuRzJlNbvg63B07P0ov1jbSi1sdbXo2rz7tQqgOhuVad3T9jEdqAcSV8afGuiYwFkW
 +0XZcKhffvD+63UkvzrmPj5ADFbbVBOG5stWJz1V1eXE2L2/prLqtUjcNjv7mq6RU69SFJbIJpG
 Ez1DBoNnoY71Vc7xP/9jFaXhFJgQtzlOScrsc1izkfEjCjD+jYb6V/CBjWd+9J/cRPEDYX36Spf
 pKNUKFr9xtCZKjWLw2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

When not in interactive or toggle mode, gpioset waits for POLLERR on
the file descriptor of the first request only. If the chip owning any
other request is removed, gpioset doesn't notice and keeps running. If
the first chip is removed, it exits with status 0 without printing
anything. In toggle mode, it keeps trying to set the values and prints
an error every period, forever.

Poll the file descriptors of all requests and exit with an error naming
the removed chip. Stop toggling once setting the values fails with
ENODEV. gpiomon and gpionotify already exit with an error in this
case.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioset.c | 54 +++++++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 43 insertions(+), 11 deletions(-)

diff --git a/tools/gpioset.c b/tools/gpioset.c
index 313d2f5a1fe1197255ec0cec94ebc393d0a7bcc0..4ee8398656df1d5ae8ea0314a805e37ab251f1eb 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -3,6 +3,7 @@
 // SPDX-FileCopyrightText: 2022 Kent Gibson <warthog618@gmail.com>
 
 #include <ctype.h>
+#include <errno.h>
 #include <gpiod.h>
 #include <getopt.h>
 #include <limits.h>
@@ -244,15 +245,34 @@ static void print_banner(int num_lines, char **lines)
 	fflush(stdout);
 }
 
-static void wait_fd(int fd)
+/*
+ * Wait until any of the requests becomes invalid, which only happens if the
+ * chip it belongs to goes away.
+ */
+static void wait_requests(struct gpiod_line_request **requests,
+			  struct line_resolver *resolver)
 {
-	struct pollfd pfd;
+	struct pollfd *pfds;
+	int i;
+
+	pfds = calloc(resolver->num_chips, sizeof(*pfds));
+	if (!pfds)
+		die_oom();
+
+	/* POLLERR and POLLHUP are always reported, no need to ask for them. */
+	for (i = 0; i < resolver->num_chips; i++)
+		pfds[i].fd = gpiod_line_request_get_fd(requests[i]);
 
-	pfd.fd = fd;
-	pfd.events = POLLERR;
+	if (poll(pfds, resolver->num_chips, -1) < 0)
+		die_perror("error waiting on requests");
 
-	if (poll(&pfd, 1, -1) < 0)
-		die_perror("error waiting on request");
+	for (i = 0; i < resolver->num_chips; i++) {
+		if (pfds[i].revents)
+			die("chip '%s' was removed",
+			    get_chip_name(resolver, i));
+	}
+
+	free(pfds);
 }
 
 /* Store the current values of all lines in the resolver in prev_values. */
@@ -271,18 +291,25 @@ static void save_values(struct line_resolver *resolver, int *prev_values)
  * If the values can't be set on a chip, the values of its lines in the
  * resolver are restored from prev_values so that they keep reflecting the
  * actual state of the lines.
+ *
+ * Returns 0 on success, ENODEV if any of the chips is gone or the errno of the
+ * last failure otherwise.
  */
-static void apply_values(struct gpiod_line_request **requests,
+static int apply_values(struct gpiod_line_request **requests,
 			 struct line_resolver *resolver, unsigned int *offsets,
 			 enum gpiod_line_value *values, const int *prev_values)
 {
-	int i, j;
+	int i, j, err = 0;
 
 	for (i = 0; i < resolver->num_chips; i++) {
 		get_line_offsets_and_values(resolver, i, offsets, values);
 		if (!gpiod_line_request_set_values(requests[i], values))
 			continue;
 
+		/* Don't let other errors hide the removal of a chip. */
+		if (err != ENODEV)
+			err = errno;
+
 		print_perror("unable to set values on '%s'",
 			     get_chip_name(resolver, i));
 
@@ -291,6 +318,8 @@ static void apply_values(struct gpiod_line_request **requests,
 				resolver->lines[j].value = prev_values[j];
 		}
 	}
+
+	return err;
 }
 
 /* Toggle the values of all lines in the resolver */
@@ -322,7 +351,10 @@ static void toggle_sequence(int toggles, unsigned long long *toggle_periods,
 		sleep_us(toggle_periods[i]);
 		save_values(resolver, prev_values);
 		toggle_all_lines(resolver);
-		apply_values(requests, resolver, offsets, values, prev_values);
+		/* There's no point in toggling lines whose chip is gone. */
+		if (apply_values(requests, resolver, offsets, values,
+				 prev_values) == ENODEV)
+			exit(EXIT_FAILURE);
 
 		i++;
 		if ((i == toggles - 1) && (toggle_periods[i] == 0))
@@ -934,10 +966,10 @@ int main(int argc, char **argv)
 		interact(requests, resolver, lines, offsets, values, prev,
 			 cfg.unquoted);
 	else if (!cfg.toggles)
-		wait_fd(gpiod_line_request_get_fd(requests[0]));
+		wait_requests(requests, resolver);
 #else
 	if (!cfg.toggles)
-		wait_fd(gpiod_line_request_get_fd(requests[0]));
+		wait_requests(requests, resolver);
 #endif
 
 	for (i = 0; i < resolver->num_chips; i++)

-- 
2.47.3

