Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415369;
	b=Zzglv3k27oMm65mTSXbX3oCyhxKpRfn29ZxSxKqZ+/FKC7rszc7BzUuc8RSD8NaAxBiJ
	 yP8hOSXEdYVG8VowCfJtrooajz71eFqXWohDHPG/G1O/CLQd8zSFvc58wT7o9Ib5yoHrc
	 dgfMp3ZngOcrut+LxyVZ12vrp45UY2kunY2oVwk8ynjD+RJjH5sgrRK57pLlfOxt0I7ET
	 B5/W0VyEZyaqN3arN04gp2s09Asa3uCOQZv6x6LfganNr5cYlLwbUn2HcbRFY/nUBnhSD
	 GbHzC4gXOxj8sTiha81FgM4U+VKJ3aFmIaEXV0SOKiw6Sg5/cFhj5s6qBxKZNWedhzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
	b=NyI1SEvC5EW2Y0XkxFm+r3kD6HLo4XiVWLukaDqxUgdb/6ewjM4oYLJFPJvZfvztcwWP
	 njT9CPRQZ3iudxaidqn7U6BzV0uNZIAzzXx7/KokXVJxIlPcCroBmWuC7gc0+gJVfnDj8
	 LZayK+YhLktlJ6XWDpXVZ78YypmQccIiYCLUMjVvYKHodHRvWXzDUXTYMgAtnlCtAY3rf
	 C2Fe8HP1wKqsz8SYsjvTzyaU4E16l417Y/KwU0IxwKai/N51jbRdoepxdw6RmoqFecRtH
	 XQVZgdgB0MfQsfx7aMoFoTBk0qRD71eg/V1sXPFtKclDmB4bBoFddKqIeb7x17GwlPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2881D606A329
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2881D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eV+kCCze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYjcbzlK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BIwd1559537
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:02:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=; b=eV+kCCzeJiY1ASD6
	XnMZ84RBFFgJzALtOWOs45gvpvT2Gbw0GMIVdZV/c29KvoN7HVB39ol+XyAal2S6
	Q+8V0iQ0DKyQy2UwWvLevyeOsV+IU/OPPcTt51u8QQf9ZS/jwm3Otq16BODywK7h
	hnRgcf4Bpoq6NmsETpJsY+CFS9vI9+PDboygCYozO3SYuGaCxWPqwHOnulpQ8xuK
	PjVVZLf0DRowsjNnV+votpc5flGiviXn3T4oa94Zw2UfFw5Iz+DQsIpyGDgqdbS+
	48xi5Yw4j+yFMMp17NuoK9tQcYOnJUSc0HDrlNHuCISIuWTriw9XpWN26XZBVYwS
	hVDDqw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhtfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:02:47 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d3747ef323so69563137.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415367; x=1798020167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=AYjcbzlKU3hUDZQiKC/z3udnPYkgoN5pr/cLAhYGHYMk7OsznC3d52hWBakCBnG1KS
         qZ10k+rU5+GvFr8I5RJJw0sJw5KjuI1Sby08vzgdTiBzs8JVW7WnrYTqwa6VO0sLzPl2
         nJtq2Hg+8R9vBjpjDeR65Y4aTPPnxBdxM/k2QjO3oWSLHaTymdDwgvEZf3jBl5Q3H/UL
         lfwhD7vdRGlRqoRqHNC6Tw3Kpim7iX4qlbb+V6GxLeYYp4PebR+O5BFQMI+wNVlhr/eJ
         s2MuD9Kx2IliHvvtGQsjH5yLpNYHmk1jdjgX0h5eyM9uNxnzyN+kW181sGkqSchjHNr5
         CLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415367; x=1798020167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NH+WQ1+RVBxa0jN3a2sqUFgvPg2ciPjH1kG0Aqc3zN0=;
        b=NH4IJla88BClKZuMEVJGasqeRHOHW0AFWmrqKAZ9gvcmxw1MaDgu6O/09Ye9bGnWCn
         FBRryAg1zzE4Xsk4tADg16bF8CjvN46fsxwOvXNMjZQdVjcRudAbI77SuUbCLIDdg+iI
         M6d1EAYgMolnPv3tgjnm8/ITLT+YA3sO1MBwBtVp3FGGafXj0w4iHbiIL/iteV/+ZwYP
         cpS3yYqnUqpFtEZItwq4J5MgvvWPzkM3PcXu/PjEmMM9ogOC8RyxXq0q3p4Lujz9E9WO
         sErWdx60bJC4jisHrn+P2HCz2Eaj0ZJ0JoGN8KT2lbfi6TEVR/NMJXCBB9YRe0hgvj24
         +ARw==
