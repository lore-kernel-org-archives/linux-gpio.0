Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703236;
	b=OJbI2biV18iv8OLR/14IZ60bOyLgDOt6FSHLbZhGuO3UoYA4U2z+HUAwuNLqHZuSbbnk
	 ovHtnTIAFGfYhmk+8YalnVLG4C94DNFc3yzfDuX+YzgzK5HlGZ1kNMMP9sFYDb5mR32kH
	 CDHDdR9VQXiRxXUx8sFG4U09QggmtfNAvTK99RNa4lonxmcjeYgWPINDsq8mcdIjC+SEy
	 clx6H2UW9o+JWMlsPFRbJYbGPraUnsJtnXFVaa7248NpUCSnZQwNsBU8l2AFSkUMyxR/a
	 r0IxDgAYBQfS+cWNray2+hPUrzfHbgeeovIlVw9E67fiZQ5XPHVe+amdy10J6DpwFMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
	b=nNbobCpcFWsBBXx8Sz5Dr9Db5W/+71cvUHyC52Ck1GQbkbe8nyIPrf/d54Zh/wuU8lw2
	 arhKfx1qtHPjkiumIf7K4Do6F1HCjuMTuozn7fh5BToOyRNgfuPg7Qj+lGpnI9Jz9E8wU
	 giZ33UkqIo71Lw+XGTL4wN6IlZVT+OWe07yHuVcwoVsopFw6OnMqTaqvYAq8+HIITAM73
	 0Z1UWHqiINSxHRc0fEKkBrwUzHFbesdOf2l68vzQbuCRFpaauV/qJT7PnG2v74zYHVuRy
	 TVW9v3TUZ0zybg3LHjf1CFMbBamyOACOq42gmy46oClf0AwUpWotFmA9PL6wuso5RJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+tdxEB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLFtg+ZL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0B7606A684
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D0B7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+tdxEB4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLFtg+ZL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uIN82139927
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=iU/jXJX7Szd2GhZmBy29uUdY
	yz8NluzLlmPT+jUHAi0=; b=F+tdxEB4hhnTHHdk7rk8lMpqzXsz6jZRu/3VLWuu
	XUkLYX3g9KnU1AwVsvSQwzIya5qugoTs/7Coyrf4S0SlGO4SJwzNfHFQNhMXpnfK
	MkGly1wwNlNCXDO6m60WLr2kWr1FXypYKNO6pmOKmWpBdZDwguEpNWndeQyv8tKQ
	MZb7RairkpqpR08L0/G+pdyhvOwzPuYAQQa+NbUHZ8fthzOOtcP7srgcJbrq13Sg
	UzSYIrJxp3foivPbevKvMaeNRT842/Pbst8SZx+WQQgmw+LTD54ZGebL6lkU+Dk0
	X1EJKBwcYJYvH2zDVkz+ds/75REs3gkaSJCAneffzJkr/g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqrtqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:47:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7316bfdd6so76456925ad.3
        for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 23:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798703228; x=1799308028; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
        b=TLFtg+ZLrvVT2fHcIHP2mcXP2s1EGqL4epu1vGGlkisgoPgEwhRi9JE7SJIsZgP3su
         Tjy07l/Lw9F6qy1TFkn5ips2zvBLXGdXQOZEujQ0r3TNWFPrmsrh7v6JAxk/gtA2MWFb
         HpZ6FE8zCInMby1n3BiJtHjcXqQYmf8aeJNH7XBQvH/pJYi7MTfLstnEtuZrKAGIcpc2
         0ZdAIe6E2NKX4Bxvl3t+xYDJwmAkh7VCZXzSV+1QNiB9UcTY/E103Wgq5D7YdiouPAfv
         jw7SBVthRwRoPkqjeDJXapNDDUxL51QGLTt34xvyCQLbg11JARCRFx3XkJbSFPTXqk6S
         X44w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703228; x=1799308028;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
        b=TPIK4f5/YR/e49qEy1LBt17bJmdqm5JgvYM6IUAlGJpmZGpu33zhmxTTAx5ca9yK3U
         fcpnsIKXxv2eciP3TO0+TO46H6nYzdweX9ZlFZBE68E5tRHJrhcNPWV7VjFI11mmpCsw
         pvIxhQZeCFJ8jZfb3TtWyYAk8QnBM7I2BfffcEe42Qvje3iTgKZs6R28ObdJdBcSQQZa
         kU5qM5++pELBisJsvtl/Oagkk7Cc7dyJUbTJOjvem2RHIeVk4Xe+iwrNc7gnZd4nuN0P
         67J0jNi/NRi4ok+4zOamVXYpO64AFyo9Ap/LJ+ZsEl1lgAmEzwqsHOZRHrFahNJt2s0D
         3YYw==
X-Forwarded-Encrypted: i=1; AL+hErGCVktndPqxJZ6FLWx13Dsi7CRWkn3IOsM5GmvxE538RX5D/I9YAtsgIp9tJyxNf0Al892oHU7EiOlT@vger.kernel.org
X-Gm-Message-State: AB4q+uEAKjIlvrFDfVpmlihii88K7DPNPA8uFZSXVbgOq4eYO8vq4VLO
	6J9z9bvmSmEGgFiGy9b9pGf7eTH+/P+wcnjF5dUREl0Km+899sd47zyB1XltqPLDkBmAPzytS7v
	75YgpS9JSlmW3gveUOR91Em2qA4jplyBThKBi/SHzW2XfXv9qA8tcFWH+RuNyjjHz
