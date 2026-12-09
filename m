Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827860;
	b=I1eEr5/3TEByEb4bAgUPZ6HCkTSnY7uM9IGSTgZzrk2GGfU/yU5ui2cZxZRGItS9L0dF
	 nbqZUCjkSjNjGY9M9GZbAqGVxx61Gmxi/Kvps4qvZ3Nod70TNv/m6M6mnxEkQp6P5mF3p
	 aW+fs3ueqqM80bPXn5YmrOoqi0AL40LDeW4GoyMDinw1eos0dsFUlddyZBcgofzubGcNO
	 jcozY6iFw8WXNvjm6Tnio6osk2zM4hlXkUpKRIZbtLmgwnV8ZnbMIweiWrI8OTCzkjn+I
	 QDzyOZcM7rANqmlu8Zj0aCT6ZJKPF+j9XXX7vL0reyjZ57K2zlF7u5VcpJtGDw2IhuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=;
	b=VKhui0SZfEntjuDlkmE+8o5ZMNYyi958HCeMPJc1Qut9DVsosh7sy6JBEOMWH85NuARU
	 snBYN8BUQrEztI00CALCvc7EcvLNjDxkV6x4pOsiJxUd7IoaoJ6dR7epCl1WBpBIogb9P
	 UptoMn1QoQuon4HvmPxMKQAbHZWsRuHxFK71xOw5+akWwmj/6jzmmniCoTa20HHsEKIt4
	 ppULFKvS+oBSvnGsKmoEKosbAXDSPxOb5/1FConE87QIbq5BnuEiiHBKe1fgKpRAtimaq
	 Dpc63/58RmmJJjnaFRcbTxIQ3fihvXmOOOB7Or9ssT/ZtvbcEUMI2+qZePgpIhofHaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7hB3Knn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9gJWx5I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68A7606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h7hB3Knn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C9gJWx5I
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMKhj2019614
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=; b=h7hB3KnnEKv9RSI7
	VTNYBqXqSI0B7xRpayfkigVpN6y4hOqLl9HxY466o+CYGH9r3LJwi44y5IHc8mmv
	CsqKj7djdfj4vGHXkglAfhZrwNXi3gqdtuhzwbsf7TkAxL4hRLvpOV3n1H9ST4xQ
	tekYghjmQO0/plfmzNbN6hBdNBLaZgqNbXRSY7NnUR4zYKQrkGMM+EfmQkepXEBp
	RnbxfAFXUkyQHL39f5aWTmtuRCxLDei1k+OF81s6cQ0a5EoSj5AoO53bQJA+TvWM
	/3hOl7dxhr3jXyLyzySsl0EdhYCZyz7DQMx2LtG1GzFHY1S0Wg+4Djsjq8IDKRdz
	PD1jrQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn84gb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:50:57 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536778a8137so15901181cf.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827857; x=1797432657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=;
        b=C9gJWx5IOJrljrn90OjcPiND1xSIcCYJh2J+WX+LYTcftV8cgy7SpfIolTSv7bOaxo
         oYPbyjTaCQDWXI19Kk4Cf625gQJKARlQGIhi7gZ/4Et8yxXPAVarOPiUJJsEp2EaGI6s
         Zh/+ZgPiXp52tbmCX25c2ebx7fhsDOjWwg16RxKRE7uhAVa7IrwhZ8a7JWGtVCX6Pki0
         O8/o9KB4pAPuVMHHN/AiZoQKM8P1woB7J9mLRGLBDeOIgFX4M4Emr4gOJCHuP/s3YnK2
         DPFueGqmbPzvyklGLcmllU5iDpU11WKGJcrz8YOxXthANb2RNdV3Y9ZrIXSVoL1OOur6
         bEPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827857; x=1797432657;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwfNFJvX27p7gcGeGFonXtNohx0YDIxUBPLUJt2u1Sc=;
        b=GhVOG7MG3rfs87x+gxfLOUdaaLvGORSQ3JAAohNG9PiTAuS1Chwvtg2e/CcleNDrF4
         k85PaXkQdUIk+9PXSasnP7MmEeQm1gDdFxqzngQr7C/IC2tIff7ndX6akHGpY/xC7LRQ
         RbU2mR+HwPEmjQxIg2HOINIYm1kOTqsRTFziCacI0ZJ/UJwAR9zdsyxe99/ezhHWhn9p
         cVjwg+kuhuAgJx7FlTdNCa2iHm1ouls0+lMCRwL7YV7to/83xIpdW6joFOzmdCR0HQJu
         mhKvFG92OCKOlhyCtYhx+DE5ROZiZVCTm3RPBownr6A2nSHBjqQOOn8CgIDmf3qPZCtQ
         wO1w==