X-Forwarded-Encrypted: i=1; AL+hErHc8yXpB7UKgQIeBKkHQbHm8LwL0sA69/sd/0w66OK3gFTMbTIxp8BKCcQCkPAs1pnl1Gb6ghzt7G6O@vger.kernel.org
X-Gm-Message-State: AB4q+uHhw/oteNt7TMVqLjo1izqm6vupyM0km7/xZ5zp3UGXyWbsSTPF
	qoFSw/YZfO3DUL/juFonNznIC/gLbE9gvr5H+nUqIr7zYCNWwdEU+Fvnvlynp6I7l2yfcOfhQ+3
	W/z1pBF2EOwfcKkkkEHs6XS4F/IlogUaU25yems8zvyZ+b6dz+A0x9HIMkbiI/feR
X-Gm-Gg: AZFdTZdypJ2wRiHOJAuHwjCdGPsDar6+7Iu/9DiMNai7FWjOmwoJZvNej1aJs52Mm9q
	KrSa9N0M4oxJCiPHOBH8RUSdhN2cyuxRMppII/2F9JfMvhA8fua+tksnG50po81wC45yXNym2af
	tGczdigdN1wup5mm4c2bZ/+9+zhruH5HKYKll0KOaQIBpkT8fkN2c14DIHwAGay/CImrcE69Da/
	2cVmIIs5n+EOvvP5TKk/R8VOtDUttIluPWtTvPWkpm4F0/QDCn4OEqInhqrsgJ/VDl1c/xKECL+
	3YpiUZGGm6NPRAM61zF5MfjpkcUh15hBN2sqirN22MX3a0nUj+z4w/5g/ZRR7bQ8yYvGk//zcBz
	Z5djhJJhBDCaizDEWa/tJMNF1tURPE7MprUGJeDg8evjbA5bCTcH1igZj/zj9pcCXjuU/6N1hh3
	uv56d9IQ==
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928771137.0.1797415366880;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
X-Received: by 2002:a05:6102:3252:20b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dbcfb81c8emr928764137.0.1797415366340;
        Wed, 16 Dec 2026 02:02:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7cbasm1698465a12.32.2026.12.16.02.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:02:45 -0800 (PST)
Message-ID: <1c9b6855-f054-4c6a-bada-4fe44920701d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:02:40 +0100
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
Subject: Re: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power
 domain to the GCC
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: y7XetZDed2WP_qjcEymDUP68BXHmXUg-
X-Proofpoint-ORIG-GUID: y7XetZDed2WP_qjcEymDUP68BXHmXUg-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX5CzXluFrN8Wf
 dYNOy+BPbGHDfBPeD7JfdQS1CSLWbVVLJOIe/Cb6CJhUNSWiW1rgksShDbbiZe+a9wHt7OVyL/N
 Ud4hhEMhaZtT88ybPcwN0mHXXlzMfdI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX6cg2u4udkcvl
 nhiSjnvJEXWT03OPioroJ7aQfZvtcfLYSVQ0/ZRpxpw4nIGQvnwU+qBt7d6xogI6U+eJAs4oqjY
 aTlf7lO6ATYXlzrWGDor//x9UI9jW80D5o7523sxnIy4Y2ei2Qzm6UCcR0SrbKsUjIslMcVeN6G
 QAelXbebbPsovXYtpd2jBD8CUle7O4p8JRNRvevtIqCVlw8tOvucWLXxd2ZBg4fAwfi1QGSjXIL
 fFN41AL717GFdAYy+gnWq5XGt+FJvTP3xM6cKI8dFPbL+js7d5W24eiZBf9ESbmPIOj7YbwidLw
 9FeoqzQbgenvy42TBUNEkAphudvP0VIGuSpzUAGZdWYxj8tJ4kATvqqscbtQOkMCvwWmKED93E4
 rkg9+AqhpmYjnND04dAV0N4/pA/6xX//0SLM0RFXQvcxzXHl56HSadabfFct30edfY7CoJY6VK0
 ny/LJubljHspsgm1kxw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2261c8 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=-fDpiLDfHT6FIZDXnaYA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160039

On 12/15/26 7:51 PM, Dmitry Baryshkov wrote:
> The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
> the GCC node carries no power-domain link, so consumer votes on the
> GDSCs cannot be translated into VDDCX corner requests towards the RPM.
> 
> Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
> propagates the required performance state of any GDSC consumer up to
> the rail.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index f427c92eebb0..4c7a46e92d13 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
>  			#reset-cells = <1>;
>  			#power-domain-cells = <1>;
>  			reg = <0xfc400000 0x4000>;
> +			power-domains = <&rpmpd MSM8974_VDDCX>;

made sure to put it in the weirdest spot in the node not to
match any other file ;)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
