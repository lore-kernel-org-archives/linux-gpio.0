Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829525;
	b=UzZ4/lxUU9E3s+jx6Z5OImMsWTfd6GQnG8yb6Gux4/Hj/19fFRa3aTRuAWcvDojTeBu5
	 IXwlOXzHENZBvWuS5+iTBDw+3W9hhvsZaEeLiIgSeJYJpt4X/D+J0984B79sIbMHrDd/W
	 v9iXDyxysDdA/E9Ha0bXY10oHcSuQONBbsRKwous9CnPePefTmcyjxRpYLSMBJcudI6qm
	 1CLjmbPnagGzLP1prBbEqYZTSQ3f9pY3B1UX68AEYvWtfQCw1hwG/aNaA1A+z5R/yV3In
	 vqotqyc3z9M4KKROTYYZAa3QwAewOMv8I6DfzBbFNoV6YvCYHV/KnlD0YuUahGiUsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mQpiTTs3Ts3nmjhNZnS+UAkbfSlyezkuo2pvN53B1Vk=;
	b=GpObxcWPR6xgLKqgdSeLjcqhFC5CJNVY4Zw7x+QkeGAJIAhV/bPl6ZWfx8VV5ypqZ/Va
	 wBF9xH8l1PCzYUBR431dqoda+GnEyuFwU90WVXSFejcZkgc/jp6DKePnjnYVm/TpIFZTl
	 sTY7aBWI4GiT74GI0k8LtGEYpowk2/gCM7OfYdS2sENyAk8UKPC7b5l8LjZ6lLrBlQBCi
	 hPYu+p1DO7145EyAuvcfuwbPCFMpoXTdbZh1My38KHOZCDlCHCbF7sBHBW/5sJgQ51xrO
	 ZgnfBzvMNZqBBVgmJDhjRc8p0hyrrpmJyomNSw4amThBncC7/xAswq4S/HlHH+znhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ktv/2o5d";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fpbAKv/N";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11068606A334
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11068606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktv/2o5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpbAKv/N
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhcH1062992
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mQpiTTs3Ts3nmjhNZnS+UAkbfSlyezkuo2pvN53B1Vk=; b=ktv/2o5dkB0Mtwq6
	TeGJQytYVmXHIN9KuqGQ4B/lFV9T1x5jrwyhaHlj2GJCrUkrbL2ayYL2XQk8gbgg
	YVUxzbYozlMPX34hv+LMAqQawuBklu1mE0IgsmBNqtyrbj4O4Cvz5mze0gKQ4JEx
	uaPD/4sU744Al7hb3p25DKKDog56EplUhqQod+4wWP+p0DZhPxPohC9nz+0H9o9u
	hdv+D5khUzOhNzVu938MbpczPgLFgvymxaeZBiwoyplNBcGQxs5QKHdGnQ/y8X2b
	SMfUb6Q6Ml/8YFggJ138LmP677qKh063CngdpbD7ljzKCCZIL11xFSYaYM3FNEth
	HCKwyg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs400-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:44 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99063f4065eso148248241.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829523; x=1797434323; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQpiTTs3Ts3nmjhNZnS+UAkbfSlyezkuo2pvN53B1Vk=;
        b=fpbAKv/NaHvDsSzXHL66jEMMkLCExEQ+Anfn4PS7APqJ3ce7+zqDFqHitn7QTydyRk
         0dAg8hMXxXZvwGv1aSP/0HKLbffMcPlURVPVdq5QrtVacggzK4fltTobdkv85Hxcv+MZ
         ppDGqGkmzx9FgWC9Cid2hQ9sNsi1P84ohel8jaQmZOViWv6QSdMSZ52i37OttPfifw4y
         fs9N8dL3DpZEoupbKoWAqP6gLk9Qa1IpRGMuMmSEhiiJy6LMsqg+zF1TgSFiSQ6I/noL
         HpuDG/gfnz3zgvbsngwAvmhTeEpzfVy/+97Nv7+mAQzuvXDCmv1UcA1hpnUzWT3EcIGa
         q6HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829523; x=1797434323;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQpiTTs3Ts3nmjhNZnS+UAkbfSlyezkuo2pvN53B1Vk=;
        b=jyZ9tvEDzFmVolJiPK4VwqfFdUxpbXkz7LnPDVVDBB2wtR2XLznpG3XL1Es32lUXH2
         oE0ZJuh4AvNDQftBAUL+Mp8pAXmeVOZNECaIJumvjuNpyODL1GRo6Z7XFx2t3yZ3QTtM
         ctZuUafQWSE/ic13DsYA0zIQKl8U13iEygtyxXChPnNNzFWA+yUt9pJrqcwjv0+U099i
         R/g6QORFBNcUJFML7UjJAyNxu0Hb5GsY2i4jQCgoy7f3LwjG76Wl+AJd6S0jfUKYwYlW
         GzLd9Z8rrNblgP6qgsXVcI9WQTUV8SatEWvibm8A127bxAN8W8UquqNnbynUrhkINjEO
         THiw==
