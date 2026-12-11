Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985643;
	b=kZPRWuF1pNqq/PBk68PMRJEmt3BPE0I0q2xn1OOSg0PLpNfPdtYSSq0i8zkqFM0K3JlB
	 ZjNj9Q2mn/FZW1dQgEjUn4aq6DM/5bXaKf6A6BBkgafySpjL001v1eZHXbpUYTPLOB7F2
	 B9ya/jD/5xZQY2XRsmQeRUsK6wDbA/0BFYvqM09bTXb0XrKqRFBwPORMw907A3LlNrdur
	 uEPfzLrk8r6jGbpJ6U2flyv3ji693hIWqKRKngmw0KdU943bjinlnfCR11C6Hj9ESRBmv
	 4OXsnI1QigqTXomQChsITADGmnpS94FokxZzTFtE/X7rCUyZZflf9DjTLhJdSefblBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
	b=aqPtJ11T1PJ0fVQsjT4dCQsNlKIg2OF3tjUdYbl5qLF3CpxqGr0T8jBvT85TrKy/kX3p
	 tiDb2RpGWNbzy3IqCDctmLNyaIeIYpQcC1JrNhRI2bQTiu5/Jhcl5M8PCzHxK09Nhzg97
	 jA7xcdkshV4Has6vVEvH0SA2HBKQ4BNxHvb8Bhc5lIhxiEPupK68qcF5+giqPgq0aAIH9
	 x1ooq95yqVfgVHnMbdu6pWLbsb40SOMJmu92gzLtAOV+j3Gw8GzZqp0fkSRUk2p28InyO
	 SvxWeqL7yUmzIeCRQkNlMVZB5YiWV0a24PvhSo+jSzAepq0hVKLZxTOtJVtXn/kRlHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=rWn1CgO7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2E0606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=rWn1CgO7
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso905422a12.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:40:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985641; cv=none;
        d=google.com; s=arc-20260327;
        b=IdefGYtHqX12EY8v7jg01b0RDm86SvhQl1D8TlebBfgDTgeJsXT++EYEV2MMwKAINM
         emex0YbHsCeTOOJrpcc7G6dsjFk+1U/dq13q9DTl/MPBQcbkpD5tNDfu2w9WeRGCXu4f
         SpRiOPW9I1Ku0aFblzUi1V9gmc2tp0hOBbk76U//wI3EBv28glQxyAC5dU1/uCK8dnzO
         6lvAv9nO5Puu4yMAd5KW+NEC5aaHkNk73daO1aYsRbOLaUU40S6XJV8eRcnRaZliyJ8I
         TyeKd72x2vTKrEtxkl/72PiPkTnJ0ErfygpaUh3cEXcyRgZeUQMZqQhoVgS0aiOU3q2Z
         qrPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=hr3hne3DL5kqGlGgOHXaJTjRvgN7j2BsxIxKhJLkS0WIDwEFwofyTVhHY5Ke/Kyqcl
         kxNTGXcxRFTUvtC/49dlZJ1z/FO75H7fAYPoz0idoT1SVJMfy9fytBJSLPt8lY/QKqjM
         NfhxM50VQFDdgZ5BdO6PHAByEWnlnoTfPDaU1s3DA/Ta5f5F3YXrzSiMtU3d8yqHo2cy
         3lDTiULp56tO7JYYT0T/8ZhrHejjJzqZBSZ5/gDawwlN6vXXPLCITSx0TI0YrUfEksOr
         PE5kMJ5+sk1J2yOpHP71vnzM7XF+mZtGkETRBl8jRZFaEij6WnIGwQ3lJK8z3FpPFmoy
         1a9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796985641; x=1797590441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
        b=rWn1CgO7dhf4U7u1B6UdZvPmGQGV7Q+IpYDuSoRjOMF5mkzGsN0WXnUAbrFhZzuDjv
         /S0gjJZAJKQEpIeYuzryM/U9SWLaoqpL0wM+yGkxSkLVrxzK7ZbYtNpcSZ3hZrKFueIN
         7Dt6FSbCnqKur1uSBytjjslmBV/y7P3UJ0hMwkjgGUWzXPlExKgvp4wWrGZ0cIGl8ynE
         KhJJxEWFQSsHqY7vkDPgwymQYBFM+Eb69NGZRw6f5mIoTF2E6leaXOfJgIX160NQJisI
         OoBMVSHwRGlfF+gk41/HZ9ZksiiAPzfxVYGNL61or6edaIpPmlEp/eb5fXzRsaKv+IQV
         9POQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985641; x=1797590441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
        b=zzGYJWGuG5/6XsBFltk4O3iZL1WE5VVpVWqM/z+5PGRj+7chimabct8lRYEgS6cNQZ
         httABjI0USX4XAWPK2vCy7Lv43zNpLqGRtoKf+Mw3G5RA1dIMVgx7054FpX0uHgwCCnK
         HtH49Pe3p28E8Bsc27vEtXIPvPGiUO8Ri4l6vwZZ4nFZlUIKPJ9I1+MCjQJCbBtHwV9u
         DtHUR0qq5UFjLZMsSyMRXn+5s/9cH/GnHgJ1+FwB25aY0Xk8SC1NoY2yv4yK4Lwzr3jf
         aU6RAaT2vPkaYeMDO0rqt+E6hTN2QVeyEPLIzZvo7OwUdS2MGvp/QWijzTgGDoBAzLh9
         5Jkg==
