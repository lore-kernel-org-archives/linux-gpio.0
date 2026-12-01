Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140403;
	b=PHRBn+PnL7JOoS+GlQE+bNE4nt/mp/HZoXhhYBjLUgr3E9QblCQzCGNZdYLRuaI1Z2xu
	 bX4fYDaiFfQR6DNrtFsJzfGpZP8qGQUszBkkNt5NRpzzyFF5fPnEOsu4dqrqogvdXBIBz
	 pgia3kui8R0u9wYJMx/n1Ew8KSXbPf4NMv4CkC3kCed/pmIdpTFfA9ft5BwM0nDg3sBAi
	 EySxbytFQB8i3J4Gjx2zyArIxcDo9MZz7lIfYTTOMcSrElCLooj6HY8Guf3zcubC05lHB
	 Na/GqUG3AmhZCA11OLfDjwU4UEICRyj0sJ3r+OmtmZJZ4QvdpkViqiXCeX0gFbtJ/OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
	b=DZRsx3to836BQ5J6VwZLeT51YRUnJ8ZCN5XUQvg9ir/XteuKFHRLPur+wByH0nKWAg4n
	 McgVSCXzvTblDAQAFs/pNYLQKnEIGzpQL57WhPZzp3iFPPR+npPSX0wy4GntYX7+Q0hHH
	 ax9m2H+KI+8YjYUY59IQc2DsyVSvSFFHYAaL1kmhSURdVneTo49vP5+GbrPBWnHgUj9Ht
	 a/crwt/FV54HqKGj2UyjdBS280EKlbBAGmanhDekCKg28j0UcKwVL1T5Ey+nS2tVxO/ZR
	 UQNM7L++CGMmKQrUGd7tsSvJZbdVDGT5vbUok6YrHZY8s0jezpuYLSuPP1ybp7sXTWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nSG8GHTf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMuTnEnu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E75606A330
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E75606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nSG8GHTf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMuTnEnu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oRb1079480
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 15:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=; b=nSG8GHTfR0h3TonB
	wRJi38X2+h3FhDL6x+X0BPUQBQNFY82LGn0QPpw0cp/iWttRiicVLOsFpBXwG6kK
	6YI6/aGWEPiXENJp2k9tdY8QXg8ocxYZCX1SkR92ETYnjoiOeYmh8HsEcsWlWfE7
	qcgdOrz28ZfDwAyjsuEVeQIkqew4oQYGTtvtq/tKHVqB8uBCO1P227f2lIR/DWPp
	yh4sxNEbQjYXBpkDnIuFHLquneCOOJLPgcSLKNwNb//CA/TQ6USvjdm9mZDPsMX+
	WdVg6MzcaQ0FoNY7TzWzyyfOi4bDov+V7wIgKHXV9+ltyBZwSwDWR0I4M8Hy3Nt4
	SYaudg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2m4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 15:53:22 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5edc82ecc78so571553e0c.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140401; x=1796745201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
        b=YMuTnEnuCJkYLOm0HRwR9s0j06jiifAhjPblMVB7znYHUM3S5Pb755OlZ9HhJS90UU
         f1vpQAmHsnN5+nF7v/9UdSQI5Kqr6fISP3F4xXPEP1AdpqI8m5LuF507aS/I0cxbnYg3
         dEpPB1PungJEVfNlUmh+IUZyrJYVTS37AjoZbYxaCgofk6IIFpNRtIut07vcL9SQoOqZ
         1fQ5VAHMwlLfhYIIBj2H6Kn/aUOS0Uppbyw4cIjh5uo9lrD6MgMXbD6Vf+JkbeGgRniu
         Uti/kpDSHfGDEBpZRhBYlbwMmKQbi9yix48JH/t7Cq2eLsQFYlsvVgBUKKzRyUvGK3+h
         JUzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140401; x=1796745201;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WES3T9fCOzAeFb+zNxwEhE9F9an3V00e9SymJ2V+aF8=;
        b=TSsCm61GnJHQJCH6jKfcOR6/4VNVM+1l52YhXZWepgfFJn015a4NSozzaXzJNTrQ+9
         snQAdnnx5SOAf8FZ8AtyiLndHQw5LC1LjKYUOV/srKBv3NxhIdzLtOl1TYDzqc3T72Fv
         pO7oG8AAgCm5to5vLWZG75ePx5Vaso5SNQMjsfPkrduRfWZjaloYDQeTxE7Jq2t+797m
         Ps19qKjy0Nyqyq76mGmgmUtAj7YcI/tOZtUM37zYzyURrv3Swv047MtMudwk6KsUekb1
         inYPwL035HCQ5xVmhE3SePmDiqhEttw8MuIPvk6AueKQI9uZe4/C0aijJY13sdek8eOg
         3ddg==
