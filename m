Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126750;
	b=LRnvfsbbdyj2d14rdpUyjB+FkFV8Wms7XTN7tycy3QiRbZZNFESt5w4y/op1MltcjEsf
	 oppKwjzdl70SD5U9Nzc69XlbsDl9+CMBfpGeW40JNw11XzJO+JPfavbL1XwJC8NvOinT0
	 FRXdYZ7NNGA7XD4Knt7nKcwEUqyqZWY6650qArgp9GtdvdbQlYctTznYwCD7hIxWlb960
	 133jzl3o77O5Ymy5QXieDTXwRCc/+HY7KvUcJ+DDKd2M7FIMuaMRrqnlPpr3iDzifKFVV
	 abCQhspoTrvLzujCwPZVJq1LVJJlQ1BdOTKQQ9pfG36ItV+zj3TXrQhflmAQqwZoLWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
	b=qrR4304RNuC+0KvYPcxkcHbUxDFHxK0EcRqfMfd26Feb48nuu7iOGdJv9FYtPnZYvO4g
	 sWBmFehd6WAst4LkkFlCqj2R9hsFE8FV4A8Pd+QKnZlAGC0a5Qh0Bfd6AMo20GorZKSaU
	 jAB9fdInUsfJIKRJRUtoza7NVlSGJ6+rwaTIeL4l3RpvEzivtASXihpB7E/3BWkKeNdu4
	 dLT7FmUblGDAldDV46diWdAYueK07Fw/b2VHTGuuC5OoIbZLgZQxkZ4uYZRVnFyFFTLHG
	 P8dlWxKA82epfJbQ67OyD//PfGodOhMrXY9qhOAIVQKkiNEi13v9DFvEy5REUDauywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZj7bUoU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U2iRgUMB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A194606A31A
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A194606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZj7bUoU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U2iRgUMB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaQUn864555
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m9IXJJ979Vckhl2QGiAQnJ
	1I6oymeW5eCRtttuk4t/I=; b=oZj7bUoUCQKCjM3cGb5HDFAdx2HkcbSl4yJr6x
	0UUzdCIvN+VIhjA9U6Pdv1nqzBqibYI8W3Nyv0OXO6aj+IfQVu33FCrM5Hnsx+l4
	TO1zLfQ5E1K/pqWmZIBfuqK0CmmuEL2QLXyhscXHwKiQ9uMb53CPww0xf0rDqSn7
	EjkQ1J9di6+ctFZvKvPcRypqhZEgCogS8/IdoRYlksS9507CLpp69t/oxCFMBC5d
	FUSycNRVerICrCfnlJ/w8EhXMb+E4PkECc0sGDYI7CF7y3UVkRg1/ef6mruoTTIQ
	hK/pQuY8OyRHU+NdYsePUuIC0owejoWbzP/LdTKyjWoqToRA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9tak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-944138ed63fso342256885a.3
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 17:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126747; x=1797731547; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
        b=U2iRgUMBu+jqf87NMNLodkV5kJ5QS/nrDOOFBmUuRiAA0Al5PUUjRjyNOVODZ4Iu6k
         yZNpT/WLDZ4nPaaPHJ/Zmu9uPNHbW8f8hH/VtzIvrntniYrP34qkOGgUmXrT4ojL3jSo
         oRgEzHw+rWj2CwPy1HttK6PP7s1sPGhccbM32OCW1hpTgIi0pd6R5dje6ZUd2XTAMbP9
         iQGR1k6NQrXH5QW3SXQ+gxFWbiGtLd+b4bdGM9a466dcQOC413lRTSHAIrJhh019CwU/
         cqKCz8CON70cjktDFBiCg/o7KX2b5AIIUGR362VuCLgpk/qzvq0FCoADsllMk5o2voeT
         5Lbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126747; x=1797731547;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
        b=X+b/0EX1tNpVElzDEqJkq3MLqQJjDZeJn3EpBV3i/5TmkOf+eKJVn0BBF78pjnoY9s
         DnRft8te3fr6ekCgaOVWWndBwpPuzLzNc/E3cef13xJy4EHoPqX6FU5YKUh1P1a32nEF
         yp+b4qg508UmB05aXwgjGHaPPy188hrmLsQYUBv/b1iDklf53eg3GLBwnJKzFh+Fu8qt
         HdaHL9z+P+EAcUObmEzLNk8Smn5uGaYvwepNJyaQoVUGpSByZn+tb1MdIFWr6AbBxTdf
         YhoTC3mbjddMEG2sE+lMqvao5zYGBkBW3aeZo1ZgtW/iQbcw9KIMKgKzUvbvSgwMGq06
         7xgQ==
X-Forwarded-Encrypted: i=1; AL+hErHhcnYgWui4LmePUC6XBXQN/F2Xdx0mq2SUogJY5GTU6ehLfe2EafaKQPjZetHcagUlPJm3iVNz4wqt@vger.kernel.org
X-Gm-Message-State: APuU4Z/7qOjX2mIkQNlQEBLkc8HOoveemWY8agw3wybumtAPsGjU4JOV
	Vaw+4Y2jEeTm9OaRVhXGcsVpD/BMRfv2u+6uMahv7WjvLJjufdpm865Q1cbU0KB2EkA/pWU07Z+
	eJg2eVZvRa/pZ4j53bVU/TjpFqFcBr6Yn+vO1neGgOcivBMzKRDbg3pOVB93fjBhU
