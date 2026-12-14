Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239768;
	b=MTVQgDjWIxcYTXGZ3n3+hyn7IIBr+7OGA7PKQicEaV/L/WsxsrL8rdWadl2aRamLMqc6
	 HsJVD7fNRWwkuM4PjN8MMvx/D8rPVioh42UfFEfXjOyK6mSFO8IgPGXCxkWHh9zf2orX1
	 xt0ovEvoux1huUcvlHJWbC4zj7zo3/SF+5eweTxWDDhwKl4E/oXecy2S9l/4qlZLvHzxe
	 kab/mjeffsTHRFJxvoxyxRSwfaX0akg9ckcOcqIFys4LwqsnTEIS3xriu2zm20rGM35tg
	 XD+j1xzXW9pmyFSsucJDFkNL78JJi7lcDTy0rRYJ2+yuxl4tvuHNBra7puzyHolfyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yqAQwB5o8ZFYAoIdRDm7cyOwY2irJzYe9QUo4Oca6B0=;
	b=FrBBvGj/bqdtKqrSzQVTNE0T/Ps+Q/UDENiQzuU3XtAkfRLhuT9axCuHsVV1OWnmFkaY
	 Muw6DOo0qxMtooofA/aBUZKzpSC8Os8w+knLxudiG1P+eKX/Ths3tshr0a3B/RZjlt+cz
	 jsZsa4K3bmz+cAJOViKJAv4ruv/fMYOtADW1hZ3V9Nzck7u/a6x+vEqBUma7uiF+9T027
	 p2swkYt2m5ahHP0Wsjj8nTL0pZfLTSjHI8wO+Di+RinfYY83xDrrcuPBxvQgy0VP4JCum
	 VFEusivtvqEw3TAlwbhJ/IHCk7P+xjPxZOEAN+3QlXBbjooaoJ8DMciBO3WJByeRv1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHje7hnx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NI6c4Tf8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3D8606A32F
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHje7hnx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NI6c4Tf8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VAxI3408993
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:16:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yqAQwB5o8ZFYAoIdRDm7cyOwY2irJzYe9QUo4Oca6B0=; b=dHje7hnxCOEG59/O
	msYPbEkc4QjGxxIZTNmdOTBSAJ9T+9O2IQtetKkRPKGQ18cLt2HPyH37nWO18y1N
	C0kTt636d7hCGnpByzCXIAxtf6kdCmduEbDF1B/CY+CECLen7dVWz0lvoOKFp7Qy
	1VLJDH7nO5FXBLhNwHaO/f+knGnZoZyCPtiTuMVxRdG3dJd6mpT64fnZO9yLsONE
	yNPeDm/o7Y4VZRxcdeS+CsWpnzyBkVZoA5ClxAqKwgSI8Tn1jAxvLLZThiTHe9nK
	2fsK1UygYtlYZAbhUojF+uYw8KbRzwrT6wdDvN5m58//Gwrg0mZRkjaN6C1Im0R3
	xzlrcA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqw7yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 09:16:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56022179fdcso10588511cf.2
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 01:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239766; x=1797844566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yqAQwB5o8ZFYAoIdRDm7cyOwY2irJzYe9QUo4Oca6B0=;
        b=NI6c4Tf8V1+cbh7ehP0XQpIhxKoK2QSsx9HxBmiYwd2uj/Q4iosFoUbM23fBVZIINj
         kHNHUNobnbzl0OChtYJ9+/2ZjDFFaGJ7k9bj0fnAfp8jrfJq1Q6zFyi5bcuxE+l01n3Q
         ZW4zawavUxD3uaU+HqsmF9DUvyZbUdgtLxX5cQTVgmD/UMsj1Sf+Q2ubnNHotTvpimKJ
         LJN4N/86zIGATV9gkkQmsMoQFXTmmlMhO3gCfsGbAB/JkQ0m4F9EVzW/4Y7jdXRhphPw
         NhyxWWF2HDTOHyd1p4F+hdqDUW7JrxPJ3GJl/yZARFvbLeFXlNqA/DhzA3HJzZjKFYPy
         FdIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239766; x=1797844566;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yqAQwB5o8ZFYAoIdRDm7cyOwY2irJzYe9QUo4Oca6B0=;
        b=wxSucj+xUqnUFvbCDxjo9Wuq6nDmtr+Y1xUk4JI6+EkH0LmG8/djMIX0VsAYtAPX4z
         kzeu/oAANAR6sJLg0gsF/2xHxYYq4zNoFMlludKwwGtEb9fffhfxfcMhF9eNW58CVDxf
         O8QvokxOg9Me0GVc6bQ4Xi60d7q0JkXFryNG5rc7uDD0gPSSVMA7yGzBWx1iFcISXYiW
         uBs2zbvlEZEBNS2uFdCfT1zBn88erjB3tfh8vuWHN23i5u22cayVKK+e3U3q8JpcryBc
         s1McZtvjzQGTc4PrFqzSfimGGsR/xmTBFJlxcogZ+GvShSdNSbHmEFKZEN3id0ZOYFIH
         mnug==
