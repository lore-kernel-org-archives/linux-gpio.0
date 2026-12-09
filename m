Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829527;
	b=q4jaXTTyqeDxu00u1T2NrxWb0clye2Zo6c4o+iCjmRMjLeLIZMi5MYoKM5sW2JQYhJir
	 ZYujRFb3JE5iaJb1H4aVM9UmX7mkDX/g/jNcQYwEiXxh0UmFXdUdL3HkNVSvStofrrwZJ
	 lmL6vhfSux9K6myOlur6FsZA5QGYAmYgh1VjC9W695kXBSn206CcXIzl7OH/ncvORfhFm
	 kSvJvZMpx5XgDgj7cbMhaqtTWFS1e14293i8rgUnAmXsPavzLFPM/zOrJZovkVTEP9LXb
	 VyaLU6p4JZr7fYxmVruPuiDvdKXD2lmk40PWXkbvqc1zf5DNHcUoqoVdmwTHmH/NV0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rH+3qi4MgyZkk2VMr+G+nn42zwplkBqs3LtAZYAuerw=;
	b=O2m9/qJ8e4i9qhgp+vO6xmLiCK/l1YITdOmxe5EPA0pahyMY7J1iWhEoF5pxXK2Pm8JT
	 WQih2VQ8l04QAmng3S57u5nhuTDCLRXBQ7Z1Rm9u+hE6ryldKFDtTU6TR4tq/RePBqDwX
	 vjFGPO3FcZ8nsfSYIplibnrap468pkjN4Z6GyjI4kJAbHYPcIM0+LucElUPxUch19qWrD
	 rz7HF45fWNH/jXrG7n9xyz77n10PiMKzY0PKrpnR+cw9ceHwFo34nG32G21BqQTYuQjk8
	 dKej5c6j1KbcIAvZjiqMl0Aw0LemKF9eY6BT/d6/Ou6Ryk/PDOf6BO2PPY1J/ZPNLig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9xNbTNd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJBOF5zd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F6F606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9xNbTNd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJBOF5zd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhOO1062959
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rH+3qi4MgyZkk2VMr+G+nn42zwplkBqs3LtAZYAuerw=; b=N9xNbTNdbZiqghWx
	yrRn3YsIEJXgAKoaRHSN+FEUkLZRAedc5zgWJcPtaRu+VqeDjuEtjhuxY+FWe2Ax
	sTbXpgEP0nLX5N8Rl/2+i8zhOFXNdYewP/z7iXL+j84A+snbTI2mVmmYpod81+9k
	614F3LvCQdpDkKz0r0NWZ3DkKCIA8f51pQbLrM9vnehAx6oE/AIfz87gjanm9JGW
	a86zHZho/uI95207KG0vVnopLv91dEplrvq2tYLOwVB4yAoDBAhuj112iejQvR1j
	VXdSTCoPHJ9bLLEUP102zNKyXBzu2/liXDTqsd4uyBYdebXZ6H7tDUzNYwoHyU7C
	gg5VIg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs404-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:45 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5e93fab204bso867867e0c.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829525; x=1797434325; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rH+3qi4MgyZkk2VMr+G+nn42zwplkBqs3LtAZYAuerw=;
        b=OJBOF5zdX7tDnISc9gvNDM557YEioiOKQBHVEa21pAn66vXa3BEjomuJ0m/mee1Anw
         Zq5VHQXl02Aecf3a652E6XbclFDFmYoKbDQLc1PhucWGtk/N0Kb8LY8v2qVnpfX9l9TN
         jJNPbI+C7ZX/yzJhi1RVXK8hi98zoKkBXQWKA0WjVAZ+O4z8NQTwlPL/Vms5Cb/yxwun
         V9mO3L2i/baHXDcHxrg4aWivYgxDGLkZgmkoewPR5uk3O4s758c/Wk9bCl6B6facRUcw
         U+eO/hW2hYZnN2cFSiyr2zVljjVngF4nbf0oJvc0nrfqG6Ik7rO2oLh5ZUsvJZ8fGBnd
         qc5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829525; x=1797434325;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rH+3qi4MgyZkk2VMr+G+nn42zwplkBqs3LtAZYAuerw=;
        b=r2ZVpPKo7SdH3wbtFh9D64tNKrUy5RpT++n9ZlMg/lF+4oPS2kH4MVtDT19APgFF/0
         lvTr30CjKXXxbL0aQP8t8k/zBU1SCw9icl0UTY6z+64UV4uCMf07v7xJX44chqvLUVeN
         Acv4bEAsHSxJcPGCk+l3mI6STU3FK0SrIPMfrZNU3stLY0Ila0X247NF8eVchGbNVORH
         eqZixGTm2YaAZHw3MgvDF2WkUzq1OWSwIV6w4ljM6A9Bn3PXBi57VNDVbYArAEJ/WtLK
         rVaPji3HBr5ciz8jyWyBBUWc24X7RnK67swS1+Wu9jF8pg/SG8lelxGURz0eusq2k8wD
         T3Iw==
