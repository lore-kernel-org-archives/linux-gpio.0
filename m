Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829537;
	b=HahtTg9cZI5aLOUEAARxHlXm/uFG+B/WqOJ9N5lU1s23sIUNHcYpj2+ADbzOJqGlMkk+
	 rVqGvJ5WGaf1fNTR0YMXwo9LIrz1SsKOnKDceOfs24zRBh95IVeudGIIN/6mU2Lsc9jw2
	 qkp+zHyPCPs25MVhsboD/lLKsNim01kMuFTZ/TLoQ24SCMzOddr/CDlW59T70hiXJU7XA
	 421XWEpknXtQPpk4ThqCSRyAGYb400AiypfB53wOubN4t3pPXe0bA3tygn97LQk6XnFLt
	 tt1qTb7ng1OgOhyNwjYSAFL8iaIR30MvuiCO3qzO3QIGfPcHaOM/Kcd+1JePMroc71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tbyvl9Jxg7L0prx0coB5CUF+GqPmAkQZU0vu8CUYahA=;
	b=WMr1Q3rXuryB8ABHy1jNGtQFaqhwYr/k2yZ8qvmP78OtgWiiVL8WKZH0SMHUPSCg1MRQ
	 CqY5GVCSYqaMe9p6RosAnbBS0+CCyHkA2By5GbRwPIO3NT+hIdwhg+CVVUwRWvz+yffrF
	 NJfo2Mp8EGp7MHPqB3vNG8/6eIKGmqUioUuXOkzm8ZETN4DdnVa80AFr8N6yo09X2tWVA
	 qHVxJeXbCVu3YyrRJawa8VNLFpkVVZbwl8PMCcIKF63aGQSZEDU+Cy4gI2Ftyfr7J6j1P
	 XZALcC+XPCTwP5PpZegobu11YllRF0K0bHb8pVytqi/yVOoT/6sf7DE0KgPx6fHq7gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrY4qM84;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dGRVxJE+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D91606A330
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D91606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrY4qM84;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dGRVxJE+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkKV2234392
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tbyvl9Jxg7L0prx0coB5CUF+GqPmAkQZU0vu8CUYahA=; b=VrY4qM842c+ian5R
	ZcJNSoMfEWjoulV38+SrDAAV5B6/XeIAtodUce+m+CfrwC2icTY4DjpW4P0jGjJr
	tgONVW3CJVjE/jDw9JPkqrSteEALY/NMekYG6LqVKJXgmxBryuPJUEGW5pycIZzD
	9T1WdKDEtWCVExauW+I0Dg3227QWlDC7QK3bUij1vp6j6hqbdGhkuU7eP8rez9gC
	SckccAtSkHtBsr+ugEyawuGPsKlzlHA8xLN2nWiqa6dUI5ZuRNxywwvcYraw4kKU
	fybKjigImlAO4e4/TqJuyfXb3H+LjX3MpeMfbf1jDsSIaUCnP2UUy+Tl3o4vX4ii
	rAzEVw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck0xy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:56 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1067598eeso553310241.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829536; x=1797434336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbyvl9Jxg7L0prx0coB5CUF+GqPmAkQZU0vu8CUYahA=;
        b=dGRVxJE+rreO3bSRnK1koaWwt0UPxeEMwKCt09EYJZ8vLq+4NiVizTVd28Xjn4GWw8
         6g1SbX2gLM9AJ0WzynkaKIZUG5pNbq/HG/jpFkdaLqXom9aNtDYJ/g8fSCH0Bbstbiim
         fJusfVMjBPfJZMGBn/oZS6dgHgNzpMIJ2Bx50Q6VwE2S6pOt411TTFTHUVswp7GQkPxN
         lQBN+sYAc9XMxHzFMYvJlvQHYRYKWhFOIctHOi7F2RaO/hvHL03j+PHQtH4ab9AZMZLp
         whGbcbwszuQSyw7QiQjQFVHkxV6RCJdhYJegZeBXhx5ymfsJVXGzK1mOPIrH5GhkDzmI
         iXVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829536; x=1797434336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbyvl9Jxg7L0prx0coB5CUF+GqPmAkQZU0vu8CUYahA=;
        b=0sGirk6d5PcpKgp0Cy057OjX2aKdRqaINTQMNutpcHKdVdExw98tvGeAAwengrcEj4
         Axru9fIqdh7jiMWkPBFAxvGL8UVjrbfM4/eSu7lbjLKklKv7r5fyjLaIRpq8sBvIHv3j
         mZz6ShldxA9fLC2cyexwq0o9/mI3D+mKU8LT8dHKybSbXZxTmGg2p2CPGPz7XLhy39Oh
         mj5VzNKNkmza3XacHZpDZNs5FmkgtJUv4P1RZcjLNqQsgUcbmMy0DOGGOCpl36H9Q5W3
         6Yxb7JKYX1G3axxaB4J9pVlMDFPZNoMDCI2pTHI4G9TQ2VZrNDiWn7qdt6xesIo8SyEO
         iZAw==
