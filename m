Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704337;
	b=OVsGk5eiDmQDqOt0iq4YY/2ys/ZB/zhQETaFrXf8466CP2K3282SDYkMEb6bnF+xiVU3
	 /OWOe195PDB/y/OxQFbvpkp2pXfp3PWv/hS3WCf2ywsVznB9kXbV9F5NKVhAiqku3x3X5
	 w8sOjoztvcVxfo1SUFkXh89afqjc/bAj5cRJEHBNbrfIiWIWt4hSOSTfhK9Vygl04w1dp
	 X8RGb6PgEYy9DJrzaQ4yFeJP/7rJ0l6Hyp9y3UVixpK4tL1uXxHY5VttwjWRVd3PhpgqY
	 whSavBs3RGq4CE2OlzkLEfztMC9tw2MBqRlDCRSEdgcZYfWzQrPWODJNjCDzTWftEdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzDlWLlnJDc=;
	b=xSnO+ViYL07Ukp3pUAwZWpo0uvovUWWpAuyURk4Wda1S32+8GMmqzg6ja9Xu9uaaj4zP
	 ZT0zY1KmsSxot0zfJmW/5tSDI8cLZm8+1uLBsNXbkdVs2xVTVIpfhLqzTcvdfMj90zVhQ
	 hXPaVtsWeBKlBQPUCLAEFIeSYC5eRxfPo5q23uAApvBWGJihKo7TL+NTUz6uvu+U9os+r
	 7Qsri3No84aTnKecq/6QoamsWcnKteDimFPvfJOugLUGP8LSvrB/WrdIuT0tmgZ/DQ4E5
	 kW14RB7HXjBp1aTAfFKRcq7A6XGUtZLLX5kmGoFBMgnrw2VuW4qeLxAhyQhwo43dgtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XBd1RMQl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Rzd/3ZGH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF55606A684
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF55606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XBd1RMQl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rzd/3ZGH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uEUJ2264522
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzD
	lWLlnJDc=; b=XBd1RMQlUWA+D0ATro4ry2WxCogNGWE2Zf/HpYzjgntf03TeyCa
	PcvBJOaV9J3gD/U3VcZrX32bOOAg9af7AdZqcvknXIg3DhE4Y/Qgcc+NF6Bp7QzY
	LCEHTMT9T40LauJO+LWeSMaxnJ+1iiFfSeWehFKv4VwfsDCAGdbzP6GIiC21kPgD
	6CNuQCemDR42buQEJLg1krQauxoqHqalC8I34iJiuun1SBfsHyYQycEDl0y2pmRW
	e1aRMc3vnjfqnY86EwvoE01+E8gC8pdl6uzyF0EOvFsgPRmTsF0DI/WEbj5Bra+0
	7z0K71epqT+9zMSyvKChW3suhdiHRXINQsw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6t8rs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 08:05:35 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f29f39a67bso3922780b3a.1
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 00:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798704335; x=1799309135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzDlWLlnJDc=;
        b=Rzd/3ZGHLEje4FL5fl7zmDl04bmhAwNzCW26szcbMUv71b8O5Gq+cixnN1elgzHfps
         dyNTrcmEp9fqsVOCaTpMSJDzHefibSPUZu6sHcaoCgWGsZvAP6rGYjU6/VY6JGxUMTW9
         RAo/hev0NbOuE6fepx3i6OroAkGomGNnO+7+S7RnypBRjqwNQwbDzvwO0noxqGR91fdu
         KoYQDUdQoK7KdsL3ypxQzoipUlvTjOcakdk8xh/IpaAzMoQ5XAoF8yds29IUYStH37R/
         abLpGvqnMPoehTj3Z8lW94IWHP0f0BYExlspB73KTIDFV1aFAdg7MGgtk1bLiRR4HeeK
         4uZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704335; x=1799309135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3yRcH/NFo1KiFwhEevcc2OHoHrPXAKDdzDlWLlnJDc=;
        b=DVckVjxdF5VxcA8SchLWjGKObO0LAQME94Rm3P/k5sgoEKzKCkj1jGdavy9W6kBjkl
         1kGe15972WJ0/4nkv/Fq3GeiFYr9thbdWAekA1PkO19CXCq4foXHk8opYvBMpsWcQ9DS
         oZzEC1InyC5JoDJZalHJ0DmY61LL4DJthaQIsPTELcBVqigaVPYWb8tdXBuHyJY03X8Z
         XwZKd3681x+txZ2vX2lh4G+R+3kJf8cNCPr5HL1BmAX6jfXZt78yw2vKK4OhBv1ntRcn
         7J8fpsTEuHzppGr0grWJvMG6VkC626KRHD72gE2YNxcoG1XYn+aQsc+08dAM2xygBME5
         y+Xw==
