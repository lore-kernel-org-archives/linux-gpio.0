Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200457;
	b=k/YGwhLEVPIRik3vesOLyeAivXv4lms3seyW5jFEGeJqThAsE52jpi6KPGG0hKo0I6ej
	 HKzUraBgfDtlSHJwZvZqJjfqtayHvqQkEmsPlTBAT+SpHQOXu//dLvCByr+FbgFKJntah
	 H/XD+t8TOuPjTi6BYh6SzlT4tpSDb9iBz7RSE7P8r26TOb2KVkvZIqBzL2cDC87ww4YBl
	 GB4V7Jnedia1Xzhw8/5kTcphh6gVNggT12bh+bFAtJkJUhxhK1GX/05Q9BZZSjJypg1Do
	 EqJ4PQru+Y/QNHis/0V2OvRHY2G/XXuzNZsm31P4OYhejHOmXdBApsUOtObX+hrOgSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=;
	b=pr/3Ii27XNF+vis2B7cr43SL4rvmdTLitE738D8Sk3/caAynK/IqG+bUhziO2OiKIh3+
	 gPVs63CgAe5BZOjfLJbvkEDl/x89KrUUi3p39YZ6kGF5KrsH8zQ7kwnHgQ3B5zV1bTEeO
	 ekWya1wXomOm0LpLcca8J+1LO02m2Q58R2gWsVAvxdNQYQ5zeKXM8Xb420BF2z9yeaZ7K
	 huvM2Bw2tfUOar2hAz6SALewh0d738XpT8XdCefCYnhqfq9owcEL9Tp3x2zfYxzHQ0gk3
	 x23RRbZ1pH4FMWZoxBpYpHlmLhxDustQsQ3/8PxGCagDqnopQ4FaFKx6hMXmNctxm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MKvB9iXV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dCCmOcN/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCD1606A6A1
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCD1606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MKvB9iXV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCCmOcN/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6Fi2382946
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=; b=MKvB9iXVReB7pIGa
	kl800lad2Y797RKK9HKV38JdrKMgedsT8gWIWP78hy+50Lzhw4XznBwRHGG90mn6
	jXzV9JjB5WdwveDNv+lbhRl7LtEb9SDNQVGGZIJMxT/xZncZIrENHJpumnWcQPcc
	iwWsT7p0FM436A9lCvzIfoPHwBwXrfzUkWO3LjAlPS83G+UjOj4/FtPVqeYv4lKu
	ioJxkKxzfysQgxmv84cap1RDgchBdiGNaaWyU/GG8ZDwp1I9VribbuRklgri7y1B
	p/zh/lHuGYrl88aBCS0ZZoZgBMwNjaThGGRCR+yYjG3sRfAzC4uO1hiAhJtI9cRR
	jsMFPw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jbgk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:34:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so2215161585a.3
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796200455; x=1796805255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=;
        b=dCCmOcN/MkEXCB2ciTXJbZylxVDvCTChJjruMXQRzymjTpv+Hqwzkv1uO2voYagR91
         K7SW8Lk+rEL9AjBnSYzIHnLbQfANd62mCc0Ce6k7p+QFrmyUcfQrkXDUov7CLC/yVnCk
         pOdGm0nngLg+4klLPh4Jf5CHKE/o5P7HV2llu9kVAXn38qGmhCFYL3vhQrPTfgVi6V5a
         CrrlWYF6ooSwtxbBEr35fq5PMzdiEL3QPLyYd48Rmok2jPJCfhyxnQrQiDIY4uznVcN/
         ONWzoPaohqCyU154IdIiklg6qr1rMjfJ+YE3ZAsPmkaPRrEE3fTPGz6Xvuw809IAe7CF
         cVYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200455; x=1796805255;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yw3IB1vrryucRduKdezDCwIzq8wRux9TiSfdud4igCo=;
        b=2g58+woC8UP0VTDGaiYnFUGxbfhoUKoNONBAlU0iHz/ITIg76e83OPZej+lCNdsh6Q
         fc6iojmQU+gvJep6qH9OPPAOLK/x3BOqOayEKtN0f4m7+6JvTlPBFnDYxFGqXdFUH+qw
         viqFqwmQczsa+BZXScGNfjeVEUmzEXzEifBTe9k0cL8pCGJnPTYR/6IkQ9aFXcQRjXf3
         FNx0lzNCnHIpcK4Nn6S9SK4J5aA0yn1jJsYZX/NLe7yT9WmOVs/qpPOSDhYDbz4Ym/wW
         kq6ZWCeJRJl21mP5RdOME5BAW7th8lxZzIU15GA0lwzSQgxUUIspP787a0kQqz5KoaAC
         m8vg==
X-Forwarded-Encrypted: i=1; AL+hErGIer+jToSNFFQjxc9tyhBfwpEXyYuoBO+p2eb/2ltlv46ky1xiaKl9En6OuADGEcf+vCpUZ645LZta@vger.kernel.org
X-Gm-Message-State: APuU4Z+kXGTz68qS1t2+g8OkAWLhKqBoDBdgXxm/lHfwVXZ0zIj8xTfj
	xJqHIfFbL+hnBCoYHH2e1Do5vqwuRleAwyZI/5ScSSobwssvQNAnswetkIPUhGVA1dbereGpeGL
	OI1G0vkwuh1yacOY6WcSDveIfhhevFiLaISBjedopH9rlvCN/vPJH3MT8E9nCKG1I