X-Gm-Message-State: AB4q+uG6C2Q9R/qMuIyj0QrEWOs0AS9AeeitBFjDJ6ze9JVVVvudNWfO
	br+Jgxx5d5bqIwiGeJP+/Lb6Lz4MfGEoA+KZQr8XRXBpi6iBp1UoGimqvx0+F+VJ+BCJAAOKUw/
	RMUC6+uHJzd5+UGbbiBhX+OLW9A15AmalVH8A9ATKy69RLsN86CSpyyNpzG2Pg7NW
X-Gm-Gg: AZFdTZc6kBD7T3vWw9p7n2BY0tzvQ3aR2UFZdsk7yqZ6Ul3KI4G8mE8RUixhXOX3NMQ
	xH/MWRuSH67k+IPlgx+7rKy1254vj+9iUm90YsJD5ysqDw4MZZNsYWJWHjGLFe44/FYqWxT77wv
	aAUo3t+gavGkB2W9a3LJaS4CUYXy7Jd03NWSLd4LZ0FA9ywuSSutiBjxT7Y0rYnKWbwVMR0M0uh
	RFe/B37M5eSn17lDnc5+2kMBBLCCvVc6Fh7bnPrpZOr7voIjdB1C3z8BV14cv+1mUzmyCku+512
	HvPLVivLmrVezGRBva/HbH/vxiC+L+xIQa/alfddJpGY0VkscIa1r5/efoHcfeLhcD9T+Lw0xku
	b2CB1F201GXcUIXgaqG7DJlbdH7YbGdlpXTaOqxQj6Z/Eut1NT8DHgB3MN68IVQJQljSvTIn0a3
	pEXNSdN/Wy4V05uF4VlRUpPAtUIhucwRAeuwGYfjPMc4nSiZO+YISjl+oBv4Nf8Pw=
X-Received: by 2002:a05:6122:1347:b0:5f0:1bea:339a with SMTP id 71dfb90a1353d-5f0532b4cbamr896134e0c.7.1796829523483;
        Wed, 09 Dec 2026 07:18:43 -0800 (PST)
X-Received: by 2002:a05:6122:1347:b0:5f0:1bea:339a with SMTP id 71dfb90a1353d-5f0532b4cbamr896099e0c.7.1796829522838;
        Wed, 09 Dec 2026 07:18:42 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:20 +0100
