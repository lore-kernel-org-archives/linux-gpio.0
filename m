Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307274;
	b=fMkNHtFwtERRVzmC66g7wVyLZhbUWyW92pyTHCWU3hLXYWNoVicOHqo68NFK60XUCXW6
	 Srqf2aYrEO96/C6NWOG9TumbytvdUKQCHbSxYrhN+d5mUBtdHTJ7HPL6ESWemioIdPPxR
	 5WRIblctHusHgzXHdlDIrPBO7VqMC3bkOj9OTA+C5kPKOPascp58FoFUWmpi5akpIgg8Y
	 hhO0/6ySxAx/ZKkn5uOZbt2t5rf3hZ7Edb9VHLnwWcxGJ8685MJZ8/7sK3JuLN5HenNO4
	 0rOm4qrSQQD7pxZO6DaHgrz/tSOj73Uq0iiepSL3j785pq+NGPfqdkY609AHsV51qhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pg/t4O0z4BVYOqeSJtJUB0KYMrGzD3hC/fdz9rbCf8w=;
	b=m/YfHmydIEnl1Nmwrz+mG90qKH4pvCdxIFcvAkedOyhZrRZ/RIQ98FiMHJIE6HTC+l0c
	 rXg/OAB08qJBSxrDDn5SehUa+sYwBZPcv/yxcqx0or6xA4UXJFgel07SlI/JJ01cwKDE2
	 191WpTtlRXvwl75G2+wxUjQOic/cER+78vl+2mLfcFWnqaz7x3Kr09tXlR9GQgU8+1LMm
	 kTQI/iIny9eAbM37eyDbuJtJ55gnj1EDbPikraxuNBoB/K5JDP6I8qd69ehYhrNCLz1/f
	 dQv4KrxQ6ZLdFpfG4T2SGhGV4iz0UR+qtFhoyNXMGg5cgys6w1V3POpE8xs3VbXblsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fLEbzgaf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c951Q3UY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543A6606A32C
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fLEbzgaf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c951Q3UY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EB1kh046084
	for <linux-gpio@vger.kernel.org>; Thu, 3 Dec 2026 14:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pg/t4O0z4BVYOqeSJtJUB0KYMrGzD3hC/fd
	z9rbCf8w=; b=fLEbzgafKT41Ye8aw9h4qxqQBYZoX9/wYM/mNrWGea9P9ESlmyC
	HeKVurk8di28OFBnV12HhQiGI9SYRLcGozxbOO/i73GIZDlGY1KYVENPkhBPbLAJ
	OAZr/D4G0RgR/NzFSnyFDKuhzVh6AJpbpW9h1lg8E9ZXnkSI+rim9HrllIMoyBZu
	lUCi16/rOF+4G5Q+zU25ft7zA0BfE1cpmGafWkijgZrzI7kPYQb3o/F3RzLs7jYD
	UXbR6DVi58uh5uortueGLFsTpBPBobsY+9r1ceagx5h6kuhedNFImT1ndG4LYbb9
	Oz3dt4sFf9LyioHddksxwb824ihautJBBfw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5s72r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 14:14:32 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ec8c86fb91so4195403e0c.1
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 06:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796307272; x=1796912072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pg/t4O0z4BVYOqeSJtJUB0KYMrGzD3hC/fdz9rbCf8w=;
        b=c951Q3UYM6nSJK//wFqjbT9SFZhfQuOhaNxGgCTpUnymUNcE2nicwLFaViho7urxyn
         FQkLQsP4YCL+kpTS8TGUrVGlVYhP1f01EL6lvSKr3Gk4iSNZZcpHMDnL963RmleeVDtB
         vYZFqzAF1pq2SYWROSF+GVcJMPKfY8q4qfDRlyUm0a89LNx6hR3CnuNrwXZXDHz3RbVx
         MXRdxBSSLdM2UMPiuRVcecTt6L/zxAg3IniW3O6IJ/pOL8Ek/K/UXsG0H/Mg5NIIDqIW
         XtZ4x8rQnXhiQnnMkQuXX+btiPdb5dD0GNqTcIbbTQY81ByALj+UEi71YOQQVJIL2GsP
         xQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307272; x=1796912072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pg/t4O0z4BVYOqeSJtJUB0KYMrGzD3hC/fdz9rbCf8w=;
        b=DmwtrZbY8HZOB/Tj51daz9TTahiiUezO0gTQm/cyje4Y5pnp+xrmxumBlh1ctkJNfm
         gFpt5wJXfgJb9bHV3QK6wRyy/yr1pC8ZjOZ4YuUovKT/aiHfEQD9FCAsPC/Pzl+0X4Q6
         cDDYgB5VkboqyxCVjjYyFOniA+JJSG6HbNAYKq+jMrV4kxu4C4S35q7SRLBrPRyZU9Yq
         EpQ+cSp1SaU/i89cVm2d6aXs+CajWvihRNSioLCCFYeU7c1QjAbSHwfNhjzC4O/NqVo4
         j27wWX3K13XOhBsWM/JbFnsnArfhuy3YiQkAlwSqDoQ3+ND+4RDgJQECV5ONjWXHaQ8U
         W/mg==