X-Forwarded-Encrypted: i=1; AL+hErFLLnND1FZGDwU1g/6kn5ON5Rbfrfdo2VxZ1g//0bMkWbThJFXNxe1N/FP93LuXsAmuHOcfMCFN+hH3@vger.kernel.org
X-Gm-Message-State: AB4q+uFij3b2/9QVGehvrpO1bKFHZLCWacjmceISWiNtwrGfjANAdXpG
	/XiINIy6eK1gfrge5no3BmTdSPSqG5ovl5r22ZfcvPxYnMXn7+6fSLldlyp5mLQY/mAn0cpVHgH
	V86BajfQ7PuYacVRH7agB50a0nODZi6MzGMXiGpF9lQuYMylJRFlXXebNKCjw48C6
X-Gm-Gg: AZFdTZeLG6f4Clv4kPpY2ueuhV3xB7zRUD62OAYBn0nNv9ZQcTfbPU1wDvC1x2KTDpP
	RkLk2Gu3NXlkMMrHftrK5cMIOBi5rE7Eol3fCy4+ggbY1CQ9zaTYQGpbhMAh9F1RHJjaYFkgPnO
	RZLPeYdGpxfeZlKTaNKNIayscvQUyBwT8OyIfwMJbjgp7d42D0TPZAZJhJmKOBvUrbxBwXpCUgq
	cQU2XCEgCrTSmfVLbdFtaEll1IV29GQSXFJlgd5v0S0zK+Ytn2s5ZsMN25VzkCVTd1pFP7wM+ju
	qua83wjPh6/kHsce5CduVjPRVraWDctFSsuo8kewsqs0NWoN4lTMg8/9hc07tduU3q9zjJapPa5
	n7KF96pG5HH/A4qWMH2x+N05Z84sQ1Isy7eUCLE4XaKlwnxxMw2acZ/W/bU3ccavJP9p1IlPRbx
	zLaA14/Anjtjsy4dDA510=
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8f274e264bamr21968542b3a.34.1798704335303;
        Thu, 31 Dec 2026 00:05:35 -0800 (PST)
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8f274e264bamr21968530b3a.34.1798704334788;
        Thu, 31 Dec 2026 00:05:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm26437748b3a.4.2026.12.31.00.05.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:05:34 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v3 0/3] pinctrl: qcom: lpass-lpi: Keep the pins working across LPASS power collapse
Date: Thu, 31 Dec 2026 16:05:17 +0800
Message-ID: <20261231080520.2256719-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: MsPIlDd0S7xtMx6Bsgp6qoIhFUNuyaC3
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b360ccf cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=F-0j-sgx9jLqWBsJ06cA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfX7M12x1liyl4H
 Vul2O4oxxqB2CBDx0Bak0pRzUoO/2U2Be+fO/kZAx3y7qkoFLtYkQIrktV+DcNvAP6CmqKP3mbb
 sKlThfxE9sF4+rd36rQbQ6AU+/ZhM/o=
