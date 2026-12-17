Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528656;
	b=vBvDFdKhGCzTLMBtlbng4YaAtYKrk4TExbAJECu9LFDFsy3KFRmhW8XZt/ptPwINeo+N
	 Ctj4bpTaelnuBSg91rVc2ZyLaB/UxsTgrYp36q+lxrnxRs3sHTw1e2LHGSRXAK2PXW61J
	 dHX+2JbpspJ14gLPmUPkgCAdKKk9Ccijei9xolX4Uqaz8H7SK75QjvBQGlqskkCx4DbT+
	 9zRvYGeUr4MANIyiAu/pC6id3VS4foB0lw0/Wrfj0nPLGGumKfhX9yEh4h1zZyuTaTXfe
	 cKyYOVLc8oOPB3jWcUmHlTBBI4vfjri0Ah5jxhKA+8XvZ6AL/ycOoLAwlEWAk5hNQbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
	b=bA3fqj0SflGDUlhLfCDFyaN0YCRXxHycuoK4XzfIFwFoiw45Y/R1J+jN4MXL7fm54x4m
	 GN7rGGzlTDB3Uf0khBRiojGHGgg94weRcMp1w/aqkKKkTNTyrEADmo9kw93UbLtNzrtGy
	 ZHwJV4t4p7XKykJStq6hXdNcBq9wXM7WZiPEtZYfYXoVA/N1+y+gGP9Jo409+4lufv7gq
	 FhWdgQrHyhqlInjtBDjb0katMwH/mtqvGwa8VEM+UvPcM4swHY4gd8rH/abcVVRRB8HKJ
	 rPzgpxycWlETZw4LLg4QKOF50ZaEH/6WiPJn9RYftChoaaU3i84D71bRvWLMeqwRFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AjtQW/ry";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=himQJxyD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490A2606A69C
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490A2606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AjtQW/ry;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=himQJxyD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZZf4068358
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=84wR613KeQipJEUgnTdW+i
	nO+5dISwGqCq1vXZYNs20=; b=AjtQW/rySRe5MiL2dsbM2Si2d6VK/6KhjXskHm
	+jZXatOdVed+0CFc6BBlct37jvoeqDUEBJOhEcDobBNUJnmBM2qJ0YDw97VEcoiw
	a0aHDOdHuTuhOfKzNzzuAnYmGY5qoWIaREeuElbh1qh72Mgr2Txh4sb3CInteiiV
	QWfKu0hVu3jqGebsxdrWsWQBJWyIl31xQxThtzqOy0mXu5VpcxzH3VGvUdwsE8ya
	keYq7duDBauFzzRIY3XuZNhzLygTjFHM6fknCbR7U7tkVrWWVrzQDZhqTffio4xY
	uJA94lj4/FtNQdmwnAy5rj56tB/WxhLJ8pJzk0AL7FLOrK4g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjfr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so107923885a.3
        for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 09:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528651; x=1798133451; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=himQJxyD9h4iHC072843DPuyJ07dX7fvrohFHQ2OTx3ipufiVm4e6mfSoXB2EjqA+W
         VYXI1Y+kpp359FywHxUoVyL1DP3XnvYDHYtQYBna7ob23upu6Em+g6Y/4YEJ7npJGf68
         46V3TurfbGqVBhDAJQr3d14YXEt/sBSxEIY9ARM6ZcNO8GXa5CUFKEIvukx/f7afDWou
         cuZ1bUIgdvhKs67DB/VuEwBPvxiIfge7nEorSpAL0BNliTbUbzxhWteHxuMWxTJBE75X
         dC8j2ySl51GQ85lRuPySCetNWe8+p+s5iRjXfymX9kGMbHYqIFA7HAHPNSJh1+FZOZ6R
         zGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528651; x=1798133451;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=lfiZAeoysai3sO28i7F6/Eb337eC/2I3HtKuB6x+POU3xUE8FakqHqxZE5svXFpMBo
         xjc8HS7239ZZNyoiIuEB0FuiQOfSKnZyRiSgsIWiyFpTbEtRjt+yfnm7A4WG45mr1XRf
         xqgc+0dgVlg9j1H2pfJBGOWMaMA3qnNdUUYwT7awpTPgf8N9d+kk9MhNXomn3Z1AlgyV
         aryv5+T49prVNjXjXsshVEYPjsWLS+e/njsHC7evqFz0WKHuMh22SVWE2ovk+8pYcEPF
         npD80k6VXti/c4+QpH36nj0jGjtQTH3G3uII7dGy354fgnkEM/jOjqL7hp3nDC6xbkkS
         xNCg==