X-Forwarded-Encrypted: i=1; AL+hErF+OIIcf8NdcTp84xT6x6tgZNQcTyLnEvEsMJiCA/6uSdvlM9PpKI+RKuBJx6qIFW+ZpP52S5KdinrG@vger.kernel.org
X-Gm-Message-State: APuU4Z+M1QdcnjKLcSs9AKKHyfE0/9QR8B/Tp/T1r3U6PP+GDX7OUk9x
	CYD5r5J0K5mZlUnRLvyTncbiCVCHN0OsESPZBRepegs+V9PMcVvog0d09e1f47NFwWae3wXEdwd
	62Ed17inVuUmy7dtDf5HhWS0dHuf0hSaDYPzsTmFOYyxQPJRm3amsAOBBX0nYqtTh
X-Gm-Gg: AZFdTZdpfTbAhqZEHBsa9Y79HBMZj17jPXNWM1HTkTbll5sQG/Q9NUUrAhp125AK/gr
	kP6gTPhhdpj01hN6g8lCLrsWDobYilREDSFYRHUO7o8tbQ2IiVV7g2Nj4uUerPt1fsivrDecG6a
	Kv5EI96BXIlgXc/m9qXs9+OoWDr6qXSHtAsT8/h4q40BzFa4A610rPUw4oOFX8HaKOzvrqGV2X1
	vRuYcJ5g1borAFcdy9r/YLGwXFfRLyEzDr7nBmCnNoK3M1cA4Ifc5FGjPs/k7UO0aDx7K1P+Vzo
	yYflRWBKi1cicuWVyA5SRcec+eF3qI36Q2GAbszxk8PaXKKHSYEVgoo7pFuijR8AWPSmOUrX+pH
	GifPvAkf2QDsWuScTUmFoVVK34YJ/C1WAfqV8jzwymD8THzWhJ/TgGtwTxwZ/wqkcwnmEzKn9sS
	WT/8KKY14YdiyA+O8Nbm1WGM1dLzcvjJsOrvbyjr2NehvyD8FHaSIirPXbexkGJQ==
X-Received: by 2002:a05:6122:218e:b0:5ec:d5e1:ee27 with SMTP id 71dfb90a1353d-5ee8af60a30mr29419577e0c.20.1796307272242;
        Thu, 03 Dec 2026 06:14:32 -0800 (PST)
X-Received: by 2002:a05:6122:218e:b0:5ec:d5e1:ee27 with SMTP id 71dfb90a1353d-5ee8af60a30mr29419503e0c.20.1796307271646;
        Thu, 03 Dec 2026 06:14:31 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm50175095f8f.12.2026.12.03.06.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:14:30 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] gpio fixes for v7.4-rc6