X-Gm-Gg: AZFdTZdPqsDpEb2oYTNQEngtXQEGabpF7ilRoCvZSPRmlHftXhITQNNJcHcIYZsKz2k
	L9rx1ZCEAV/bW3kraO+7jhIj97ogifEYxXVZm7ZgKmthITQKkWJCJ7ZWADCZ6iv5EvL+62NedZw
	tb8G+98T2hhYmaossCOwnRXWyu7tWvI5+Zg4A/Y1NKQo+9s7oY5FQkPCpzui1d2eZtGFAHE/oDY
	x1ri7EdKDfzJRTfS0nHfHhNOhgmUcCbH+kayWaBcqW8hEK7mhVv5XR6Q7G5cpGNcbpEADu5pLdA
	dk+Nb1RkUdcJdMJSxpFPX11erKgHlaPFx9aBWL0cICmAkiqGhr0EgQm/kKTn31KsXM5maPEmLsY
	RpC04bFLzgHe1KQAeJGoX8tctQIybUnWt8OLYD3ViieNrSZN4PakOQrYtqOiveRzQt2wzSvYjiy
	AYjoySumaKhEOz8XLZdJhoNWSq2co7sNWN816gM2mUohHVyMxkrooz0cOUu2H9TQ==
X-Received: by 2002:a05:620a:458e:b0:949:5dea:16b0 with SMTP id af79cd13be357-949bac9bb0bmr7737665085a.81.1796200455015;
        Wed, 02 Dec 2026 00:34:15 -0800 (PST)
X-Received: by 2002:a05:620a:458e:b0:949:5dea:16b0 with SMTP id af79cd13be357-949bac9bb0bmr7737661785a.81.1796200454617;
        Wed, 02 Dec 2026 00:34:14 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm601416905e9.3.2026.12.02.00.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:34:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
Subject: Re: [PATCH 0/7] dt-bindings: pinctrl: qcom: fix issues in pins patterns
Date: Wed,  2 Dec 2026 09:34:11 +0100
Message-ID: <179620044930.5020.3927372950050993951.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fd808 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gDogOLyY-4KLuatRMjsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfX9rHEEB1Qfx5k
 TDcb4Q2fhB6YIhKVZw25fPcSSOsKpbKYWjg1HGk02xtBWizDNBR4OBop1pr8rDnQSxQmauTlI1C
 j5p+IjjedUSj9B9UaOfPjA9Hw0Arhao=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMyBTYWx0ZWRfX5V6LYIcvEg6N
 NZQZmuyHur+zUysPpMzNIyepPnlJ8+/H1+fN1Mpbx/BFsKpj4++66RYHlfY9Wzp9Ep88WMVo6E9
 DkPrvq7ykQRqQGfsQJL6Zfu52rhApvc+FSi+uoK+uahfXhJLwFlL69uWzUdDtwEZar8m2pCToTr
 5HpwlimstuaXPuz0IGtuRBJFJW941Gjvv++h+ZsMjDJNdyQIFYeD5j7DE9jVXXi7D+47V+GgvL4
 mQswz26HRcFMkB7QrdHtI+drgiu1ZkZb5fq18aYcuUE1NB9ZR+aOeNlwQOdD5zVJizBIukJfOSs
 8EMSz5NtvzJLuAsN7U9OddEAqT6Q1wD7WJnfQf4grDY6YT+haoc8dkPH8y/EboF5XVS6o97WFMc
 LyYcpE8iogFLCD6+B2Y/yCrwqV5Ikf4SOlXu2oVrf2vm8IfdZi3XCzCAOOCbxRax3yABWtbrdTN
 7C7PYCzDzs4wf63u/Ww==
X-Proofpoint-ORIG-GUID: lkMXSGKa1Yw_xhE1BdhakFqeqkD2Y82p
X-Proofpoint-GUID: lkMXSGKa1Yw_xhE1BdhakFqeqkD2Y82p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020033


On Tue, 01 Dec 2026 16:47:50 +0100, Bartosz Golaszewski wrote:
> Fix several issues in the pins property patterns across DT bindings for
> Qualcomm pin controllers.
> 
> 

Applied, thanks!

[1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      https://git.kernel.org/brgl/c/51d29b7964cf64546874329176a5e0b47c2841ac
[2/7] dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      https://git.kernel.org/brgl/c/27d8465570db8313352a86db5acf0f970a2dbe92
[3/7] dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      https://git.kernel.org/brgl/c/2e52e0a65a791fd6f44e3ab5e481aa5eafac45a3
[4/7] dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      https://git.kernel.org/brgl/c/a7b1e45bed662a5b8292e3242129d76522de7dca
[5/7] dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      https://git.kernel.org/brgl/c/05c185724e4b6e9d728c1d923fab75d1f1120ae8
[6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      https://git.kernel.org/brgl/c/561487f66f0f3fe76dac0410367df18fdba6de3f
[7/7] dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count
      https://git.kernel.org/brgl/c/83ce5ad7e1115b39f71fdd961da6b1b05bf2592b

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