X-Gm-Message-State: AB4q+uEH+eo9LX2I2ziXvxxZlYx5RXlXqyWEMOod3LwniRZqp4IlB+cr
	x/NGOR0fH/YsQMoJra9ctF3PBIxzdQjSkP5oFvV42AhdOPaediHo07OoD6NkvAcuaATf2qPDNs/
	ZMjMhN46D6bfWUaQ6kDmJxg2NSJCFEe66svSzqupmSv0wL7/AmSgXX1D+oHHoXcA5r5kSlepS
X-Gm-Gg: AZFdTZcTLxBMDps448YiXjRL6OM2rgBHZW2emvv3O+RET9P2qRl8mnbrTpMKL9IKLXw
	wN1Ek9PJf8ecDDP3yGotiKWjMCO9YrmPhd3g7xfA5ihLd6YzxvAAPFUMI9D4d62bWPLxFCvaM50
	3Xxz9R0UKBh/7up97rHRPxdiNyCDf6PFNcn6KDMzm88WN8c1Mc9oFnFYyn01BPmrG3JgUFTzDwI
	5E+PVD7csiZtU2pAZU1TH86mvr4xxKsu6JT3Wty6A3e0Fv/wHKHg3hZX0p4SBQpMeIStDmY0/fy
	cVAspCyEU4js8jjOoAde2jEnCp8CRBaczn22EntZaxD+UrWsKuG6a9j94w0iHpdBwOPQV8iQU7D
	b0hmCEbRM9ESaXWq2jmd0j7tB/allXwBljEaNG+iqWaQwrFUALXrKr8Aqo67ONeX3aSO0BlBI8M
	nO+ylfJs2umy59eRYT5E0zqmwthVmDs8rp8/nQyRuki8DzXVySY4W4b1vZZFEyoRc=
X-Received: by 2002:a05:6123:12f:b0:5f0:3f8b:1d73 with SMTP id 71dfb90a1353d-5f0532dea64mr1184811e0c.11.1796829535730;
        Wed, 09 Dec 2026 07:18:55 -0800 (PST)
X-Received: by 2002:a05:6123:12f:b0:5f0:3f8b:1d73 with SMTP id 71dfb90a1353d-5f0532dea64mr1184762e0c.11.1796829535165;
        Wed, 09 Dec 2026 07:18:55 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:54 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:27 +0100
Subject: [PATCH libgpiod 17/38] tools: reject malformed numbers when
 parsing offsets and counts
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
Message-Id: <20261209-gpio-tools-fixes-v1-17-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2314;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=87ujGhp8Qi7UyeztK+xbNaer19bZkUB7/AxcW3xsQA0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE9wzc7PutamqRHeJxc8fMg5Ft9nlhuqRSeK
 vo3Rmpl8LqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPQAKCRAFnS7L/zaE
 wzifD/9iHqIsc2x6EJh+jxMVX2gsGPlOOc0IKPb+jLOKhFyrIKN+Qgg2o8oKlMPzNopQz87XpvX
 xxio9oHW1PDbaHq/V6gNLXeCceIVErW5U6vRLWckw96ZL98CujzehQN7FJrFov/1XR3UuZtGGvr
 JICrZa7f9s5ewwMuhXQGVOJ5fK//zS293EgOSN8yNXlW2oZsbFPUzOoH/V8eBaLPC8Zi7mXfp7v
 ZiY4kfQDu2ZNx85YaMbGpDzEI8M7OYbNzWOIqUwgtSPFAJWbnp+SgbsunLiv72dBvF9mRvDw1oY
 Bdn2Fbx+9QyKsQ54+Mz3qsEOoPk2NEVDzd4lIbHKhkep9mECpjB1W0cS/K4u+q3T3d3ST/LoONM
 sFdtMQKZkrJqlCW8wVve0INBjEno83OvnW531lfodsm26pJdRqHUdFvEbJAlxMAsqxOiNlxaeUc
 c8IvvnvhQa+O5fSIL2LfHrGoYIgK5BJBufUG3iAZPgkgPRNGIKmYmOGKNnMkwJdRkhy0g/j1W7a
 jEnHWQgS2scgpx/qzYkBkzVpfKOstKM/3ZT5U7DUhJrqdx5POt9wD6OxnZ4o4lE10OzgEZTurIS
 BW7gsEjDyqbn78fnZ0MHSnHYU++4ffOha217+tPo794zXBbxe2XMpm3UHsmqYMqlWHpJUGBW9Kp
 ObEtPi4qkykQN5w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: wN3bCppJA6fsZOCBJe0xrVUA3A2lX05N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX80DxdBstnNNz
 2CnlixRq6cFwF7DufdfL3ejS2Wv5mMQmRg1bYHcXYrM2qJj0cxuvaJYKP/9igRoSg9caRKgRTio
 2VT5Luzy0vtuVQaKsKhTwb69qirD53E=
