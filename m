Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416212;
	b=irjpU+qUkqXA1Y6ci0hveaqnqmx6ORHwjQPUqtq0TqyXmrM+oRPsqr0ZyemrjGMzEOQz
	 leR24sw4x0EM7ZRgzftyDgKoT6EEiTUi+zsEO2EblJk65eD9Budwq5UvEAlMDwnzJ57P1
	 E5BOk5SOef9wVWX2LrYzWV8IAP7MMa9vHLoIbfmr/YOZxH22WwXRxHmFKB14uf6ZFP+Rf
	 BCYKYoRUwdCsqKtAXcqqjKft19UXjtnouBL9wgcCjxdiPz3q5kxBywMzFOLaecJ2QPvlt
	 IqrcRT6bqAYmohnLflr9MoamBuiwOzf3o5qmKBZ6SKdoeWxlJDBrg3rjLSyCgBbZJRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KHSEOnVl05Ux133EoagDzUtZZh32NqpTJwtc+kOpHKQ=;
	b=KXj01AjFbdg9+eo0fBn5tScWzqEhCpCHVHdTVU4Ue07q/eyjGo761ZoC/fWPJPgY6QYs
	 7oWhc+le6CnQ1m1j3iCZPyqAIctoe0nIKaOhCbhj1UO3fokhFG0f2swnaoGrd7abE1Ln1
	 JCsI/2Uo5GJMckZh8kbo8Iffhkq3jp6mSZI5J0vyhTkxHw6FtxQ4IO6Xzul435cjfh+lX
	 2lP+2FLrFR5d0RXYB+cx8xxevMTSImOU5GpWL8dUMF46tLfCBuLsLVKouSHjuydj7F0Lt
	 nqphGhDmMP1NIgH3stbnxpzZgFr2GtjkHzOVwnacJUHVGparVq7/Kfomnl8/le6TYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q9eJsSdQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AKUHbDVW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3865F606A32F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3865F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q9eJsSdQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AKUHbDVW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BE6r1559072
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:16:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KHSEOnVl05Ux133EoagDzUtZ
	Zh32NqpTJwtc+kOpHKQ=; b=Q9eJsSdQhOqFgHkpjjQic1mPifd0wYpjj5jRCD4i
	k/TZDTMm2vEdewIZiBCFhLhvOTVwLv+/HT93+UNPjCnMYeO+S5u3DeuPmOwMEPm/
	+VfrSMaLgDr3cMBfqC2g2XliRsgG8CWLCiUnF/61t4x9BVQJLM3D9cAUzhgy6Rjj
	LsDCAR2Oi6/As27BD3QJ+Kb7krWQLLaRLkPqMQtDTDauQ1/dct8w3SHbT4oGvCRT
	2PZyNFCjbaTniL7EfRalvBt7i9Mpvr3EVAuSA2mJ1/b1sp/EOxQDkWP6VenpLMFc
	fuLhneqk6B+denUe2e3a65Nsrv9snduaoQG05O/HbWyjYA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjhvhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:16:51 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2645250eec.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416210; x=1798021010; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KHSEOnVl05Ux133EoagDzUtZZh32NqpTJwtc+kOpHKQ=;
        b=AKUHbDVWUNipVyTi6WJRfAFeeQUwxYmtv1W9ODnhvIBhBvp7Wq5PQ82AULxCVoEWxy
         vaIibkl1OguMJq+E6BbS+BI/yUtVib6uq2/lco/aP0lDkCy2KRrnJ5p2QZv9AnjmwPzE
         JOdnUKgLVqwuz03KiBh3sQ3wtaVeBGHJ69gjvbwLYQ2dqX8TyQhbC4IAk1Y7n9OX2Yo2
         RFVafCnUzAxY5aIXyvu7DzT0zAW/DxOrzWSvA3l5OcvIlM/ZW2r71UjhnFwu6JeYFbDK
         alyL9sEESUyJy2yJVE46Axrep2saMWdyO0YOYQdSICp/0e+hV86HiS+dOzbW7wVpcpJ/
         H5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416210; x=1798021010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHSEOnVl05Ux133EoagDzUtZZh32NqpTJwtc+kOpHKQ=;
        b=cH7slK5TOfdxIlz/89PfpJLswCsr9Vf2FDP9CPJhk8OYjthkYCx6+y0uzy7A0UeFXH
         x0y53R1I6y6ZqOOT7E9hENPwELGm2SpYgLNoNeqDuAb1HdbGd5MSki1OlH/MZDOOy6Ez
         oQ7ydqSP9G3i88cVbTAziX+cVlEqhe8ZPSWuGaqTb87yICjxreKJtTAWGbG8W1q9ansY
         4j4G8DHE5ANh1kkv3gZnSxeTpNLFgVWk8iu2zcEX6DIdh0x/y5DMLTlRRhCNBqR2R+82
         NNirX23JHWQvnzxlJ8v9suAoVU2fLxWIbifhqWLwOQ7o8PzzJw0egyC6GWdD/tKqq+hJ
         Xasg==
