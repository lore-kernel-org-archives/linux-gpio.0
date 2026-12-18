Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585380;
	b=kBsO3agRBxlPlQ+613PcQtylmf474oBjzOk/A3zmwMimH1EJlA8h/quRg2OrEb4UiSz9
	 AvjniR5jbK1B1q0USEMKO/6+AKjyYFHrHONPLRgj5JPyGn3uDvcHqc4nGxmIJlenhRE4l
	 QXMcgFonewk2JK7glRfc+ih5xGo9VRkt/ufV7i/6C15xH1fHhXV+rQG/0UZaDaPjBByVT
	 WoICw1VntaINFt+kt1lyt2+mqCweEM696jaIJp6RSvGDqsEcJL9QGuNAEbbWXAmpmsj31
	 5LdCPRCRnhlH9caKZczHLzK/wLN9c8Gv/8xPBeWrz8YE/fNGELJsUid3KRmNbsMvr8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PrEZc4HL3vt8jZZKnkR6odNMikuE39vma1q6JCHZoY=;
	b=w2poHOWOcNCdX77LXrKGSm5QvnIJ52VSF8dXJO7rGD3JaJYTIDjUpVf4+ABKXQL8OTRN
	 8jW6GQKFwO+ZVtxxacX7wo1aF3p9tiSLSARM1GXEvThE1hpsICvd6vD5f6aTcjuXvueWX
	 sQEhcUWzGGKBdh8ujnxYupC2R7LIbDaMAlQm0oJhAqJkzKdXAT3EDuMrf7IHjatfVwYRv
	 q6orjxsdGRiR6P6ap29Y52Cz8nUowyU42QkVfPi2eqI01G9mRyPOOjCbrEYSl/LXlBOmo
	 EszrVvJ6AW9lWbwl5GBY0QKDNFaKyUAhD5Y5ECBpLwoSHeBtpF9IjSpTJT3GSp/YDZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KOFOiBso;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TVV1a7aT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89411606A32D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89411606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KOFOiBso;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TVV1a7aT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QgiX3768032
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:16:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9PrEZc4HL3vt8jZZKnkR6o
	dNMikuE39vma1q6JCHZoY=; b=KOFOiBsoDROgUKqhEvOWJuCoy/3Ylwpo1kx7A7
	Kg4sgpT8hR4TcY7G2PFDEUaoenDvSapYIZulF5bUFmp8eCTBAvoofflVB+UZVWNQ
	uVOqKWpurjBEFsW4Bre4tJaKq3CEOGMuVR8t2jgunaC+ewprcdcew5y7NEADR66e
	F/28IbdsTRE7IhWbGmJ0mgI1mUeqbSaOq5jrV5VRt0UyxcEmmG9ZXfZ+E4QwQJau
	x8Y4m/BQ2bPxVeQAfzN10haZvMpuCoazbWC62loVyO4E9cgJHYh0Q2Y/B5KobfZH
	vJLOtJTppbgMVIyA1yLmmPPe7+DVKU37Y508MnbDKNBWq7fA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v0jh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 09:16:18 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a187274d2eso1340429241.0
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 01:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585378; x=1798190178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PrEZc4HL3vt8jZZKnkR6odNMikuE39vma1q6JCHZoY=;
        b=TVV1a7aTz7zLNOuf/wr4ACMkE62eVTtMOMJVG8wv0j/jNA5BHcuT+l8CMmUkF8zPYg
         D65ZJwhm6ZvSegfQ13kVboIzHRCsbciTHtjxplirFVALwn47EgZA2sOBTus3LWJzmDiC
         AzQdRNrrGEXOHIEUJRrMKob7vKbIViTUznMqUGRylnlRTdejYOUC6mqdYvI01h8JM+h9
         m0FNi1MDgw1oCyaiP6lDRXJBou0f7+BFgTClEO9EGNKvCsdLLNTmmXV2PNnw1eGxVroH
         F8g2THUHWDffsc4v+KftlQ3UZuFkdZuvpS7QWSOh1RP8Ck+BwOZ7zjNmGT2Ej9M5gL2G
         sNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585378; x=1798190178;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PrEZc4HL3vt8jZZKnkR6odNMikuE39vma1q6JCHZoY=;
        b=pHw/IQw8KGLZXK/9b/35iZjNvejF4uKt/t4Wfu5NXjP7xlySLQovcrX60zCdflydBe
         ijP1QOF805r9sD1y59MfN6CfuLJX9HGTsK/fCP8v0Cyj051WAP5KuCaQFCmEO9UIwV0e
         RvA/YSZvyXIwVsW5O7LqhehrKfW76rsXohCevYu/VyixmFAeWxjXBUCL7Qt0Gc1BcDXK
         vxvgJrWCLlPG6i9QM6igLTC+5mLe4FSrnYZ3fDC4SaDk8/sNF/Blivn8svGvvAyyOZcA
         /UPnrGJyheClvRqxxYZ/83i0cjYHxXwNECYQ+hZCBUV3ZK4zv8bUql+7TCs/E473Eu2J
         GB7A==
