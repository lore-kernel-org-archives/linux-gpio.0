Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985295;
	b=QcDTFTuA3dYbyLi0ypADIy8dYFdXN3BMbKluc7PJ7HUSZ3FDJ9FDnD8cgO2tuxD225cm
	 PIr05VqPpyRKWWKDGXouc80SSU/wl5hYjDgbcHPd9/eJGDOfYuC/4J43EtAZaasmn7RK2
	 b2uywniaBZePQXEQANp5HH7yhgkty2f1GRttzj2gAHxohA7r4piqd2/zU+xTbWpF0PGDB
	 efkYhRkH/e7sF8ch5hSMXPgGAQ7+GIdNevINrIOPptcDvS2JTQIK27nBRL5mouKJ07JpX
	 DBUKrPPPplXuj4PM+IV888kQ5hxCJOjVMvVHw7mLjuGZIW4P3NKOH8gNkGyLTnMGBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9IDv+ZPLpRk=;
	b=AF/Imn4bTlJAHjRrSH+MHiyN5at4OQNzLdJ5vCOLjOEiLRoi0pw/t+OGnWNkIiaQgfxt
	 SfyQM5vYCAztp69kOOMnaRP5xXTgZD31PJ5aAP7jbNQd4Y5D67lmYd61OTiQVT39veEhg
	 WiCrxZlP5Ivokl4GmJFgAcgdbR65g+HObBn0MR9e4ZoN5Orbus1ICaFVQuoCYygQ3VPfg
	 MTLttgNsEZyuH6c+aNsZDPQtSu9FkAFiTcxDzH08jv+4MpKNZECq/nRFkr9MDvgDDa3BN
	 FU8hw0C5RxQRnXbMvPju18izcYrIX+OZJ58A6qnE90aHYsD8gcAAbQflGc0K4Epww8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mJpxUpf6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dllsTKah;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2960E606A32F
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2960E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mJpxUpf6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dllsTKah
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pNg63882581
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:34:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9ID
	v+ZPLpRk=; b=mJpxUpf6CntTApi+Y9KTXJl1DvsfNsV2lf0oEzIhq5Cu7FdMWY7
	nASJ3MO8pQpnA4+qqFfshSRaoBAQ7D+DH0CWgpLtysMDnomVzj3FipzeiPfF8aZ3
	Rpl1SUJw0JndW1tB6Q9rnSpobhtzsFZlzx7RS/NgurpctwnRGvYPi6XlZYDIl6fm
	3muSvSeiC9Etj3VHRs6VmJqgxbzbBbhhnEnDJZ//Lm6N8zqltVEXhbEU6lMWhmLN
	3LpDcEcaZwevJGVrR74oxMm1bBgLJnJlYhjJwF1sOc1DIiRuMmMN8cu5lFnrQmeW
	4kvad6RmOrC1YB3OlHkmGZvRcLCYgHi55Bw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0x9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:34:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d414ff1e9so8152511cf.3
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985293; x=1797590093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9IDv+ZPLpRk=;
        b=dllsTKahkuk3YYIozy2YoO5m4GpaEVfi2UzLTjVfPgKaBwIYgX5T/t0zF6vIqtEY4s
         pwiBHN2/DGe4ROnnfJIYEgBDkvK2gRh3z55k+Sp6+zuveLx3hzgWI2cEtMLypnhayPj0
         CD7rRbyEV0Sn5n/F/j0Um+0VeNSkFEWfgKN8h1WPSBWz4mpNUfcl7QnyASQ5YMv9nimO
         c0hdSM4B1dWN9MnyA7VsLHzh5pLC+ifV3K1Eo7WHVz8HT26ba6muQju8BBNPiVwA9TsS
         SVClpF1bvC7o0fWcW1WWeJu8+7IW0zHs051LjgeVAfbt5hav3LyhTM2z5NTDIybsmyyu
         fTXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985293; x=1797590093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HD+VDBRWdVFraQetUl7NxiMAb43b9sfk9IDv+ZPLpRk=;
        b=p21O1NQ/z9Fmu6DAh6r8PzHLHUBSjBSS10HXfJkcl9duT6GsVrS1orTtZOTVGU4udf
         w2NhyQV/TPPSssPU1gpfL88jrvY4fx12JwZdl006DJ8S1eB5HsUevP7i/V0L0K/Lc2kg
         6AYrfQeUu2O37s7aYCspSZC06Xk+Z7cn3nRM7IQKPuKDIy4giidjwbOxaeGg7EFwx5YM
         6VI297bJgEj9gIRpvRvf0eofCWmiTkaBvgmKMiA/WFXLY/Y2PYbpmxRuDWzqZZUh9OoO
         zD7AUDZN9qK24H7QY/Ywhc6yj5XkK0mQRL5OUyMXQ6fY6ZsgsbDA1nAfk22dIa+GOt/E
         nyOw==