X-Proofpoint-GUID: wN3bCppJA6fsZOCBJe0xrVUA3A2lX05N
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b197160 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Jc_WDXAq0pJZ253dd7kA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+4zF9N+Xa1Ih
 tZx7tKQkO/652CCeEgzdZdhlLoOxxds25vuL/IHq8GfOAqxbcTDfWId7ybqwyjZ36lxcetKakDQ
 ond/eX/EMAhV+1u4aocGH9VOmwQOKT4bWZUhgmBJ4lJPmi699mTOsUvGKVh+NasIy192IQv4dAE
 eMWiEvLnhKM7NWy0bcfRmqEkvsakwxCsdChY3lQh8efYz88M+e3DwpZyBsTNK/mfiiK619tC+88
 TaGt56om86OK1hb5UG9vz4GiDz7WuHvp4cwUeQa9EqS/wx5sFQQ/Y4i+4lHNP+VaHJef3bcRox3
 4qnZWy+yAuj0HU3H7catTqAHQpavT0YdA+V+df3D4m92Xk5wa8jK2ne9jbcfXuKJmtiuNDeUxKZ
 Wu0wncwFW3Zt2Iqdm0ukH/QxIG59WV009BjSkJca9Id6cUcZl29eqQFQ4lYQSItnrQjGuCbtuvN
 CddGvbbWb9QaTYS3ikw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

parse_uint() is based on strtoul() which skips leading whitespace,
accepts a sign and returns 0 for a string without any digits. As a
result an empty line identifier, " 2" or "+2" given together with
--chip are all taken for offsets - the empty one for offset 0 - instead
of being looked up as names:

  $ gpioget --chip gpiochip0 ""
  ""=inactive

The same happens for numeric options such as --num-events. Values out
of the range of unsigned long are clamped by strtoul() and only
rejected by accident because they are larger than INT_MAX.

Require the string to start with a digit and check errno in both copies
of parse_uint() - the one in tools-common and the one in libgpiotools.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiotools.c    | 7 ++++++-
 tools/tools-common.c | 8 +++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/tools/gpiotools.c b/tools/gpiotools.c
index 67aec3fb929ef19009296e433243b97ed5ae7d4a..c91bbcb155575ad2f88db60b385555cfd4c7915d 100644
--- a/tools/gpiotools.c
+++ b/tools/gpiotools.c
@@ -30,8 +30,13 @@ static int parse_uint(const char *option)
 	unsigned long o;
 	char *end;
 
+	/* strtoul() would also take an empty string, blanks and signs. */
+	if (!isdigit((unsigned char)*option))
+		return -1;
+
+	errno = 0;
 	o = strtoul(option, &end, 10);
-	if (*end == '\0' && o <= INT_MAX)
+	if (!errno && *end == '\0' && o <= INT_MAX)
 		return o;
 
 	return -1;
diff --git a/tools/tools-common.c b/tools/tools-common.c
index f47f053fa85963d7bb530fdb317cffb13956a27b..9aedee85244312fe4d332d5a17d7d7700d130b7f 100644
--- a/tools/tools-common.c
+++ b/tools/tools-common.c
@@ -4,6 +4,7 @@
 
 /* Common code for GPIO tools. */
 
+#include <ctype.h>
 #include <errno.h>
 #include <gpiod.h>
 #include <inttypes.h>
@@ -307,8 +308,13 @@ int parse_uint(const char *option)
 	unsigned long o;
 	char *end;
 
+	/* strtoul() would also take an empty string, blanks and signs. */
+	if (!isdigit((unsigned char)*option))
+		return -1;
+
+	errno = 0;
 	o = strtoul(option, &end, 10);
-	if (*end == '\0' && o <= INT_MAX)
+	if (!errno && *end == '\0' && o <= INT_MAX)
 		return o;
 
 	return -1;

-- 
2.47.3

