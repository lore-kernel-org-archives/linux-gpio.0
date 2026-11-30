Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050101;
	b=dzwJUT4R2047Zg3LojfZWQj3v1Dt1JEPMO3yw+nTuJfdnokeIYW6DWmuFkPNkA0UgdmI
	 AzweV0TKUzC++ow5sPmsx/+e+AETZgxO1xef/qt/EJrXCu0yqNGqppZ7kn2OqvLVNJipF
	 QRC0sqzDyTD7djE/QWOMYCDUhmOjNLJcJ4o6ubQYA6QvDL5yLmAF0w341myKG/rkkvmbQ
	 dGYz3/Xghv7B6AxaSv01wxTPsO44W5akwj+RRPzqUSC1YQcZqi/SBKtyKZY4/3JGvYyYL
	 7P3W+jyflB6364hY8O0XA4lI0FAz99jIqyiWloCyhvryUzfIOSmwVq9lEZcQTZoF8OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
	b=A3ia9XF5n9c6AfFRui94sJM0Ibgs63X+wEyFQgyQruCd0BrITWMuncaBkt5DoWzk4HB1
	 8oEJLKcmfb9lck4y5G+TuUdJOdTzrGQt4IH2TrgEo+kb1y+4KyGRW6L6Cal9lCiIZyyaJ
	 FNW/FyH5sw2JHxfNweikS9BotBzWmO0nqVN2zrKLG3np4MzL8JY7f4BubhdDqydiUuZGQ
	 9BpbnC0yGItHnlbo5pAnp51VEitP/Hg8tybog9cCzHxZF2C0rkdn+KskFTNSBB+z1uphZ
	 Hr7SXv179x36djHzfpp6x7WJdKyRKewOlKRm/kx3B8sIptpnKQdeDjekz6LhuFu7RIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1166A606A334
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1166A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD805Q3096625
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=; b=cpREWKg5tan/iflj
	Khy1O9OAbhYJCwpd2KVLMgcA56RGEdZ7q41LS+SgUBIVUtmKIhdXQV0KqBp+iERk
	E4ceIcJyFi4YU/WihxkzQo+eUCZqAGgSi8Hls7BK41r5CmMIgLaGrwQos+sXkcWD
	BcRsC6OK55Q4Ej7ZxcHgB0BhlWjcNQghbhQPwL/e6N1k3enKs3iXh5SBEsAvpLrW
	VCmXsv6NQeJriBiwcbvuh1+QWbeX+pwQWctN527huYct8IfTyw/HWmRPDArJ1GS/
	jD7V+TWurHkAdq2GnBctuFxSXlPNP+Wjl0dgyMAyg+czCgVmAs3SR0Ms6JnF6Wtn
	e7Nr4Q==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8mvc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b501e92b97so100289787b3.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 06:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050098; x=1796654898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=S5KUTdw6EE0xvIeuANY1RbOhwSsRuFklMOqxG/hhS3aAlh6nq17EvdA64RIkU5pJj3
         fid5CyYFEBqXHDPV9M8foGxKe3kgAdULvrBEJavJEEZA+qrZY8qEOyPIfWYCbWFLNKOJ
         4HypA2ZbgjzxC5fSRB36+wnzWTFu7WMC4yH07oFCj+8eI7b0hAsBSKRt1aEAVCzn/fH/
         ESjEWG4ZtaybNoWKLcw4Msp+1QVrCFMSOSR6RT8/NjKuctDk4OzlExZ/og+Ze4inycyA
         nkiICUfDZH4vzXkZ29siOJuHSSVgAEF5z+GMPBJJrB73aD44WzSBajoxwNDvSMACHRS/
         195Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050098; x=1796654898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=a/Q5eb3WBDE1etVKfUp8QGzjBdXs9FtBsmyJY2AVB4liU4j44Pr4bWVEguoYZHFCBR
         JfyHL0pf5+ZDJTzKEVqx2SMoScXJdVNQHnVySWZf6arOiQLiVD5l3LfdgptBZyVGxF6x
         Md3+H1wTZJMz9sv03fMmRC/RDzIYGX6VJY+ahhlbgkItRb9TgxgCAjF9bSd3y5NvCN2E
         9sJQeeLIF7TlpnRn3ZP/BTdeqIi37+CjFhFC6ZSc1jsUC7L6n+9F6AhN9DUpdMei7DdD
         UjdgEB8wugKQMfJxcDap0Q0+rYtBe0c2ISoUufyjdwedQS1TOIetx/9kNKm38TL6lDcS
         zwuw==
