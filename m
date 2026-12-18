Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620487;
	b=fED3XHTCr8srdOqzKtkwIy1oQffKcCQSuEJPVw7bhDYXHTSAqhi5zOaSiOWVDvn/yJe2
	 0r79zZqOa6asveRsJH6JnY0aPcl03PlUSUO/DSNNGwkThaaHdYNyQ4ZZGgqNqcUuKwy2r
	 uXEo/k0qqK0aVEokNbPcMZz1pAVLK+lJx1Gf1E5ZOGh+xBQDDLoTGlAx3xU5uICH6yWgJ
	 G8u7roBnoWYeh2nLdyGZcyfKEjn8htS3Vx5PmyHfDpHxHXlJfxZhyDNd/uzFuJKA52AsM
	 uvy/XFr3GI0yWgzLRzKr/OK7IzttZ6lKnnfqjExsL6RH0P3rz0zIHlCuKepLQS9pAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
	b=GVzVrGQlDXp78ZliNEX3Jon9EeLudQf5nDwXCCJYzl4e0JAUQvXQQoK8AzCp6JLAwUuz
	 tXUjjcSiXk0eYv3pqBrHmP2J0NBAK5MDFMwpDcOVdHI4pPcJ67Mv7Xwom2dyHgfm3jEfu
	 EhN1AAwBJwwhRGYOeVoJ/8LxlL3IgmmLRTMC5U+Sp+BuOH9j3PxAZHUNrR0qIbOjZAYTS
	 pz/jT96geFWYlwh/1SsEbm8B6+uVKTqrQzdGfEeM6nSGCH6T/ZDKpO0ea5DJ0/bMEEH0A
	 F/6Xg0hj/hwzOf6ZxoRmYoH4vyYpT5FcccZaNk7nDDEYO3UYWrjBm11qna8gnVV6HpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slsB6Cr1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE98606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 19:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE98606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slsB6Cr1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so22968385e9.3
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 11:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620486; x=1798225286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
        b=slsB6Cr1hMk2WeCb/h9XTBuWwf/Rvofz10NohXtXN6mjAqMUjXtbCHvKiN96Cu3KUm
         SfRh4UV6eUbl7AIDT4mC/q+BFYLtQV3pVqvwUeZJ0gXcVB5swdVjOuNi8TizNFr/iIxg
         7X3HqwVWiFeBfxK5fiu188RYFVfp8igU2mk9or8VZ0cWuO8iVzJZTovUoNo0KF92QoSq
         CkenWuP3/joWd9ur/Xr3QYkvanuRXtNpnSgsyEtQtZymdZ+ADRupX8yUZdAQGsavW6Qz
         ynXSIMVHpzMSiMtDDvetA8cmIDkEhG4K0tvGInfevaslj+Gzj54ZjEg5vhfEPZQleCGO
         N8QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620486; x=1798225286;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3xwtgPE5N0FoEYOVii7ri5gG0gB1Ctqkg8HsBmRO7ks=;
        b=wqKypxEGkYtTaGQEfAVVSXXN6lHGmGVP907xHiiestXVCv4PsFHB+gqbofuEoCr/QL
         Zykw2OcuYOet34WmzFSolSOa3Zv5VKV4ufyxVTxbRLntIzC6MOZoV1Q1CrgAL4pdC/AB
         Ea4WTLz05k9KN04M0SVQY4Sj/AU5WC11MVnUJmeQYtoSkBLWbfSCW7FTwciy5NWtJcoI
         ebaj0J70o7Qoy1Zi4hJwNHRtTufoUzs1vE/1D2DlPGIJ37I2sIvorMUrhZYkzSYgZ+zX
         x74CPXp0OTxsPbPenrGcC1c0SOst3cexvs7lRtbE5tZSRcWWUsxWadfef//cfKwkss9b
         wV/g==
X-Forwarded-Encrypted: i=1; AL+hErHF/ShqeuS6rfu4S5i4ClxIMHVyicdbTG7LWZMmgtjnaHQyG0i+MW/kPg68dLq3XdKf/o2ar27I7zWN@vger.kernel.org
X-Gm-Message-State: AB4q+uHcjdqfFnZcVXJnDKTy6V4U7hy5meVku0jtstH4FukJhWXir06e
	MgsUNQoDIrQMZrYR8WAMHndzqaMsrFlyQM9CUg75dAO+iVp3Whoaltk=
X-Gm-Gg: AZFdTZeo4vij7cIXCQ1CjRNCTCNsshWSREpaubDVKL0TTzIYkIeuEyOfTP6Q8Qbite+
	+xq/sqfYPBYM7zLxYo4hKQvb5xr+6OC1GWguiFqu8ot/xd5whMO9LQ+M2nIledwebSHtaiugYXk
	dfTb3NbXi/pQAZMzhSDoFwNwWxC/M5OfQfcfKF9dzZeVWSSCvTruOkHNvs1Tm0VWcttjED8rSD5
	C3RwqELkqeoI3KzchBA+KPyFtbkJAoL7bOmm+s9Ewc0d1DEimBb/x0Iz77ynWi3q1nHJM6hjcj7
	yYDzcJF8mTd/SyQDs4z9MNf10IeHYaRvkMa/GCVvCkwwBNU573RqdJliGD/7gesF4b7Z/bgyUd+
	Zug5rhe/wE58JJuzoUsdrjvOIPMHabHR3UoybhjHj4IcPxqxRlzCm46fy1y10qkxjWtkEiic3Ag
	ugeY5KufvLf4HzZXS74u5iqvyN6hC17UZG60EQ6WL4AyySZgD2CBAbLIFZV20bhq4P7Xew+Cv7o
	tmSUcszMR97vdJfwkiU3sDN5Ql/y928sC61ULfhb7K2RH02jTAxAJXAap3oYTAaToyrigT0ypyK
	Jj/rqQDL08zTYPJ5l+VmzNx18yu+dT2yDZ71fwc8fjaWQftc5HVqGL74IZ1ZRlhUo0UkzBlX2UE
	jccYHTXjF4lquSTU=
X-Received: by 2002:a05:600c:4ed1:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd9e0a5cddmr119441925e9.8.1797620485587;
        Fri, 18 Dec 2026 11:01:25 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2cc7bdsm15506505e9.14.2026.12.18.11.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:01:25 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: linusw@kernel.org
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
Date: Fri, 18 Dec 2026 20:01:16 +0100
Message-ID: <20261218190116.45888-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com> <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com> <CAD++jL=uWwB4w63v3pKP=n2qGp9iMxSvBSo+yWy-cpkVJu0jhw@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

On Wed, Dec 16, 2026 at 09:54:13AM +0100, Linus Walleij wrote:
> I think it's OK as long as it doesn't start doing muxing.
>
> Gainfranco: does this GPIO chip support multiplexing around pins?
>
> If not, this should be OK.

No, there is no pin multiplexing on this chip, the 8 lines are just
plain GPIOs.

Best regards,
Gianfranco
