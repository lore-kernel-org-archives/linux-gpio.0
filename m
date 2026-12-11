Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985610;
	b=02F0xu/83NRy9kEe7LIcYB8W6gFn85n6Yjqpf7ZfLn+c3qVYhizqvUQkC+SI3zSMiG3Z
	 oDYJeBTx+LDH27lbE8gfzgUfJpI2+m+OqRtj1VFqQveAqYsIhCpja/JEuMmnouQHqviox
	 B03dGsFnmdNrDbeBX7ILemtk3tIGkwo+NH5IB643wrGPdJKSa/DJ7v+fWa/IqkgX7lCEK
	 BfSpni//d0DerDTloBbhL7LwPsthTD9gScZr8gH7o7AkAvsusNu8l5axaZFkCnwiftS9U
	 sBi+29XjNLdc1N47vLbCNAm+nznKK7A1INZIpm3w8IlyutW3xh0uI4mTdHWpVo/kW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
	b=gUy2BOW8tVUtCfXw9cgGLB3HqE9gSi4SlJCVrKvnOX2m5Zo2Lf6hGvWXvwL4aajTOArj
	 rkWyjRavkegt8xe9/Xwrh3lwraKMgac6JqDlUqXAzTrUffy+PDc4GPFg/Nyinr+yGBi+e
	 dh/Bep+EarSqnfYuXg7EYWD8EiEHU9raPQFqT1iOd2KAOsXzcW1gtsKUKNmW6ewVUfiwQ
	 uy/GbBcm+0xZmyDPvDLqcy84chxdCk2oJMumFUiIwSzs8CrVqAXSNyXkSw3yAn1RLdJUp
	 uxMcWC5VY0VHK3ThtKQjtWqyf4WD7BOUeUn/QRAArbvrINqwG6jP8lq9jM0zGjlarYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObuZcPUq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNSvQmVU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309E6606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309E6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObuZcPUq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNSvQmVU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8prtO904783
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:40:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06C
	kSKXlP80=; b=ObuZcPUqWv2zl905j0Bir/QS65c7oxOX4693xCg3ispEzgJyceR
	0MArW0XT5i+rKSgx2vQRgwnYQnGoyquSxntGpEWbNFRdPvVECeQ7i78nk7ZoYslk
	EuEmnNoCJNgt/PJ5XtSmG52b9gjumPVjSDJan8P9vLJ7FwdTaWaJABS2l5pWulZe
	0u32X3CCnUNZZY32HLxe0oTDnYPHujUw8oQM1NNgwuvoDSP17dJhja+JJUnDEqFm
	HcDfTIQQbzSJ+uo9X8VYh4QkWVoKXhchaZ+zlEOtye8DDPh12lrkSRE5sXvkthZF
	uhn7nAj9zgu7GzZSkKkDjfxFOlsqe46Gbnw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa22r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:40:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so13519251cf.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985608; x=1797590408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
        b=GNSvQmVUAcvwdcvLKQ+9M+B8DvXZ9/d8GNOdmdQKaKTP7SbSH+kEOqqfLO5VjCYZ0d
         JnWIgH6z86OIUdiphGe/oc8gKnfZi3lEVmT2ErP/o9q339BZvQReh1AOZvFcXVttakDM
         hB3rBxUdaJF1obFidfFNM1/pwWA2kBwtWyYEHNaIT32YB2IOqERgpL8xKonlgkKH9mWW
         j/aTnINpFj7jVcVYR8KgW0eJINI2H6aCaYIDe2L8gOquZoLVZVH8+EDaicgXpWOV5tSz
         5qaF18dGjxg65S8LsJ2ZwnB823ivoHaAAlM/Z//mZNNoIeZ6oAwHtSQ5GEwdzsw6YBYD
         Xd7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985608; x=1797590408;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
        b=PSxso/bJIBItjCX9xAdtLwpzWHLPlrxQ5HMlUyAZjMGJSjn0kZ/BY7UXD2Ovz728Ud
         NnotG/H5dzyg9eZV5ix1wq3I5iRPEAmWBdelMfcXbQUIjN0YQ0nW5pcWJ6S1o5sgMzRt
         n8dF/hwH+YrhmX9n6ZwkJjr8qXw69dFSHJn/gRiFYxPb5mznhjZRqFb5fwL0CC6NLauB
         W4Br3Ffh7K9VVtdfUNGYgWeqfReEusHuGbOijV7Tczbrjdz5sVW9u35840CFlxNg9k/6
         K7/cUSc6eIlBOPdtQvDq9rfEWSj/Yez1HN5kwqr5Sk6Gc3ZbJ9JWemrPN9v7UNfcNB2A
         b5MA==
X-Forwarded-Encrypted: i=1; AL+hErEJwvSP1OKKCbE75p9kz9ScJvQeaS4LHY8ldweu9Q9pouZegfCshREqesLF2buHnLtBCh12jonER2gc@vger.kernel.org
X-Gm-Message-State: APuU4Z/nid7KZAtoefiPcSfCjhfcfsDq/XJU8cU6v+VSLJ4ZieF0/fb+
	2nrM94b2iLD0Ct3uPR+Szmvjp5x1XcEu9ZfSjyzwREsRNriA9VSPGTxqgDd0jw4fXapzbrct0Ui
	2jONxKrXLpMphMkcXvaJkdGfreqC9R0uoFm0UL3hmQ4nhHJwnT1u5QF8+6f3b/nA8