X-Forwarded-Encrypted: i=1; AL+hErEChMDnpm/R64ewK1WfAfs52NIk3opZPcnYmCdZ5jhOau7vqDZWP70xTE3T/PR3t2wDVAfvUvEBLIHo@vger.kernel.org
X-Gm-Message-State: APuU4Z9C80qI7jZwWfJhmJSKahkKHPthYwLkpDNWeInf3pIZETQi5SrN
	3TdKeZF25Vv5YLCs6mV3s1g/0vtBXiFCtVZhqGrm5aFgGUDiWh9a/glP7W3Sd4VoiNVBjLggLeE
	K8ra4ENJP4INa4KjYjQEU3nHvSOKbIXaNa+AWmPKXOcOPMXYZbTd+awVZ7agScrC0
X-Gm-Gg: AZFdTZdtRT4ab1C2xeLZyi8MAHYLdf2+1veFbaLs4jAuFmPOYAfah48yrWUAm1V6QFL
	nRGdgLHg1aR7LCG98KgI/NygcGBxAlaRvIZ+T77VqLS2Pss1iWZnlxZtwiYAhERpCnk5OvUv49i
	zFf/8bnDHlhtjoVy/ny/lB8ox6m13L7x1iaVcVGfQmvUY7ZOSjb/zM/15I+AkJmC+YldcwODBR8
	ndhHgnI3ZCbHDRga9Ja9NrWljQyx+cmkDjyAiiiIisAqpeuFm2aPTdI1XZuBvo1qLYkDIZTW2/g
	mKkeZxENMpzWBqJ1C8c9Do/dFv76UDNpHw5Cgh+XN/41oEfUOATv7/WoSwnrDSAS8I7jAUqiqFN
	rfBPptqRxeY9frsbZKvJKrFX1UVWYuZmMB7+JH/JiWK/UPbxfknPGrQI5Hwae1nmnsUGeRiD2jk
	E2B/Em3/8Zc7O/OhwqCb5BH/l8g6XOYpB828wjo4ghfclKPCJJGika7X56/1keJII=
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402477b3.21.1796050098414;
        Mon, 30 Nov 2026 06:48:18 -0800 (PST)
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402037b3.21.1796050097972;
        Mon, 30 Nov 2026 06:48:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:58 +0100
