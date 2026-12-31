Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688018;
	b=bKic0eNiGN1voJKnZEClCnKHoMu0AQBWQ7+5crYL6zHa0gswIoM+knQeEVj/zt9peKC8
	 EO5qGRCzIGs5XSnTWbniYkxsONxY4HTcUn1LUq6sf6cs75s7JmJS8j8ixyEXdcjXPO+J+
	 jhG4V5cdO8S4m0oLv/SmY829Ymq8cORVzVBZ9r7gApz+0tnv2acCIgfINNEauvugZVDFy
	 ZXLIj0Lz90BdUdY//ExuUCA9R4boGusVSWkRJV6hskwJ58GWB4Uw65qjMqd7YGE9W02Kb
	 8g0nDC74OWxdODS9cZq1qpQ5/rKXWJFa0YNfrVLHmZStYY7NWFZ7MA+YH8+yYbF2Mwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
	b=vr5g/4Pp5J4VNSl3mPimQCbZwkD65vfbLC7zIKWkkcr0HTaUPfYg0w5GJeXXao2fv7pp
	 cU6jQ8W4SiyHQ5r6NwKR++j9SfJYDhef3Kq2T0GAZ9l+UC0yC4Ne6fpFfHLUkgg01kZ4H
	 EGv7B96RUi3mKGBXMVJeuENjZWUCwNSpUROZ+Nq+OhgV7oswemSY4sY0wqFPaLuHD3arI
	 JqvSQ1KsBhR4PCMQkUb22s2AQJJP3csxjGZF3u0c9u+AL+EC7zQa5a0yJi7CYmHd9hk/C
	 PcaxaieuNTgDmdBaxPSH4CN6L9kXIwBp4SrdVu9XxBqlgzWJuTE7Wt3XV2SgrEbq24w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D70606A685
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 03:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D70606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV272dC400983
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 03:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DHA6bCHPwqVE0N4zarZs2p7H
	2eNg/7siuFihHzVo8Fk=; b=BXxRc9NaL7N6i0GfUBOumAP2c5P6boszGEl9llTG
	2tOqBKrN2ReBHyvhJlYdtYWH3J0wfNWmTyQkm+ttGaZejbrlfN73jtKWqmwujnHM
	4pCne/pbyTOpos8WpKBXTZYpSMcdxWEP5n+VQ0JX6TeDTnmahYO5RzJSqJLOs9sv
	8XE2IzEKQWln24MYoSadyV3fZC9VDHL0VXclqEIa2le9ic9LYTpnPs/1c9tq3asY
	+VBt/fc5q38dHiQD5ysR51InEu092LSAuhotBeeEizTc/P4RIJHPrqYhIC8Uw0SI
	Tftp922iXdq8QL/64a0N9fYQa6ykqxgRDqndTQ9FjW4+Wg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5jrse-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 03:33:36 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f238eedbceso6384629b3a.2
        for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798688016; x=1799292816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=Iem+cn215/LrCGbBen0rWsknOp4VveYlO6QIWNA0eXkL2ti+u5g60Otft1/h6GbBot
         KrPQDCs2RItZJPVcA1rWSSV7FZLHYABUZOzA6Pz3LOq3rxgNPAxv1nVKgfHTtD3BxaRr
         StLnL/gGovkAkY5uPD8eG2W2MruK5HOiJoM52Ecq3aWI4GGifFz1U9xQkaULFAPCtKrC
         gefiuGHUOIidGtN1gLtu6y6367WClInww9lmYK6Sz+gH5WywE8kJAcTd+rQ3fHLL3/pS
         eumNJ3Mv6sJZ+mtkKnM3nMVJBHPLelnzdjA1Qc4/Hfcfq3e+RQXSY0CJoH+keENQkupf
         ux1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688016; x=1799292816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=ytNATcmdS0RRfT7AvkhiSEq1wFp//MA2T0O1K9I9umcdPPwzlrp+EIYlNCOJAYlmai
         JuFdqckJ/DC8YhMbdCf/kX4QwSTIZM2HICxWBN2ISkNR39huCy6nsKKWRSv3S6kStUqc
         PRhBkYXfeD9fnmLQA5PE3XkfCoD0KDDNjIM+TUZOaG/bTYRkEbVgfw/fu45xD/2pJbh4
         UriSgj1GpzWWgPtnEplR81YfkWvoobBZDVG9aMDJKWGPpZoKY+jDavKOkSWsP5k2aIsg
         efn2IpmzOmG6w2lttShuPORfXdw0oTliaIeYg66DCtCK0MP6SH2utJ72ft/zNxu8trWr
         5+Cg==
