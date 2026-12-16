Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420944;
	b=qzs11SAL5vvHz3kl/fY4+zMYZkl6+uwgvkUbsKPbpeYS7xRgwOuij9Ph8TdxTtp2qz/f
	 hATUU7pX89JzTBjV1qHOTfLHLQI8YPSIWlMNb6BQTimBNsNa4QZSQYTd0Sq8BDd3EVXhv
	 lkUXcMd3/vNvARfmd5Dd8dsBYFpowiXCTAOQySpjQUZLdvU4plgdmiJxoARYuvoclRa4c
	 GW7xjL25ea/4lzAWvtoYhXaLSnSKvRlplz6lknK1zTfTU6W6+jYKvjn7x0PNPV99yL2jm
	 ApdNFJQNvt3FqUvBQamk3JfRnCFKd3I/h3P5UWKqE0p+xkE9fJA1dx9MpneileT8LjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
	b=m9YBVjGSUubLolCW0fhMaPkhbop1xnwWF5Sb6dSXDHvnUcl64sXv4zV38Rejo0jtxCt+
	 bvbBJd7NASpgZaGGiN6JGpLIHT7FKOKZlNnK5JTXXC1+4YVTAqCpxUqHKzth5B9k3iOUN
	 poCbmWe7QwZlzdK1d3BemV7hwxk4F2DSOPeVGH/R3syG/fTI1GfiFUnv9dwjc3GNMT+hO
	 ZgYa9TBYaDTM/if94Fac/pvhY2F353Dc9m6UKUAK0rpbMljd9l/w+8fWpOni+4xJAk6qH
	 4x+hxnZHdNcX4fKHQm4r4Q8+49vvKUHxZ+nhj5b1WPdCKLHW/os5ZEqZJESq7U+ineA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJKp5M8O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7130F606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7130F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyLYWfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJKp5M8O
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGB03rQ019951
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:35:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rCHI1iQnAnft+j3WCql4QxZC
	6f8WLapSskjeW29MzAA=; b=FyLYWfS6gdEzTnhdLQF79vtN6qQO6UoFzn/Ut+2c
	TIKdFaEUdvia+FJ2jzq1eN5o5lkWcVRDkJN20Z324oWQu8aVjkbbcfDgNziwqIrb
	Lvq1OjPG/wXoICwRmR8l3FLne9QB4OjQLQbwspO4uCzP8YVOKKBlSnI+YHhBpDeL
	K+Evo9lbqKDC6WcTNqLymvW9LrSY2QoGwAdnwpjKK6QBfIjWO2Yti4neKeZMxoZ/
	yKvr7oeFOea23gj8kBpohNDweEtsdjrUfiJtsX+gtbfu+i+/QqyiEcQalTPWT7h2
	x5R1H7NzGfnTYX0/4FAE0bKAqjjW/hXOVsyyGBzUrWj/Qg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr55g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:35:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so18948681cf.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 03:35:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420943; x=1798025743; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=ZJKp5M8OGdNdMOx6w5HrQkckdW2Lx3S067EV01+p8ljU+V2KRUS6vod+6+QRHp5H/u
         liPime8ANL+kTZy//Wy9WLkmnR1oPqKeU02qdTpZ/NVQNwFv7t2dmsNgN1FxcwBhnjiU
         OL2UNOo8m1BNVeaFhT9jGcXlV46pbk3DMh1+586yNE5QteX5bu/tzGEyfTjkJlm7zHnD
         O0pjhGHRsqxCEV1JgKNjxokIcLchVTV8eTW/cC+54HRmImPGdSJkBkh5J3fFhUNySKDI
         sitds/zuKqzfrK0+/j+0/KSMRhRXEhEwbW5Hrd3ZaRY/97ISAP9LeptTZtd7p2e2IaUO
         eo3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420943; x=1798025743;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCHI1iQnAnft+j3WCql4QxZC6f8WLapSskjeW29MzAA=;
        b=IBxrOh+NddrYcYExSKMw8d7FVFQ97dim52gDzrsnDJ6uQp72WBC4zzSDzTfj7h8PR5
         6DPqEad8u5apRc1aEjp89nWD28wRF4iYgvUSlcKAdGgfHwYOwWVcTJBoO4n85vbHz0FD
         ZdnwSklFkcKxNgccsg5opoD+7NxKjyTp05RRp+6ZJq67cRzCh76tnkU9WpkUK72GSnMa
         e5FtHWLflBJHQ8IHv1iZVE1FADRGm5H7UhB9awunpmZwUra9WvnxAoyNFmzdzQKIcmoJ
         NDOpv5Z9lRmAXghrgNnRD9064RwKaDySry313WmNADj3KNLbyqASXFCxdGZh50ywSXWi
         NK/w==
