Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307756;
	b=hrI6+IPyXUbOMCtY0h5eGX07DShNE4GCxmaj/QjsLiP0MagF9gQohhUiIs4BFelqsZls
	 e2H1eje0MeYHvXTj+62cJMHutHdey8ElhFPTDWWSv9My4pljhFMV+wu9xqR5XsHPIipeW
	 QW9ZsNgtfGMe/A4h9KON/HGvax4JEK4sqbVUVYgauPcgUDSPKQFqIWzZ1Dc95oWZPGAVP
	 3zrBXRBCbAFPjqmuMafKyI1xGzWBY68nzUFEvM9yyB8i8USYa8y8OkVZT/TUYKZ3wEGQr
	 dTGwqsL4j5MrmBmvoOLhAdrNpc7TSBGCeYfsikwX0WDVqJBVebrbIdJkWmHMmhwdd2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr+5u7nEVE=;
	b=T8krRO4xXBpTEFk9YSplPWiv+La2xyRnDvWl2ZxNgjbVYFis4LeaEA1C3ePcCmTEqmwM
	 U8tYLwzdA8dmHBiQBgIDxktyRaxgFO919dr37XFWMryeNhfhTSBdtjb08kl2DSLzp5d/Y
	 8bQ10wRK5x/HAHG0dHqLQJQ1wPgCugSxYWbl9jlOsifbIY5bZyhqH9yuTrN1cc+4z9MjU
	 PINbmt+QZh2EwSb0DwKw7dXiKIt2HEqUHgbf+tZlzViZpJxmALZX9QUpiahWYk3O+tvUI
	 p2e81sXL7LmV19dC+KcyexC8l8nYtTkwDiqmpCKauCHLsxBDiLkKPYKmpnDq3MocDbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=APe6Zyh6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NK4sMy0o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899DB606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 899DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=APe6Zyh6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NK4sMy0o
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAqV5880709
	for <linux-gpio@vger.kernel.org>; Thu, 3 Dec 2026 14:22:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr
	+5u7nEVE=; b=APe6Zyh6JftPVwkEQ72/q2rzQFaoBz40kmlH4eoMldQPN1SP9E0
	r9vypETy72f6nzZnm4QKlLzHZVBXPSpqcPsgIH2u1R/FSGvLTKlZj40/8BiDbu1Z
	lfZz0bZPtmvpIjcn1m6RgAJ8H5GcfgbkLZVnZqQ9tpftsU0cUfj5rU74XW1Ea12R
	1IKqVB8lVJmnvzVhXOiqdTU+Dx8/+ZJLfasFHj7lXMYUandrO3VB1a6HVoDagE85
	z+3ojYn1+6rbqPMJiOh2Ijm5A0x7CeOWnkwOzw2EKXNbELVTTARPS2f2Wc8fJtYs
	81thLQLnXNelD6h4LapyqMnf9T0uoU2yU5Q==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqj2pd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 14:22:34 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67bda487981so18613601d50.2
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796307754; x=1796912554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr+5u7nEVE=;
        b=NK4sMy0o+5TwlYcf/FVR7JwtDBqt91IVK26PkNqYZCxIEbDrNYSf6RrqqbwPMNbNkb
         Oi90uKxHP4i/tHW30ZAmnUBjc5/gHNTS5Ihf8cTBoMHmpk4PP9rBLKfdNJv43rtGrdAt
         /MRDvzmr6lOZXT4Fg65ZqBTqZ2AYxGQU2OSrQkQJQYo8BIaaGII8IS94zN5Kv9Cefu89
         O3pdpM2+H0zZ/zkwz4hElV1FArPzVr66I2jLAFB9leUv16qimiRovFBgddRqFzh12y7M
         vHFUgsTV71UwI08iVIN20Zs8NkcAIOl2HXImiN2cV5/YPNOeR7+81Cxgq4OIUsqcQFTJ
         g7Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307754; x=1796912554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bX8DlDCJidbDj9b/7SpjgLOgtcDuxfjTeFr+5u7nEVE=;
        b=hUh7b62qWaq+36nP/PE+Ne6dhea6miw8NViTvHJ03dJ1qTYlChMc1RLMdm9k4Wnc/H
         x/bZ1bOlVeECWG3x7XNOaYvPA+uFfj4AscVSPF/7cVbFl2K4TeMebmv/lb2OnAYvsZbM
         XHzT/bBOCx5vw/6EDlgz+Of5QiDdKUfFWewyA+gpmt4k+V2JHZwQBtNaTN4ZHcF4yx99
         xxSiSLc49zLA/ggbJGkcxDN+VYyZB4vbOPHoyG3VbD2IGT7Vz9rP/hN2hVZaX+zF57n3
         LXMRXPJrZthglHb+TNBQm2g0c/KADOJgzv92kR8Qt3i8esVJTPzICVA22aS2pW/umSOE
         qIbA==
