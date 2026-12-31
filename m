Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711879;
	b=WR0HENiJ7mEWg9zGvp5C4zZeBYOpzNkgFn8CMfI3BbXSWpfoI+MohSlpxffxiyYqt/GY
	 Z2bOFGPjoFKb1ValecFgPYNZ1StpXbwvU+tyfkFY7TKoa3pr1kDY4yFAthvQDn+JEzs9r
	 nL9lcmB8TWf7mkzladVnJxyFPCmc8Z1VyGI044G2oMfHXBYQL6w7MuP1rwXQqqsfFOLxQ
	 3lACQCvG5nXLv3rIPCxW0vnzjoIlt15y9iJc9vvHXy3zCZzeH6GocjWsstnJ0Hh6ZVCgZ
	 h+jRhOJucu77hHUspE0Rndz3HubDF4ppWoAl7QilyoaJjAS27w6ETim7NmBlOJOeFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
	b=z6Af9Zc6w6OY0ps7ogoO/uz38ZR7vuk5ALbqQ3UtuQtxU9SH/xq14/UOThd8ASMU9oxy
	 QJxya37/X0LR1s/Z1RA3L8jFR6xkcTy51ZCSzI6zay4BZ52oimUUIiVpKWR8I6RYFJb26
	 dc++yVYZc1YeR2WMSfRNnyS8BJsxy3le/fHqZ4V+J6BSckBB6WsZ3qc+XUhZuYcCwZ3ZX
	 K4uFWNDbBjwJrA/l4XESre1EFgpxBLe4/cF+aP8E/Xic/01pOeRodJQvw7jsN31+bDqOh
	 dRgzhEIWJ+iOFsmw674C7921mj9jEgp6Ym7EwfEzPPDo2PMUkIJyDZDVIZVYXnSHFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHBg7BRr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR5JEOwU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91739606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91739606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lHBg7BRr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RR5JEOwU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VT6f1586854
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qytoidfkvzNKvwA1KiXMk5
	d8xmEhujF0AVU6SZaeAoc=; b=lHBg7BRrZpzVb8F3wsCHA+7lwN7c7BPyl9UOuc
	Z0VhKWhUOtf2d2mMa/HlJF8KzuDVTIvrCht9AcVIZDs+flANULIEeyDKbYs4jyw2
	xVJd1CZvmvtGrSrFxt5yjjSyVDrQriGtgVF4nqWc93KHXUy3dWvKPcbPRhgaGExC
	YahUf0MdVIG5Tf2GypFOWGCWlhp3kRMd/sEO9sFsIt/yZbphI5xnzPa8gN6Wh6po
	8v/iSN22xEi2uz47Gt52JZNyGK2xiU0OSembDmjl1qzceFbDxMt4faCKrQ5mvBzl
	z3E7RFVoBEbhN/8zaTTzN96SH5MrKz77s3ioHoFXsntlx0MQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3ahv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 10:11:17 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce4b60621c3so625015a12.0
        for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 02:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711876; x=1799316676; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
        b=RR5JEOwUUetLTlprX36fUoN7IPq1MxPF0IebJocMi3/Ip7Vd3YBdDNxynsOCs7rSyu
         kMVund0hwnmzheN87PMhrRRRg4vyveVULbtRBcBxQLOYlUWdC5j0iUU2NqdFon6HAC/A
         iiGx7+rUQ9/mwto8jInOVYncGvRQpsz7HIELAEL630lCoagG59Z/PsmFI8rBhGrC8k7h
         AHXmfZ/WdsZXljNdKZdydxFeXAxjKrRIn+nu53UPnKynGw427Lcgt6OtaXBkU9uFOhct
         lJi0t6MVL/kXAZ3A8OinbYZ4TP92NV1ibHqQ9yynMDYPG8RQ5Z1ly67wC0PyZyG+tbOm
         GbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711876; x=1799316676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qytoidfkvzNKvwA1KiXMk5d8xmEhujF0AVU6SZaeAoc=;
        b=Aqq4Q6wihguXGM3DVWqQr5fbZIvqNoPC7W3LJiVjI/Qb1XHpADUDorAzjW1KitWXko
         /HdGrCD+koS3kudyKG3068c+Y31p1kPUaF3Z2nJamOAM8X3N21YIIV5Oeq6n9agk6Uem
         i4jlQ2zhB8NTgkvLAWFHoSN3ayDTeXsQ+tEEZ4OPcV8lD3HiltBNUhxdccCVyIAa9a/R
         wP1AqmzV5RUQse6OYRlFzQUDeQHedOLGGlsY7AYwH2nOQK1pnQySmHUr9WwadivFvD80
         6nG41RY5PJnlz2hW9Oe+q1X0DOUfPSTGAMMNCxCdzTlVLEh8C8M4wmPyi4nASibActao
         flWA==
X-Forwarded-Encrypted: i=1; AL+hErGFaB5hBHxFDkgHZHXzvFO7DtfNsWvpGG71ByiNLchpj16YtFogjtLr/w/gLNvqnpaSa1+qLeTr6nWQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGWMcT+s7R+VNvLSWE8x9foCp0ZyB4kvUeXVOJ6mrfGZtNRRN9M
	QPq8vDjVtCSWetpOZAQR3E7bM1DzwG7/NGddUNn/UGq6kUfpng64r8RVdjuhGvJzdVwbo+ZT1V+
	LNJfw54BXXd1uiCc5MVEkduOmBL77n4wVWSv8h+qqQzDoygf1Ja5FXUC7baanCJcc