X-Gm-Gg: AZFdTZcaSWHN/DNR/Gs2bU1FZg3LUsuQVYQtU0v6WV3rE9MP1e+pezDXT3ozS4DLirK
	xNVB0yqKNT1MmmbE6T1gS8wop1YIaEDbmbYUNSQKc8J7kx7KMZdrxggAIZF5oOpRvzhxubOhpfa
	ywN6yUnCqyL2rjWnP4cEYlFaDOukpJpVou4DT8HFHzekNwAlES8VW7AtVEKg3/sLSLouXeBSGRV
	fOoXAixF07NH8ZrrvynLYKrga25w4gRLBoajgvH7PhKHYXJfnD/1fP3rIDzTgTEKcVnvWfPyXGP
	sKhjZD071Zknr05PsMr+tdGWrljtLIrSM5UA7/oq3qaxzaGJIMja1kBfyrFZLfHtuI5KO3ZEXbv
	4sILLye/PFWUxduB5DXGW+nD2m/A9hKaXKFpr1YvaO6MZ9XWayfT2nGQoBu9xwQHyFOoybRGwJe
	vW7InaNosO4kxlRN59V8xC0YflhTTkeeE3hb2T9SCAbNogVmRRUoNs+SJF6kpVUg==
X-Received: by 2002:a05:620a:4015:b0:949:75de:b22b with SMTP id af79cd13be357-94b00219364mr416724385a.2.1797126746932;
        Sat, 12 Dec 2026 17:52:26 -0800 (PST)
X-Received: by 2002:a05:620a:4015:b0:949:75de:b22b with SMTP id af79cd13be357-94b00219364mr416722185a.2.1797126746468;
        Sat, 12 Dec 2026 17:52:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] serial/pinctrl: qcom: Fix UART RX pin being stolen by
 the wakeup IRQ
Date: Sun, 13 Dec 2026 03:51:36 +0200
Message-Id: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACj6HWsC/yXMQQ5AMBCF4avIrE2iQ6RcRSzaGowF0iIScXfF8
 nvJ+y8I7IUD1MkFng8JsswRKk3AjWYeGKWLBsqoVKRy9JbQbtjLibrQVWlcT5nOIR5Wz3H+Yk3
 7O+x2Yre9BbjvB4UydBJuAAAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1222;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HUjymEzrqKychO/LmejwV5P1wLNSqhZCgz7dDaWVl1Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfosrw4ZB4uhNdO2wvuaQx6dCgXm5jpY/8uB6
 DjItlMtjLeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36LAAKCRCLPIo+Aiko
 1dP+B/9CgU6qwAT2n/fhcdZKkzIRPSbUVIXkhA3QrQG7bxq/1tYG8z07c6zYo17a2PjqVKrURm3
 WyBb4NCLxhB8BqBVHv41HSmbaKLrPB9aI6j32DbglhnNUfgZdCenzO6h+RXRHFpq00sXcLsBAMt
 2OiKzHmV0034wa52/Nl7x9Lwesl5DzcX951GVtQ1sP5bHHrASb2v2TLMftiTHMrzWDvwlnf7N0B
 TfA6ssMon2SJzDh9gL/60Eo5DccfeEnB/9y4OPox0+MI80HXNgOCFiLpJvQE3124iwZ2Y42HcyL
 kDXLCzgiY+RytVvWgYcFB5OY+w3Gc/XkVmR+ISZXnXTVtl4m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX549PJtVBq/YC
 uDbzP6tustNTgIM1xLhzSL2hPpvP/5iGCXSBXr+gkgMgnB01LIHHMqja3xve7lYosjZH1bOC/Xe
 4yi72511OW9bw1X6y00fruJaqiLo1u0=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dfa5c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=oJJjOzibLPhiTIw9Vs8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 9ZirYDMrKThR6pKmr3GtOHM-l_LOWtGw
X-Proofpoint-GUID: 9ZirYDMrKThR6pKmr3GtOHM-l_LOWtGw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXxx+v3R1EYNB6
 6pfehMweaFjvIvAw6s9NfKAaMAzV2jdAUcIMI01AcJ+oW5KBKe3tAFLB1V5B97TRNjqVba2hmWi
 ul/61l1Cnl9LvfkkRoiDKFWeCEEAWREsuxqndSOriPjoNkRj+6zDc+2j9ZV4IkPP6+Z6bbuJ9LI
 NRUJ19pt7R/AnKPICIiqG48ZQBrrGnfcyjUBnf0FwlAS6JqvucGPpwZEnuNQ8qqt4YWx4g5fDMp
 AqK5uPtTfLaYO5p1DS1j/ZamIKzsR9oFvRm0DsjH1F5WWfceKcAPWKFyCpqTeHFVsKfazaXgllV
 0t4IhpqjfF7Tp2NX4g8ZcgKBJ/GHlBhvd5wOgSGtGR08RKZSu6OJhLf9JU9fslxXTbdKFRJb8Sq
 CCNQeKMJD1pa7XsBRJSLTqkxtmIWAT2RfqnzEub1gh4/mumIv9+KqqCYmSjMsfv5FbdEVXw1S2a
 l7EDM8yh4BtWthBo/QQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

 drivers/pinctrl/qcom/pinctrl-msm.c    | 19 +++++++++++++++++++
 drivers/tty/serial/qcom_geni_serial.c |  6 ++++++
 2 files changed, 25 insertions(+)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