X-Forwarded-Encrypted: i=1; AL+hErHrWgD0gUXaJHMn0OY/RXpEqIqQIgrBZ1mMHJV5CEDZv8QzKSowuB5Ry/h6XNC4187M5Rs1BQTDH4OG@vger.kernel.org
X-Gm-Message-State: APuU4Z95tGKB9UbrLc8qQfVSmrRPMFrm4PU0V1ImmNB9rllrx3SkCC5t
	yhfxxYCqlJN8hz1DjIhnaYbgGOtc8aHqU0xBGV6I0khempX/AYvU3q2ABUhEyDY5ucwN+h04KDw
	tQRJuvN7g0RtmU3lXf6pJPYlVw8mCI3mXHjFeak2Vl0og2a6BB7E2YzG00WxTSZZj
X-Gm-Gg: AZFdTZfI1Wythf2z2pkCEd5kxQjpoX2OHYoSEztUfx0lx1z+rzA5kMA8j0bY90tKzxd
	JCz4yVY9l46+dxTyT/kqnpqyMVbyQnG/3RPtjzfXjraamlJTc6EkV1Wq9OjGxVhwiLYmG7SWbX0
	rCSVJnIjV3XBvH01ogOB23H4la56zHRlyysrzUsAc7MNKfnzzxdThcFeXHSIqrYoZk8dGtydNZZ
	2cakCiSw1QkXJPMUApDS24wItAgN+oa8A0Mi7BKXLAEKTjIa7N2QMFbTNHc7/64UUwLfkKvp3qg
	/3fGtLBMUrsHoE1M3qIQJ4EPqzhmapAdj6vKvsRkHKAKrySICAA9uZ9314utzo90N96IXZIV7hR
	vcfVIGMZ/mfhD8CItkT2vHKaplsW00RMI4uHn+u+n/dOAKzuXWXC0bpwVVLaTc+tfyI4X8FAZ02
	sBQOQqSB7bUZY6ijbeQiFw6WbGEK/x8acXaiDg75ggDfHxMeswLN8mYfORxu/Seg==
X-Received: by 2002:a05:690e:4396:b0:67d:bd3b:2877 with SMTP id 956f58d0204a3-67df4425b0cmr10641035d50.23.1796307753552;
        Thu, 03 Dec 2026 06:22:33 -0800 (PST)
X-Received: by 2002:a05:690e:4396:b0:67d:bd3b:2877 with SMTP id 956f58d0204a3-67df4425b0cmr10641024d50.23.1796307752840;
        Thu, 03 Dec 2026 06:22:32 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm83246738f8f.4.2026.12.03.06.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:22:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Qualcomm pin control fixes for v7.4-rc6
Date: Thu,  3 Dec 2026 15:22:28 +0100
Message-ID: <20261203142228.35144-1-bartosz.golaszewski@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX3IyPeo75mIL7
 A1AzdvVxZN4o+bBUPOoVbRrNQSeiz7JIfJhbWsCrMPLFbjxQDsS92/nS8txdY5nTp0+o7ahWiL8
 7j7upto3V9qKHs8tv5nTl7lJ8PSY49ka5/sPR7y4qbjB5CyBqsuEo3xMO4927r+XsLtCoB0KZWf
 nc/LJs+8KFHw57GgzZ09fBQOVR4tRg3oVvehMqWNwVCWAy5DvDnjrik5W42PQy/vcJSWscNcTrZ
 Pi5PrrLhJ/BOT8qLP5kGpnCsN27nifd7XvQ+AN91qt7OAtcZYwUKuiIIybQVH1SqN7KoI9Dtoq/
 G+DVT3Q2BWSQOiqG+ydxcFF4LVsoM6bN9AZO2gISL3Ay1ycDhjsP6SH6i06WJfQivugO3aaU6BU
 IlV9TtUsc85YHf0Ks02v+6nj6eTtoYgnws7qB5b9yqge3XnowbL71vgNucgvXwFs4N4WsaTflfB
 GcLd0Tdi73GhV/xbaAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX6RoIwV5xzlT6
 GoFjzU395LP88LlkrQYnhrHQQaaQi6UpCxp3XdJVlg0jolw7FJa/+PXo2DoCNb1Gruv2Le7HGtO
 IUr/g+6Jyx0u86lslBbdBD4P7BlkItI=