X-Forwarded-Encrypted: i=1; AL+hErF1LtJCdOyVkhmhdBZy8kXzBH1EhrRHDsp0BhAodnYZ7uHux+fJQU2cmpU+BjlkRFrdBWh0pZBebOyQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEw2bPNseJ0qhbMLQuD9nm6ZtOKo+cVXAC8V10wmur5/DOdEV0j
	Fgsqzx3fEte05D1BGYcjmGlZ5Nn/xfLybnxUXzgMe8+JfyMR5L3c/IeONolMutou+fsumW89ARZ
	+mfrSQYhE9ltYc8w0DiT1hJNsyYUU7bgK58XYVmUxXXlbrPP1sNpAbkjpdUdzh1eVzDIsZ+Rb
X-Gm-Gg: AZFdTZcDiJMRzo8UO/K9BYJBEk8MTZWXlt/kewIgKgb28MqUYpZZH+6iBcz8NyXQVRH
	aLBe3H0N0C59yqU9ZEOQQa77peu/2o4KJlldcAyEBvTuAsB5b3NaHkib9rGD7vObmDFrrATcYfy
	hZBWi745AV0UA9mlW4hEbdI1OkNngCcEGFBSOaG51E+4cJcYMshNqaHe8kUW2QdMS55O1euMN70
	35QmaIubGnQ2Ig3VpSe/vk2TUQM4TXAZxZK+5bfdjjnn/2BFQxIUT5pSer3yk43VwmggCKLErZG
	0cKQcIFOOZxU1Tw+iwU0HP3BoeHAPwgbIgZlsn1xq6nK6QK3icoRVkZMSPZILc3TJjvaZGXFBmm
	9ILE7YWf0X7ZI0JtR9ziLVPXmPDQPBWAPKN2DTiJhxHspz4900t4xN1hsghwpKIMBH6zZKq0CNt
	E00Ta0VsMg9Yx37OIb/y9AAi1Z1g==
X-Received: by 2002:a05:7022:7f1a:b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b85a76225fmr2247876c88.30.1797416209542;
        Wed, 16 Dec 2026 02:16:49 -0800 (PST)
X-Received: by 2002:a05:7022:7f1a:b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b85a76225fmr2247849c88.30.1797416208923;
        Wed, 16 Dec 2026 02:16:48 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm10019407c88.5.2026.12.16.02.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:16:48 -0800 (PST)
Date: Wed, 16 Dec 2026 18:16:43 +0800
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
Message-ID: <ayJlC3v7SH6pLgn1@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
 <009c242c-d108-472e-8cd3-1007fd88d522@oss.qualcomm.com>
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
In-Reply-To: <009c242c-d108-472e-8cd3-1007fd88d522@oss.qualcomm.com>
X-Proofpoint-GUID: X7IyAKyU8gX6Z8Kcou_L5mL9ZdkVPU_o
X-Proofpoint-ORIG-GUID: X7IyAKyU8gX6Z8Kcou_L5mL9ZdkVPU_o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX+0dRRpNHe7ws
 WWhf3ttVNuRsXc8kdITwz4NT9EYIIzh9W4pH8bsinfT3qViK/zGQJBIK09qYhfb8JvVqX7JKj8c
 vXMIzxqau3+75i5PeafToMx4YVFGK2k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX7+8i37ZiH8Ca
 7GGjKfGRkUWtpTBNgFXGJYWiCNjSjlmvvNLtuuhuTlESeSI3EjBW5nQhKy6Ex/Nvog+RY02dD0d
 OqmO5cKbk1e6xEUqgEgMVs0qHxRlOU5oBzhj6sqKe52lmz4HiVlcol1EqwtMKnoSnO4p8NMxxp6
 UVnxC7v+cYu7M6rqFbie6nQkHv/QlHbaM20rDV+AfWDWUDtu4laxOEkKHHzxl6fVDUwXkaL5uq3
 w2gvkxoY5m20JnukOZNzSLayjHKE273Ma5DD3w+B4cO9vZaeDlbyIKSDMIFf0IbCEk8HarFP7gm
 KgX1mKcT/JAMP0er5fsyGwpstkE9zTgUb5P6FXOCIjfQyOfO+3bL1hzgQi6A0J4HlFiWWTfk7zC
 cFEqukp5fdtFhQNbUk+cA4ZIWOr8T/54MWM4UwZkk59I6tCalgalvcUvoja9jjTqQqAn/rceggC
 XI/KZGCrnNcVsP7+QbQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b226513 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=m7ewLvJQ0EmuEuJ9F80A:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On Tue, Dec 15, 2026 at 12:57:23PM +0100, Konrad Dybcio wrote:
> On 12/14/26 2:17 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens when the ADSP restarts while the audio
> > blocks are idle.
> 
> This is *very* specific - does it not happen if the ADSP restarts
> while audio is playing?

I just tested. It does happen too. With the ADSP stopped during playback,
all LPI pins read back in their reset state:

  gpio10..gpio16: in low func0 2mA pull down

But the pin controller stays runtime active across the restart then,
since its consumers keep it busy. It is never resumed, so this patch
never restores the pins, and the amplifiers stay unattached after the
ADSP is back.

I will send v2 that registers for the LPASS SSR notifications, check
and restore the pins of an active pin controller once the DSP is back.
Will drop the "while audio is idle" part from commit message.

Shawn