X-Forwarded-Encrypted: i=1; AL+hErFKeoJypM5KKXpQ7T1W2leZIPSQaQF4VpLhaCrMp06HkwhJr0OsqY4LLWv3AceZm/t8dJ7f+CpRVtwi@vger.kernel.org
X-Gm-Message-State: APuU4Z8Gus71jVIGjxSoO9g8C8ehF6RxmTfjdJoX3ieki8Y7RC5Q2fI9
	ujji5ncIOX05ISxXeiryfKhXYlPIOR7oP72xig1uvjPsepx606hB/IrYgTp9k3ufQEsbrNRj6xG
	cFPGhr63i0qgwAMgA4tHTVmOz2RBrZ7pJK63Ef/B6ldJ9STgyFleUnZ243emGIfdH
X-Gm-Gg: AZFdTZfBEc2M+kLVKduzXU3HV4RwSbznb+U0OaVTa0TneLnYKFR5rCH1VSU2iKe+B4V
	Nd5r4SMKW383/E1eFjKvips1AvdHggMziK4Z+0nY5+Ql974KvSHu68yvFaSlQem1zQ7KEAlES72
	iPDKUlhBrgW6xs5+vgCHizNLsaEI/qDj+9r6RAxML5NAinSiIQMM3zUW75Ght3qTlISlAjYV4xO
	oNDAisHj07kHVJjAGti0Y9+Q/JOPlbSCKq1F2CCd87hG2o08wDC5WTHohvWEzZEeyIUZfTZ2051
	Y1tdw6Od/iIL9fMjPrNndd1FDDKoFGl8Noo+m3WqU0AESgQDPWZsdAHNUsufmLTiLWkWuk7HNSk
	j8RygoAD9EKfyONc4jdssdwZVOqDucvUFJzuM+2eyIEyhQFi2a9NxojXM4Psc9zIr+YHVLqYEq5
	M982b94OdTcQVlU0ZudzHiHJWQI4DiJ1Hg+cEIZWWyrCqLptwMxkxb9zW3jEzxqAcQg//dTYDB
X-Received: by 2002:a05:622a:454:b0:536:69d:9cd3 with SMTP id d75a77b69052e-55e99218d61mr37522111cf.77.1796985293355;
        Fri, 11 Dec 2026 02:34:53 -0800 (PST)
X-Received: by 2002:a05:622a:454:b0:536:69d:9cd3 with SMTP id d75a77b69052e-55e99218d61mr37521661cf.77.1796985292712;
        Fri, 11 Dec 2026 02:34:52 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm4922357f8f.12.2026.12.11.02.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:34:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] gpio fixes for v7.4-rc7
Date: Fri, 11 Dec 2026 11:34:46 +0100
Message-ID: <20261211103446.40016-1-bartosz.golaszewski@oss.qualcomm.com>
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
X-Proofpoint-GUID: dMOe_YNpdBWmQTsXX5mC3TGLoBhu26ja
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bd1ce cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=fqCbev0KhgtKaC9-K_wA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX1DNCWniq7CFO
 vR5FUiFxjEoh6R/8t6q1iiL/RRFTcCS0bYVOyEHX4yQxfEqohHUAaI++no+AGepdGktP0z6HjVj
 A1orZ12ThCRs1zfZsInz/cCU7LZiaalr58i58zUKVxe/ZmH/5jGp9g9CuAv572v04qmEcwukbqk
 b6UKWGHVCvV+eVgrOmEPELlg4SgTbPAddmJzJXGhK0SZzde7kWVP+NDVNncHuWuA1z0aUnwUzdL
 xQBN+VNQgcosj5hPMRX6oIHlhS1JjLt6Wj31rfVog4Uo/znf+dus1vbL24U8yydmIF//0bNVGcy
 +pxNiyJBnj65S3JF1EL+hh8SHfNArBNEp56S9F5T4sT/wpVAecvNc+CdeKJds8PcmTi2vKvHcvs
 jOygGjVGtz8Y7uNoakDDZMjjOlLqvZFhfVHgx4K4E5ScV6Hso69oznE792fuggEC+1BanIve+2j
 71UABInBmlPTbt2fjJA==
