Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310637;
	b=QX4Y8MTgI7tnDKRwebSuZDLzQlcg9jOglGR+7Y5qIKuau65Jxlq2sQD2ip1TPt4rSFkU
	 NLzJtVENvCIghrSs2WtmMgpm70OUGRN0ItKN/Spf870pAFSgUScRYSVspGoFYneaTJyn4
	 82xqJddZYa3A8BJDghsje0L3u5yHpeKnf/xpySwYWRqwrlEpiktk63nIIKGwmQQAW72HQ
	 G0ADdgUmMXZF1mAggr/35GSWN8cmq9DV1Pmij9mFGjdYGmoxFF2k0xvdjPBOIIT261ihj
	 U1+g+3knYFlsrOWO/+f5X6rSu7nkZ491HryroBbRMz7b6sx+vT+DglF7j8AL1CZO62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310637;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vJFotKg3W6KgqMS+bYFezm28ULklu48yYz6XnVlre3g=;
	b=MNXy6CuXORHRp/qWpDdvyzfu5rxinU18iQdSaHej5STjsWAf73IeiDmEYYQGoGo2myLG
	 AidPrSTFdtfF96hUzELxWPzq02+dDgqFsb8Fu+/UNaJx8QfbShvuX/cY72GhypV9qZF5g
	 p0Cehf90cEj4TI/oMl4Jb+zbnkAI3ORcIqzFor2irYRTKLBPLCn6YXwE4SKQN2kqo5BQQ
	 tfsCdJ10EFT5Be5ULAChrCKFuYJfOJsxCvO6dDWT81PwjTmVP9LziFqIWCweK2AS0ACKw
	 Cl3T+PeqkdJnIS2DgDnB80PC3dZ70cfneF7DoNYG1g0noJByxAPIC8nR3Zo7xerEEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOQeaLDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D1BA0606A322;
	Thu,  3 Dec 2026 15:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOQeaLDZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0F67F1F00898;
	Thu,  3 Dec 2026 15:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310637;
	bh=vJFotKg3W6KgqMS+bYFezm28ULklu48yYz6XnVlre3g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FOQeaLDZWI929gr3zVRs7cEd75lSKS/+ghCr4iM5FPdOg4JWjbAhm9fGw03HAczPG
	 EElpfdOXBcuBlGys/eRuF5GCqcY1v3rkbVnpvOkrxFXm/6JRhXga4kJjIm0rkMSUf/
	 tK1pRprC0JGildSVSDW3/ZEOmXOQs7fAHV3R2qWI2ECR30OiPOdnjj9VDG42kwKaJM
	 ngxV6wtEWq6FQjkUe/FhDeYs6ISQFdtFriNHqBxvuT9Aa0lSXJPvyclnyxCaakTrHb
	 IhBqJ2OrWwiFhXwcDHEptgicK4mHxZorqhRCjuFtLbY9//Waoahyp4J5ZP628LLKBo
	 2t5XKn1x5/LlA==
Date: Thu, 3 Dec 2026 16:10:35 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] Qualcomm pin control fixes for v7.4-rc6
Message-ID: <7qigt74tlnqq67d6iqdcr6isyqjbp3xvzeikrynf33k72pch6f@bs44uus76gvq>
References: <20261203142228.35144-1-bartosz.golaszewski@oss.qualcomm.com>
 <CAD++jLmMypB_keDYO1zgvP6ejA+11J9_vgy4t=EzbQv+fEHTYg@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLmMypB_keDYO1zgvP6ejA+11J9_vgy4t=EzbQv+fEHTYg@mail.gmail.com>

On Thu, Dec 03, 2026 at 03:26:24PM +0100, Linus Walleij wrote:
> On Thu, Dec 3, 2026 at 3:22 PM Bartosz Golaszewski
> <bartosz.golaszewski@oss.qualcomm.com> wrote:
> 
> > Please pull the following set of Qualcomm pin control fixes for the next
> > RC.
> 
> Pulled in, gah so much fixes, I don't even dare to think what the big
> pull request for v7.5 will look like.
>

Well, so far:

   54 files changed, 4172 insertions(+), 149 deletions(-)

And I think two more drivers pending on the list that should make v7.5. :)

> Thanks a LOT for offloading me the Qualcomm drivers flood!
>

No worries, I'm paid to do this. :)

Thanks,
Bartosz