X-Forwarded-Encrypted: i=1; AL+hErE3WOuO07FC75xOOn26VncAsHNivfZKYxtKiqoffpvryXQle2jEMhPYi6nYE6aL4C4gwpumXJhx2DLw@vger.kernel.org
X-Gm-Message-State: APuU4Z9cV5ajJjo5ocLLFuGyOAdWDjWwsc+ZyEZ0NWIQcLkwn0fjZ2p5
	i2QwXzAr+2wzMdAuukn5ar7zwMegO8tr91M80gaOP4XZ2IRJltI9x8uuMd8hE2eAQJ9/jVqnwwM
	hn84n+gPT+rHJDZN2URTzr0wKeL5dUlpDk3xoYrOZyTGdzt2npgeVfPGPeqr+sO/L
X-Gm-Gg: AZFdTZeTRQ/nScpqosRE+B5ILMI8C9WlxRX/s/d0KmcgevAv4D1eGLksqR5wmrUxU/Y
	fngIg1kCcpAealkcCmBLD4EUb/uL+B9f1ZsD1ROxxa1iVA1fGlp25n91LISGc4zqHDYatbMFAhI
	/3MNQhV0cotay1LmlaD86snS7o+IRIF8Rkrl8Z0EeXEncOT2eOc7wM2xsImdo8XMm0N1KoecOon
	IlL6IwZYRIRRyfjsZ3iU44h88BcOj7499kSRoLbW+i6xP6PK6LVDP5i6orMzbgXkyqNaQDjD2S5
	cMrofPQaCXtxaesIfeIehE6k8x31yH7vrhh5RcUB8DlqOno3EonHKYM556mkf7tBJlJmzURt8qh
	IVY3d+5tzw6PEe5TGh/d7LWfI4mxnc1JodKTJ+Czt6CZXZQVv8RsDxgAqB8aXKWUh9zW7+w==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr27356738e0c.1.1796140401190;
        Tue, 01 Dec 2026 07:53:21 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr27356708e0c.1.1796140400688;
        Tue, 01 Dec 2026 07:53:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:20 -0800 (PST)
Message-ID: <829615e0-78d9-4627-a5aa-e5b4ce481acc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:17 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent
 gpio70 from pins
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-2-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: QXWNxlwIcOI2reUVH95UXvjCtG4nSW7e
X-Proofpoint-GUID: QXWNxlwIcOI2reUVH95UXvjCtG4nSW7e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXyztX2zmw6Me4
 kKUClyaDmq936PiXHa4MkRxzJrln0dGH1/FyhvhK/YRkf9TbAtLXImVJJQXtaoLsYXOQWl9ORgQ
 6uUkKWkVIu40h8ChpGhbhfXdwFjdxPE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXz48VFixCNv8q
 Q2RkXTBcxWbn0+3tzCH2hS6c/vOQ7CoXrNtXGAr1RhK+TjX5055OwqJ9eNTAE/aX7ekPO+jJWT5
 3tJ4WVtliD/4H+Ht0XBxUEht+/Ta4fx3qf1sUgQIeghOd/+Z1O8CgGP/LsfbeNJMv0FPlDw7g7m
 PphkHp9ljIqZa3dfC5uBGHzCK6sqRpxUq/fm3fnV/LycXxC4zx3mEqvFcsLiHw61MQhofR3AO0W
 FDPgx1J/QcRJBxBwoSftJHT3H6WXASouTAUIafA2IM3Doosy3dm76QnvZ5VODN+y0CrXGRfHw9j
 X3lylbVenjt1YsXSet9GBTmXqgYN3ML1QCR9u16qKBeSxD2Xviv9fGfU4J6eLwcMZfdXIYl8cl/
 bIQRXmZ5LFrFmV2jgUIeGzvRVt+7eAXc4Ng+Qy89ObMTYQMaTSOMnrFqME2oQ2ug3F3kBDaYKuX
 aMMFgxs1NeSTOYnlwuQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0eed72 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=WXqYKS8ebPc6jmLwtmEA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The IPQ8074 TLMM has 70 GPIOs (0 to 69) but the pins pattern also accepts
> gpio70. Limit the pattern to gpio69.
> 
> Fixes: a4c54f830da8 ("dt-bindings: pinctrl: qcom,ipq8074: convert to dtschema")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