X-Forwarded-Encrypted: i=1; AL+hErH8ReoFubazFOF5fp/p6YshI25ZYB1FwCQTRBUOjL+HLrLW+juWtriCrHucETH/uorGifxGliw9zZ8q@vger.kernel.org
X-Gm-Message-State: AB4q+uFMXyTllW2ioiUTzAcQvoRq/+nDo40+cCbRdX4OYz0s7jpp/BKU
	ZsezUr4m/PoPul1ejqOyvqyTWeF3kjrcHm9bGBAdn2bVxpcpUMso4aAMgRvonwxbPdvDyFRzZ1a
	vq2UAwl499F2wqZKRPMqDVl680yI4JuSSLXnhEUX5n99JZfTPCDCSgPkl/RIj6wYu
X-Gm-Gg: AZFdTZcXYgsy4IfFYDD7BJsg0faW9kH9EkM3B1bN8xRqb6hOOMvPfrsGXC2F5c37pFW
	NUI+Yn13x3gtZ0ntfQjYL1swuSsRTIvRnN0NlAsi5vnH31i/NbEYP3JNMWTZ3Z+pgdBwHzYwyj4
	UfccXP3ZbULnqPbgzYkiH/TORj09jxvlZS36T7cGBYoyE+wGmB1Z9CgO1a3w71s4H82mEm/D89G
	e4Zul3HmBQOhtI0cY59h7CGl+jvnHjX/D9pV93pePxrimObs0pkFjycuXFsastpnmT4xU3rc2aX
	ZEFNVN5PNDEu+hvQFPZ3VmEFSQJiuBWpzjAJUEo56M6SvlxbTZ3dmOWEHnsf10ENKmWH/ktzCGU
	qklerfUuYXsxQxmHvYambYT/O6UkFdKXyIRRSBmVZnHFu4ugJNEXx28hTt+GgrYByMECJ5PR01m
	Lc6J1MJegMckk=
X-Received: by 2002:a05:6102:5088:b0:7db:2152:c821 with SMTP id ada2fe7eead31-7dd7cfa1389mr589849137.6.1797585377365;
        Fri, 18 Dec 2026 01:16:17 -0800 (PST)
X-Received: by 2002:a05:6102:5088:b0:7db:2152:c821 with SMTP id ada2fe7eead31-7dd7cfa1389mr589840137.6.1797585376756;
        Fri, 18 Dec 2026 01:16:16 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm19536110f8f.51.2026.12.18.01.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:16:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] gpio updates for v7.5-rc1
Date: Fri, 18 Dec 2026 10:16:11 +0100
Message-ID: <20261218091612.55043-1-bartosz.golaszewski@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: M9_pBblrwhGDr-31LSrxzVHuqR68JCKK
X-Proofpoint-GUID: M9_pBblrwhGDr-31LSrxzVHuqR68JCKK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXza19qd2xl/sR
 VMVCtvIZr4gQWYA95P//frKfDjuFHirzGPBgjJsL1n2faszQrvPZl27+JEdSBMzzHuNa+I36WEy
 phbUVlh5LcOPjtgGrDDNxVt/4f/xErpAz/ack0Vmv9FeNj42vhLRr1jARp94/m8kbPFosh8Ylor
 iW1Q+zcxRVUEkgJT14CiK1rpiEDmOERbmUQLCQeykg83wbKEVsv/SgDkDIB1jCzso2/VpwQep0A
 kx1fMTSzo+0JGgFRJ2G5h1CVEHtztx7Vg5RU6OVAc/4rpsTtEAPt/zUjUxw3n31pvOk/qjh2aQ4
 QGvsel8bzfTDuLY5+Df6uq5Essn7xPJRSxss/l43ORXi1Y8Lku66l+pwMQHlu0utTD+X6Rht539
 hRtNUixfauEAYfHJtCmtz5en0QIomErkn7ZxArufJEgEt+ligMSDfVCxPx7EAxPR5O4/ASsC+Ui
 orX83ZrU0oIz+ubHA6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX6ntxBZJoXFLP
 /fGlTF6YGeRt/vmg62XRe0m+fMSflnD++5TXsD9+j5nECLaCdNcb825No9pyOKmR5/mdfj2LBXb
 Z2VrDv7vsT0UCNL6eBI15wm1orafZ5w=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24f9e2 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=_hsEJSFo9DXQU7HiNTgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