X-Gm-Message-State: AB4q+uG7x5kQkD0qWuG7AAqXPkxlW8rR1geryvUxOcMNXv2ZICXfiGt/
	aClAAsM2i6EIu/tFz/JouU72bXDvoPdmRf02NCb1b5WUqbCgz8mRYaUJSX3dykRBQmuWYMFYWTK
	bhaAJLm9IpYP74McAM+YD93qKELkO6bYr/OfmO+lcI7rj/ZyLWaHBkW3R31gb8fWW
X-Gm-Gg: AZFdTZfiSddRF0SJJYrJ4TPVpq2sK9vAblMyl3VhV9MFA/cGhym5djH/tLtMMvXEqwh
	ZMTLHmYPAv6Uet7eAKDpvASJFrAHhjAAWtrwZRgw1eq33lXpl1DjWAfwOLfS2HqDOlUi4zNzwF7
	FDEuE4p2tOheOQrpsPxfDaYkCv4zan5XVS9ycLu973fgQ25zy0Atj+QKi6+092rrH5tDKb4KfND
	iEReawwGeQC9n7MTjQ0kpfo+gJeA3WapebMibqQapbCv8jbOV/ltdVEDDPL8qEOj66toVsOVYfR
	q2s6tIhAeD+uhPfmZt43lf/xCJQ8sfSnAcYOcCeruBleIkqn+7wrNOXz+nZckRHNY94IJTwEAWh
	llJqZBUllKHSLfqMCvazGUCYl7x+gbfgAH0fpvaEn2+yW8EUKyiSpxaE/o8DU4I7D2bbDlbGUTd
	fqm8y/EOE614OshEqr+GoGOkOf3IxcATRKxuk4w2/eGe1ZkRkYfgRiF11iL7q0Lbo=
X-Received: by 2002:a05:6122:1811:b0:5f0:4f22:b3f3 with SMTP id 71dfb90a1353d-5f05335e4a4mr1152381e0c.16.1796829525174;
        Wed, 09 Dec 2026 07:18:45 -0800 (PST)
X-Received: by 2002:a05:6122:1811:b0:5f0:4f22:b3f3 with SMTP id 71dfb90a1353d-5f05335e4a4mr1152365e0c.16.1796829524676;
        Wed, 09 Dec 2026 07:18:44 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:43 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:21 +0100