Date: Thu,  3 Dec 2026 15:14:29 +0100
Message-ID: <20261203141429.30840-1-bartosz.golaszewski@oss.qualcomm.com>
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
X-Proofpoint-GUID: TuS_j1B3tEaafuCZGJFFMrp3M0NyOAck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX3FBO1Tqp6LuE
 UgEA1p/OfQjl9pRjo7iAYK3YtBZ+HX/8CxAKE/zp+PR+Q84qsRUHqp3yBfTlgBCUJO6x833Z7t0
 YZQqXzw7AAykTplblaFjxbBLnHL76hOA3uI1Qhwk9M5oGdPXQ+1uZAzTNN+DVPML1UJsrTRftXf
 4tBaMexd6Kmy52ZOz4bZCFjTYl/s27RpBcfATvGHdp2D3GeenU13LmUukOisD7of3JCfMqIG3eU
 5HK9fDSF1XpzxpXmjnxD2tYwC7TCWNYmVAJjT/lm0mGwjVuwMl+Wq7TFCNJDg7MygKv+m9Oa0RU
 WQs17r1pltxtll4sVu1ORMS31N2K4nl4Jey7WxmHN3cq59ww5XE9OlhV8IqfxU8PdKNu1gLrA5e
 jHAEBmQ3QCiTXf3bBRrhsPNUnMHn+MuHwgCQbDc6DlMMPZgEXOsYs7WYpvIxvaynbyeOxXvb1As
 C03CE5UqFKAMHO9v5IA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfXzHywgJFk18J4
 aVTk37d/8hujRQmphO35gMxZdFGbkEENng6HDj2lQuKAvm7pu5on+iyArGZLmVWjlk6W1/SuFn0
 b/iXopmdI6EMsnEWkpz14/5w5qEogXA=
X-Proofpoint-ORIG-GUID: TuS_j1B3tEaafuCZGJFFMrp3M0NyOAck
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b117948 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=fy5wigs61QpZ8BYWZLgA:9
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030056

Linus,

Please pull the following set of GPIO fixes for the next RC.

All the commits have spent time in linux-next, several appear as commited
today because I needed to rebase when doing the PR after I noticed one of
the SoBs was messed up and needed to be fixed.

Thanks,
Bartosz

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git tags/gpio-fixes-for-v7.4-rc6

for you to fetch changes up to f4379936003e4a233ed8d7b8ab299630bae85fec:

  gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds (2026-12-03 11:26:10 +0100)

----------------------------------------------------------------
gpio fixes for v7.4-rc6

GPIO core fixes:
- fix a memory leak in GPIO sysfs unexport path
- avoid undersized array bitmap in GPIO get value fastpath

GPIO driver fixes:
- fix GPIO chip leaks in unbind path in gpio-sifive and gpio-xlp
- don't allow atomic operations on sleeping chips in gpio-virtuser
- fix the device name displayed for gpio-virtuser devices before they're
  active
- fix one-byte overflow in lookup entry show callback in gpio-virtuser
- fix UAF bug in unbind path in gpio-loongson
- fix init ordering in gpio-mxc
- only publish the legacy IRQ domain after GPIO setup succeeds in
  gpio-pxa
- only update the GPIOLIB's IRQ state when the line is actually reserved
  as interrupt in gpio-ep93xx

----------------------------------------------------------------
Alexander Sverdlin (1):
      gpio: ep93xx: skip IRQ state update before resource request

Arun Iyengar (1):
      gpio: sysfs: free the chip attribute group name on unexport

Baek Kyu, Kim (1):
      gpio: avoid undersized array bitmap in get fastpath

Lin Tzu Yang (3):
      gpio: virtuser: fix one-byte overflow in lookup entry key show
      gpio: virtuser: refuse the atomic attributes for lines that can sleep
      gpio: virtuser: report the right dev_name before the device is live

Tian Xuechen (5):
      gpio: mxc: Register syscore callbacks after the platform driver
      gpio: loongson: Fix potential use-after-free on unbind
      gpio: sifive: Unregister the GPIO chip on unbind
      gpio: xlp: Unregister the GPIO chip on unbind
      gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds

 drivers/gpio/gpio-ep93xx.c   |  3 ++-
 drivers/gpio/gpio-loongson.c |  2 +-
 drivers/gpio/gpio-mxc.c      |  9 +++++++--
 drivers/gpio/gpio-pxa.c      | 25 ++++++++++++++++++-------
 drivers/gpio/gpio-sifive.c   |  2 +-
 drivers/gpio/gpio-virtuser.c | 37 +++++++++++++++++++++++++++++++++++--
 drivers/gpio/gpio-xlp.c      |  2 +-
 drivers/gpio/gpiolib-sysfs.c |  1 +
 drivers/gpio/gpiolib.c       |  1 +
 9 files changed, 67 insertions(+), 15 deletions(-)
