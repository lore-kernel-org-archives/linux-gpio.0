Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431693;
	b=OnAMZslj2JMVhKdrxmV5W9LxBSNmSGYuWcoOShd5s7Uv0oyZNWVlzHhtS3emV34CLShZ
	 8/oWicxWd/bGiAZiAsP8CJARdkeqTNKN95IqvjLm0cEHLU1MNppznQbwP+fs3Cl7dtodr
	 p5GJk3QY/4dW8asIvP7I9pQz2M/v4fWrvV2tNt8ZQPCoL20GNYdbWK7CUdk5Yw1XEPyS9
	 E7KQAton7uTKpl6qI9Z7V+7u2j7TsWLhyxMiyCyWDNeMztBy01OcM6iaCOTfn+MJ04cP5
	 6OUH18x46KV6EJ8KBJxfzFrZNVDbNHa/EuBpELX1EP2LunLyWsJ/P+LUISR6sFX8e+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tDJWXqMKNsOP8hTTO0RQYr3Eg6oGN+st12HhTkkgOBg=;
	b=3vfKD4rZ/8gKUVKtN9NaY4k1b8eDpz8jFYT9qBTetZi0M66VZXZTv0/MlbpUH8D+udzQ
	 A3fPpfwfgZTmyfJIQuvq+zegLxeWG6fR+BwTBrUp+myBx5vOAkmmgkmJFmONP9XCjh9gm
	 ctxlXZo/Jz0LyN42mbgnY5dsT/xR3XbXBH+yLZawgEczVKlKPfyzLbB6Ipyl3ZdtjGOta
	 M0LsHMzPlQE9RLvbPPJ1iD2zfFhvJ9nYWXusfpCapr+LH6IyZdUT6/5bKxVvo2+mWTaPj
	 dcZYIzlFtYVcknV3ZZrgTWePHgSP4s2Z6dXXNF79z422y1YYFrviki4BZoNDm8pjXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OVtmcx0X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLMfi7Bw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C63606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OVtmcx0X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aLMfi7Bw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb4jL102216
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tDJWXqMKNsOP8hTTO0RQYr
	3Eg6oGN+st12HhTkkgOBg=; b=OVtmcx0XcJvnzmjWnuLm402A1K5dKx6K023602
	Ryh/zsyiNOiHlMaNfzFLvZk6VKr2l/ZYONyhiJx1yJ3qzW0i9v2h60xgq5ixvsvS
	ZnwfwsAPDceksDPp//zhMt4T/3dum8ijaSVyPl/oOgR1a3ovyFnJ9URdy5/hGPiy
	jt4HQYVHfD5W+zk4TUmgDXEjWWGiZjRie9KAzzMj90wkL4HH7Iy9gq/fwk9gOHDY
	xmefHsXXOHMyVKFmauCXs+EpUgOdKLneF/0mobovbBffAq7C+HwCFdWwbBK20l+z
	hYqVOqO1Sq/f0jSfgIvJCDgQ4ACia/X7HZOrTn5yAxhD76+w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrub3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:51 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1067598eeso901680241.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431691; x=1798036491; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tDJWXqMKNsOP8hTTO0RQYr3Eg6oGN+st12HhTkkgOBg=;
        b=aLMfi7BwxU5CM35XCW1/ePVsC3J52CS2cCUdqopFrQlX0xM/8XaMLdoxVhcWMiuSaF
         trO1TlGEqnO8ZS8F4sU9hNF51rKA7+tP8cWIDS4EKtz2sJgeZBGUG2q5fwQUm9Kwhnia
         gQ8H9A2MZVsa2fzVF4TRCN2Ii4JEQjSOwWdRXZON+iZM1MMDzJuopJardxHyo1f1vhiw
         72AVYbqh7TRxw8v5PpxERMmh1Qe+SK7EeixZ4ecSXCPPCYOolOaHzEII/lsFjG0EiE4J
         Xur54XJT+GFM/gcBQ779qqTFl4GrCjcpJuoQvqz5C4qT+dhz8HM5R3x1xzi4/pgMPV7u
         DnsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431691; x=1798036491;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tDJWXqMKNsOP8hTTO0RQYr3Eg6oGN+st12HhTkkgOBg=;
        b=y53oWReUxe9YwtTZo7nPmHvjFiaQxPFUwkWknlxoYAXy4OC3ITDX/1/R9TPBAeegcP
         9uS2moSgUu+4nj6S/3meWH2LldTfozre1MUu4vCYepKbqhlhr010hfcS+6ZEj7ibCaGf
         lZxKQrZJGtvYZBL7Ook2PD9qTLbwz9HrVirm8FzhVwXkHG5loYPO4F2Yav2SUkMh4iHk
         ZxkeP6r5wxaygIs05EuCX4WqrU6GLov/0xYqxdsbPNDbEXz8NKKCf75JQPDsAViG7Muh
         KyCfDMmF5UpR4IXWnW+mqZBBCk+oXZnPHbmRc2MgdNxcugSjw5Grb3F+877iWm3gEkcR
         bjtg==