X-Proofpoint-GUID: MsPIlDd0S7xtMx6Bsgp6qoIhFUNuyaC3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMiBTYWx0ZWRfXwrL8NMD+is9d
 dktqqSZCEYZTWCuUyiBoALDtAiojXS8CGfyswTRMafPaWG25SkGCvtXQbfa3KQUKyEmBG0oCHx/
 7jcUdNgqo2NEF5pfP8f/63Q+uafwfhG/0BpthkV5eZh18HXOvrcbCk+qGw7Lfyw0qdBxomt64Lb
 mda1EDpd+oeUUGhQP2EYqqh2ZzB6MDzYhFCaK7bFVfxnOO+VQGi2Kl5AnHEmzpLfKSha06a4tY0
 VeW4PmLmH75OzhO5ZBGx4rlFRPmtiiKhtX8Sw3RUSvlaw/efLzTaEWu06YaquuIsTF5q2BPR9/Z
 Hm3rMXWBTB30OF2wBCJqLNJ5Xys/TXWVg5GtZGym7NMYkqjK+R6/StqSGxykFjec9qUCr/PFZmN
 mPDH8TV1gcxghxdRywpd5t+OCU2mWFOGWV3GJBwQAROkTb4pZP78qB5Ws6T1Ga0L7We78PCYMw3
 bFqLjUkh9TFDBwXertw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310032

On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
data lines of the four WSA884x speaker amplifiers are LPASS LPI pins.
This series fixes two ways the speakers lose them.

Patch 1 keeps the LPASS clock votes while pins are in use. Since commit
b719ede389d8, the pin controller drops them whenever it is idle, and the
amplifiers are then found reset at the next SoundWire clock stop exit.
When enumerating them again fails, the speakers stay silent until the
next reboot.

Patch 2 fixes two places where the driver mixes up pin numbers and
group indices, which differ on SM4250. sashiko found them in the review
of v2 of patch 3, which builds on the fix.

Patch 3 restores the pin configuration after the LPASS is power
collapsed, which happens on every ADSP stop or restart.

Patches 1 and 2 are fixes for stable. Patch 1 needs d4a6257af491 and
55d571be69fa, which are in the pinctrl tree for v7.5, and lists them as
stable prerequisites.

Changes in v3:
- Combine "Keep the LPASS votes while pins are in use" and "Restore pin
  configuration after LPASS power collapse" into one series, with the
  former first as it is for stable
- Patch 1: no change since v2
- Patch 2: new
- Patch 3: address the sashiko review of v2
  - Depend on QCOM_RPROC_COMMON when it is enabled
  - Index the value copy by pin number, and look up the group of a pin
    instead of indexing the groups with it
  - Base register updates on the copy, and only update the slew rate
    field of the pin being configured
  - Restore the pins from the SSR notifier itself, resuming the pin
    controller if needed, instead of from a work item
  - Take the lock in runtime suspend, so that system sleep can't turn
    the clocks off under the SSR notifier
  - Make the commit message terser

Links to previous versions:
- Patch 1:
  v2: https://lore.kernel.org/r/20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com
  v1: https://lore.kernel.org/r/20261217034527.259113-1-shengchao.guo@oss.qualcomm.com
- Patch 3:
  v2: https://lore.kernel.org/r/20261216131607.242430-1-shengchao.guo@oss.qualcomm.com
  v1: https://lore.kernel.org/r/20261214131721.52837-2-shengchao.guo@oss.qualcomm.com

Shawn Guo (3):
  pinctrl: qcom: lpass-lpi: Keep the LPASS votes while pins are in use
  pinctrl: qcom: lpass-lpi: Don't mix up pin numbers and group indices
  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
    collapse

 drivers/pinctrl/qcom/Kconfig             |   1 +
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 362 ++++++++++++++++++++---
 2 files changed, 329 insertions(+), 34 deletions(-)

-- 
2.47.3

