Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642819;
	b=BzJimwrQYzFQUektncb+NNiqIuBBLLeCgbusymJY6J2iXdSntVHW2zxDwNzox+JgpBBY
	 4kHkpwKGCzM2vxise6I7rmr/tIsQTjWf52DvpnQn/IdMq5DJc6+EMypn4ot3MbHXH1HL0
	 sf+20Ko2tHzE9tU2Gag9ZWlhFfMwPI4KXD4Dw08LrNEgNfsYzrlTJKi3jo/vWxqAVKznH
	 UjzmpGO3MYNNPmvH+pwOJZRBv+OT3EFOOcLoKbehvycJU1gCn7msNciDuYeaSAbIUw7H/
	 boKSZevRDHzBlj0nhM1/ENKXacF1lKrzdVkon5KGJQmgly7Uic4nXASjSiCXlYS6xAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
	b=bDICoOc7BcDxnjvLM4TcmFawkD2xhfL5N+Eun44Y4djxoUcx8GAetCLlYjSFMvLrWRTW
	 027TZg+8ZgxLx7zgtUt2uT6qT8djqseGEXovcyqrvN5i2mR3ZtvwGftBYHALTvOpmmKM6
	 PXcpt+4Ueb33S4ocF/d0rFSmXnJcNKUL3Wr4rRPtawrHkUgT1fyuRqrn+7J1mfYI6B6ou
	 oBudjA3PffEsgWwv3BGTJunSXJ3fxIdyTpbSsqKJCtSzt+hQwYU/B9F7tCEAcodWW3L+e
	 NtcgMOTWqDI/topG/+lOD/pSvUERx4jPRQnrlGoQoTWm3azeV0tNMFqGM9T7YzTQjOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzx8TwOi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYCy7Z7D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB84D606A331
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB84D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzx8TwOi;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYCy7Z7D
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQu3s2066867
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrpr
	V5J7zzeA=; b=gzx8TwOienT9R7CJi2IMd/1yyPEQjsljXYA4Zu+Qq/X/nFnEdGj
	9xsJVApMkG4EXa1foeZ0pjIloBKm9R1RHK5VkIW3ll6VaUe9MoGAFJgtJjnNFkC9
	70gx2A6mteEgs7GYg3SkpatuS5hrr9KF3fF7prq+v9M9kWeDx4CpfjYva9ddzywA
	W9Qh4NKXNA4FURhNDTozxv26+cITnnnzeQleo9rNH1fh5YHrS1AsjtCV8X/F4RpE
	Qj+2bCG4Nf/222XN8W0RUcjksVFe51OImRfREBsDHE/eCY4K93D/VIyKEpRYFfZ/
	Y8HmOAWxgWk8P77H50ATz12P0ZLax1Oxytw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0wes-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6804505ebe2so1927485d50.1
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 17:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797642817; x=1798247617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
        b=CYCy7Z7DBgIHW3adCvViLCkIk1AMFGD9DVX0lsMRFv3KUE0wGdl9us2gbglBEeiDz2
         VlX+YP3hnOo/vjuciKOEs0f5j2rwKJeB+V5QQ/qh70mXxAOLZe+/UNNy5ifbiBdLuLlI
         uYqdaxp2VLB4rHIG8B0mw8nYrL2sWAK0ZcWKMzchyXfLnu139jSkh5lDaiKE8+UOQMnX
         FRxBhZBkn7sAWAFJydPLguveLEENix9zFgIywRoGHJEUtQQL7k4UgJ+24CWPPYjtcGZ1
         PO6eFXzFPfaPa1JuEDjshvVAFdaSmPjM9O7reis8hkUN2Y/YN8SEf5TMJLYWPhGWxX/C
         pVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642817; x=1798247617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
        b=HWCbaC3Fb0J5jbEUSw4LAds4/11RV1EuXD6oV+bscnxYgzMsopkJS8OeddKt2Ni7di
         6uY9G+YU4o2eOd4ySrSKoltOzpb6bY2unrX5nDlp54ZI17MBTdqY8TKv88tlm48NMu3r
         55GJh9XRBe6irmkysMKpwvDyqcczKJgiMLoLaAbn+iNqbYaRck6Ct9eqpT14e02mXnI8
         UVaus0zTQwLaE49iKlf4buXTe8hSNaYhVuDQK8OoBCGhASEpMP61HzmxVzHa7Rj1JoFP
         +ZKiB6PCW8Pwbt32gegjj9jcdU83nPAhpS9BHNLzKTbh38vHHrOYgs+bS6KFfjMVJX6Y
         Z8ow==
X-Forwarded-Encrypted: i=1; AL+hErH8k79ild+HT96wZrcVoIVEzu7xH9t91tzkSXt5YzqWGN2kS3nlpnPgnst2aXyrh/3tGtTF1DKlIaX0@vger.kernel.org
X-Gm-Message-State: AB4q+uGvRHkT+XxmcmDA7GTW1Pw42aTCY3UIX08O5eaPBrnIV9F4D8t/
	rc0t1/LOAEPzNfwe9UsM9Xr3pCDZxc/JAQOymfdhIa5Bv0NsBzhNeXYMfxxUGAJs8ul1yOilq/3
	fdr4w0B9jjURqOMUhSKaXZmvSqk8n2F0bbTgBJezh9uz2k5QPf3o4BvjSd7Q+4PZN