X-Gm-Message-State: AB4q+uFWafFXxvtu2r/onHlKrdnKmnpHqG3gQ76vjTn4oj/Ox7i2Vi0n
	RC+1aom99Sexd8NHcLH72kcYCnPrrlfwSrhS7wtvvo3ELyrZ0+OrYVtEpWZwNZqCkQH0I89/heQ
	6G7TjpcsnJq7CHZi+t81RZ+dzrfBsHB2IDsqTLSuA7GEaJ+EsHpPDdbzG+g2z68ab
X-Gm-Gg: AZFdTZcXNpXFhOuOllqHxcIVDEpoFo7Cj36AMXcUM2kH1CLBubohftm/yd92iQn3mv9
	gXj3YE6KKYrCdQq0YDe6ca5uF90AcNR21N0Dk9fxSCYsT3C/kkyPbsiaKpjrLkU27jSoCEVUSW0
	qTzl6V69Cf6luAmuNiPU0ehLe/5haFiqkZLIM/0QhjxoD5qkS5dgVQgbjxjCVGQMINhHPv66j0F
	E3GcMJDo6jE5KNGtlW4vCZewf4qZdZa+D/+gRkHocZoeHlKnNcHtpr4lRHrwkTRjmcoAzW2GkNB
	cZ2tsZRhc8fi10SseCHo7tFnlkQFL/Db8PZHZ9DE630CdH0bK9S0/DdR7pqn72DukZQN1ETrJsI
	TtLC+nIdgh3M0f/hBCcFaHqnBehkDzGVviuUh2RnFrZ52JNcYb62LjowY8mgY2/DqA/6k6fS1n6
	XFIJOg1nmJjI7poHHOsruRap8K7wFkyc/6iPsZ+ahsQcFggZRvt3W5azeL9ioUASNuzX8obRZHR
	Q==
X-Received: by 2002:a05:6102:14a8:b0:7db:27aa:d702 with SMTP id ada2fe7eead31-7dbd019f0famr1497455137.8.1797431690669;
        Wed, 16 Dec 2026 06:34:50 -0800 (PST)
X-Received: by 2002:a05:6102:14a8:b0:7db:27aa:d702 with SMTP id ada2fe7eead31-7dbd019f0famr1497440137.8.1797431690276;
        Wed, 16 Dec 2026 06:34:50 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:34:48 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH libgpiod 00/10] build: fix build options inconsistencies
Date: Wed, 16 Dec 2026 15:34:40 +0100
Message-Id: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIChImsC/x3LSwqAMAwA0atI1gba4Ae9irhQGzUgtjQqgnh3i
 8vHMA8oR2GFNnsg8iUqfk+weQbTOuwLo7hkIEOVJVvheMrm0IdDcZabFYlmU5R1aRozQNpC5D+
 kq4NNxiWId9C/7wfwEDlubAAAAA==