X-Gm-Gg: AZFdTZcmRGxD4Pg7zhzVLvCj04ByjjuDtDnehpUOOOxJaMxRs1NPfHiAMQRcbPVtbqs
	gDx67JSZAYNFn/9XCocrd9vDBHTrIN7XHbrHit7VAn2BFJFFeHKj8xodPF52fQwAUeYM+1gu0G6
	MJSp9dpOkoPJr/wJ6dz6Ti5YzQ8d3U3DvXMuTbCKkP0rNl8J4uXzl3lZNUojMUKLwf+IHBo+Puh
	BFUA9nBgTf83u/275aAOyLxJfYB8iOoxWuohXgCgJ6nKLdonhBlwM2+raynbWgJPkQPe4gaB+Fe
	a1dCSpbjoxnuLLtKqvlP5DINdqMTbtDHCsFjgHn79f9dPDo5v7PmJkCishHqxHskCYJxxSNCZSh
	MWETuQoaSbmoHI+NWuVgHkdvEx1E44Not31cuTNuBGKoxHI9Rg1UDVTUB1rYAakpNbJLp/Rz+ey
	ojaeUlPNuXL/m+dqVWHbzt5KileuVE8YkIYxtRqSAPk2iM0ozs0ohRxhVaZQdPRydnnnls27uUF
	YNcer8=
X-Received: by 2002:a05:6a20:3d1d:b0:42e:cbae:856c with SMTP id adf61e73a8af0-430dd51e47amr25164350637.32.1798711876433;
        Thu, 31 Dec 2026 02:11:16 -0800 (PST)
X-Received: by 2002:a05:6a20:3d1d:b0:42e:cbae:856c with SMTP id adf61e73a8af0-430dd51e47amr25164331637.32.1798711875912;
        Thu, 31 Dec 2026 02:11:15 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:15 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Subject: [PATCH 0/2] pinctrl: qcom: Add gp_mn pin function for Seca TLMM
Date: Thu, 31 Dec 2026 15:39:12 +0530
Message-Id: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMgpNmsC/yXMQQqAIBBA0avErBNUqEVXiRC1qSbIxKkIortnt
 XyL/y9gTIQMTXFBwoOY1pChygL8ZMOIgvps0FLXSispGL01YzRLENL2FWrpVGUd5CAmHOj8Zm3
 3m3c3o9/eA9z3A/V4xhNuAAAA
X-Change-ID: 20261210-seca_gp_mn-0ad5e20b15ab
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=858;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=yuAT/S+VOlzvMVWNOC42pE8Pb4sd4QHJWUgRS4fsDig=;
 b=1DmFzfpLRTgf9iaBLCSZXq0ifkZHzutJK0MJv4wyAovOWm3g9vH9tjRl0UH8VNRL2VIacgtVI
 EVWG+SLRt2VDNQ7iMGnGQSNEtjm0ZnB4TnvNoX08/JbaGuOTytDRSry
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b362a45 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=zYtkD4FSmprNS6VERUAA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX5e6Jy5dqM+L2
 TNMKpQG4bUoPgzrXGvDrDyGGA9HlpNOcqiFnM6wR1wU3enPdnPc+M1uE9RygX3yFCL6lmKk2+L1
 l2LX8Qc0EoYHOiwfqYjmLMt7N/2sfCg=
X-Proofpoint-ORIG-GUID: jd4YpKWgvPhWdWjBO4grJAF-uuF_DkBa
X-Proofpoint-GUID: jd4YpKWgvPhWdWjBO4grJAF-uuF_DkBa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX9y3/HqGW2kmi
 AC2S1dx/MI3I1UMGPiq2gShKz97n+xh1aGT2eFKJG9pLaWInvGWzN98jxCKGCS8V+QCd/Dd8zqS
 hX3U3brRetAn1clnvBCyVN6V4EXVyBNfe3LUKbUk7Y7C2Dq25eqrextx/2hSiV/+04V9OKzxIMj
 B3/h+rXf+THvV34oABjAVDhP3yTVSs6/60b9uPKsUmqDYPvZ4GtHEgfeX4W74KxTVARc4ozkGdV
 oKE7JYKzzkM2Iicybj39/VVoGs8pwGRFuXtHSzAVT4tf1DZvkVdzC7qbzOoZnILVpcZVOD0Q3a/
 TfyEHPZPE5wiJDQiMs8tvGhdSbHtcvrIWsVq2RMYtLU3TdjivtaaQbtTMjr39s7/IIm+EK2Je1k
 E4ILSknUrLdc9x0Zj9fmYnJJzgW8FlpFD0B+PNt6NppWcuqurBEWEQRYSa73n1iCZZBh/thYofD
 1WX7KhfWyLKerZD81xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310040

The TLMM on Seca can route the GP M/N clock generator output to a GPIO
through one of the pin's alternate mux functions. Describe the function
so the clock output can be muxed

Add the gp_mn mux function to gpio35 and mux selector 2 of the Seca TLMM
pinctrl driver and bindings.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
Pankaj Patil (2):
      dt-bindings: pinctrl: qcom: seca: add gp_mn function
      pinctrl: qcom: seca: Add gp_mn mux function

 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml | 2 +-
 drivers/pinctrl/qcom/pinctrl-seca.c                           | 8 +++++++-
 2 files changed, 8 insertions(+), 2 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261210-seca_gp_mn-0ad5e20b15ab

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