X-Proofpoint-GUID: q8Z6C1aVTbB-JEt29efX6wmIpo0di26A
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b117b2a cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=U_Tii1GcUp583C5xjOYA:9
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-ORIG-GUID: q8Z6C1aVTbB-JEt29efX6wmIpo0di26A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

Linus,

Please pull the following set of Qualcomm pin control fixes for the next
RC.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qcom-fixes-for-v7.4-rc6

for you to fetch changes up to 83ce5ad7e1115b39f71fdd961da6b1b05bf2592b:

  dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count (2026-12-02 09:34:00 +0100)

----------------------------------------------------------------
Qualcomm pin control fixes for v7.4-rc6

- mark egpio functions as GPIO pin functions in several drivers
- fix the pins property regex patterns and off-by-one issues in several
  DT bindings for Qualcomm pin controllers
- don't cache new config in memory until it's been successfully written
  to hardware in pinctrl-spmi-gpio
- add the I2C strong pull-up bit to pinctrl-kaanapali
- fix a UAF bug in system shutdown path in pinctrl-msm
- add missing dual edge GPIO IRQ errata flag to pinctrl-sc8180x
- fix incorrect pull-up reporting for non-I2C pins in pinctrl-msm

----------------------------------------------------------------
Bartosz Golaszewski (18):
      Merge tag 'v7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into pinctrl-qcom/for-current
      pinctrl: qcom: fix a use-after-free bug in system shutdown path
      pinctrl: qcom: fix incorrect pull-up reporting
      pinctrl: qcom: spmi-gpio: don't cache new config until we know it's applied
      pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
      pinctrl: qcom: sm6115: mark egpio as a GPIO pin function
      pinctrl: qcom: milos: mark egpio as a GPIO pin function
      pinctrl: qcom: eliza: mark egpio as a GPIO pin function
      pinctrl: qcom: hawi: mark egpio as a GPIO pin function
      pinctrl: qcom: kaanapali: mark egpio as a GPIO pin function
      pinctrl: qcom: maili: mark egpio as a GPIO pin function
      dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count

Haipeng Lin (1):
      pinctrl: qcom: sc8180x: Add missing dual edge GPIO IRQ errata flag

Joonhoe Kim (1):
      pinctrl: qcom: kaanapali: add the I2C strong pull-up bit

 .../bindings/pinctrl/qcom,ipq6018-pinctrl.yaml          |  2 +-
 .../bindings/pinctrl/qcom,ipq8074-pinctrl.yaml          |  2 +-
 .../devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml  |  2 +-
 .../devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml    |  2 +-
 .../devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml  |  8 ++++----
 .../devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml   |  2 +-
 .../bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml |  2 +-
 drivers/pinctrl/qcom/pinctrl-eliza.c                    |  2 +-
 drivers/pinctrl/qcom/pinctrl-hawi.c                     |  2 +-
 drivers/pinctrl/qcom/pinctrl-kaanapali.c                |  3 ++-
 drivers/pinctrl/qcom/pinctrl-maili.c                    |  2 +-
 drivers/pinctrl/qcom/pinctrl-milos.c                    |  2 +-
 drivers/pinctrl/qcom/pinctrl-msm.c                      | 17 +++++++++++++++--
 drivers/pinctrl/qcom/pinctrl-sc8180x.c                  |  1 +
 drivers/pinctrl/qcom/pinctrl-sm6115.c                   |  2 +-
 drivers/pinctrl/qcom/pinctrl-sm8250.c                   |  2 +-
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c                | 11 ++++++++---
 17 files changed, 42 insertions(+), 22 deletions(-)
