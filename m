Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422223;
	b=EhzsccurnJc+/mY6ATnzzONBKGOUScV04qHXlaF+QWpdxDDIl0gcYF5kBsBBWdeRVwO6
	 OnfGoBD2NigAULjaT7g8FXhaRrNVBRSvVXzyui6P91OkU4va6BDymWlwLjHP9cgvTRA8R
	 x2jNh6K9crwot8RBonBjxnXE8iD/nM+5Ep9t54xsPMSx0EAJ1W/ga9oYnXnEWm5CBJ41v
	 S8xZnPoaxAN/tjd+CdlMde0/VWhE3o+5cnC7my3Hq+/8KLrTCTC/NwZq9FuXkti3JGUd4
	 oMEnqWKsR2yG3eBmyk3VO/UG0O2l/J6DWxZCtC3ha2n6O5dcqLYzXWgGqY7p59uWcDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
	b=uvTxuOAkAQNoDGEAmIJB/EAqi4fLzfhAsrGF1s23LStu4meis13JJtRq9tSjTeZ+YQhV
	 yq2gIjwGdM44PwW/dQJQ9Vs/bXEs4LXvAvrU160B0WOKfH6pObzL8Sf/hlT5yWP5tYorN
	 upDaXa+H5V5960mk0BPv7XJfUxhIcXbKImYtOH85C2Uvsmoj64RbJkO/UJDL9AHdoo/MT
	 va80Hon1F8TFysC2/cFPq3a42OEr1iDUcO6EOo6htQNkBmb144oFNV2d/wK7Hmphoftsw
	 e7VldTPTeVoDz+MesfsA0stTnjChbzNlSq7AXHg6m2PqrkAN6veYgS3Fb3z+CLv7ccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19DA606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFwN2331046
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:57:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j1zD4icXl4ZScW561tMJ7fsF
	03LKBkTDUlaGEPrgHOk=; b=EybGNdTIcMaybZNbY+SP1ryb1PnNQ72IAuDKVIKO
	ckIuNyoGwtU2DMoNdVNh0YcpLCqaswdGgI+ejfDHdvW3KMfuzjlRVB518EuL6Ksx
	9trdUMh1K/33GsfVlTaLHPOlBgIFPJnrdZS7rOgfeAauajn39LvGtio9Os+eq312
	xCwikvOX+YIEuPIKEcVG5ZRg12gsCbqgQQ2PO4Ob45I8yEi1s7Pm7ua3gArdQP61
	osL61N8Lu6+6JnUh/o/rlj+1km0J8dis1vtji12imAKOsknes4QkEdT3aMnJsZiT
	drlsx0Os72pVd8rGlnEghh5uXwr9DTj2INxHtv+RdqYY9w==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53mjw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 11:57:01 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so4748967c88.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 03:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422221; x=1798027021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=QQQT2yWHQDXQ3pRiqnPmn6HyGRmp4+w4C9OG+wLwHV6knFHFMTnzMSJUWSMrMO9bjt
         ljjXCSDkSTZw0YzKWj+D0AZ6RdwMLLsWxbDWYdaP9VpRkK3/rzNK2wrv5YTPPcYwszGc
         6to/+PikqPSJVfYArq4PHc1cd/69E5JfjAyzSBtwUvh8iR6wwF5NsRGCMBa1vt7xHCMM
         ZFBPGU4z4jTeD+Mr8TPJbNhs1GVp3FaQAly7iaN/0TV9vWRFoE6w/XjBduK27GkWFT3k
         xEbjjwUwzjefs4guCOx7Qsoj3jUM02eMOrMKYlK6vecKcVEcBygaVzEupTYqZ8IhCdRK
         eL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422221; x=1798027021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=tyAmm4165m3e+in1HZ7T2HM9mtopvZWvFqgumg2Oht7UZNzP9BW0XocyTdaEMQBz/c
         XcByLcf5YXmjHhpO14RpOlO/d0jOJ/+4E6MI3y6T4MB+sUsGJpZQxDrPC9LNgPUqRYxi
         IAEkyuuW231fBL9EF41+nNbU8p2JFdVvk1MHa0FrLIPTn4pJ9JltzLTWD2wb36OGa0Js
         hjXvYiNNXhZrM2y7Gv0UpGaFZF7fUaYgRtlIdCDD8YzCNmj1iuBOgj0HNRRIn2wYF2Xv
         AjFD0fBQXKNAGIjBz9G0LJdZXSmahEGSy34syFBKLPjTxcqLejhvoFgsLPD4uzWP/hec
         PPwQ==
X-Forwarded-Encrypted: i=1; AL+hErHrm0dWuZOVYP24A8yTuvYCsFosBypkQFQuCO3AghEuZQ0Gd0z2Glp8yIngFBEH4fRKgps5s4/UHuJg@vger.kernel.org
X-Gm-Message-State: AB4q+uG8IdpBQRhBytVeMNAbIoU3ZtbZLrC11Vy6GMxkbS2EJylWz/xM
	PEkGTUW0NnptgsRYylpX2g962CwkXbKhHocx3RlpOvJn3MhKmpZSP5ERiDiVvPUZurr+ltinVBU
	YQq/NKnO18lL0CXcxHzkc/tNLLoOviepk+mAWaCgpxzOzSTapMrK3A+s5o90k0T/r
