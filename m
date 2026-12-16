Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416100;
	b=gzl62TAROj3v2jbfY6nRA+1YBGnyx6ZWp7SXTI9gTT8z+DFIgVWwJciWE3vrP7XnmhOH
	 Lb28E880t8TwXqTCn8IhtjQUVQmx6+rNeq365MB1xtUgz2D/rRCb5S7WtXIPVpnlHWLyL
	 5JL2agngWH6fDMRXX2xBbK/bR7ax95Exoo3LWC0etBIag6OWQLds+9NKIDQRjnLsCFgQB
	 jqzeEVhTVOxcQzYvnq24nByM6FFwQrrCQ7yi8+tHBJ3H5QAK0/DLNppqX8e1J+1kRQLSP
	 Fy7uRvPVFvftL2qrY+hDJpb/JrTguWzUa6/wpcsvNb4VVU7UVX6SswcRW+ZHnhBW1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416100;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mbdD67nBmO5nq48mCh1ySTxFXhpJoZF9Zl1YSmo1/F4=;
	b=oMFiRi8R72QhAvJ9D7ZddUDRa2tg8yfCeFHsnJD6ZcbILWVwHpoHTDPbWvB1F0DZuTMZ
	 3fxMkVvP0ED+tcK2+BrjhvcqSAFw3ilJfXPD1mPnOVO0QisGQ1I49/ot20uUbOopOpj4f
	 TV/y4mZhWqmVqeWGw910eQX1885gL6C1LBU+rZzFSw2YRzKgwr7aTDHNrBm8mO+XA9274
	 2LbjWPuP2J33QRWiOGsVlTkw8J3esGm5RQ1cKjFE4/CXZa7NhL0Au3fAf0sOVOBLpCWNk
	 2FnLXs3GaRzxdCJ9ElrSwH49/wwZTNSQbnn1Eq8SzziWZ+HoUISyAfaNuS+C58ECPCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZh495Ce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B149D606A327
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZh495Ce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CBCB1F01569
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416100;
	bh=mbdD67nBmO5nq48mCh1ySTxFXhpJoZF9Zl1YSmo1/F4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NZh495Ce85TWjK/TX+NFiVrnq/NjtQLWGS9giVPzaNvcIWJpoP6xbCTes2/cN1wm0
	 bh86/M+yDuL8lFP5cYxw5WXlpXdAQeUnPXoCNNxxGRfzDiUECnIMB20tf0NwKpXDLQ
	 m8r0QXBk46TMTsS9LlWe0wxUS7Gm2LsOJfQ7LV7ykJ71Pxs4Wfnf3jfbeudCDGaESD
	 OXOar7Pul0nJzHLNuue57yIErbEJSKUm58rkvdaa7qBFs31R7g0XfLamWVabIvk2Ct
	 KcNdFDJVLq5uaYGX1qamikNx3JU8qkbCmywr+gLOn77m6DnGGqKPjZmumPExSUhUeG
	 DzJ+/Q29AJjAg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b2069b8551so17140861fa.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 02:15:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHoVl+NbNFa+6X5h7m6gxm3j8Rv5K7VDyL038i6pacp4hZEef6gnTVuO6FNp46KdCCaKfzqWmtxQvMa@vger.kernel.org
X-Gm-Message-State: AB4q+uFvtZefgK/DgjwMhu0eFBVBqLuJgG1oyHAiTZip8jUJLkjcmLAD
	K6RI4riH6+Eivxk7TlLeyRJgGSXh5O5mnqDgzRB978Vyc7y40Kk+NL7DlDQSKzibFPnfs5gXjtc
	t9YWqCwGCq7VnQpAMNBLG6oP+Yp2cafc=
X-Received: by 2002:a2e:a917:0:b0:3b0:2e25:9f58 with SMTP id
 38308e7fff4ca-3b9c940356cmr6660241fa.17.1797416099085; Wed, 16 Dec 2026
 02:14:59 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206023035.36598-1-zhiqizhangg@gmail.com> <20261206023035.36598-3-zhiqizhangg@gmail.com>
In-Reply-To: <20261206023035.36598-3-zhiqizhangg@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 11:14:46 +0100
X-Gmail-Original-Message-ID: <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
X-Gm-Features: Aa3M54oL5D9Rd3Iu8iggDiK4t8TLa7muBwe_6qA1y06HqJLIvXBmOl-uKJqlqX8
Message-ID: <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Drew Fustini <drew@beagleboard.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:30=E2=80=AFAM Zhiqi Zhang <zhiqizhangg@gmail.com> =
wrote:

> The JH7100 binding allows each pin group to specify either "pinmux"
> or "pins", but not both. starfive_dt_node_to_map() used
> of_property_count_u32_elems() to decide which property is present, so a
> negative parser error was handled the same way as an absent property.
>
> A group that contains a malformed "pinmux" property and a valid "pins"
> property is therefore accepted as a "pins" group. Similarly, a malformed
> "pins" property can be ignored when a valid "pinmux" property is present.
>
> Use a helper to check property presence separately from array length.
> Reject groups that specify both or neither property, and require the
> selected u32 array to contain at least one element before sizing and
> filling the maps.
>
> I found this issue. OpenAI Codex helped draft the fix, and I reviewed
> the result.
>
> Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive =
SoCs")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

This patch does not apply to the pinctrl devel branch.

At this point maybe wait for v7.5-rc1 then rebase and resend?

Yours,
Linus Walleij