X-Proofpoint-ORIG-GUID: dMOe_YNpdBWmQTsXX5mC3TGLoBhu26ja
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX7AAXtY8+ElTI
 F8UkLL8PPqY4eL/wYwx8N8WwSmIwhH/E6TU5FZpqh1d7M/TCJrrjnfiyH43ADqJL38EIwRgww0q
 JLrkWD/7exshIMZlrpFvLv/DB8YXoEQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110041

Linus,

Please pull the following set of GPIO fixes for the next RC.

Thanks,
Bartosz

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-fixes-for-v7.4-rc7

for you to fetch changes up to e78236a3cada1e34587aa9bc6e31130b91827ef5:

  gpio: cadence: Restore irqsave locking for the generic chip lock (2026-12-09 15:23:01 +0100)

----------------------------------------------------------------
gpio fixes for v7.4-rc7

- Fix firmware node reference count underflows in several GPIO drivers
- Fix a memory leak in GPIO character device code
- Fix the list of accepted direction values for gpio-virtuser in docs
- Revert to irqsave locking in gpio-cadence
- Fix a dtbs_check warning by adding a missing Ambaeralla CV75 variant
- Return -ENODEV when the USB interface is gone in gpio-mpsse
- Don't call kfree() on an IS_ERR() pointer in
  for_each_hwgpio_in_range()
- Fix irq state handler setup order in gpio-mxs
- Fix several locking and interrupt handling bugs in gpio-mvebu

----------------------------------------------------------------
Dmitry Torokhov (6):
      gpio: arizona: Fix firmware node reference count underflow
      gpio: tps6586x: Fix firmware node reference count underflow
      gpio: tps65910: Fix firmware node reference count underflow
      gpio: twl6040: Fix firmware node reference count underflow
      gpio: wm831x: Fix firmware node reference count underflow
      gpio: cros-ec: Fix firmware node reference count underflow

Haocheng Yu (1):
      gpio: cdev: fix memory leak in lineinfo_changed_notify

Hiroki Nakajima (1):
      gpio: cadence: Restore irqsave locking for the generic chip lock

Lin Tzu Yang (1):
      Documentation: gpio: virtuser: list the accepted direction values

Long Zhao (1):
      dt-bindings: gpio: pl061: add Ambarella CV75 variant

Maxin B. John (1):
      gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()

Rosen Penev (5):
      gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
      gpio: mvebu: restore suspend-time irq masks under gc->lock
      gpio: mvebu: don't re-mask irqs unmasked during early resume
      gpio: mvebu: don't request the PWM GPIO under a spinlock
      gpio: mvebu: report the PWM line's own enable bit

Tian Xuechen (1):
      gpio: mxs: Fix potential stale handler on probe failure

YuanZhe Liu (1):
      gpio: mpsse: return -ENODEV when the USB interface is gone

 Documentation/admin-guide/gpio/gpio-virtuser.rst   |   5 +-
 .../devicetree/bindings/gpio/pl061-gpio.yaml       |  25 ++-
 drivers/gpio/gpio-arizona.c                        |   3 +-
 drivers/gpio/gpio-cadence.c                        |   6 +-
 drivers/gpio/gpio-cros-ec.c                        |  26 ++-
 drivers/gpio/gpio-mpsse.c                          |  33 +++-
 drivers/gpio/gpio-mvebu.c                          | 178 +++++++++++++--------
 drivers/gpio/gpio-mxs.c                            |   8 +-
 drivers/gpio/gpio-tps6586x.c                       |   3 +-
 drivers/gpio/gpio-tps65910.c                       |   3 +-
 drivers/gpio/gpio-twl6040.c                        |   3 +-
 drivers/gpio/gpio-wm831x.c                         |   3 +-
 drivers/gpio/gpiolib-cdev.c                        |   1 +
 include/linux/gpio/driver.h                        |   2 +-
 14 files changed, 198 insertions(+), 101 deletions(-)
