Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073547;
	b=OBy5QQEfMEJ1Wk0BdZWoOC2Ib6hF07tJ94VdZVXTNHIyiXnQCaFbIe57qRCofUfKavAL
	 mZQiGLdgDVWzpzFJPoNeeYgWcy1CRvi8MCPyEfyMuwqD+usKWczmI8sCAPXgjA/wlUZhA
	 ld2fxz0fQUrKCJ0+ud451G0jG+d+jdZxm1OIvvUVqn0RJoz2FBD938iKs2qWQZ33NCjMq
	 3ZCO0sUEJqZNWaNONcL2MX+i8VOA8HfTVFaz543WT+C4S6VMcDdBP3ZGyZosIkFFD2VKu
	 yqniC/cVtBIjKSa4jGr/K7TJIKDVgrGTUFCsr8mqZeIMBkyN2U6vfGN19rUi9zLDJDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073547;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=;
	b=tFxtkVxPeLPg+fT9CYKZ0FOehPWq7FiI53v6NSDfodnXAS70lMZ0O+Mbr3WnrDOp/Gix
	 3eIGBPudqERFfJZOtNiBteykWM9CMRWx0m5n5jyEIBJziaC2z/MxGOXpmHNAx/juWPqql
	 +bcKzB1auQ1Xbnfhvm0RScANxYkAePzgnvwkoXJzhNmW58/ug/kbbImgN+FFH7c9azzr9
	 BFau+GEu9A63Na3GmrvdmELxNylWXGorohRI9alkFoaEFNDxcxtfygDjCVywsbBQnnknx
	 KBMs4QL6vwz/YPVDGp+ExcEEVM/qAv+E/9dMSq1jNbfP0/+3Hnbip50MXIHo6kM+mOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfydC4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A18606A32A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcfydC4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 512311F00934
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073546;
	bh=1DNEsIMCCUiqzTuqPnZMpE12ccJubPPU8CxpHo52oFo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lcfydC4dfz2Fqb0RIGiCqyijUzcUZuXLeuNhT3ncjzMN9j2dD/GuSRAouvoZBGfTv
	 JUYn6IQpeLaFR9HUNIENy7GBdozuimpv56QAmorUDLw1vJrlmRxoaapQzKoDHIzgwF
	 NlU4jfFAR2lF1XtAeD6T1FS5K45ROALC4elYzju7wj8034Pc2JJExqFsiaMm2B81mV
	 AU2W8T7WeQuR2QWkBttpp6js+KklqKTSy8CzWQIEEQ0KbIQpgfQoTPuI3hwYm/mIeH
	 s1jr14xQ7PGej4OjMdurgU5J/rHJO8SULUzaQvkGFFKqqkhZixK9SGqSL8Fc3WwEcA
	 m0QySIAozfmDw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14f3dab09so5387136e87.0
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 13:19:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEnXTJMGiTKhGT1lkhs3RzP8+AkTDmkosqr771SbpVNd95kQ4D3wEgwMx5RZaoFZr2747rjKlHnl/AP@vger.kernel.org
X-Gm-Message-State: APuU4Z+V8CITMa1Yttscjc8tptFao/tq95Bbph33RHSlDeo2JfWZqAT4
	BV1wE79+KSKk2BCPeJgCIpRkhk2+QajeRpGO2CULbbtHT1b/iuENBdh2Y0z9dBY98hKmXIA6JgO
	thAFrMFi7X1EVMNN9BFdZlgNL7SaZ26E=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr4410575e87.63.1796073545090; Mon, 30 Nov 2026
 13:19:05 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110094339.749110-1-zhengping.zhang@airoha.com>
 <695991a0-ae67-4ce0-9b92-f191ae97a468@iopsys.eu> <CAD++jL=_q3SWsh6AW6PLOC=h-z-h-N8AcC8SRCPVKsbzEPktfg@mail.gmail.com>
 <av_rHJ5W-mq3UAZ3@mediatek.com>
In-Reply-To: <av_rHJ5W-mq3UAZ3@mediatek.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:18:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
X-Gm-Features: Aa3M54pl1ovwhkQCjpXC8zG_GsWMv_zIw_MwExYHWUmzHmBdKT7JHmo_s_U3TM4
Message-ID: <CAD++jL=RtUDro-BMUfpi3pz8GqDL6_MQ3ZOUxw4_973AyHacYg@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: airoha: configure GPIO muxes explicitly
 and fix pad mappings
To: Zhengping Zhang <zhengping.zhang@airoha.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, lorenzo@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, brgl@kernel.org, naseefkm@gmail.com, 
	benjamin.larsson@genexis.eu, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, lei.dong@airoha.com, ansuelsmth@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 7:39=E2=80=AFAM Zhengping Zhang
<zhengping.zhang@airoha.com> wrote:

> Thanks for the feedback. I investigated the formatting issues on my
> side, but have not yet been able to reproduce the problem.

Maybe something transient. Ignore it, fix the issues found by
Sashiko and others and repost the series. If b4 can work with
the series then so can I.

Yours,
Linus Walleij
