Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963634;
	b=f70uvoVraEpfqR4bSzHFq250aqACo7k5X54B2hHbfR/aeZEGVKz+SUpRMNRtm90JGiTz
	 ZKbWy7vBVDVLJCA7O8Jj/EAby3C9tUxVDVhx+MVt+h9Jtv3T/h4ymdQ7DZzaQ1f6ZJil1
	 2Pgd22zV1Lh/Xt5kmVam5W8LNUBFtSn1TvNrsaCXw/6q6Jt1bV3jC/nyIeGvAV7YSWPDS
	 Ou1RzuzRojYiEzhKBTnM3xmm4VzjDBCLiFMTQKfz3OGenfORwpxvV+ya5DzQw20VlXDQB
	 j19IWxP7IOKdzVEpCWVojcml1EQyYu3cW87n3hGQTC4LHHp8iXALHMaCKFWu7hOHVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963634;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:X-Lms-Return-Path:
	 In-Reply-To:Content-Transfer-Encoding:Message-Id:Subject:References:
	 From:Mime-Version:Content-Type:Date:To:Cc;
	bh=IENb+S67zFkZqk/L0Y1anPdYg9pZwvy+uxWKtkIDkg0=;
	b=tmgii+GvqyTm49CcdgEudZuAyklNu0ibDCVkOW3s5aEQT8OaB9HDsq8hAS2sWVetepmv
	 BCboFUhVz5//xn62qAsdqO7MypeFgHFUK2E1qV5EebKPMqcaRmeT2cZcOkGk6HG0kohUJ
	 hIt/0lyKLP1xwzvcqJMRfDIve5POt5H56Mb0MfLZUg/W94mD4OL/EH7W7GDe+vPJJPYBn
	 KqkdfEdlqXsX24xROUZgOpsP4uQj96g4szrCMkXU3aif+3BgKIDIjcVQ7kvLQXTFgrDFQ
	 OiFkW55LW2ZhAjCuIv1/KzdrVUMppJKfaTVKFbswe5SmSRRxPfAyFQt+a1J3gcyouXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4C0606A31D;
	Fri, 11 Dec 2026 04:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08805442|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00562844-0.000858275-0.993513;FP=17293783804716393843|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kLLFLMt_1796963622;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kLLFLMt_1796963622 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 12:33:43 +0800
X-Lms-Return-Path: <lba+16b1b7d24+3c9366+dragonzap.com+wangxiaolei01@kaihong.com>
In-Reply-To: <CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.8b667295.0d65.46a0.a268.f3f759593c02@feishu.cn>
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and RIO regmaps
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com> <20261210085905.3478639-2-wangxiaolei01@kaihong.com> <sashiko-outbox-260622@kernel.org>
	<CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:33:40 +0800
To: "linusw" <linusw@kernel.org>, 
	"florian.fainelli" <florian.fainelli@broadcom.com>, 
	"daniel" <daniel@dragonzap.com>, "andrea.porta" <andrea.porta@suse.com>, 
	"iivanov" <iivanov@suse.de>, "phil" <phil@raspberrypi.com>
Cc: "sashiko-reviews" <sashiko-reviews@lists.linux.dev>, 
	"linux-gpio" <linux-gpio@vger.kernel.org>, 
	"linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>, 
	"linux-kernel" <linux-kernel@vger.kernel.org>

Hi Linus,
Thank you for reminding me.

> From: "Linus Walleij"<linusw@kernel.org>
> Date:=C2=A0 Thu, Dec 10, 2026, 20:59
> Subject:=C2=A0 Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the=
 GPIO and RIO regmaps
> To: <sashiko-reviews@lists.linux.dev>
> Cc: "Xiaolei Wang"<wangxiaolei01@kaihong.com>, <linux-gpio@vger.kernel.or=
g>
> On Thu, Dec 10, 2026 at 10:09=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>=C2=A0
> > - [High] pinctrl: rp1: pads regmap omits use_raw_spinlock on atomic GPI=
O
> > =C2=A0 paths
>=C2=A0
> Address this comment in a reply or send a new version fixing it
> so I know what to do with the patches.

https://lore.kernel.org/all/sashiko-outbox-260622@kernel.org/

Sashiko is right. Such a theoretical path does indeed exist, and since
rp1_gpio_chip declares .can_sleep =3D false, I'll add it in the next versio=
n
unless anyone objects.=F0=9F=98=8A

Thanks
Xiaolei
>=C2=A0
> Yours,
> Linus Walleij
>=C2=A0
