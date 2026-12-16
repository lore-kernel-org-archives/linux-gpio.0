Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409852;
	b=ltO1IMi4ys92/nvVw25FsXRiDBJLJF1/q5HmvoOVNaYSag85//R9F5iK+Wa/z4lyntBK
	 K6cI/WP+3nyoojmhEorjPPfl/g2OT8AksORkBjhpAHgghPYwH3JBJmXBVLPVxP604Od1B
	 3VkcbOyapzpoxderhp3Hf4Wq4HM6W187mcHhYn+BDuKOwdFe8Q0lylV4QXOM64ql3565a
	 YAprYgw4IO1SIifLactb/Dt2c9KU83iJeILMRDavkhA4pRpPs3KZMOIU3WO5ur0ZgSPZq
	 84w80NPxLXu1ZI59gMeqPuY8Nw1VOvsiP6+vEV0EsJU9zXqiBci56afCCPL+sv/yTXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409852;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xtt1mBDamjWerXhGCSpNVM4/trMndRWIO4RqTphRM6k=;
	b=mpNGB0DocFZkA8OaoKcSOjPfwGSjq1bJqIlJH9nOO5BFVQ3o5eD1HPejTOawkXTXI0n8
	 yEEfsLKRM5aNouF0qH5WN2YJfKwa1ik9DTTfd1qTsvX9FJppIRlhxvOkjR+6faB3ZzxH5
	 NmGaQlNIuuv2k6dvjMegpDZnjTBFo3PJofxXoYcz2ef7cFiwc2WFWy8CBcWxOwAs7Atq3
	 5QuwVYQmS7/lh4LXMRa0hxDAiDDqr17kOJ+4qPX4Nqb9h8Au7crFHEa2YB5+YUZAct9Vt
	 mqdYfIR3Icki6auHPEXoIHo6lLjC2YuvcOZHLgwXfMfZfHWUQNPazVyAJtBdGzWnhQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8CQz4oP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B20606A31F
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8CQz4oP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AACE1F0156D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 08:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409852;
	bh=xtt1mBDamjWerXhGCSpNVM4/trMndRWIO4RqTphRM6k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z8CQz4oPdfsb5mYkF2hL6pea82TEY6KTDu+R9E+DPBDGj8aZ2skE7eL6jf18HNQut
	 7LLKisOdeJPWlx3qwUM4DyrlfcSDr1m7AO/4zEmYjuQ+W3MSyo3/QqwJPW8acMgVGM
	 QIHXNLkmKuXzlUmEUSgdGK6kRsp9wWzJcgkPuMtE6mIv1va5eC+tyxbwjquoptyiHb
	 v/yWG3SeHAniEUMUb0cfKF1C62F7XuTHDzGZai3Lk7VsKRBY6wHnonVhDCBmLozFeC
	 5yB5aWyEQbGCRKD9QHvfQUHBvxSO7qLeHaGpGKQXWxPmcmzYQ3HYJC5cObpaOM54sc
	 E345S6LRa4jdA==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ace304021eso16462221fa.2
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 00:30:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcw3PctH2xUryp03cknItg6OZibaw8l7iLD+bq8ClBnYmUdVyS7Y28OZ4+KlP2uJsO7alB+z4DfNld@vger.kernel.org
X-Gm-Message-State: AB4q+uG3CVNJYb6LTOVxfDg17syZ8+o/l/qKgDOq5FziFsAmu7eBzhgC
	OHIXrR8XxWN16mmHvDuHyHrgV2UVitR+YBT5xUFRFo4/qVdnWr2lx3ApYdy1QtCw4OIqscfhPR3
	8vkCIuY6uvlptAnQ3Q+GR8Qv62NI+r+k=
X-Received: by 2002:a2e:a543:0:b0:3b0:cab:5379 with SMTP id
 38308e7fff4ca-3b9caaac428mr6047181fa.17.1797409850919; Wed, 16 Dec 2026
 00:30:50 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:30:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLk-ywhXtOQ+zkjWQs-XRPOX48R47DtAUuWk86Psd23YwQ@mail.gmail.com>
X-Gm-Features: Aa3M54qOiUd_GXvBTHRMRyUKScRJdARONYAGLRdPw29YkKvi8eRR2blj2cXlXog
Message-ID: <CAD++jLk-ywhXtOQ+zkjWQs-XRPOX48R47DtAUuWk86Psd23YwQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] pinctrl: rp1: fix RT sleep and clean up map freeing
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: andrea.porta@suse.com, florian.fainelli@broadcom.com, 
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com, iivanov@suse.de, 
	phil@raspberrypi.com, linux-gpio@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:16=E2=80=AFAM Xiaolei Wang <wangxiaolei01@kaihong=
.com> wrote:

> This series contains two independent changes to the RP1 pinctrl driver:
> a fix for a real PREEMPT_RT bug, and a cleanup that removes duplicated
> code and a small leak.  They do not depend on each other.

The patches are nice so I just applied them.

Yours,
Linus Walleij