X-Change-ID: 20261216-build-opts-fixes-22f04575090a
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Erik Wierich <erik@riscstar.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1326;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vsezujOE9MCmlEZ5y062ccZ8n4efchRGZFD1Btzv8hI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGGP1a3ZR99eX7334QN3QT2FPdbq14zpkWlr
 inKxsPVLXiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhgAKCRAFnS7L/zaE
 w92BD/kBkYhkrKK3FmdVN0b2Oo7xO332rk+42aEjG6f+xLM4s1G9A8b3pHpg8jdbZWDgKWkqV6r
 YYMuixqOpFp5Q08ZP/MFvtFQSYqKoEi8d7b66K1aQITEBYPauBODnEJ55HeO+WBpFyhk8OOYfCF
 lt2Wi00RIDKSAcg7hPdsBpX7MuoVtEzD/e+Oo+6niH6s+ccLPa4/VErn3+7mHPcinSLJX9EnaVc
 2CLGHEnrGJujoGxDldLrsZ1tMW3QVqapWJQhNMfCMdBZPqznvsVUT0vSWkdowm8G5KgYuPo/KsX
 8qLlN3A/InSoywrCNsUqy/G4CS0mkZi7m/H4WMoeItYz4zwGvhW2jn4ATgBfG6Ll49NDcZ+Hj/Y
 t1kg+dIE19U+3GPwuPkadHsd746ZXTvgg2q1ZT1TnPmL3UTzl6N/YTF9Yif/yDirr8sneS2ZZvR
 IOzpox5ZOd1cI2RY8KbIQWPue4ZjwmHnjMeQRnzPNUh0QYy326yspyz3BE7AKDqIDiVOz48UXKp
 xmYUVyGTveb7gfb+mAmvV+szVSmWHLh3mVkBopoIarvy+i2IXqXA/9dIsnqwtEYCejO0WSl28Vj
 7FjmOHwaAj85Pgyqkq5EymjNiu4paYVtWH+Nx1kONAuCR4Tzxjl1Nv6atFUL9mRUbjSJ3I/nM8X
 F3Qxmtl73ETnLDw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22a18b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=GPYUx3IPnqxrxZFEdcMA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: LqB8JUyYtmPSt-euZbA1IQnfe4yVuNLt
X-Proofpoint-ORIG-GUID: LqB8JUyYtmPSt-euZbA1IQnfe4yVuNLt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX5BwL6T4U9zCb
 6SYpyv+RE7jB2mN/0hWDpt/kFdIbZF6uQqlgRKkCLsnrPGvHfBb10eb/gZDQTWL17Z4X7y9EuTE
 OmEVWHrhFFm5nZU3Qq8LQntj2QLDyow4Y+I4E8aayhvB1ZS+Jabd/Ox4+6TAHro6LAFXZkdPTEH
 tqdi6zeolNHN1QEadfPv14WNeUe5q7KnSH3uOK79Vp/druZ6zE5LQMl4ZDmsljkjICfZRNInnbp
 WMR0qx+UhUGtPARUwTJTLbaluhs+gtl4BbH5b94uyOFnnZhUMSXiBtPbYTQQUw8VIF6vqVAbMuZ
 FbIkarh1m5F49I+qSZOSABeKKuHoR7Rwinc38YNRS/6ENsAURbgO81k8IDsIn0vHWGlGiq7HBl0
 2iufZTwZgGHCRDnyaEACDXs+CJzgOQgOEfY8TXRrttst8X1S1+EBCm8hpXUVP7O/hNF1Cn7nmEF
 LLaJZ0lZLn8zlO6wlmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX91LUaE9afGrm
 2Bugst5w84NoiFl1/vrFLgum5Lk/fp+IPxKUiREm01mSYMCPUYFa639ZkxqwuxjNKNTOSKxO17X
 poWTJiGiS3OFHWn/COddixIcgAHEdcY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

Here are fixes resulting from an LLM-driven audit of the meson build
options.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (10):
      build: don't silently override -Dbindings-glib=disabled
      build: don't build D-Bus code if GLib bindings are unavailable
      build: make Rust bindings depend on the test suite
      build: don't require a C++ compiler with -Dbindings-cxx=auto
      build: don't report introspection as enabled without GLib bindings
      build: don't report systemd support as enabled without D-Bus
      build: don't require systemd.pc if systemd-unit-dir is set
      build: install udev rules where udev can find them
      build: tie gpioset interactive mode to the tools
      build: respect the bindings-python feature when looking up Python

 bindings/meson.build        |  4 +--
 bindings/python/meson.build |  2 --
 dbus/data/meson.build       |  4 +--
 meson.build                 | 85 ++++++++++++++++++++++++++++++++-------------
 tools/meson.build           |  2 +-
 5 files changed, 65 insertions(+), 32 deletions(-)
---
base-commit: 71e5115f46c8202fdf0a4dc4e1bfa07b6739e534
change-id: 20261216-build-opts-fixes-22f04575090a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

