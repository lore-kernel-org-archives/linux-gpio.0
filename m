Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984055;
	b=RHJXFOO5kZa3HFBlzc/EIcbOG2BZmVwxUJR42Mj1iXHdgEMF4QQnsy48Kyrj2dZTDKhD
	 X6m07vmXuVrYBUiSLQxxGBHw40ltNheMG9y4tJy66Ztw+ZtIB3dpEpGdiRVWbrCgKTpnd
	 RdGXc+7IPTXE7c7w6AW9u6bgfPOC0seXHah9QMCPLrruN/cpatKVxwEBQ94SupXd3XvXU
	 ToJWoxjJdcWXXf5/xjIU6alEzPr+zu2MY2fkwXmrflkKmacPBU7AAmb7LJrh/f5JfBEmz
	 TM80Ke8D5q5F3IA0PpwM2yL/e+NEU2xgfabzvZiSFChx42nDV8dU3eLEgq7/K1odLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RRdrYTEb9t1ci4GGDmeaZy0MnN6ChEEv6STF/FAauJQ=;
	b=W7n80VjPv8EOTw2GP83JxXzmpN65jMmIJIbcAZEtOmeTHDvycm6OPxR0YjxRLWExw6GU
	 SfZuPNnXlNceIhn7dYLQvWJ0MzXW1ZnL8J7ljW5rKkCOKYrB7Rv28DJcUj2hMO7P/MPjB
	 PKOMcKUg2U0w58xKauK60Few4KhLi8r4qEUzPkLQDxsHQFoMo0VvJY7bIhPhipXKlIwfX
	 oKN6+a53EUmektrrYiOCl2/0Y4Bldd+EdL65f0FMFCGoMMkETBolZTe5pOLwlZ8cgljNe
	 QRyUCswXRxeQVFAxTvJfA03g1kYr3T81eK6kFqNVxH9gr9InwZOLlszQHSh3JTTBOxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KifJBI4B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCOuStUl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DF7606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KifJBI4B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCOuStUl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5mJ1483865
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RRdrYTEb9t1ci4GGDmeaZy
	0MnN6ChEEv6STF/FAauJQ=; b=KifJBI4B0NI19ptuKWuWTncWUsFmI28bgny0lX
	rRrqAiPpPwkmyrCTU02ntAI1dIUK1y3xDXCE3LaDcSZ6zefiAMQztP59DIsc2nAv
	3kQYEMcA+hh5DX9FzQ4aRptoeEtQoCGw0bVidHjyBvgh17SF5ML8+imixAfANBAP
	eRcy7XEtmMGL3viyexBwKD+IkJJJJtRcJ/UtpsiEUX0Qu7zCKM4Fqz+Uezos4kwI
	5T3wEVeaby2BRRfQ946oI78DqrgVFSz2+8oOfYnJw2H419g/2nxPkRG23Pq09CV3
	VHoPUt+GkeYLjc0jW2Dmh8X1Ux6vlKOsfY8VCxL4nkm1VseA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgtm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:14 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c950b47ffso8154861cf.2
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984053; x=1797588853; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RRdrYTEb9t1ci4GGDmeaZy0MnN6ChEEv6STF/FAauJQ=;
        b=aCOuStUlBYHGWzEyOqYOMuzeKBqvQEwbwbtYr2Q3Vg+0Km5OuAO4TZga36NegEndKf
         VIkC7gE2LSq1ODY231C995sSqIVsT2mPiAbfTvWQKo+c2yAMIYwSQM46lPpyNUL5kDpn
         obEVNxZvChHeRm2FNCUuck3GnPoyL3veqG11r0HVkTf1D5cwWsuAA9HvKqG+7YAT172K
         JARa9sCaZMPNBjk+9MW37lN8LqZl7A0J90dMX6YMYopLojF8cnd+E8wOYi8RjOZ0NRSe
         zs/bTqefjsJZAIDVKrgo0WKmesMoTAnbs8Av4TdzuktBu2ONbcX6XVLycbn6m5KrS+y9
         BROQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984053; x=1797588853;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RRdrYTEb9t1ci4GGDmeaZy0MnN6ChEEv6STF/FAauJQ=;
        b=lfBcqEsovtthACdZdbMEKsOH3fF9uUudxaLt7gVjmmhhVKSKF6InpQ5xliA0VhsQzf
         7cfP0r9Dji9MLO2dgMx3rwRmgA0h/bgql6l76k+AMyFkX98WDTmVW+s8dKr4e8hIRMzP
         F+WxN5QLjrDVzO0JdaphrlKVI232/o8T0lBbRkRCmpPDtfdWE0vpyfHdafiotkSJnX3v
         YvCBWMy6Q98JBljMFWxDST+HQ554Hg5l+11XeOsKhxdXGPPosFceCE2E0JQYh1ZGqLKZ
         dPpyyZ0Dox2Of01YTDKKbNB36ZtA6wDpt5+Uao5w8ibc+T/1CtC7gH1mVNLehPlRGqLs
         vhoQ==