X-Forwarded-Encrypted: i=1; AL+hErFbeivpjUANBvSOmF88NB1F8rGo7qgjRL/uiAQIbCh2NRC09treLL/iD6PHjXC/Ws5ZKM5qXQxb0nrO@vger.kernel.org
X-Gm-Message-State: AB4q+uECrEKQLV7IIKjZD/duPaOAexnI7xnSVofae81bCcf/x9sNgDmR
	i8bM+G2Yrtudvmb2pncwUPFgy3Q4D7g0GGjpCQ+NvfBB2P83MitbPoAPO1FoE8wQtv28kmAeSpQ
	SCL48dL9sdB//Uh9+fz/hhsf3XK1tO8npmkCKhw+xXFxoiEIZVhp8bZ04uciPGnHK
X-Gm-Gg: AZFdTZe1Y/sYVXPQntwlaWJFoh95Q+kZBTSnddjsaXeaDSP5+iSD/Hw74dSNRZwg263
	VeEWCrTnwza2onzBhKMZZRD9E0YFS1hr+VdIdCL00zVnRZPOz0J8FGibJ35DUi+Owhjkvbagx1J
	PAbuHNOclaC7mKH8yoWKM7o+IYbxVq7tROIwmLPysr3DCWJ3CWwBP0Mb9MSy/vau2/5h7eXjBt6
	2rNBJ4Z4dkVNAz24k7O++L5v67ThEEbcj0o0Ru0TuWzYz+G2OAL0868zTL+a3u6hb8YHPcNYzZ4
	Y8L7iRDDmaRP1GHB1MUGiWTU0Jp0frY92cgIGEBnNI3rNOdnI8DmVM+8AUgZZZcW2TIt1uLB/0L
	Zdchulndj7s+gTDeAoh4kDjC7nPGAvjMnx5WdXnpMvoYb6jCO4Uj0zHlxI1QEyApLuVXhouUB5o
	o3u55Z9ohyu6hzNluGUvoIQfS5MZJ9Uhh30VEY1V0TDCs1pDcPf6TyBI1zir5rlo1Azq80eUsA
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372511785a.45.1797528648528;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372460885a.45.1797528644438;
        Thu, 17 Dec 2026 09:30:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] serial/pinctrl: qcom: Fix UART RX pin being stolen
 by the wakeup IRQ