Subject: [PATCH libgpiod 11/38] tools: gpiotools: don't treat a line as a
 duplicate of itself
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
Message-Id: <20261209-gpio-tools-fixes-v1-11-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1475;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Vu/W1XC0dSLCcuE+4WQjxaRlZ1Pv9g0uThkooR9B6uw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE8Wo7y2KTEdTZP8yvanYKpkcNvVN8xm3qNy
 0b0VfvWQsKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPAAKCRAFnS7L/zaE
 wwPDD/9TXbXq6mzU5TxgNTsbfYR2svTSErKJIp9zrJfVzFuUzoMvDWVpQ0uata26959wP7thkx5
 F8ZRfQ5Yhk1b7BzDTtP86iAhhxgPP7twyDbWEBD7nTXVT+Lk0J4eRRa5sE0LsuvOjNkc78p5Qs9
 0J6URNlnpYBMkP7A6E9+Dsk0h95M0kRiwkKWps3oYeuoRxoZ4/3Urmn0Z8E23p5aWpO/zjZTmEC
 LlyRYoqdHqwGQrO9sTr58yPAuJ4pZ/Cg9lFwBwKOQDtmE+5vpMQSc5epPgXxUtMf+e9YDn3L71O
 umxb2G+tHUdMczH76ObHt6fVP0F5sYTos3+vW11yxSC18zMunBTi6F8IZmfOwkF+THRM4irY+ra
 2pwdJ2QiTNqt5dbF5VPaVzKJ+9E4Hfy2QSWpFGH9so0VYCjncdZFNyFhZaBouaHLOoQFnbKHwPl
 SnfXCl7mb5t8/KrrLe7GMpe9jBgmZteQ83ofWq3lpQb/L8nO4o4HpF+qitr7T5kbQ6E2POAEk5M
 CCTmYRB1ulo0XJAQABOTdZP+KzjSRzK5Xfp/NniOVQxjUhKiGIBJSUNaGe/kElbp0i8MxKArpEu
 gHIJ1YnARIVReGI0cLmfgmrrpsoYqACesRGje/VcDMnkoGv3biv1fAPd7JDEALKVuyRaH8JRrpQ
 ueQ/Jw7uprAa8zw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197155 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=d0JSUyHIS344nGK9PQ0A:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX9HdguK4nS7L0
 0UXC3BSTIB3AUVP2TBiwl4hrHioysz77/rco+DOw3y6CPhe6siYIDLux9NMRVqaTLMP+Zk55Yw4
 FfEnK0Zzr+VbewS81VSboPIQzCcmRc8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX7qBLuUNAHeph
 +5gy8ATyy5/SlViHF9+BmU7Uw0kZHzszxJoLCaOgbsx3gHeF+VbwDa0a/7mDHLI4PeR3zayolX3
 f6/Z+FhdVM4G4QgvwAiPOsqjU0zeA9nTw6+fYC6bgkPEerrI1Q80k0qXbrs+FAhREA8iX01DCns
 eADqt8kYqOz4VARA4Q3KvKiMzpUXlmnZ6yig3ehtnl7XG7evI0xWLHo7RaNXH7kChyKn/hUoM4w
 H3BHmdcvzrqG6oY25R4iLjxP5YKB/rjPivW4pKo1NuXSdbPLidMGDtb7khcqaAuvslGaMCBZjp5
 nvABZRs0OyBE/8j/c69998JyX4jFYbsUH0GIJIqvSCdAbu0D0x8fwF1SnZELUGgm3MSBbNIF7X4
 Ie+D6h2bCDOlUpcCcr3q4IShW7pJqcig8HWQp28XT675bzDH0PPQuJt7NRilZRdB9dslsyIk3XI
 5HWwBZfTHn66vtHtj5A==
X-Proofpoint-ORIG-GUID: nuIY82TxlDyLUWXFNm9x92mkD5HX2vlX
X-Proofpoint-GUID: nuIY82TxlDyLUWXFNm9x92mkD5HX2vlX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

In strict mode, resolve_line() keeps matching names against lines that
are already resolved in order to detect names that are not unique. A
line identified by an offset is resolved before its info is looked at,
so if the name of that line is the same as the identifier - for example
line 3 called "3" - the name matches the line that was already resolved
and it's reported as not unique:

  $ gpioget --strict --chip gpiochip0 3
  gpioget: line '3' is not unique

Only mark a line as not unique if the name matches a different GPIO
line than the one it's already resolved to.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiotools.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/gpiotools.c b/tools/gpiotools.c
index 7930bb6b84cf65507af396dbb2d4d76aa5c16358..67aec3fb929ef19009296e433243b97ed5ae7d4a 100644
--- a/tools/gpiotools.c
+++ b/tools/gpiotools.c
@@ -245,7 +245,11 @@ static bool resolve_line(struct gpiotools_line_resolver *resolver,
 		name = gpiod_line_info_get_name(info);
 		if (name && strcmp(line->id, name) == 0) {
 			if (resolver->strict && line->resolved) {
-				line->not_unique = true;
+				/* It may be the line already resolved by offset. */
+				if (line->offset != offset ||
+				    line->chip_num != chip_num)
+					line->not_unique = true;
+
 				continue;
 			}
 

-- 
2.47.3