X-Gm-Gg: AZFdTZfLgGNAh3k+1AYEP4zIykBmK0HJsIQrDtEGQwYZKnOw7ok3ZcE6H/UBpLLOu8M
	+Gmxi3KVOZJi1xlNY7QM6K8n/g/gp8AcaMnFA0Pco9xVtpKTkozE2GL4Gq35Aq+Aou0/qt79YXG
	EQIdraHi6OrWxYlt5SmofLty1IE19OrKpu12Plz/NWYFKD+fjK2986lXPJ3Fd8rV6kqhGjhNxFG
	c2Ti+oPnsPYhSFfqSq3jxIcD9TsurLbI9tCUSDk3BWRn9WX/xJSsMMq2QUYCViY834SaGDh7TfL
	cPvjsEV83JlNRSVodzSFOpLiZRQMRpRkNosKuQKpUamwJVdcE1K6fU8JrSCw7vDcODM/VoSzVre
	5WeYHWuK4UXdYOneMm6dygUEuBJB//VtPzwF06q3TovTsxPiBdrXFz9KUDT9JuhLZ1g6Puv3Nje
	WLIyXvnMiO+p11mXY88PNP9Vs=
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr238838675ad.42.1798703228079;
        Wed, 30 Dec 2026 23:47:08 -0800 (PST)
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr238838445ad.42.1798703227554;
        Wed, 30 Dec 2026 23:47:07 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm166117335ad.47.2026.12.30.23.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:07 -0800 (PST)
Date: Thu, 31 Dec 2026 15:47:01 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Message-ID: <azYIdWo-l4U7beu-@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
 <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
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
In-Reply-To: <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
X-Proofpoint-GUID: 9FsFpOHAcyS3nDf8dFYaV4J_Hc-tCFf6
X-Proofpoint-ORIG-GUID: 9FsFpOHAcyS3nDf8dFYaV4J_Hc-tCFf6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMCBTYWx0ZWRfX9xeYLnqk5hnp
 u5us92d2bUBh+lmolFh3OHCv3pAMWh9UqC41IL/vqNSDq8hpkNQJNNW/UwJmshHAsT5MQPxPzb+
 Bi0XUZ2Xh/qZ1+/DIEfGRGTp5vEWOzA=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b36087c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=OwtPhaJV3-HZa36DDScA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMCBTYWx0ZWRfX5nfkYHMPTn0q
 ZC26nKKbgyg4vCEol92nVhgN8rErx8ikWYY+DEgQSa6PR+Jf7OmkfNs5SkcN+H5t/mluF3GYc1s
 Sd6a8xZQFCA47cLXJTAA1BZKZWSGOW5Ov079XqXsrOL6g+F2QeFMwGLQKLNAtFrQAPVyz/B29J5
 nlnHHDMbnnZnVMP9RtQOGJNSdH36Lt9E4NbgCdnHQBIRiMGHdumfSrXn/l6pM2pNdUHaNBRkLIO
 OcnS/zHLIETEHvzHaHTX7i2jmuakcSMNFvIAh0Dqd+PHaHRWcwFb93Xj5zBdi1JD3RApSorqZue
 rRMhqG5sVKC5tTmRu+YnRvE2kUlZkhq1Vh/K3J9g5gtWLOF1R5v99JojtvA2ayMdT19Hs0/r8iP
 EMjC22i9KFHeuofPQFYtRu0MYe8+H1z2fGFHL8OoW3snJvKRt9lW0JZ9WM7PsD/Nz7rUvrwowi6
 esnqkcX8y8KgifpHujg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310030

On Mon, Dec 21, 2026 at 02:18:09PM +0100, Konrad Dybcio wrote:
> On 12/16/26 2:16 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens whenever the audio DSP is stopped or
> > restarted, whether audio is playing or not. The driver never programs
> > the pins again, so after an ADSP restart every pin is left in its reset
> > state: an input with a pull down, muxed to function 0. On the Lenovo
> > Yoga Slim 7x, this disconnects the clock and data pins of both speaker
> > SoundWire buses and drives the SD_N lines of the four WSA884x amplifiers
> > low. The amplifiers never attach again and playback stays silent.
> > 
> > Keep a copy of the values written to the pin configuration, pin value
> > and slew rate registers, and write them back when the registers no
> > longer match the copy. Write the value registers before the
> > configuration registers, as lpi_config_set() does, so that outputs
> > don't glitch. Also keep the value of a pin that lpi_gpio_set_mux()
> > leaves driving as it was without writing it. The separate slew rate
> > registers are shared between pins, so only compare and restore the
> > fields set through this driver.
> > 
> > Check this on runtime resume. The consumers of the pin controller resume
> > it through their device links before they resume themselves, so the
> > pins are restored before the SoundWire controllers restart their links.
> > A pin controller that stays runtime active across an ADSP restart, as
> > during playback, isn't resumed, so also register for the LPASS SSR
> > notifications and check an active pin controller once the DSP is back.
> > The pin registers stay accessible while the DSP is down, they only lose
> > their contents.
> > 
> > Since the runtime resume callback now takes the lock, initialize it
> > with devm_mutex_init() before enabling runtime PM, so that it stays
> > valid until devres has disabled runtime PM.
> > 
> > Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> > through the remoteproc sysfs interface during playback and while audio
> > was idle.
> > 
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> > Changes in v2:
> 
> Sashiko still has a couple of grumpy points

Indeed! I will address with v3.

Shawn