X-Forwarded-Encrypted: i=1; AL+hErGwaddD907pdy/cUTJgxYsObON1U/iLrFpiuw3PXE7NhYP61WLDQ8kaX9wPntX+Oh/2GjNtzIvO6R/p@vger.kernel.org
X-Gm-Message-State: AB4q+uEOd57F7/zLcLkkhcbpXSWAHUSmmOrKAjCM+y0yA5VTh8FyvGzo
	xvIPpNrXtiayf5c4UqXju3RMHV89VMUyniOXMTygXO/UgTAW7ToiyiVU3DAKVFQ4EIQaJvwS/Vc
	KVmvRNyvPOmWei2JD0zRQmmQWBGTGJEI4/9MbZnHJkgX9KM8pQ2dcFxu2SLue4puh
X-Gm-Gg: AZFdTZe4BQNt5UZ+Hpn5lRyWx6u7IoOoTDjnZsuVmRQHH0DBOU6cj9Lc3HfrryRLyZI
	bKSYQLEmdO2YAz7Q38z17JWLQSTbGb380YlIpD45GjhXZAjlA0/B+oyCG9+Ky6ZA5vqQfNngh3L
	xkGAbX8xKKDKBsjapgFu6zYhb5Hd7l9jjhvM5OpQ8lnlJbgK1M+O/jHYTCNcIXGpr+GRpBofdp2
	/WltP0mrfB37qGvbLCTvFwNALdNbcS975uytw3mRQldb+248pnY/d1XwcvyfUYRA7LDJ5p7nFvY
	r3G30Aj1t6joSRyHog+LWYkFqNcoF0KHn+rQKNFhYbqJtZg3lA9Y0PkFaSYEGre+YQxLGOCA/3c
	iN45Ynp0Dc1lqXXXRRWUWYoYBys/g3pCTuznAIkFyLeDX75Lx9SnmVgSo4ov6l7Am6DZeIORUxH
	/PefmNmgHb28GvDeis1NbK
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614831b3a.39.1798688015936;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614817b3a.39.1798688015428;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm26084787b3a.22.2026.12.30.19.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Date: Thu, 31 Dec 2026 11:33:29 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azXNCdRRJDqwTEAu@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: SMYgDociZv31ZQl84TzS37X3nGPWYFNo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfXwHwrMCp3oPv0
 khnl9ao81WojfokIey9V6+TPKEBUFh4kD0xuWte+tc/sQkG2IMsWkOfPP75usB2x9mDDI6036JU
 dWL+g0xqc9Grb+3m6X3qpYohk27utuo=
X-Proofpoint-ORIG-GUID: SMYgDociZv31ZQl84TzS37X3nGPWYFNo
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b35cd10 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PSaftAtngRhjnNTBEN0A:9 a=CjuIK1q_8ugA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfX+ZmlYewM1ePw
 ijkDVHRQJOp240eYDTLCyyJZ5Y89JhoNNVY/WXHqn/UMZ4ArWhJScpmCV2jMGmeEvxUV0Y/wBMc
 g40Uii4UkWL7+MOcOmyMK8k/QjmADWCDkqFuWelHT9VC5UMi6fihMo+liaoXMFpoMZUblu9NGQE
 LZAblp0vzL0YiiA+HDrn1XkgB9+DE4BvF12G8cJVBaOS+zHb6+M4eD5YjPIffsxYPqRbOiae4/F
 7Tvf7BNoau8J/Kf7Kr/r8tRC1+Fjh8AmZ+wCtmC6GbbbgKkdFeG7O6eN0L5ivLIuFttFb0ijRJn
 N08WjJgNjSiFBInpzOmc478H5ib5XXJA/vvWf4Pso09Tyi7AFTVyNHNUG8PyWW/IFetHBocfAj6
 3QGimTGDpL8vHi6pPdQbTOa/m9BKz3Fb5AD+SaOEPHR5SElg8ssY/paGYRb/vv1e0hJdizfv3VV
 TV4iHpW6r2wbe85Pxjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310013

On Thu, Dec 17, 2026 at 11:45:27AM +0800, Shawn Guo wrote:
> Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
> framework for runtime PM"), the pin controller drops its LPASS clock
> votes whenever it is runtime idle. Its consumers being idle doesn't mean
> that its pins aren't needed: an idle SoundWire controller stops its bus
> clock, but expects the peripherals on the bus to keep their state.
> 
> On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
> data lines of the four WSA884x amplifiers are LPI pins. Once the pin
> controller has runtime suspended, the amplifiers are found reset at the
> next clock stop exit, with their device numbers lost. Enumerating them
> again doesn't always succeed, and when it fails, the speakers stay
> silent until the next reboot. Keeping the pin controller runtime active
> avoids this.
> 
> Hold a runtime PM reference from when a pin is first muxed or configured
> until the driver is removed, so that a board using LPI pins keeps the
> votes as it did before that commit, while one that doesn't use them
> can still drop them. System sleep still forces the pin controller to
> suspend.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # v7.2+
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I will send v2 to address Sashiko's comments.

Shawn