X-Gm-Message-State: APuU4Z9VHNByUecnZYLk7antQY9DwL/bHh5GLkzQfVSgfX3+aES/ZKNn
	39f2JOBM6tdkR93smt0MqVq11JfT4B0i0U+rbbJg6CX57NT1Wa2rV/zm0uf44sHq7rrrIh9bl7b
	RLsfromPaDyn7rbe9Zx4yFJQqwETRA3ky/SVP48unVvTojlsPVW5mCi8=
X-Gm-Gg: AZFdTZdFfW/BatPhC0TIvkUg+vFzHeqfvEwSlqRK/Qe8uxg482ftIh7aF6sA8GSMsn5
	mYyaoeNxBf6B2sWf+olndk2sahYlZKN4brxcPQqVMr2p7CR7c6jUoCf6pa9EOcbDnHC6zl1YN/z
	uNNHky7B/989n/9UdrVj/BzkwoXa6rnLI67UmHMEyiRv9YPlsa4w2QVIkJeZrfXXIg1WHvmNaTu
	YnRUjK3UjcakJnGo88Xy6ZYun5alISLz97Fc/3sQlyQ603g3/QAxVl8JP/nQdBdRsg0mqtlWN5k
	ObmW+aVM9C6UnkVXOWJSiq8PuprfQig7FhkriR1Zg5MkUmKVPW0elI4+Q+G6RDE1OAy1MhIskpn
	JbM1eNHmkI8fp8comdSHfoEGeKzSSV1hTV52mnZPFXB/6mFPK4MbrXs0c5xk/9VbvEjXL3RPx7g
	ANObatDxTd7XkRUH8=
X-Received: by 2002:a17:906:630c:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c55d1412982mr139377066b.48.1796985641137; Fri, 11 Dec 2026
 02:40:41 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-3-5faa8dccbddb@flipper.net> <sashiko-outbox-263074@kernel.org>
In-Reply-To: <sashiko-outbox-263074@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 14:40:33 +0400
X-Gm-Features: Aa3M54oJBPyuw1WRwS6dJhSdty3vjlozJJtnWBXzBo3Vbx8TV4oQQkpxCKbB4fs
Message-ID: <CAKTNdwErxz2-CRcszz_otoE42hwWNu4QBvT7=4_hf1epqUSsPw@mail.gmail.com>
Subject: Re: [PATCH v3 3/6] gpio: pca953x: Re-check level-triggered lines
 after their handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:18=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] gpio: pca953x: nested rescan loop deadlocks parent
>   disable_irq()
> - [High] gpio: pca953x: unbounded IRQ loop starves shared peers and
>   stalls free_irq()
> - [Medium] gpio: pca953x: lost deferred level IRQ recheck on IRQF_SHARED
>   parent IRQ

All three are prominently pointed out throughout the series as
deliberate limitations, and no in-tree user gets any worse off.

On the first: the nested expander's own suspend disables its interrupt
before its parent's does, and that stops the rescan, as
handle_nested_irq() makes disable_irq() wait for the handler. A parent
disabled while a consumer keeps its level active is the
uncapped-rescan case: that consumer storms on any level-sensitive
controller.

The second is the same case seen from a sibling sharing the line, as
in the documentation patch.

The third is the shared-parent resume case in the cover, which no
in-tree board hits with a level that stays active.

So, my take: disregard all three.

Best regards,
Alexey
