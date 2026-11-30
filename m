Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002143;
	b=OOipd0OkIb5DiC4OOCHt3rF+2f2jpuSssKYNvzxeFZETRqoDPAFlOSQ9JLhc+oRLQ50N
	 zk238eRU/1skp8pb+i0HCKPyKz7aO8R5kSQ9eaPqbUVdHCOIkOW+6EPPe7+W+qRjV+/0Z
	 b2iIH4YCmaIJnvQ3zketnUL+UfzmAhkZYtF6FUm0x8ENiNdpHTc3D1nqJkZPZ9kJjHMjj
	 OWM8EkaaHAcba1h2LKhW+s5rBWyIhBJjYzVefjT+wX9sTJoKTFRSjqUU8SXw3JTjuIRAF
	 /m5onNqgre7gjpCb/UrPsZLHOTkesm7kowXo45WOfs1nPTbmpHqegbuBqJMk+1ZRKDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002143;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Content-Type:Message-Id:Cc:
	 Subject:From:X-Lms-Return-Path:Content-Transfer-Encoding:Date:To:
	 Mime-Version:In-Reply-To:References;
	bh=KJNck3LvGpxNPVzCzo7Z14roP0LKq1TA3aIn7f9jMeA=;
	b=SVosPCgs55/OhWdUAAVJDI/KSnGhQHauyezmLzS5CH260N55D8cmEIESOa0RGP/be0Hl
	 DganNJ91BMO9DudGsjpPF9TR12EG1CmtXGcRf3TluBLJEdi0p5I10Hgj4hNTRPE7CcgiF
	 GvXgAbh9wW7zJl30diYd4tQep0tD67nKl9PNzDLgHu0poIs/uJ4krwAKa1a54X1gxoGaR
	 KcBBeybReELLz4PPLkbXAVG5lb/XzSPaKGz7jhDgYMBO00Py9B/fQKuA+EQh/a73X9ce9
	 a/hlw/nNq/mhMiHJku4lzPCayXhP5/sYcc8ZrfxIUBcjblsGdupMlwO7JYjkTLAVoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.194
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com [115.124.28.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583E0606A33B
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 01:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583E0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1404464|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00156472-0.000309474-0.998126;FP=5578541903999952802|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kCt.wjJ_1796002131;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kCt.wjJ_1796002131 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 09:28:51 +0800
Content-Type: text/plain; charset=UTF-8
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.e8382578.253e.4a60.8b71.c6dcd2f9e561@feishu.cn>
Cc: <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup
From: =?utf-8?q?=E7=8E=8B=E5=AD=9D=E9=9B=B7?= <wangxiaolei01@kaihong.com>
X-Lms-Return-Path: <lba+16b0cd151+a55aac+lists.linux.dev+wangxiaolei01@kaihong.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 09:28:48 +0800
To: <sashiko-reviews@lists.linux.dev>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <sashiko-outbox-234717@kernel.org>
References: <20261126035420.1836760-1-wangxiaolei01@kaihong.com> <20261126035420.1836760-3-wangxiaolei01@kaihong.com>
	<sashiko-outbox-234717@kernel.org>


> From: sashiko-bot@kernel.org
> Date:=C2=A0 Thu, Nov 26, 2026, 12:02
> Subject:=C2=A0 Re: [PATCH 2/2] pinctrl: rp1: use pinctrl_utils_free_map()=
 for map cleanup
> To: "Xiaolei Wang"<wangxiaolei01@kaihong.com>
> Cc: <linux-gpio@vger.kernel.org>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] pinctrl: rp1: missing Fixes trailer for CONFIGS_GROUP map config
> =C2=A0 leak
> --
>=C2=A0
> commit 1a3cbb21b3f3fd0731c811def787e2db607e8aeb
> Author: Xiaolei Wang <wangxiaolei01@kaihong.com>
>=C2=A0
> > pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup
> >
> > The rp1 driver open-codes a dt_free_map callback that frees the config
> > arrays of pinctrl maps and the map array itself. =C2=A0This duplicates
> > pinctrl_utils_free_map(), which the pinctrl core already provides for
> > exactly this purpose.
> >
> > The local copy only handles CONFIGS_PIN maps. =C2=A0Because the driver =
can
> > delegate map creation to the generic pinconf DT parser, CONFIGS_GROUP
> > maps may also be produced, and their config arrays would be leaked by
> > the open-coded version. =C2=A0The core helper handles both types, so us=
ing
> > it removes the duplicate code and closes that leak at the same time.
> >
> > Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
>=C2=A0
> [Severity: Low]
> Since this fixes a memory leak of PIN_MAP_TYPE_CONFIGS_GROUP config
> arrays, should it include a Fixes tag?
>=C2=A0
> =C2=A0 Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinm=
ux/pinconf support")
Agreed, it will be fixed in v2.
Thanks
Xiaolei
>=C2=A0
> --=C2=A0
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261126035420.18=
36760-1-wangxiaolei01@kaihong.com?part=3D2
>=C2=A0
