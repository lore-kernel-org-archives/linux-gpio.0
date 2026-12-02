Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219273;
	b=eeuTDcJqnYqOaNOcYsQjSfZAwPaunVjMPxHNap9l7g8wcvZXuF/K3wipTEsm+sz/PYEC
	 Ezrm39/TFNdafXA9/x9iY+c5rLzixxpYNleI/B5LpOfdRcqNRXdY5t9Q5TeGw14AU+8ZW
	 OnyI1jPoSVSCH6T3cLVrT8IDlrxxmmPUwRqnsIOfIa/1CsvtIcfCEgwOX76roOudp/0Zf
	 WD6b8CfaQRmNDzQkJ+SLtUO4mgSVx7UGdRg4jaAl8gegEDFc6alsJtC/U/n38dmxBPB5v
	 lDps4DiBnHNrBlJwoia5R8qEw/naS3Ie2Fhsc8BRA+Z+8vhhKcBY3idMXqCEpv3NU+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219273;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IZUn6xKX4LUiLOAipGV4roggeuqvcX3g8sdii5LlaEw=;
	b=wYLD/FW6kx1ZjpeyCBUQ0hxWB8kSpqmQaLb0x35Zpl71LvnQB8/mdAkTtBWBS7mRgzhY
	 wEIPOQ8/Y9mtm8r2bND/nxRdM3g9ruSVcALqpri+C87OK//eM0LWzohcRtU+Ko88e7Exh
	 buMpcYlczpWkR3Kd16u4/nFw4fRYxkD7Yws3mrWBMlCLSQmu5oti7Mfdmt3W64FfBsIhq
	 /41zL9DMnuHo2o4O+OFk4+B76fHKV81EcIykJYtbU5qGFrDbi1EkCsb09CchWT0hkSQya
	 APScjNB1i9/BeAgxBTbsc1Ha46EKUY2pXSqwHVPUY1h3JrQQqeDK8YADm09Qup63Ibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRg49c4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DE1606A322
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 13:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRg49c4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924B81F0089F
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 13:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219272;
	bh=IZUn6xKX4LUiLOAipGV4roggeuqvcX3g8sdii5LlaEw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZRg49c4GOGzSCKWKzwWolGs7EKlvtF5SAbQdZ4xIOxHwGjHVo4pMT+hewHw8hq7nP
	 AKWI8b5iIpZJUhz5gCdISNVJB2ZXrgB21u6m9IQZx0BVhmiSRMygG3EUCMRoajm78d
	 BUjQRE0C65QEHBCtftW/2Rt6T+tcXNa3W59Rety2kf+WmFmY3uGB1KlpZZHj4vFJBj
	 +ka1nOW/8p06rxiWdK1ps48P+tOAt34X03POnl3vqNuIKwhhTFdPFyNSohby7r8yf+
	 4drlPs5ud35FMOQMJcyrqxAtNcqaR9XPdknnsFbJWl5P1ogxKN7fULI4QleIS/DlBr
	 z/HLk6hwYibNg==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5bccecba199so12574659e87.1
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 05:47:52 -0800 (PST)
X-Gm-Message-State: APuU4Z8d4lD5w/r+VO1mfUvVrtfRjYPaYZZpIIHlKQC+FVK3LvodKUZA
	Bv+Pxp8E1TZbPfkSag0rPkkfyYvRGCSJs+WjiupD6FTpTPeLPMYBPAYjlif+uKhYEd4vn5JjVHr
	/hHzcRnZe64t7nsIozNGemCn3DnkmaWA=
X-Received: by 2002:a05:6512:3f03:b0:5bf:e7af:8db6 with SMTP id
 2adb3069b0e04-5c1bc7c3b6bmr15546332e87.15.1796219271461; Wed, 02 Dec 2026
 05:47:51 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165751.2692571-1-sudeep.holla@kernel.org>
In-Reply-To: <20261201165751.2692571-1-sudeep.holla@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 14:47:39 +0100
X-Gmail-Original-Message-ID: <CAD++jLmfHeKkRzDddFQ-popPEBpdsXvdzX_ZY3YXUO1D4SPMdQ@mail.gmail.com>
X-Gm-Features: Aa3M54oGHQ7KoeWhi3FoLUYgrEXavb3lfGaszZ19H37LinS38jUppH8CrPu1LZg
Message-ID: <CAD++jLmfHeKkRzDddFQ-popPEBpdsXvdzX_ZY3YXUO1D4SPMdQ@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between SCMI and pinctrl due for the
 v7.5 merge window
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-gpio@vger.kernel.org, ALKML <linux-arm-kernel@lists.infradead.org>, 
	Arnd Bergmann <arnd@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:57=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.or=
g> wrote:

> As discussed in [1], here is the requested branch.

Pulled in as prerequisite, I'll apply the pinctrl patches on top.

Thanks a lot Sudeep, much appreciated!

Yours,
Linus Walleij