X-Forwarded-Encrypted: i=1; AL+hErFnaqjWJBfWElgGzoB/nwS4SounHGTsWJXsiVWJMSHHqcGpYxNStLMqCJNITeLFmkSiT0fmjj2jSoYB@vger.kernel.org
X-Gm-Message-State: AB4q+uHVWuF8tIO7ANRsi6CPEwpUTEBoHxP7Fyy+jFVOhCq8Z3/oyAOE
	PNJKXh8sJ0JrM+xAZhMjEq91L8liShe8t3mUNWDO6nFn6FPi9kKBJY1xq9tbjoDp+abU4kpTfmT
	s9iJxIHUB+PNdUIm6HRPB4fxBvy/5eW/FU69EL8TKD0joTTxRP55J8tBccK2qnGIHQO3kElsS
X-Gm-Gg: AZFdTZebjKKGfd48qen56fzWqF7yjbwK8TpWgEMjHR4OzXa+WODW/1vYQEHsicGynpL
	JskITdXz7qijW+vTcuD/+3oK3dpn0ivx9FRvpxJtpRLuRTyyseMrONrm76WRRLweT6WL+7anko8
	ugqePLUAyAA4wu0CGketlnxPTXlB9zOtoJAprR3VMMwrEKje4C7ESynxtC6wEhFPMfAevofI3mW
	OF8gEfSj5j1AJijQO84p1ygRD330SB2uf4yDnmrFn4Tzpg2QEdPw7XSYvbULu0Xz9sK0xkzNWlr
	vI2q5GqSwiUEa3dzwW4Q9NhppgyN+3h9b5HjAfuzs91P+4sqm+3pXhEu4jxovBanIANaDRuc9oV
	lpdXdKfHdEQFmmiVSoCAMaujel013RU7xbmevy6cs7SLSVm4qbITVsObMUjkNUAaqrCJhuDcvrs
	s=
X-Received: by 2002:ac8:690b:0:b0:55d:2f53:9c5c with SMTP id d75a77b69052e-5603ff8c037mr26569121cf.54.1797420942621;
        Wed, 16 Dec 2026 03:35:42 -0800 (PST)
X-Received: by 2002:a05:622a:1aa3:b0:560:3e17:2d41 with SMTP id d75a77b69052e-5603fd75f88mr27299821cf.7.1797420635041;
        Wed, 16 Dec 2026 03:30:35 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm5286958f8f.56.2026.12.16.03.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:30:34 -0800 (PST)
Date: Wed, 16 Dec 2026 13:30:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
Message-ID: <grruv3l7hacrkc67eqw5d72g6yveh4vcuxmvxmdrlyhvxmcfmx@rso5tp3sbtdf>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22778f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=xILP1kl06CNe8KIXFOYA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 0dRj6wi44E2jd7uLU3NSlM5PCcvW_SY2
X-Proofpoint-ORIG-GUID: 0dRj6wi44E2jd7uLU3NSlM5PCcvW_SY2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX9Bt2LX8LCGfO
 anR4M+R5THByqaas0yoKea/h/6IjRmiGymgc9AjEq4jBaIwiDUpRT0c0Y0FAKFo5VwWZb/9NHrm
 ifrURVp+xAjrVoSHYrH+ry7h91CbBMnyyQjUBRr/MlJ5A+x8NTtS9FWogl37sGeLPLW3TeeH6t0
 L11kDimeZLVnseLlu79pjGlyuSMJU06rKFUN4HoFOJLG+4cJwY+x6sfCTiDQg8ZCqL1R9qG0mHf
 N+gbQBy5eCjYq42a8uoEgZzmtVVEdt1Jmiwga/Vj+toegwawM5vMFm6DGT6qGTUbKZ3++eoT95R
 1Z5rZA+BlXAMGibQjdrGyblP/B6yBuk2ICXK+JSiB7nHtAYiwsJLxF6oojmII8qb6AA+8fG7S12
 Irg+fE5wpMiYToxfyHXzA5y87Z0ZGhgfH9//Y03z6HB6Cy7NhPUcT4vuIh14qmyc5qH58XE5ol5
 RurLFIMx6Cz0Kxp+UUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX1Gvqm4GoWxYN
 RvHX++KSCDPaerrl2dRRQ3X3FjA7M/0e2mX8sIkj/ryq1MbiC7LAmMQL2ouqrr+yk0jkaE0xKeL
 fhHFmyv5L6sR4B3qsBYQYJ3xCOFW/GA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 26-12-15 20:51:40, Dmitry Baryshkov wrote:
> The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
> requires the CX corner at nominal or above while operating. Set
> use_rpm so the common probe attaches the power domain described on
> the clock controller node and the GDSCs register as its subdomains,
> letting the genpd core propagate consumer performance-state votes up
> to CX.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
