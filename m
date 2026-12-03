Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307167;
	b=tI0mZy13itmy52lhUiE2TPnLXuXmVMldVnWZRt/fMCEFc1Luv3a0M7Bt2XD1p6rY5h7X
	 AHL2vCx1kflElTz8pUoQBKHNC+TxpmOAbXMQhAD5em+kEXh8ESvJwVaEXngkltsYtcZmR
	 h7vawgyWJn07G63s2iUmhR8m57sX5dmEwy59QbHu4CKBosuh+cbKyWmL05+j9SVLDqP7g
	 T9iUChidu40/nIr8cTgmbwbf5mzOZDDqBbnWVSAb+xMxJN5Tn7j0vGgiYiq5nM74e6DgI
	 33v2ZgavgLeei0dM++FvMgo02qxOS+3ifZOvJW7p7qkSpth/YwBzmRukdOhRA4wr06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307167;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	b=0OFDAdhK1k8pX6gerq9ui20CO2anoKlCKk/SQMlmJiqAVNxU+SQqdKxwGFwN2nzH37W3
	 6V0olXOLIO8mLPEYgLE2GYcdaNiDGQtCIIfAGd9HV6igLkDbI5xLQeKrv0ZQXeOsqJy34
	 oxuvRIy5wWnWiro1NvE9xrUu7WxaIzBPECKt1YFE5544BfWXvIgSHFO97uVYq5dj34epM
	 IPpCLR9rdkAOezO1azeZaKv83HgjQHc0WjwMEiWq9+ym8UjG+JHvJ+FMi+ULHRfrs622Z
	 xZUq+VK2Xll/gaZmDNNsh/B7axhcVyle5oscbFl4JJmaiYtlKCelFg9Ith5Pt7miM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UhDg+jZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88150606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhDg+jZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC591F0089A
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307166;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UhDg+jZ/lEuXZIYmmJbqTbfGxy/6k2b4C4NKLccQ/HSlpmE37gvv3+hSIbAMxDlvb
	 sUrx41fxnGZNHnnyw2T1mFhWUGoaMaR4osctT/tVqHrEYZtl+1qKbtUA8ALgoYiA9t
	 e1XFP9RRihzOP5s9OVDG9bZmDbWw4uoTblHyavA7ScHE9n1Q7e038eyNxmtLj1W7Xy
	 hN2tdwI95mm4OD+QFRztlhtT8muHSvR6dQTXjR+Qr1bHGRqBxRTVXjiPoG7Gsb8X8r
	 T5Cl+d6FIOuZbOQe3h4DHmlGqru8kbY0trSBqBzwHpaxOaNg/YpK6sp3eJ7EBxyDLN
	 LqVrnw4ZDpvgQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c102ad8420so7957148e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 06:12:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFINve/pUEMoR5IVoUmDGfRbvGzsqMQFUhozWSgppY8xh5VMTSSdxUwWMNzABRmmOGSuVwJfxChs1Lz@vger.kernel.org
X-Gm-Message-State: APuU4Z9G8Sh31pfiX/SCz4cFSIkchMJo0T3qJsiw/oBHWIOivwUT1aex
	+ksglZFnzZDfKcLWJQ5on5/zGM1Y+AFOlLFYJw6cjlm9O4qmDPVIV7BbhjLtWobl37B15WXe7bL
	T9xdiYD9k4sc6CvncZnaHL7P6cABfNYY=
X-Received: by 2002:a05:6512:4006:b0:5c3:24fb:4fa9 with SMTP id
 2adb3069b0e04-5c324fb5137mr8472890e87.29.1796307165722; Thu, 03 Dec 2026
 06:12:45 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125222606.1448637-1-elkin@google.com>
In-Reply-To: <20261125222606.1448637-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:12:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
X-Gm-Features: Aa3M54rEYhQ6WGWhQNJQv43XiSKm_spvuRL8jedn2VEfmmwyk1MKLLqs_RFPTyU
Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: nomadik: validate DT pin config property read
 and range
To: Elkin Cruz <elkin@google.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Elkin,

On Wed, Nov 25, 2026 at 11:27=E2=80=AFPM Elkin Cruz <elkin@google.com> wrot=
e:

> In nmk_pinctrl_dt_get_config(), of_property_read_u32() is only checked
> for (ret !=3D -EINVAL), passing an uninitialized val to
> nmk_dt_pin_config() on other error returns. In addition, val is signed
> and nmk_dt_pin_config() returns 0 even when val is out of bounds for
> nmk_cfg_params[index].choice.
>
> Check (!ret) after of_property_read_u32(), make val unsigned (u32), and
> return -EINVAL when val >=3D nmk_cfg_params[index].size.
>
> Fixes: e32af8894588 ("pinctrl/nomadik: add device tree support")
> Cc: stable@vger.kernel.org

Nah it's not that urgent.

> Signed-off-by: Elkin Cruz <elkin@google.com>

Patch applied as nonurgent fix.

Yours,
Linus Walleij