X-Gm-Gg: AZFdTZdOFWMYMggPdMf3zoVPwwm1b/5pakX/zluZmXtyy4XNTYfLK3VXB/HqyUk6Z+p
	zYbTy15CQOBFRZmJGZ1MH9xwzmVykcohR3YISe5ATiP9wZ910zO8huRohIzwzMdAi3+ADyjcQMu
	kroZoKWP7JCdOBpT9eNd6+ELxsqMoDHeY40PQuMR1bCNcXZ+su3SYsGuV9vxG4ARzAPf35+9jbo
	FlaN/VVGw9CZIPtSA35WoUAct/BV26vhTIxbQDYYukQn5iH4xH04riHTaI/fwK906DjcHPyJdTG
	hQklq3IGgRj8do35wVjagAz77QuBRog2XGbgNB50ano1vwv/IxFI6V57hRHz0hhva3HOP8nmYZh
	VaJptuxCMzaVsgSPoyDlSCf+NOrjRGGQSalSQyXc6yhnmSZIo3N8snzYbESsxkzWWRkSOgS9GkV
	DJ8hNEdnvITCgvqSrmItn1j7QSGD6/cl7gZW+C3N3W5l4O
X-Received: by 2002:a05:690e:4586:10b0:67d:a565:a57f with SMTP id 956f58d0204a3-681d26984famr412897d50.6.1797642816932;
        Fri, 18 Dec 2026 17:13:36 -0800 (PST)
X-Received: by 2002:a05:690e:4586:10b0:67d:a565:a57f with SMTP id 956f58d0204a3-681d26984famr412887d50.6.1797642816262;
        Fri, 18 Dec 2026 17:13:36 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6004sm70961d50.5.2026.12.18.17.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:13:35 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: hawi: add the I2C strong pull-up bit
Date: Fri, 18 Dec 2026 20:13:32 -0500
Message-ID: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX2iqYgAkE0kcm
 COMraIbkmB7W6byEL4IzAVVnZtPY9Y/hDJzPSaVizKRG/YR32J8sO1MxH9ZAh6Jzh+bUzkiAwVa
 wEl2VG0JbTW93D6k8D+87HW0eXs3veQ=
X-Proofpoint-GUID: 6OIrULATO9-uo8gj-ljec2A2XArHTzY2
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25da42 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=SL5EZmYx16Mg-Ehg0wcA:9 a=Epx66wHExT0cjJnnR-oj:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX0Y8eNqA3Y4T7
 kUQya7fGkbq5S+N+3dNvfjNmyNFJDyKsmYqmbkOysqBh9PTbuUFlwKGXjZikPbJhvByOi1OcGZ6
 4YBPelTxMmrOgwZU6dt7KZKnCu3M6GKcaF8PjmuS68va3U1pb/x4Zl1asUU6GLgm0snUjwFfBeq
 ZKEK/MBauPkpdCMZSk82kCmYF7vtGiJlX9RmKv6bDKtQC7dc3P69HamNtCBnAiEYIFlAzjewTgi
 WRgP4TCCWuIOd0U+n08vnNHnuGPV836c5gXQBn9ALg7tgnRYzd+XWn5s6KPnVracYOx0GUrK0Uq
 HlwKIoJ1miXngRrrivacNqMp9Enp2TVcJXp+Nf2yjrXV3wli3y2v1hKMoG6IKSBJetE9M/hHvUP
 dIIS54RwkgBBcD5tJ2yPJT9WZoEVvoFM78c1IZ15RMaqA5iK2KQ4Q4p9YMdauXGpJlRit+N0GY0
 GQHAerKRJ7Qd+zdl+Vg==
X-Proofpoint-ORIG-GUID: 6OIrULATO9-uo8gj-ljec2A2XArHTzY2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190004

The Hawi TLMM has the I2C strong pull-up control in bit 13 of the pin
config register, as on SM8550 and later, but the driver does not
describe it, so "bias-pull-up = <2200>" silently falls back to the
normal pull-up. On the Hawi MTP that leaves the camera sensor's 1 MHz
i2c9 bus too weak for its firmware bursts.

Describe the bit. As on the other SoCs, a plain "bias-pull-up" now
clears it instead of keeping what the boot firmware set.

Fixes: 90700e10d2ad ("pinctrl: qcom: Add Hawi pinctrl driver")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Base: next-20261218 (1c7085b7b1c1)
Without: https://lava.infra.foundries.io/scheduler/job/731485#L2024
         https://lava.infra.foundries.io/scheduler/job/731485#L2043
With:    https://lava.infra.foundries.io/scheduler/job/731486#L2034
         https://lava.infra.foundries.io/scheduler/job/731486#L2069

 drivers/pinctrl/qcom/pinctrl-hawi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-hawi.c b/drivers/pinctrl/qcom/pinctrl-hawi.c
index 91a17a1cc1..edc5b32394 100644
--- a/drivers/pinctrl/qcom/pinctrl-hawi.c
+++ b/drivers/pinctrl/qcom/pinctrl-hawi.c
@@ -37,6 +37,7 @@
 		.mux_bit = 2,				\
 		.pull_bit = 0,				\
 		.drv_bit = 6,				\
+		.i2c_pull_bit = 13,			\
 		.egpio_enable = 12,			\
 		.egpio_present = 11,			\
 		.oe_bit = 9,				\

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