X-Gm-Gg: AZFdTZdKVGo8manYJwk+QbLJXG8qFTZ8Yk58lH8A4BgefG/PUEM4URjJisvp+yBH3rv
	IPP/A9h+dQQr+uEFc8P/oHP0/Oo0etYTNh5GLxdRJxMeAivCIrfYGSDDZ9Z+0k7ENISSY9/jAeT
	4SxdLEK1oAKrPsAy8nXcuPhzgePwKN7ggf+XGuzAiBbV3MQHRNq1KHkuYuRvskZr6sSIvChhSzE
	ghJQzdUvCVbeZ2J6U5KVzSOrU2g8W+qs3qGQfQg+zCvIEtmGs9yAMzkH+UcUHvWqnaZ/mQdU0hi
	zb16+aCgivVwbvyFcPawjYC7Z27eAJ72pF/RoW0sSJDJDfDdxT+vrOTobthJ7BPtvzBeDpAGMyT
	LwoYZIXThSO0q8K/0lO1g+KEvJKXkMiOggA62sRXDfu5rlSQ2Yr8gmheLInpwpFSis/rL/wCx2M
	tVLESAw882SLJ1Uhsvhx4CZr6JQA==
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575905eec.32.1797422221161;
        Wed, 16 Dec 2026 03:57:01 -0800 (PST)
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575869eec.32.1797422220471;
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm1109163eec.2.2026.12.16.03.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Date: Wed, 16 Dec 2026 19:56:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Message-ID: <ayJ8hhKCP9bh-hI5@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
 <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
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
In-Reply-To: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
X-Proofpoint-GUID: w-ePZfMCkzwBFTenI42REyH9J0ayhlc9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0N9I2AewMHFT
 DCvVPKBiZ02FKa51VNfws6Vehh+7Acyo9ZFUMsr9X0SAMDORvzRiKjcdS5M0tIbFOoM2by2KowM
 mS4W3yxRCQHUKklUXCs8YLIdET3K7oE=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b227c8e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=yg_oRzpb5iRVfaXmZjEA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX1/zARMO1BSPw
 uSk2Zqqb+2FRYZFGfXYJ97s+m5bw+7eVbphCfEW6RewYuYz9PklGBCq1Tj8kr5TArjKuXBDqN46
 XueoXWYUrO+atu5nqgbvlyWqBjNj0XvFQvyipfgH9nGJaeVqPuZpko/oNb4QASttuawduv4MOxJ
 Z07kX1wWD4DtPMdi1+m2eW82Riyvf7rHGwE0B+yhz37zmJbMvNVqPhejRQnsxwGovO2atwUSMJs
 PZE+4bmYXC/zFfAi14Aw6a39UKad6gNRti9VnmAUlEkI0x/RL1nfEl/jMppj7ppSzwrqiejIUWk
 eSH7YLNR7RzVX8GdytujSZKyGy5vzf25U+HHSF0KVBo1wH+1ZWv536b3lQlVwwWc108Apw+jSQy
 uUiuXziR0kgAtaiXB2rYFaD0NVFk+Tv7N3NVTQKoqqbU3jTtaXl6Rsp4Bt8NnVtBfIZEaVVkxU7
 /PZ2HJNsBRw6ZYMzUFw==
X-Proofpoint-ORIG-GUID: w-ePZfMCkzwBFTenI42REyH9J0ayhlc9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Tue, Dec 15, 2026 at 01:01:12PM +0100, Konrad Dybcio wrote:
> On 12/14/26 2:17 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens when the ADSP restarts while the audio
> > blocks are idle. The driver never programs the pins again, so after an
> > ADSP restart every pin is left in its reset state: an input with a pull
> > down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> > the clock and data pins of both speaker SoundWire buses and drives the
> > SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> > attach again and playback stays silent.
> > 
> > Keep a copy of the values written to the pin configuration, pin value
> > and slew rate registers. On runtime resume, compare the configuration
> > registers of the programmed pins with the copy and, if they no longer
> > match, write all saved values back. Write the value registers before
> > the configuration registers, as lpi_config_set() does, so that outputs
> > don't glitch.
> > 
> > The consumers of the pin controller resume it through their device
> > links before they resume themselves, so the pins are restored before
> > the SoundWire controllers restart their links. Pins are not restored if
> > the LPASS is power collapsed while the pin controller is runtime active.
> > 
> > Initialize the lock before enabling runtime PM, since the resume
> > callback now takes it.
> > 
> > Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> > through the remoteproc sysfs interface while audio was idle.
> > 
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> > +{
> > +	unsigned int pin;
> > +	u32 val;
> > +
> > +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> > +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> > +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> > +			return true;
> > +	}
> 
> Hmm, this is a bit of a nuclear option.. But I suppose it should only
> take a couple dozen ns..

It's one read per programmed pin, 10 on the Slim 7x, and it stops at
the first mismatch, so shouldn't be a huge problem.

Shawn