Subject: [PATCH v5 09/10] gpio: shared: remove unused field from struct
 gpio_shared_entry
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
Message-Id: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gyj/ChOHQ3GV+pAQrZI7Aj+LCmcubDcyu6k27uxVWmY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYycxyv0Oq3poF6m+6PIq6Y6wiOK7SxaAjn8n
 4s8Z6UkUn2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MnAAKCRAFnS7L/zaE
 wwljD/0eA40NfMyBTEb+UbjJWZpkVp/g7NFGdb1FU66u175qd9xZqxSe10m9+58LFBDEWwilG8k
 1YLqreq3dtT/UJ2ngQT4xeM8PT6hXJeAtU95ABXHuQIKuss0LfXB4vulVrW+qq2yEWw/KDwnU4k
 ryciNl0M3CH0a3hyeZF24sBVo81KVpe00QQL2DYg45M/zT9oGkp/hI1V45W1MQV257ozXUbcezi
 qoGIxGPCLstSoGPgfuoW/1Qrvkd7KuVbWBx5VRuFsgxAnpwGJNyqDcqooYM7QqmNeG5E3108fr6
 Eq/N9MxdMtimebSb/zfODeiIPnLCtWzGQSLi75Dq58czfa+ki1dq6QfuuWEExDy58KTKwEqlVBH
 0PXEiPyzI1eHGT3uP05qS/iB3Sbie/+q5gwP7G9llgUYDnyz3FkjwIEC5fjp+7TpmxNLYtoXWwU
 5kOePEzlIhOLFtCQ9ZeAI9lUu3fufE/yE/Jd4Ca2xKoo6iFS0Gay87/fRWhYKFcWVCuyrXL2ofQ
 +yHFNn+3BzHis/G1c0AVj7mrTRnX5ThSJGfb0HutiI2JZeHKB3KZu6OREID5ugiDbGy4Dp08MDu
 RTQnFtIoHTe/9tDP3unDFiazKOEo1wZFxF2crrfBpxXlG0rVft+T17pALxtmlNPdOTA2uUvOODf
 DnTcxncRnPxs1Nw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX9tuWt5oIVgrk
 sT02G/mzUHd/2VLcXoNWkzj2M/8n4ButfRp+8X3hmxxEPp4iFNm16DyQW9EPtmbNtHkbNcQS2Tc
 9yPesNeXU0gcq4pcD9BWzozOwJdk00U=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d8cb3 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=AZKRSRgWbs_cT9JdyuIA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX1FXUDyvMHIfU
 tYB0jqJtnH9YrQiBxGkaO3rJJJx8nz/bJ4ETlVUSgoy9JGNYZnS49kPSWJy4qMkCoaP+vEbYPf1
 +jrb1Du8Tcs34x6emdYY5OO8mcGPEq60HFBaHCgiLV7YLO7dNx4OfrKMln0brLdjzvZAMFicNcq
 8KXwni7PoV/6h7HrSekp/K8gPJsAP9zPe75XVvN7hp+C8CNCbZGhsi2vrwv59MCIS115kvJ5LyA
 S0YNHtxSK5OSpMZWD1umqQ+QCIiLwFMd6q5UQ6kbIcqFi6968fWAU40wjB9gTmBgsHMRAUE2FKr
 eT/MOyR276Pm8NODYZORxH6Zw7+rn9nOl+f9F5O9cyDMbswEUDD0VRVL+JJeUky/0uj+zGYmcLd
 YJA62AKAlt/y7sPzUEmqrUbSagN36ECU4DIkmRrJ2KQPnKSYIY1O2mpJ03L+5HEeNK8y3qZ0bZ9
 myeoRx2bstAMAybXcXg==
X-Proofpoint-GUID: 6UlL-XaO8jO7ZBuDzJSbF2jXESG5N7Ix
X-Proofpoint-ORIG-GUID: 6UlL-XaO8jO7ZBuDzJSbF2jXESG5N7Ix
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300058

The index field in struct gpio_shared_entry is an unused leftover.
Remove it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib-shared.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9ecdff8cb8e34bdd546f44a21d9ed9..610d4b35d37c512eba6e8feab58dca2d9da0a152 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -50,8 +50,6 @@ struct gpio_shared_entry {
 	struct fwnode_handle *fwnode;
 	/* Hardware offset of the GPIO within its chip. */
 	unsigned int offset;
-	/* Index in the property value array. */
-	size_t index;
 	/* Synchronizes the modification of shared_desc and offset. */
 	struct mutex lock;
 	struct gpio_shared_desc *shared_desc;
@@ -228,7 +226,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 
 				entry->fwnode = fwnode_handle_get(fwnode);
 				entry->offset = offset;
-				entry->index = count;
 				INIT_LIST_HEAD(&entry->refs);
 				mutex_init(&entry->lock);
 

-- 
2.47.3