Linus,

Here's an early PR for the upcoming merge window from the GPIO subsystem
as I'll be OoO until early January.

Nothing particularly stands out, there are two new drivers, a lot of updates
to existing ones, new test cases, some changes in GPIO core and we've also
removed some legacy APIs and finally switched the legacy GPIO interface to
disabled by default in Kconfig.

The merge commits you see are MFD dependencies from Lee Jones, Intel GPIO
changes from Andy and pulling in upstream tags to resolve conflicts with
fixes sent for v7.4.

All changes touching files outside of drivers/gpio/ were Acked by relevant
maintainers and the entire thing spent time in linux-next with most changes
having been there for weeks.

Please consider pulling.

Thanks,
Bartosz

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git gpio-updates-for-v7.5-rc1

for you to fetch changes up to 7744d7b5ca3e2db8d51101af766cf5dcffb75028:

  Merge tag 'intel-gpio-v7.5-1' of git://git.kernel.org/pub/scm/linux/kernel/git/andy/linux-gpio-intel into gpio/for-next (2026-12-16 12:07:03 +0100)

----------------------------------------------------------------
gpio updates for v7.5-rc1

GPIO core:
- open-code gpio_request_one() for the few remaining legacy users and
  remove this function from the public GPIO API
- provide and use a new helper: fwnode_is_gpiochip()
- convert shared GPIO management to using dummy software nodes instead of
  legacy machine ID lookup tables
- add .kunitconfig for the GPIO subsystem allowing straightforward
  execution of GPIO tests with kunit.py
- add new kunit test cases (mixed-polarity multi-line hogs and platform
  lookup tables)
- refactor and shrink GPIO kunit code
- cleanup and refactor GPIO OF code
- use bitmap_zalloc() for fastpath bitmaps
- reduce the number of memory allocations needed in gpiod_get_array()
- remove redundant direction check in GPIO character device code
- disable legacy GPIO interface by default in Kconfig
- add support for scope-based GPIO descriptor management and add first
  users
- other minor tweaks and improvements in core GPIO modules

New drivers:
- add a driver for the Cortina CS75xx GPIO controller
- add the GPIO module for the MFD driver for the Aaeon SRG-IMX8P embedded
  controller

Driver updates:
- constify configfs attributes in virtual GPIO drivers
- access sysfs attributes as const in GPIO sysfs and gpio-sim
- refactor gpio-mxc and make Peng Fan the maintainer
- refactor gpio-vf610
- cleanup device ID tables across GPIO drivers
- add new GPIO quirks for OF devices
- switch to dynamic GPIO base in gpio-octeon
- add support for new models to gpio-realtek-otto, gpio-74x164 and
  gpio-f7188x
- add missing MODULE_DEVICE_TABLE() entries across GPIO drivers
- convert the scx200 driver to using GPIOLIB
- use subsys_platform_driver() in GPIO drivers where it makes sense and
  shrinks the code
- convert gpio-virtio to using an immutable irq_chip and simplify cleanup
  and error paths with scope-based management
- convert gpio-rcar to using gpiochip_generic_{request,free}()
- add support for native hardware both-edge interrupts to gpio-dwapb
- implement init_valid_mask() in gpio-cgbc
- update Kconfig entry for gpio-ltc4283
- expose all 24 lines in models that expose them in gpio-octeon
- shrink code with appropriate regmap helpers in gpio-wcove
- other minor refactoring changes across several drivers

Other:
- add selftests for gpio-virtuser
- unduplicate GPIO handling in em28xx-dvb
- drop GPIOD_FLAGS_BIT_NONEXCLUSIVE from fsi-master-aspeed
- remove the legacy NSC GPIO API as it has no users

DT bindings:
- describe newly supported hardware
- fix clock constraints for gpio-vf610
- make gpio-ranges not required in renesas,rcar-gpio
- describe new models in rockchip,gpio-bank and fairchild,74hc595
- describe native both-edge interrupt detection in snps,dw-apb-gpio
- allow gpio-line-names for gpio-mxs

----------------------------------------------------------------
Aleksander Jan Bajkowski (1):
      gpio: stp-xway: replace unsigned with unsigned int

Alexis Czezar Torreno (1):
      gpio: gpio-ltc4283: update Kconfig description to include LTC4284

