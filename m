Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117768;
	b=muPrI01zIJ0nBnf2UxGEqobLeUgeJGc4CoXQMn8nM+i1kfe3v+5/MrMlga4YP13Ib8sA
	 NRgmk/4WibQ3iugoX9HMlLVC4pOOWCOQGnaj4ya1hJDIbkKktYMaJMf+uzXQjeanrzvaA
	 LxQ8bW17848rusrrM7Jazg77wjNvEQl17DiTD7Mb4/lBBSDeKXW7EuPScQetnSmBc9KLl
	 HkOctnxU6s/WI1UFu+exhQOu9avOek+q61F9orxmY0Fgw91WmrdGYZLPqEw3CSUeN+H88
	 rHihDMzJqFtLRKE9M/xwy1Z9WS0C/5lD0gHo7dmj1VJHvK2n8iHa0yjDllvWgKcwuhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117768;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MTK;
	bh=kEjpEBER09MT4nu6yfGMqVjx+/1NNEG4ojArkVjKOVk=;
	b=qYNdSRuNzXiv8TKvRbL4sfEYV2nbqTRFh37c7QW3ZMjqcNLyEfo8NrKVstG5WzHkbQRA
	 QIqOJIrDt0csuMpjf93BU3fYhS1dfczqIbHckB1blLzkE579R08qvx5iHPF6JCO71JQeJ
	 0BVU4v/7L5WHH5AnE1PUcYymTpR9r9esWWj5AcjfQF0pqCoimM4m2S971qoyC2MswlvOW
	 zSmUQqumdPc6Dw2dhj7ueVbl2/YtYra1MBRLOsgDMkhAmGcye5OlzFCFzAsY954csA72u
	 wV8kzUKVhTPhBhSbcldN8jFLn9vAhuPuHQr4J4gr4PC2VWCAM4j90Q3s4/LXpSoz3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SeTif4PP;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA748606A31A;
	Tue,  1 Dec 2026 09:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA748606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SeTif4PP
X-UUID: 9eda0504ed6a11f1b9cf3d4034dccee2-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:Subject:CC:To:From:Date; bh=kEjpEBER09MT4nu6yfGMqVjx+/1NNEG4ojArkVjKOVk=;
	b=SeTif4PPEGPHAohSW6ir6ztL92MJvaRUNFZ3YsOssVhwcLCG46suoXhQNWFaKCseesibzi2/lw6typ6Rcsgrsh+w7B8qEzxuL0JdfsmBLPRp4VPbrayOL2O21Rcu6SoG58XIR7+a+JDrS9J/K9q3pH8CjSfRAI33YWWb2Fxn9V4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:2e51f95a-7ce4-4b02-b47d-f129953d25e4,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:b0318ac,CLOUDID:cc359731-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|836|865|888|898,TC:-5,Content:
	0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9eda0504ed6a11f1b9cf3d4034dccee2-20261201
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <zhengping.zhang@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2066106761; Tue, 01 Dec 2026 17:36:01 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 17:36:00 +0800
Received: from mediatek.com (172.18.153.129) by mtkmbs11n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 1 Dec 2026 17:36:00 +0800
Date: Tue, 1 Dec 2026 17:36:01 +0800
From: Zhengping Zhang <zhengping.zhang@airoha.com>
To: Linus Walleij <linusw@kernel.org>
CC: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, <lorenzo@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<brgl@kernel.org>, <naseefkm@gmail.com>, <benjamin.larsson@genexis.eu>,
	<linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<lei.dong@airoha.com>, <ansuelsmth@gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: airoha: configure GPIO muxes explicitly
 and fix pad mappings
Message-ID: <aw6VAQ0PjrKOgsd3@mediatek.com>
References: <20261110094339.749110-1-zhengping.zhang@airoha.com>
 <695991a0-ae67-4ce0-9b92-f191ae97a468@iopsys.eu>
 <CAD++jL=_q3SWsh6AW6PLOC=h-z-h-N8AcC8SRCPVKsbzEPktfg@mail.gmail.com>
 <av_rHJ5W-mq3UAZ3@mediatek.com>
 <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
X-MTK: N

Thanks for the clarification. I will address the issues, and post v2 of
the series.

Thanks,
Zhengping

On Mon, Nov 30, 2026 at 10:18:52PM +0100, Linus Walleij wrote:
> On Fri, Nov 20, 2026 at 7:39 AM Zhengping Zhang
> <zhengping.zhang@airoha.com> wrote:
> 
> > Thanks for the feedback. I investigated the formatting issues on my
> > side, but have not yet been able to reproduce the problem.
> 
> Maybe something transient. Ignore it, fix the issues found by
> Sashiko and others and repost the series. If b4 can work with
> the series then so can I.
> 
> Yours,
> Linus Walleij