X-Forwarded-Encrypted: i=1; AL+hErF13bRigQDS+yIjvHCDqxYyNcfTUCoVSG9eoDiBz5chH8it4lQrGxAgsj5xMtfMin9D3iEOVWGtVOYq@vger.kernel.org
X-Gm-Message-State: APuU4Z+7q3t1AyPK9Dvi9l9MA5vijC0sYJQyAQJi/KluirdK9SkxRpTn
	ii4SzzQ3S5mUvx6+62FZvWZKo2WakA7zshLXxw8bzqFLYAG+hflEovtNZ6eOwuAiVo4eB7DWC2C
	VKXSnFLX3c9yBUb284Ko8NB4UPWoRJX0tl83OofcpEVxt/VFBm815sv1T2h+ze5Lm
X-Gm-Gg: AZFdTZemwb3P1XVBBdLXvPNMn0nltN+K43+V/nc05F8oCszd6kJ9hkWTsQWtDmvUOFE
	RldjlEkpD0qJXXwKneiUC4yf7ZP0FD5r0NdbbvFDHMqy42NSW4D0tMlS198nfbXD4T3x8gdgaeB
	gP1dD00pr5RpEqr2eYpY87LCKLaAxqsqJs5/RsJ8OaJy9pAMcUqTTW47jfSoOACh1VaK0Keb8dL
	l/Pb4/8rveMag1fMutMdGzaNo4xZYggo5+njISbVhgcc0qgzI0NdrDGqoDsizNAdE4y80RMGHhH
	1kUnRqflOADwmnaPUEIIhfoJhoNlBjBg4RXnC23a8LkikY7GgI5R3KYXCFipE2Ta+rtRqc142a3
	ZQs8vGH8dI+7Pg+B1+Cit3Bbo78IENTtgpQnDnwieDekgveMswvxEE/5QZTvlbpHp8GPMzd1c64
	gD
X-Received: by 2002:a05:622a:5c15:b0:55e:71c7:f79b with SMTP id d75a77b69052e-55e7da81c86mr36257841cf.76.1796827856788;
        Wed, 09 Dec 2026 06:50:56 -0800 (PST)
X-Received: by 2002:a05:622a:5c15:b0:55e:71c7:f79b with SMTP id d75a77b69052e-55e7da81c86mr36257541cf.76.1796827856352;
        Wed, 09 Dec 2026 06:50:56 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm43817695e9.8.2026.12.09.06.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Andrey Derkach <gabin278@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Richard Acayan <mailingradian@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Don't touch reserved pins
Date: Wed,  9 Dec 2026 15:50:53 +0100
Message-ID: <179682784892.70054.14058697728383574462.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205140200.1120850-1-gabin278@gmail.com>
References: <20261205140200.1120850-1-gabin278@gmail.com>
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
X-Proofpoint-GUID: CoxkqgCOE591f5XxXkmIYqLG_9wG9l0T
X-Proofpoint-ORIG-GUID: CoxkqgCOE591f5XxXkmIYqLG_9wG9l0T
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196ad1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=d1w5gmqd9AmTRQ-GeBkA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX7U9S2135zABx
 l0DVcYvsYbDvxFrEo6iGfArv777hyPSwDifKVIIsuDga5KrHdrw1HOrruR+naiK2wIJrhqrKizW
 RRFzkLJGJ5sm9NQqAZFuKJoW6kU3nv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX9JSoSCWGN2Jb
 dBC9xxdiV7kMyOp5WBHssXQqrdl/VWuDK6gQEPZk3r5Sy6G6zQduBn9fX10oDMYxIdqhPL6xt3c
 LIcaWK4v2WQDIUsJADmBo/IvHBRXBvjoYAWXpEphSfgHQ+oyb2gFOVS9QTJpvZpWhWqNhqSYSTz
 0n1QttTUwt+6Le+RHHAfKZdyaiIOiHNw3Ni4JyUguweB501s65+U9qKbgRsbO5jAFrOFPJzy1ae
 OhT+GwUOdoUvl3dCmbifJTwb5vdo6VFuLgn/fbTGJ9hfgTF2p8CLbSQXRaXasMG9mxbcy1jRsp4
 2tbQM+iU7ryih8JGeF/XeGxiIlx7TYtHHgYrNQKlgKLu8IZ6SUuWe8VIayiCi+JzvBbhPPyom2K
 8HxSWfomBab0lHMYWWwtslSgqRy8begboC7zV+3tl3Ov057gMHXflHAxc2q1wttxdihNiu1Ozqf
 WkKDCMWXC2IxQOOr/qA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056


On Sat, 05 Dec 2026 16:02:00 +0200, Andrey Derkach wrote:
> Since commit a22d2598a563 ("dt-bindings: qcom: lpass-lpi-common: add
> reserved GPIOs property") an LPI pin controller can have
> gpio-reserved-ranges. On SDM670 phones such as the Pixel 3a these are
> the sensor pins, which the firmware protects: reading their registers
> hangs the bus and freezes the SoC. gpiolib leaves reserved lines alone,
> but the LPI driver still reads them from the GPIO debugfs dump and from
> the pinconf-groups debugfs file, and pinmux does not refuse to mux
> them.
> 
> [...]

Applied, thanks!

[1/1] pinctrl: qcom: lpass-lpi: Don't touch reserved pins
      https://git.kernel.org/brgl/c/c871c47ef4a324764275fe36e05b5cc92e73588d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