Andy Shevchenko (13):
      ARM: pxa: spitz: Open code gpio_request_one()
      media: em28xx: Split em28xx_pctv_290e_set_lna_gpio() helper
      media: em28xx: Open code gpio_request_one()
      MIPS: BCM47XX: Open code gpio_request_one()
      MIPS: BCM63XX: Remove one time use ephy_reset_gpio_flags
      MIPS: BCM63XX: Open code gpio_request_one()
      gpiolib: Get rid of not used anymore gpio_request_one()
      gpiolib: Put stubs in order in linux/gpio/driver.h
      gpio: shared: Don't define variable in the middle of the code
      gpio: Split fwnode_is_gpiochip() helper
      gpio: shared: Replace open coded fwnode_is_gpiochip()
      pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
      pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()

Arnd Bergmann (1):
      gpiolib: turn off legacy interface by default

Bartosz Golaszewski (22):
      gpio: kunit: fix the label of the dummy GPIO chip
      gpio: kunit: factor out common code for waiting for device probe
      gpio: kunit: rename the swnode consumer to a more generic test consumer
      gpio: kunit: add a test case for platform lookup tables
      gpio: sim: access sysfs attributes as const
      gpio: kunit: add .kunitconfig
      gpio: sysfs: use const APIs for legacy sysfs attributes
      Merge tag 'v7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into gpio/for-next
      gpio: aggregator: constify struct configfs_attribute
      gpio: virtuser: constify struct configfs_attribute
      gpio: sim: constify struct configfs_attribute
      Merge tag 'v7.4-rc3' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into gpio/for-next
      gpio: shared: factor out per-entry teardown helper
      gpio: shared: factor out per-entry setup helper
      gpio: shared: unwind partial failures in gpiochip_setup_shared()
      gpio: shared: detach the proxy device from struct gpio_shared_ref
      gpio: shared: convert to using software nodes for GPIO shared proxy lookup
      Merge tag 'v7.4-rc4' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into gpio/for-next
      fsi: aspeed: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
      gpio: shared: remove unused field from struct gpio_shared_entry
      Merge tag 'ib-mfd-gpio-watchdog-v7.5' of https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd into gpio/for-next
      Merge tag 'intel-gpio-v7.5-1' of git://git.kernel.org/pub/scm/linux/kernel/git/andy/linux-gpio-intel into gpio/for-next

Brian Masney (2):
      gpio: htc-egpio: convert to subsys_platform_driver_probe()
      gpio: tps6586x: convert to subsys_platform_driver()

Charles Keepax (1):
      mfd: cs42l43: Stop using legacy SoundWire IRQ callback

Chen Jung Ku (1):
      gpio: amdpt: Use __func__ instead of hardcoded function names

Christian Marangi (2):
      dt-bindings: gpio: fairchild,74hc595: add support for nxp,74lv164
      gpio: 74x164: add support for 74lv164 shift register variant

Cunhao Lu (1):
      dt-bindings: gpio: rockchip: Add RK3572 GPIO banks

Dmitry Torokhov (10):
      gpiolib: of: remove redundant IS_ENABLED check in of_find_mt2701_gpio()
      gpiolib: of: compile of_find_trigger_gpio() conditionally
      gpiolib: of: add a quirk for legacy name for TWL4030 external mute GPIO
      gpiolib: of: clean up formatting to pass checkpatch
      gpiolib: of: use __free(device_node) in of_get_named_gpiod_flags()
      gpiolib: add support for scope-based management of GPIO descriptors
      gpiolib: use __free(gpiod_put_array) in gpiod_get_array()
      gpiolib: avoid krealloc() in gpiod_get_array()
      gpiolib: use bitmap_zalloc() for fastpath bitmaps
      gpiolib: use %*pb format specifier when printing array masks

Fil Dunsky (2):
      dt-bindings: gpio: Add Cortina Systems CS7542 GPIO controller
      gpio: Add Cortina Systems CS75xx GPIO driver

Francesco Valla (1):
      gpio: virtio: convert to immutable irq_chip

Geert Uytterhoeven (2):
      gpio: rcar: Convert to gpiochip_generic_{request,free}()
      dt-bindings: gpio: renesas,rcar-gpio: Mark gpio-ranges not required

Guohao Zhang (2):
      dt-bindings: gpio: dwapb: add snps,native-both-edge
      gpio: dwapb: support native hardware both-edge detection

Imre Kaloz (1):
      gpio: octeon: Expose lines 20-23 on CN30XX, CN31XX and CN50XX

Jinseob Kim (1):
      gpio: kunit: test mixed-polarity multi-line hogs

Joshua Scott (2):
      dt-bindings: gpio: realtek-otto: Add RTL9311B
      gpio: realtek-otto: Allow building for the RTL9311B

Kent Gibson (1):
      gpio: cdev: remove redundant direction check in linehandle set values