X-Gm-Message-State: APuU4Z/QNm2S1o/RzMVoYbLgDxS+Eb5Sz7GvU6psRb+mdExMXJ4mXhVn
	Z9LNBJlqEY3RSShj1W68uk+2uF/WcqTn2tcozkJsaxE5KFDirrctm6iEn/Ejjh1EbI7CscAxl8K
	tll7gGLAt1Qt3vV73ACCLGA7MCiNp0lU4ncUyfq5StfaeKjDTRp8LJJRSyCG8R3T8
X-Gm-Gg: AZFdTZcYrLOT0GcLjugjhND6OdjHRoxfyi/2Sd0n33KxqqKrIUumdaONlYEDVek4TbN
	rcILsNArDH/5x+NIOS4jkXnH9BKgoTPOSKYq6/oJCy5FG19b3ZdmTG5KS6gU6SO956yohVyOjob
	Gb1yGf6WrGPupOJZKYjYUl1dT8c3Ffa/9FNyjn0/eMGnp5uiktPenWnKEnxpUmB5tW1pJuDO0Qe
	CaNA48fHBV9D/tit3YeJOtEsKHdI+yJZqCLo4mHRdTEt92jcYL+LkAnFGpPdBlyL02ZOAnHMBAy
	hLydk129hZxwDLgeAlUFoGdfmK9xqO3nxG3rLaDtkjOo8lX2+4GmnKrYboaiF3l5yd4KNxGvDSJ
	nEF5mBEQDyu7Zxq/IyHoqHAeCtXTfHY7tNUBPfxSu3N6Y/mQnJbNXzEkMzCZWglEoCZYz5xV0dt
	PmUZQyMpAbmzuUmDzigH5sjHsqtSP3UYqyyXWim3T6mKz2cVMnpqdad9DykjdFtk7EmnSwNMM3q
	g==
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr36304091cf.31.1796984053400;
        Fri, 11 Dec 2026 02:14:13 -0800 (PST)
X-Received: by 2002:ac8:5a03:0:b0:536:6bbc:6187 with SMTP id d75a77b69052e-55e991b96e9mr36303811cf.31.1796984052730;
        Fri, 11 Dec 2026 02:14:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm30881625e9.1.2026.12.11.02.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:14:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/2] gpiolib: don't pass -ENOTSUPP to user-space and
 don't warn on no .gpio_direction()
Date: Fri, 11 Dec 2026 11:14:08 +0100
Message-Id: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPHMG2sC/4WNQQ6CMBBFr0Jm7RCmIba68h6GBdIBJpEWW6waw
 t2tXMDNT95P/vsrRA7CEc7FCoGTRPEugzoU0I2tGxjFZgZVqSMpqnCYxePAC1oJ6Dy+2uBQ3Yy
 hvtaatIU8nQP38t611ybzKHHx4bO/JPq1f4SJkNAoq+uTMczUX3yM5ePZ3js/TWUOaLZt+wJl4
 a9nvwAAAA==