Date: Thu, 17 Dec 2026 19:30:09 +0200
Message-Id: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACEcJGsC/23PQW7DIBAF0KtYrEvkGRuMs+o9qiwAzzRUTZwAt
 lJFuXsh3rRSNkgffR4zd5EoBkpi39xFpDWkMJ9L6N4a4Y/2/EkyTCULbFEDQiejQ+my5HCTpje
 jtp6xNZ0oDy6RyvUT+zhsOS3ui3yuQm0cQ8pz/Hn+tkLtvYRXkK3EEcEzG4Ua3+eUdtfFfvv5d
 NqVQ1R/xb+C+idgEfoRBtLMvVXTC+GxjRjpupS18za3cDaRrKWQ982gzUjKWTMAjayM9tyC5n5
 QYAbubAese+Wmgj1+AeA9JYVLAQAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3034;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3XEWNWztXw8c7JW9CaNjk9z39p2EuaPehF7+h/fOAY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw4JaQTAM+L9SFrHI4rGHgIKDl2y44K0ustV
 hZxWLmflaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcOAAKCRCLPIo+Aiko
 1aR4B/0RFRDCWuENMlwqqtto79nilbKCVBsmDklrlba+kag/hAYpXJPpLq4vvK/80yYQRBdbTJb
 31m11lK+Uz+Iz14J4ax44Tk2+NBAkcdyNntdTtrFPe/qP8mneG54Rzeg5IHkejSO0Jg4RLK8LR/
 kCoodRkDOcv3MKbRzTbglkyXN0DkR7mfxAHGlkZRKYsgwn73bMeRVm/NyVmvXKBEO210bFmbsNp
 pyPZ+UQbLviXXoMRTLYnKtXpHEN7D1tSmjYevHq254MqZz6dgFxTavkVlo+8ZIt2oJVrvnNCgP/
 wAUde+0+1958lGPa/oOf8C4Zm17vN8xFM6pzT8u8uNIqsbq4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b241c4c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=ag1SF4gXAAAA:8 a=VwQbUJbxAAAA:8 a=87GbnC0rgiEDriOnYxkA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX+JvhltO36ZYP
 HmUY4eDlu4l/tMV0KEe4S1+gHVqRARqbXgblFfpPATOPgqW7NqJ5vVQpBOk99T9qiOQtq3V1CmP
 KMqnm4TqGHnIAORYsUxeL7FFJjMFCi4=
X-Proofpoint-ORIG-GUID: Rp4_fF1Ktf7yK4EpEO13S6ZQDsHZ0Okq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXwcHdeARnJVd4
 1zjtZKeO1Ldc9eFqqZoosXesXLpiaqLyihDfeNE4zG/pUApAAjlw/iqPAS87PDCiG1+L25X6x6A
 wI07tzC4KAJ98y25hTZH/+ICEnaXNHzCLeWYnyGzz2LrgYqRcBdcbx84j5+LptvNBy/AyczjTbc
 0GBiWQc3ma04avr/hF7VtqGbXgwQV5/wQGXuSBBp4LT+UKu32Y3j/Tgs1X5caJLe4MiiQ2HcZ69
 B6t2VY7iPYHC7mud+wICAbnDVqFHgUu9d7NA7xKK2XI2LBVfxtn8FwQOf4Mj2xNmQh4Jvlxd7Zv
 /luvr99DInenM4MS98eiRXDpce3PAQlxYm2wyhSbsGBAu0UWbJYODOfQ9MYJjtmKRWwvCq1kERj
 bBJ7Euo2TBTrYzC1D+rdZNeC8Zc8ec0ELofZx4Hu0Ash4v76z/v65LyJQuL4XOfX1ACGP3KjDlG
 IbGXUUsuD/AQkiWwBHA==
X-Proofpoint-GUID: Rp4_fF1Ktf7yK4EpEO13S6ZQDsHZ0Okq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

Shikra is the only platform which has the wakeup IRQ without a sleep
state. Its uart2 isn't enabled on any board yet, but fix it too, along
with the wakeup IRQ trigger type.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Skip the wakeup IRQ if there is no sleep pinctrl state (Sashiko)
- Count pinctrl claims instead of clearing the flag in .free (Sashiko)
- Don't drop the claim when a GPIO is released (Sashiko)
- Add the shikra uart2 sleep state and fix its wakeup IRQ type
- Rebased on next-20261216
- Link to v2: https://patch.msgid.link/20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com

Changes in v2:
- Track function-muxed pins in the driver, fixing the race with pinctrl
  (Sashiko)
- Link to v1: https://patch.msgid.link/20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Komal Bajaj <komal.bajaj@oss.qualcomm.com>
To: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Dmitry Baryshkov (4):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin
      arm64: dts: qcom: shikra: Add the uart2 sleep state
      arm64: dts: qcom: shikra: Trigger the uart2 wakeup IRQ on a falling edge

 arch/arm64/boot/dts/qcom/shikra.dtsi  | 35 +++++++++++++-
 drivers/pinctrl/qcom/pinctrl-msm.c    | 87 ++++++++++++++++++++++++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 13 ++++++
 3 files changed, 116 insertions(+), 19 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