Lin Tzu Yang (1):
      selftests: gpio: add a test for gpio-virtuser

Linus Walleij (3):
      gpio: convert PC8736x to gpiolib
      gpio: convert SCx200 to gpiolib and use descriptors for board LEDs
      gpio: remove the legacy NSC GPIO API

Orgad Shaneh (1):
      gpio: octeon: allocate the GPIO base dynamically

Paolo Pisati (1):
      gpio-f7188x: Add support for NCT5104D

Peng Fan (21):
      gpio: mxc: use irq_set_irq_wake() to simplify code
      gpio: mxc: use for_each_set_bit() to iterate wakeup pads
      gpio: mxc: use 'unsigned int' instead of bare 'unsigned'
      gpio: mxc: replace of_device_is_compatible() with hwdata flags
      gpio: mxc: convert pad wakeup compatible checks to hwdata flags
      gpio: mxc: use local dev variable
      gpio: mxc: use __free guard for runtime PM cleanup
      gpio: mxc: use devres functions to simplify probe code
      gpio: mxc: add dev_err_probe() for error paths to help diagnostics
      gpio: mxc: introduce MXC_ICR macros and use field_prep/field_get
      gpio: mxc: use BIT() macro for single-bit operations
      MAINTAINERS: Add an entry for gpio-mxc
      gpio: Convert to subsys_platform_driver()
      dt-bindings: gpio: vf610: fix clock requirements per SoC
      gpio: vf610: simplify with irq_set_irq_wake()
      gpio: vf610: use devm_clk_get_optional_enabled() for clock handling
      gpio: vf610: drop unneeded header
      gpio: vf610: drop unnecessary wrappers
      MAINTAINERS: Add VF610 GPIO driver support
      gpio: wcove: use regmap_assign_bits() for conditional set/clear
      gpio: virtio: simplify with cleanup API

Sasha Levin (1):
      gpio: shared: restore the atomic set_bit() lost in a merge

Stefan Wahren (1):
      dt-bindings: gpio: mxs: Allow gpio-line-names to be set

Thomas Perrot (Schneider Electric) (5):
      dt-bindings: vendor-prefixes: Add AAEON vendor prefix
      dt-bindings: mfd: Add AAEON embedded controller
      mfd: aaeon: Add SRG-IMX8P MCU driver
      gpio: aaeon: Add GPIO driver for SRG-IMX8P MCU
      watchdog: aaeon: Add watchdog driver for SRG-IMX8P MCU

Thomas Richard (congatec GmbH) (1):
      gpio: cgbc: Add init_valid_mask() operation

Uwe Kleine-König (The Capable Hub) (23):
      gpio: Remove __maybe_unused annotations from acpi_device_id arrays
      gpio: fxl6408: Remove __maybe_unused annotations from of_device_id array
      gpio: Drop unused assignment of acpi_device_id driver data
      gpio: max7301: Drop unused assignment of spi_device_id driver data
      gpio: mmio: Drop unused assignment of platform_device_id driver data
      gpio: ljca: Drop unused assignment of auxiliary_device_id driver data
      gpio: xgene: Add missing ACPI module annotation
      gpio: sodaville: Add missing PCI module annotations
      gpio: Add missing OF module annotations
      gpio: pxa: Add missing platform module annotations
      gpio: pl061: Use empty initializer for amba_id terminator
      gpio: Use named initializers for acpi_device_id array
      gpio: Use named initializers for auxiliary_device_id arrays
      gpio: pcf857x: Use named initializers for of_device_id array
      gpio: bd73800: Use named initializers for platform_device_id array
      gpio: Use named initializers for spi_device_id array
      gpio: virtio: Use a named initializer for virtio_device_id array
      gpio: Unify style of acpi_device_id arrays
      gpio: Unify style of of_device_id arrays
      gpio: max77620: Unify style of platform_device_id array
      gpio: Unify style of spi_device_id arrays
      gpio: Unify style of pci_device_id arrays
      gpio: Unify style of various *_device_id arrays