X-Change-ID: 20261210-gpio-get-dir-no-warn-2b881f47717d
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
        Kent Gibson <warthog618@gmail.com>,
        Alexander Shiyan <shc_work@mail.ru>,
        Alexandre Courbot <acourbot@nvidia.com>,
        Andrew Jeffery <andrew@aj.id.au>,
        Russell King <rmk+kernel@armlinux.org.uk>,
        =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cormier <jcormier@criticallink.com>,
        Andy Shevchenko <andy.shevchenko@gmail.com>,
        Jerome Neanne <jneanne@baylibre.com>,
        William Breathitt Gray <wbg@kernel.org>,
        Michael Walle <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=750;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x1bEV1AFKZHt/Lo9WaIMxv7KDhcwJKcTff0fD6GMwxg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG8zyvqZbZPr41imwyzWbuaYQS7XgrcTAItR3t
 ynYCwYb70KJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxvM8gAKCRAFnS7L/zaE
 wxeNEAC3bPEBy5eGjEIuFXoPsu0p1Gnd3jyOxkmQEKE4hiJFVSK1NWYfIe3l09dKS32iue6gHiH
 Bw5GikDQqouGa0zIeuuWolO2COFMETh0YEEigiTUcQaK9kFHaCA7jtkL34lseKv7KW11GA/T5ps
 DJlN6iOHj9+fK0bJeNZstUT/+9d9Awpcja8yGGxBe5lun336fpboG/hpyLeFVXIlpgL1Sj6KRJ7
 6fyAFpwGSwRtK3qC32rje+2HJK8L1jqch7hbLWBXh+sGz96R/DCaYHrSI/SaoFIpsIjm4ftXn8m
 qpbWZZI0YJbu1szkkIBs338/RCxWTK4ldhtPm7x/y3IxCLnkbFKyOpfN4iZIqUMINQ6KToUuJZL
 VEJYKrEaPOBaI//wgc5TATJF2maR7QKOTY8b7ZYYozh0aRjGOjUVsPVYg5dRyq2T8+E5gZqP+qh
 Y3LszjPoZMGhtpGmfcIOOT3TMHWC8pnXcX9orS75m1c2b+tn6n16PYTVwQcAH1UMksRLFrwFPYR
 9r21JWgILK9jnVvZH/Kv3YeiEfz/Ug2Tz3z46QVDP1jA3Map2/Dj871ZWZEIrszx0eFiCMv8807
 5pUKbdJ0OWUrRCaPhLXE//2H0QAmX6h3RPdPpGsQYW6ERPVwMqUuVh9pj8Ky3lDD5mIJ3OY0VX4
 pUkR7gUhWY64V+Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: W5_IpYShI-8QbuAQ1OTBke8kus8QJlTB
X-Proofpoint-ORIG-GUID: W5_IpYShI-8QbuAQ1OTBke8kus8QJlTB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX5xSl3I2l/wpQ
 PINSqOmUjqLyP5Ba+74GOjUVkybxIKFAz4hQbCiY0nGOqMXEpOd4QSn3B0RRrGm0iYcUNCDnVzr
 DOqjSZac2nhlAPNA1U7Y2FEMWjVKKEHcD1jrfFIsy8piEj4gOfqOQyWPXBJy/neFgjYwGc8ClLH
 B08Q/iRAUY6e0ZW5HiHsi5/C2CmAFVIzJYAaNtWW3i8HbgnpTWFMo7pi1ZXNo5mhxSe5ksi6B8K
 sb+aZpYw5RFriZd1uC3lUaQIUybBpAqBL86lAx2Kwm+5JJAEnu/bFRcdqyAMg5VJ/qq04Htm/1t
 Xk76zI8oIGUmdJavFrLAVv6A1s27Wwh6in/sXBVHTlX9Z8cJh76A/b6xTpzmZ55VobTEJMBmB8a
 ek4uZ6w6bY6DF0DAqgUn8TabHAz+kn4zHI+lsO2JrTvkWj6QSTczFTPITnoFu9ZLMCcZ3hCr1d5
 3g72vZflGffk824LKNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX8wyuReASQr00
 0PEHDpRGLa51xc/4i7Us4mgvW9TQrmfYPH7grmCIZPc3MMTeicUVStAZ3GmzlWXgxB0xtPuxEH2
 zLSBxIohFJapQpmtnTYUi/QPODgY+2Y=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bccf6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=2pGFk3KREiMbc17ABowA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Add a patch fixing other instances of returning -ENOTSUPP to
  user-space
- Link to v1: https://patch.msgid.link/20261210-gpio-get-dir-no-warn-v1-1-82d74988ee1f@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
      Revert "gpiolib: remove redundant callback check"

 drivers/gpio/gpiolib.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261210-gpio-get-dir-no-warn-2b881f47717d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