Subject: [PATCH libgpiod 10/38] tools: gpiotools: don't leak chip paths
 when resolving lines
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
Message-Id: <20261209-gpio-tools-fixes-v1-10-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1016;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jbsSjBoQ/8dRJI31XjxqE9P5G0rNJVHR2yX6JyTAzo8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE8auF9ORWraa36QID1EdpaRZa+1ku9Py7fF
 ns8RvfptSyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPAAKCRAFnS7L/zaE
 w+JhD/9Ajk1N3wsRfWWAcfnaPYYrnKlVSzVLNgMedCMpVEUqRz885UCNFETLrllh8p3467POyGC
 DgsnhNSB6Kh0hYVzmvMpv1EV+U1ecQfCN3dx5SKz6yoYinf5QIErXBCmmB9uo6kmUhW9PdSpDQ5
 iqEMpaY5AbM63HUVN16/+J4oWpiVlZcZn754A+5ho3aa2Ej402ivji/lEPHk61kTG5Mais7vWLC
 desF70KHLkjel/3v9UHia674Zpcc96FaD/eixD+pbgk00VAz5JDig8zcaXHCo2Qi/yGbuxctjNL
 Rq2PV45mjAGQTSHBNBdojyF2WA29s151PTUmrq8reNACAvI+ncrD4t/i7/tRJfUXVT4neQVC9Sy
 sdBqrmMqVd4g9Lc4WgpDmoB1XS/6Jyl7Zp9Hsry9Jh0iyMNXffieSqxwzn3HnZnwXsdSJ5Df41i
 QxH0k0vqpK1lYs2pu0WVjPq39piyz0XdxcoUC3YqXxDnU71LpNVtve3CrHQy39WFc6vQumY9w+P
 1fEsAil+NOnsOeTbjwItZTAvvGM59JKcUhlFe3DpeehnT6PNThKHbXs5BaMKBrgq2QZrfP6iFX9
 LvglR3ZfMrTvHKfwLi5Y4GBTQq2TA0l3VQ8i22BSfJEAKVMx68BI1vov2d7a7aBsDlDCs5EJmdX
 dyt7y2Zq9VFqDaQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197154 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=9rlBxhTEjzno385m8Q8A:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX0Zj010qRjMTU
 8VdBWnhY2anmdrG1svbIZtkhh42l7DHX0umtmFNPcU8CwHD+V1wH6+X5+m9OLWQpP26G8oo1AOz
 wYMBgCZZGxc2dbivWkeWjEd77WElo8Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5qOBLi3b4jZ/
 Rmjteo+x8Hx1MkOetGllurAhdUoeGqYr1bXN4ik4inCKROMPVUUZTYm8GrL/WQAsKXLNV+f5FaS
 NubP4c3N41CpWwGzyuXeiHyNfxyG/QE54YRjcJ9iMgwI9vxasGBQx19KT2OHV//btmkUOISd8dW
 tthXiCXJS9AhxZonxa4yM5kWMFoCrv0ss/hPfLM2iGL32VBqJi2ofReDK3CjfxWB13AI+WRN7iA
 TP0vRmlfBArCR6fOd99/wsji318cEb5DqpGiHm7gJuc0K6j41rfdWsD0HN2Z2FaGLewmOsYXIl1
 XgGWg54Ykpy1y5uEIAZvTc6a79Hl1wuhjcIph9hBZts0xEydGKWPMrpAu9+YvDG08UmgpFLGLRd
 2ffKsvy56dNmSfzeOoz3cKyEUePswbwZ56BCBmku5AJd5ryhsEEeIC90M0gv/o9PJi21zsNstex
 hw1D/oYEfoOgFQIfWxg==
X-Proofpoint-ORIG-GUID: LYY6tKV6gT7HwdZxxBhGH3Z7G3YAagi2
X-Proofpoint-GUID: LYY6tKV6gT7HwdZxxBhGH3Z7G3YAagi2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

In non-strict mode, gpiotools_resolve_lines() stops scanning chips as
soon as all lines have been found. The paths of the chips that were
never visited are not freed, only the array holding them is.

Free all remaining paths before returning. The visited ones are either
already freed or handed over to the resolver and set to NULL.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiotools.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/gpiotools.c b/tools/gpiotools.c
index e8f77c9bec411ac8c07b8ea1f64ea31ff28e88c5..7930bb6b84cf65507af396dbb2d4d76aa5c16358 100644
--- a/tools/gpiotools.c
+++ b/tools/gpiotools.c
@@ -345,6 +345,9 @@ gpiotools_resolve_lines(int num_lines, char **lines, const char *chip_id,
 		}
 	}
 
+	/* The loop may finish before visiting all chips. */
+	for (i = 0; i < num_chips; i++)
+		free(paths[i]);
 	free(paths);
 
 	return resolver;

-- 
2.47.3

