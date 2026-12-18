Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608326;
	b=nAouHuolSHFJQ2+an9C2JR5T/LOTp4FmUE+QMUBt1Si//LvcQO51amZyUso2oaug1S8n
	 siBqig2PBFY/6E3Lg8GmOfVd6pxDmJkOwOxFAJD6Wgx3lvTgpP/86/jQKJhBWdlF56heB
	 E6IIILunwadbv1Ciln4wh0C14Hld95hzkw/98aRY9xki7+GJjwy3QEKMPLCSP1jVhSAzB
	 tctYUCjpji+DpLGW48XoXGTrsrPDIKq+RpbaGO7FqYZkdrsuuy4stt+caZlg28Npl/oxR
	 +z7DLSOQsQiOQ0lCiEkAj0XhEQx5X8spVNiszANq+oTw2q2VF5cmAWuY+EOSpD1SvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608326;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=knaslzPfgMYCTlTXfgP3ZsLFY3y9K4b2HY9A9q+oVF0=;
	b=4Zvk3LSrA+7Ow7n0hPFMP5k4Ea1CTJ6dpwm39kgbqAfENLFnXhL57X807+Xk2yqLvS76
	 WZGEpiqQvEKHTXh3Sc1gAkPHTuvzCz7g5+vH8B7E47za1nn8Mhiq5aMO26hG4EjkjaDX3
	 i1NMHVZ4VgfMdVVQmCaGcPdkYg5KpnF9P1UiJz2w7Kzc3aMy0SXOPwjiHykIGe71VrNfy
	 x/Snj/qmvInWBKrYHeK0XJ/K5X7warqamqAKE7Mow7rrkXf6wNPDn/Wv+vV7OFIeYM8iC
	 +YxniYtBgqdH/+UdzkaB5FdWjuWJAJapaItqU0ewgrnuYPw/iwxaopzf7GLJwN0St8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H3IAVNtB;
	arc=none smtp.remote-ip=95.215.58.4
Received: from mta1.migadu.com (out-4.mta1.migadu.com [95.215.58.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7CA606A33D
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 15:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7CA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H3IAVNtB
X-Envelope-To: linux-gpio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=knaslzPfgMYCTlTXfgP3ZsLFY3y9K4b2HY9A9q+oVF0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797608323; v=1; x=1798213123;
 b=H3IAVNtBuzl3q4GNdBQiZ9utNRJWj+i/78IlPaFpuSrRh528iv06j+9FXPMonMiNBNk8gfgO
 U2kA/1pEh6NRUJPZMRlmKBwdmGPKF+U7qIbJthql4JRpsMEQywyxgUjsG0FCEBx/WEnEehdSlqI
 0Ov0F7T7Y9N9FKGZBSltfRO8=
X-Envelope-To: linux-gpio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a780391a86fb1f81;
	Fri, 18 Dec 2026 15:38:42 +0000
X-Mizu-Trace-ID: a780391a86fb1f81
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 23:38:01 +0800
Message-Id: <DNNYYC26HE6D.3OW51WV3J6RLS@linux.dev>
Cc: "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Ze Huang" <18771902331@163.com>, "Conor Dooley"
 <conor@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Xukai Wang" <kingxukai@zohomail.com>, "Troy
 Mitchell" <TroyMitchell988@gmail.com>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, "Conor Dooley"
 <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: pinctrl: canaan,k230: Require the
 APB clock
From: "Ze Huang" <huang.ze@linux.dev>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Ze Huang" <huang.ze@linux.dev>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-0-c22810a91272@linux.dev> <20261217-zehuang-k230-b4-pinctrl-iomux-clk-v2-1-c22810a91272@linux.dev> <20261218-pastoral-finch-of-correction-722d2e@quoll>
In-Reply-To: <20261218-pastoral-finch-of-correction-722d2e@quoll>

On Fri Dec 18, 2026 at 6:32 PM CST, Krzysztof Kozlowski wrote:
> On Thu, Dec 17, 2026 at 12:59:48AM +0800, Ze Huang wrote:
>> The K230 IOMUX registers cannot be accessed with the APB clock gated.
>> Require the clock in the binding so DTs describe the hardware
>> dependency.
>
> So how did it ever work if it cannot be accessed?
>

This issue only showed up after the K230 clock driver was merged into
mainline. Linux did not manage IOMUX APB clk before the clock driver was
added.

>>=20
>> Fixes: 561f3e9d21a1 ("dt-bindings: pinctrl: Add support for canaan,k230 =
SoC")
>
> Describe observable bug - device was never working?

Once the K230 clock driver registers the gate, the common clock
framework can disable it during late boot because the pinctrl node has
no clock reference. After that, pinctrl can no longer change the pin
mux.

I'll explain this in the commit message.

>
> Best regards,
> Krzysztof

Thanks,
Ze