X-Gm-Gg: AZFdTZczic94r90JKvE5XfMsOh6FsYLpear/5FMzv+dBSZsbqU+ebC+9a95YsHWwM1N
	HF7NlVJgUb3jQmRueME8TxXOTH89gdkTBD+qrxv1/gFyRxLs7+N/8T/l570udpjW4vcY8YJb6FF
	vWrvocPYEho6XvF3YdjmXqYs4+XVs0nhceFE+k70DbiRlqQX2/650d71jalabxZo3i1dbd5nslX
	7I5bZq4i5QDDtdq9I445559IR8WZlKZ0BchjTkBRZVBpXAPD6r5mUxXp9EGIQd/VqVgPe59pz4T
	/f3Nj/7+S5YS04+Es6OMRkS/yaXBEHjfCkII5DoUdjI0l7FCbKS1f/LaP/asVMKX0hvRZKY9g78
	MQ+vTYsyEu4l1pdT8cRxD8JXpGsuO4LfP6JSVtQdeS8+ssluIdy0umQmmwXMTiKFA85eJEsofLm
	u8FqJJGToT9kzf+yqRJuIJtrtCAbSBUUL09PyE5YfWEauMLEOefOv9xx6+kgIn4KQ/VZMB8b6t
X-Received: by 2002:a05:622a:316:b0:55d:339e:1f94 with SMTP id d75a77b69052e-55e9909dddamr38030911cf.28.1796985608110;
        Fri, 11 Dec 2026 02:40:08 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:55d:339e:1f94 with SMTP id d75a77b69052e-55e9909dddamr38030651cf.28.1796985607594;
        Fri, 11 Dec 2026 02:40:07 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243caccsm4352551f8f.35.2026.12.11.02.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:40:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Qualcomm pin control fixes for v7.4-rc7
Date: Fri, 11 Dec 2026 11:40:02 +0100
Message-ID: <20261211104002.40420-1-bartosz.golaszewski@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX/yRA59KoRPPT
 Eb4xvlieOrOglduGsGrWQoUyBxsBFSJyMhufzlUOUiyhqzwj9UQewdErf5EyVUX10Bx6pKq1zeA
 j/7dSWsp/Qhlg130SqtHijzWkPQYeAo=
X-Proofpoint-GUID: meWxlZHd1Z5oHVqODv6RMAeumYQfCfBV
X-Proofpoint-ORIG-GUID: meWxlZHd1Z5oHVqODv6RMAeumYQfCfBV
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd308 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=IDKVoB-BiV2SU4AZgUgA:9
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXyRQGVDgUV1R/
 Cs8oa9Ac6KyiUqVIGlLyyyK9Rwgg6Haz/OfTDefBiQliIoMkwmCsgoTH+AI9x6N7S+QFTcOn7/D
 mL2nFGkbmZsRZ5bIQhez23ft2hNQ3RYjgmpiiKIDTI/8P0R/EylSkicdMw7Gg4zhKj3BbTQQlpm
 RnFcfrH840IfitomQ+6XinRfAm7dJnkOQZ6Jd7MIMZoRwNvA+gD1sDrfwJmei2aQ2eBa4H/N8Tz
 meErke493yDMA3HjfPRRdzTnGUGF4EIMNydCgrEumKwDF1q6jD3SSD1cpAqffreTd41VTiHXiPD
 JJNIAvzK0pPnOVXwRElePGg3/aMgc7uGl1yRX4qLDJ0PL0nu0zTPjCIYfm5BRpkB3OLaiAlAB/u
 88FdB0VPYiyC4rlpq62GWIyML/gwKAcQiKnp2Qnk5F/sErHFtVfPvBUCQUqDbjueIUM7kxE+nb3
 Yftu7oeQwwfRxBvWqcw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

Linus,

Please pull the following small set of fixes for Qualcomm pin control
drivers for the next RC.

Thanks,
Bartosz

The following changes since commit 83ce5ad7e1115b39f71fdd961da6b1b05bf2592b:

  dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count (2026-12-02 09:34:00 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qcom-fixes-for-v7.4-rc7

for you to fetch changes up to c871c47ef4a324764275fe36e05b5cc92e73588d:

  pinctrl: qcom: lpass-lpi: Don't touch reserved pins (2026-12-09 15:50:38 +0100)

----------------------------------------------------------------
Qualcomm pin control fixes for v7.4-rc7

- add the I2C strong pull-up bit to pinctrl-sm8750
- correct the pin function list in DT bindings for qcom,ipq6018
- don't touch reserved pins in pinctrl-lpass-lpi

----------------------------------------------------------------
Andrey Derkach (1):
      pinctrl: qcom: lpass-lpi: Don't touch reserved pins

Julius Bairaktaris (1):
      dt-bindings: pinctrl: qcom,ipq6018: correct the function list

Zhendong Liu (1):
      pinctrl: qcom: sm8750: add the I2C strong pull-up bit

 .../bindings/pinctrl/qcom,ipq6018-pinctrl.yaml     | 48 ++++++++----------
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           | 58 ++++++++++++++++++++++
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |  1 +
 3 files changed, 81 insertions(+), 26 deletions(-)
