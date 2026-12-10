Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943749;
	b=R+w6FcI/RtcGnTYEmeyhAdLiwzav5OJCENcn/TyLWI5QaG+sXQBk8yfOVxHLV0NgRlTQ
	 wZ/W0dSz5qWA3HvteHgTlJl/MFp71j7UEKzPGAgysdelmuIWcX14qZMTIgFguPSnr5ced
	 mFP0CuWZn9kxQev9hYrALdvRHvsbiELUgud14Daw5vxI0dQJhblwBfuKczDBoS65/aF/j
	 xrYpWIxvxG7jgKgwCxEqHZXBQtGrDVerFG9aaRQ3PiXfjAgMzxPnnrpe0cDnoTNOT/DZv
	 9OiIiD6ECM37aALVtIiWndGrjrEL3ZC7mU/5YX21d15j5Oc7rrLC96DZR/jkrDfyo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943749;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q0JxYcis1QdY8xLCFrhYwtAmnq5fcVnQ1yVvfvDeN4A=;
	b=F9Erqk+TOmO4NzI5RTBeWQvh5vcCdVTFqmLJTx5Pt+3hsj5882M2AqT4li5UADJBraRw
	 o5CMex8QRhMOXrANp1JwzrQYXyBSxTz7ib3jSv43XgohXL9hklTqogmTcQ+9ZLxqn6ZMb
	 Vd7PdBjNZZiwaDQltpHzXHtxjg2D93oWYG+KcVxcnleBBW/qcTv+CoE6bCQ1hgbn6t7mH
	 w4uzzPXE8WvzZ16eJiInCK54qlFDhGDmy65xGncoLDcREbYc+HiKg8bA1zh/0h9KRjakx
	 3lfV+fLyMt7zDK5pEB0wQFb+KNrm36e32e6tS+AA3EnBmSp2HNmVbSyEpKwkRTYP22Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no2gM2Rs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0062B606A325
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no2gM2Rs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DF251F00A06
	for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 23:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943748;
	bh=Q0JxYcis1QdY8xLCFrhYwtAmnq5fcVnQ1yVvfvDeN4A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=no2gM2RsCniQGDUdSyDk4rBpS9fEn33yTkogWw2vNSc4sDgjEmo3A3C78euyxuTtt
	 gl+0XBwmND2UhXzj0NQMGFPbS1LVwIZdWp3XXv3IdsdnvgOhOl0at0MhQ830sk/jhN
	 4FLVsfVqZcKSXDWZMrMMmLS7YWxXNWwWJOuQtbjLDrxFKD8KKIMM5TXqh/MwAEv1GL
	 Bw+clligLlIEfTubSwG3T8ovNEu67I8rDw6ifZUvsmteOhR+atDkhIl/K+HwF0Evn9
	 qvnOcdo/gEt/lSNEm9jZSy2iJUrFVq5aOd8iM9uFSt4NvZ1BCCnZ97y31JnhcsmcTw
	 QOuaT6TZtBmwQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so221328e87.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 15:02:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErENrP6E01ohWg3+OP9Joi5Y4TDW1MvS52xtfcn6MWLSmmJ2VyfLcSy4wwIRL1vNXbFhBYzGBtAw8Iqp@vger.kernel.org
X-Gm-Message-State: AB4q+uEej0OK9stEj7i166lHD7b7oiyBFSrdc5anjeS3JnbULyn39wtM
	KVQsYe+37Xe7Bv4XCXUHBdawEMDyBmFOdwLyocniO2vG+uAX1jfxsHBT6UDCfdsHMxDHqhmeah5
	BPHHW4wAc4OqZPDzsgysxvYnzVykmg84=
X-Received: by 2002:a05:6512:32d4:b0:5c3:61c0:8f68 with SMTP id
 2adb3069b0e04-5c50552c983mr160426e87.34.1796943747385; Thu, 10 Dec 2026
 15:02:27 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209165355.3775544-6-conor@kernel.org>
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:02:14 +0100
X-Gmail-Original-Message-ID: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
X-Gm-Features: Aa3M54pqqnVeL1q76SBryZ_EY9CHu0-EFzJSuEo75hEx6YoJwtYTceAdAfIsHiw
Message-ID: <CAD++jLn0p+6w-x3jXxqP0MRYqsBcYRyKr5taywFS2OC1DMhzkg@mail.gmail.com>
Subject: Re: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
To: Conor Dooley <conor@kernel.org>
Cc: Conor Dooley <conor.dooley@microchip.com>, Jamie.Gibbons@microchip.com, 
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>, 
	Daire McNamara <daire.mcnamara@microchip.com>, linux-riscv@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Conor,

On Wed, Dec 9, 2026 at 5:54=E2=80=AFPM Conor Dooley <conor@kernel.org> wrot=
e:

> From: Conor Dooley <conor.dooley@microchip.com>
>
> Hey Linus,
>
> Some more things that were spotted while reviewing the u-boot port of
> the driver. Only one of them I think has any potential for impact on
> any actual user (the array size, although it'd require a non-compliant
> dt), but I don't think any of these have a significant priority.

Patches applied!

Yours,
Linus Walleij