X-Forwarded-Encrypted: i=1; AL+hErG23NF4DcloE+d8DIWdumxERAC5NRIgTm8mFDbCmPQs3phI6Bij6+KlNwPWc9mEEtOiQ8A2Q0ROSDoA@vger.kernel.org
X-Gm-Message-State: APuU4Z+/C3HgyL+Y5YngX3BDdHUH51bZwDtfogsx+Gc/hSqtO06A6Lxq
	l/m02bwcuON2/i56i6iqYd0nEEBVrr3t+1luffOVObc1mOKrGnC9oFCGnlKW+S8c9G7hHMBqCPs
	OpUQJh+oz7gltCG+ao9slvVslFvopN7KelrRtBT2SGtjbCvzevWz3CnPo17oHCCcAYfVYijEk
X-Gm-Gg: AZFdTZcRUaqmSHJRyFHKIfpeBZWveVJFgQLwyeZDkWCnUKA13ViaCujoJbZxpaQR+cP
	K57NIDiDAAIM/+bh+UraRdCKdX8eT672z2nNReHFxrBTkXvgamxrVeAxESHf0mmoOMFS5/ROh/n
	JKWfhoUFtYYlZM1f1U3uL1tRWne0y8iHuWsjLE4o2eqxqCIe//WepBf13/k7xgX/He8R0mgS1E4
	lxlx5WekZYkwTys4RKqY3X0No8+fcIQxycQHvcB17qLW7KQuzJAEc0wtLAnct/gpFUobdh9jfRW
	7T86keTZ/D7tT/8vm3gLWezcXQTRIx2vh/+niT23u+x/N1f6uGSs0xk50M7YYChhHg/pxRmdBbB
	TuXXMFfAVccmhmgxZOY4tnDQunsWWgpdssK3wsA4kRFedpg1MdHe4MxO1HPOAsF1OyyMMHlAewj
	L8XhLMKZLN6TE=
X-Received: by 2002:ac8:5751:0:b0:54d:8cea:50bb with SMTP id d75a77b69052e-55ea9dd21fbmr113524971cf.66.1797239766005;
        Mon, 14 Dec 2026 01:16:06 -0800 (PST)
X-Received: by 2002:ac8:5751:0:b0:54d:8cea:50bb with SMTP id d75a77b69052e-55ea9dd21fbmr113524711cf.66.1797239765625;
        Mon, 14 Dec 2026 01:16:05 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm79625315e9.0.2026.12.14.01.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:16:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andrew Lunn <andrew@lunn.ch>,
        Ralph Sennhauser <ralph.sennhauser@gmail.com>,
        Thierry Reding <thierry.reding@gmail.com>,
        Rob Herring <robh@kernel.org>, Rosen Penev <rosenp@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 0/2] gpio: mvebu: PWM polarity and noirq resume fixes
Date: Mon, 14 Dec 2026 10:16:02 +0100
Message-ID: <179723975571.8193.4291666840086206777.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211061743.887745-1-rosenp@gmail.com>
References: <20261211061743.887745-1-rosenp@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: CMV85GowQiTV3xpmukwTRGa_-Qm8ynsB
X-Proofpoint-ORIG-GUID: CMV85GowQiTV3xpmukwTRGa_-Qm8ynsB
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fb3d7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=FPo_FW7Oxva6VWJgUvIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfXyUp4ndfRcA2K
 RR70mgPWdQ2bAkDQXdrSTphpgYXH+PCyGMC2uu8FfSd4Z49VU/rvY/vnz6GZEd0L4sDY4gBtrjh
 HgXm4ke9ZNuzVXOcDiB3NS863VaHVGQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX8RWW3OJTmEng
 xpyD4vak6Cl2fSCKJdv0yxE90EpWYInaYhnxRw/W0mOjHQD4c+948voETQb/qICyvrv8dccJrOE
 eGDly4bBj/jokf3MoLR3eaFHI9+it4CQPAkjHgBSzqSrKGmPpad0t4a9qHaUqNk5Q/S8ZYEnTsN
 +rqvLOfFep991n7YdXR28tlqyPZv3HXZU4A5npTXxGId/A0XlUPKNUg04SBuSiaNncXYrRiCaeR
 hxaLtOJ7pVetQqPPtV9nxM04Obd2x3Rspi01IRZK5KAASGRS6qU6/Rlb31I2rzqXdDwi65jPpwq
 tdLTGeOvYGPpXy7/CS+wi+1j9DWARCHD5p7CnqbsQG/PYDyVFA/s71AzCVt8NqDRkh3GLBoUGMC
 67P5i3P4PNo8l5cdpo4IqPa1jEx0klMAI+/9+3iUyXZh07Ge4TKCaCcDXDSGilwSfnMOvI6hALY
 ZFy4PyabCM/b+40ZHcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036


On Thu, 10 Dec 2026 22:17:41 -0800, Rosen Penev wrote:
> Two more fixes for gpio/for-current, on top of the v2 series already
> applied there [1].
> 
> Patch 1 is unchanged from v1. .get_state() never reported the
> polarity, so the PWM core showed an inverted PWM as normal.
> 
> Patch 2 restores polarity and direction before resume_device_irqs()
> unmasks the lines. Since the wake-up support added in v7.3 set
> IRQCHIP_MASK_ON_SUSPEND, the lines are unmasked before the legacy
> .resume callback restores those registers, which can make a
> level-triggered line fire repeatedly after a power loss.
> 
> [...]

Applied, thanks!

[1/2] gpio: mvebu: report the PWM polarity in .get_state()
      https://git.kernel.org/brgl/c/50b8fab33b709eb6f1221c807223840d0818ac06
[2/2] gpio: mvebu: restore line configuration in the noirq phase
      https://git.kernel.org/brgl/c/e0d172b4130a0738d3bb78d6c9e4f3894051255a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