Zqiang (1):
      gpiolib: Use srcu_dereference() in gpiod_get_label()

 .../bindings/gpio/cortina,cs7542-gpio.yaml         |  65 ++++
 .../bindings/gpio/fairchild,74hc595.yaml           |  18 +-
 .../devicetree/bindings/gpio/gpio-mxs.yaml         |   4 +
 .../devicetree/bindings/gpio/gpio-vf610.yaml       |  41 ++
 .../bindings/gpio/realtek,otto-gpio.yaml           |  22 +-
 .../bindings/gpio/renesas,rcar-gpio.yaml           |   1 -
 .../bindings/gpio/rockchip,gpio-bank.yaml          |  24 +-
 .../devicetree/bindings/gpio/snps,dw-apb-gpio.yaml |  10 +
 .../bindings/mfd/aaeon,srg-imx8p-mcu.yaml          |  73 ++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 Documentation/driver-api/gpio/consumer.rst         |   2 +-
 Documentation/watchdog/watchdog-parameters.rst     |   8 +
 MAINTAINERS                                        |  26 +-
 arch/arm/mach-pxa/spitz_pm.c                       |   3 +-
 arch/mips/bcm47xx/workarounds.c                    |   8 +-
 arch/mips/bcm63xx/boards/board_bcm963xx.c          |  10 +-
 .../mips/include/asm/mach-bcm63xx/board_bcm963xx.h |   3 -
 arch/x86/platform/scx200/scx200_32.c               |  90 ++---
 drivers/char/Kconfig                               |  33 --
 drivers/char/Makefile                              |   3 -
 drivers/char/nsc_gpio.c                            | 126 -------
 drivers/char/pc8736x_gpio.c                        | 352 -----------------
 drivers/char/scx200_gpio.c                         | 138 -------
 drivers/fsi/fsi-master-aspeed.c                    |   3 +-
 drivers/gpio/.kunitconfig                          |   3 +
 drivers/gpio/Kconfig                               |  63 +++-
 drivers/gpio/Makefile                              |   4 +
 drivers/gpio/gpio-74x164.c                         |   6 +-
 drivers/gpio/gpio-aaeon-mcu.c                      | 235 ++++++++++++
 drivers/gpio/gpio-adnp.c                           |   4 +-
 drivers/gpio/gpio-aggregator.c                     |  10 +-
 drivers/gpio/gpio-altera-a10sr.c                   |   2 +-
 drivers/gpio/gpio-altera.c                         |  17 +-
 drivers/gpio/gpio-amd8111.c                        |   2 +-
 drivers/gpio/gpio-amdpt.c                          |  12 +-
 drivers/gpio/gpio-aspeed-sgpio.c                   |  10 +-
 drivers/gpio/gpio-aspeed.c                         |  10 +-
 drivers/gpio/gpio-ath79.c                          |   2 +-
 drivers/gpio/gpio-bcm-kona.c                       |   1 +
 drivers/gpio/gpio-bd73800.c                        |   4 +-
 drivers/gpio/gpio-blzp1600.c                       |   4 +-
 drivers/gpio/gpio-brcmstb.c                        |   2 +-
 drivers/gpio/gpio-bt8xx.c                          |   2 +-
 drivers/gpio/gpio-cadence.c                        |   6 +-
 drivers/gpio/gpio-cgbc.c                           |  26 ++
 drivers/gpio/gpio-creg-snps.c                      |   5 +-
 drivers/gpio/gpio-cs75xx.c                         | 283 ++++++++++++++
 drivers/gpio/gpio-da9055.c                         |  13 +-
 drivers/gpio/gpio-davinci.c                        |   8 +-
 drivers/gpio/gpio-dwapb.c                          |  63 +++-
 drivers/gpio/gpio-elkhartlake.c                    |   2 +-
 drivers/gpio/gpio-em.c                             |   4 +-
 drivers/gpio/gpio-ep93xx.c                         |   1 +
 drivers/gpio/gpio-f7188x.c                         | 102 ++++-
 drivers/gpio/gpio-ftgpio010.c                      |   3 +-
 drivers/gpio/gpio-fxl6408.c                        |   2 +-
 drivers/gpio/gpio-graniterapids.c                  |   4 +-
 drivers/gpio/gpio-grgpio.c                         |   6 +-
 drivers/gpio/gpio-gw-pld.c                         |   4 +-
 drivers/gpio/gpio-hisi.c                           |   6 +-
 drivers/gpio/gpio-hlwd.c                           |   4 +-
 drivers/gpio/gpio-htc-egpio.c                      |   6 +-
 drivers/gpio/gpio-imx-scu.c                        |   1 +
 drivers/gpio/gpio-ixp4xx.c                         |   4 +-
 drivers/gpio/gpio-ljca.c                           |   4 +-
 drivers/gpio/gpio-loongson-64bit.c                 |   4 +-
 drivers/gpio/gpio-lp3943.c                         |   2 +-
 drivers/gpio/gpio-lpc32xx.c                        |   4 +-
 drivers/gpio/gpio-ltc4283.c                        |   2 +-
 drivers/gpio/gpio-macsmc.c                         |   4 +-
 drivers/gpio/gpio-max3191x.c                       |  12 +-
 drivers/gpio/gpio-max7301.c                        |   2 +-
 drivers/gpio/gpio-max7360.c                        |   8 +-
 drivers/gpio/gpio-max77620.c                       |   4 +-
 drivers/gpio/gpio-max77759.c                       |   2 +-
 drivers/gpio/gpio-mb86s7x.c                        |   2 +-
 drivers/gpio/gpio-ml-ioh.c                         |   2 +-
 drivers/gpio/gpio-mlxbf.c                          |   6 +-
 drivers/gpio/gpio-mlxbf2.c                         |   6 +-
 drivers/gpio/gpio-mlxbf3.c                         |   4 +-
 drivers/gpio/gpio-mm-lantiq.c                      |  15 +-
 drivers/gpio/gpio-mmio.c                           |   3 +-
 drivers/gpio/gpio-mockup.c                         |   4 +-
 drivers/gpio/gpio-moxtet.c                         |   4 +-
 drivers/gpio/gpio-mpc5200.c                        |  10 +-
 drivers/gpio/gpio-mpc8xxx.c                        |  25 +-
 drivers/gpio/gpio-mpfs.c                           |   1 +
 drivers/gpio/gpio-mpsse.c                          |   3 +-
 drivers/gpio/gpio-msc313.c                         |   1 +
 drivers/gpio/gpio-mt7621.c                         |   2 +-
 drivers/gpio/gpio-mvebu.c                          |  13 +-
 drivers/gpio/gpio-mxc.c                            | 295 +++++++++------
 drivers/gpio/gpio-mxs.c                            |   4 +-
 drivers/gpio/gpio-nomadik.c                        |   7 +-
 drivers/gpio/gpio-novalake-events.c                |   4 +-
 drivers/gpio/gpio-npcm-sgpio.c                     |   6 +-
 drivers/gpio/gpio-octeon.c                         |  10 +-
 drivers/gpio/gpio-omap.c                           |   2 +-
 drivers/gpio/gpio-palmas.c                         |  23 +-
 drivers/gpio/gpio-pc8736x.c                        | 264 +++++++++++++
 drivers/gpio/gpio-pca953x.c                        |   4 +-
 drivers/gpio/gpio-pca9570.c                        |   2 +-
 drivers/gpio/gpio-pcf857x.c                        |  26 +-
 drivers/gpio/gpio-pci-idio-16.c                    |   3 +-
 drivers/gpio/gpio-pcie-idio-24.c                   |   8 +-
 drivers/gpio/gpio-pisosr.c                         |   4 +-
 drivers/gpio/gpio-pl061.c                          |   2 +-
 drivers/gpio/gpio-pmic-eic-sprd.c                  |   2 +-
 drivers/gpio/gpio-ppc44x.c                         |   2 +-
 drivers/gpio/gpio-pxa.c                            |  20 +-
 drivers/gpio/gpio-qixis-fpga.c                     |   3 +-
 drivers/gpio/gpio-rcar.c                           |   7 +-
 drivers/gpio/gpio-rda.c                            |   2 +-
 drivers/gpio/gpio-realtek-otto.c                   |   2 +-
 drivers/gpio/gpio-rockchip.c                       |   4 +-
 drivers/gpio/gpio-sama5d2-piobu.c                  |   2 +-
 drivers/gpio/gpio-scx200.c                         | 245 ++++++++++++
 drivers/gpio/gpio-shared-proxy.c                   |   2 +-
 drivers/gpio/gpio-sifive.c                         |   2 +-
 drivers/gpio/gpio-sim.c                            |  48 +--
 drivers/gpio/gpio-sl28cpld.c                       |   2 +-
 drivers/gpio/gpio-sodaville.c                      |   3 +-
 drivers/gpio/gpio-spear-spics.c                    |   3 +-
 drivers/gpio/gpio-sprd.c                           |   2 +-
 drivers/gpio/gpio-stmpe.c                          |  15 +-
 drivers/gpio/gpio-stp-xway.c                       |   6 +-
 drivers/gpio/gpio-tc9563.c                         |   2 +-
 drivers/gpio/gpio-tegra.c                          |   6 +-
 drivers/gpio/gpio-tegra186.c                       |  32 +-
 drivers/gpio/gpio-thunderx.c                       |   3 +-
 drivers/gpio/gpio-tps65218.c                       |   2 +-
 drivers/gpio/gpio-tps6586x.c                       |   6 +-
 drivers/gpio/gpio-ts4800.c                         |   4 +-
 drivers/gpio/gpio-ts4900.c                         |   2 +-
 drivers/gpio/gpio-twl4030.c                        |  17 +-
 drivers/gpio/gpio-usbio.c                          |  14 +-
 drivers/gpio/gpio-vf610.c                          |  82 +---
 drivers/gpio/gpio-virtio.c                         | 129 +++----
 drivers/gpio/gpio-virtuser.c                       |   8 +-
 drivers/gpio/gpio-visconti.c                       |   2 +-
 drivers/gpio/gpio-waveshare-dsi.c                  |   2 +-
 drivers/gpio/gpio-wcove.c                          |   5 +-
 drivers/gpio/gpio-wm831x.c                         |  13 +-
 drivers/gpio/gpio-wm8350.c                         |  13 +-
 drivers/gpio/gpio-wm8994.c                         |  13 +-
 drivers/gpio/gpio-xgene-sb.c                       |   6 +-
 drivers/gpio/gpio-xgene.c                          |  10 +-
 drivers/gpio/gpio-xgs-iproc.c                      |   2 +-
 drivers/gpio/gpio-xilinx.c                         |  17 +-
 drivers/gpio/gpio-xlp.c                            |   6 +-
 drivers/gpio/gpio-xra1403.c                        |   6 +-
 drivers/gpio/gpio-zevio.c                          |   5 +-
 drivers/gpio/gpio-zynqmp-modepin.c                 |   2 +-
 drivers/gpio/gpiolib-acpi-quirks.c                 |   2 +-
 drivers/gpio/gpiolib-cdev.c                        |   7 -
 drivers/gpio/gpiolib-kunit.c                       | 296 +++++++++++----
 drivers/gpio/gpiolib-legacy.c                      |  31 --
 drivers/gpio/gpiolib-of.c                          | 101 +++--
 drivers/gpio/gpiolib-shared.c                      | 332 +++++++++-------
 drivers/gpio/gpiolib-shared.h                      |  15 +-
 drivers/gpio/gpiolib-sysfs.c                       |  37 +-
 drivers/gpio/gpiolib.c                             | 241 ++++++------
 drivers/gpio/gpiolib.h                             |   2 +-
 drivers/leds/leds-net48xx.c                        |  85 +++--
 drivers/leds/leds-wrap.c                           | 143 +++----
 drivers/media/usb/em28xx/em28xx-dvb.c              |  45 +--
 drivers/mfd/Kconfig                                |  11 +
 drivers/mfd/Makefile                               |   1 +
 drivers/mfd/aaeon-mcu.c                            | 227 +++++++++++
 drivers/mfd/cs42l43-sdw.c                          |   9 +-
 drivers/mfd/cs42l43.c                              |  22 +-
 drivers/pinctrl/nuvoton/pinctrl-ma35.c             |   4 +-
 drivers/pinctrl/pinctrl-pistachio.c                |   2 +-
 drivers/watchdog/Kconfig                           |  11 +
 drivers/watchdog/Makefile                          |   1 +
 drivers/watchdog/aaeon_mcu_wdt.c                   | 174 +++++++++
 include/linux/gpio/consumer.h                      |   4 +
 include/linux/gpio/driver.h                        |  27 +-
 include/linux/gpio/legacy.h                        |   8 -
 include/linux/mfd/aaeon-mcu.h                      |  46 +++
 include/linux/nsc_gpio.h                           |  41 --
 include/linux/scx200.h                             |   1 +
 include/linux/scx200_gpio.h                        |  89 -----
 tools/testing/selftests/gpio/Makefile              |   3 +-
 tools/testing/selftests/gpio/config                |   2 +
 tools/testing/selftests/gpio/gpio-virtuser.sh      | 420 +++++++++++++++++++++
 186 files changed, 3868 insertions(+), 2177 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/gpio/cortina,cs7542-gpio.yaml
 create mode 100644 Documentation/devicetree/bindings/mfd/aaeon,srg-imx8p-mcu.yaml
 delete mode 100644 drivers/char/nsc_gpio.c
 delete mode 100644 drivers/char/pc8736x_gpio.c
 delete mode 100644 drivers/char/scx200_gpio.c
 create mode 100644 drivers/gpio/.kunitconfig
 create mode 100644 drivers/gpio/gpio-aaeon-mcu.c
 create mode 100644 drivers/gpio/gpio-cs75xx.c
 create mode 100644 drivers/gpio/gpio-pc8736x.c
 create mode 100644 drivers/gpio/gpio-scx200.c
 create mode 100644 drivers/mfd/aaeon-mcu.c
 create mode 100644 drivers/watchdog/aaeon_mcu_wdt.c
 create mode 100644 include/linux/mfd/aaeon-mcu.h
 delete mode 100644 include/linux/nsc_gpio.h
 delete mode 100644 include/linux/scx200_gpio.h
 create mode 100755 tools/testing/selftests/gpio/gpio-virtuser.sh
