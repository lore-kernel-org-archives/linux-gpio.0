Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308001;
	b=pozkWdHEhIlWsUgCbeAZklvufdWRvKEA6+DkRM6FEOh6WT32Pz2FEW7/4Ld1JQ+86nQt
	 1m2quLdR0rxrO8aRE3t4VWwyn7xpSoUstotp2RZkxpYdkilLppQaxtyAibT6BpYWaY+iL
	 1WMPqcM7St4nQo+l2tiBspgjDki4evyRBddP5kz4tQDYZkVzL4768qydnCOQjmMqYqDN8
	 bMWUwHD/tqRYFwjZUf154MavDIYWw41iwD1fAOrx50T4vdEhY9aKa2bbGCQWHYEKnusI3
	 XNAhoHasMVUgtm5ONG/qLh7j6mpIlrJGOdSZm6y6OzOLziNDluBFfsTEP+sq0QSyiXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308001;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qyJVvIyk4Vvd9Icgowu2tVT5t9ToKY4G5SmapyvFFt8=;
	b=VVy4vRD99HCrCuQC+3cruh0p71gL2ATo9T8YogjjJbwIlt6w3hShyZj0dpvLOKFG5B4e
	 IfL2wbOmdnqYjkEVkpbrgMZrDmbP6qTYC30QZQBaSLqXcXKzEkqrD6dj89SSIoqI5rDJJ
	 GtSpMYI6sJVOfJBymmoeAm438CSJ5BVDIgoAAC98MvQQruxMsLTNI+9xcfFYahVA8gkCz
	 VXv7bYKV6asD0uqXEGhqOJNjF5YnxspP0/WCTrtjs0t+5U2wH+UL8bGuuCGfL5BCce68U
	 5pKVO0tX06Z2nfVd+ZpvHukbqNrpFfXmsiLWlsERNrTG5s5FJm90sZhNIWaYUf3szfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsfbtXFy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED378606A32F
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsfbtXFy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB6F1F0089F
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 14:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308000;
	bh=qyJVvIyk4Vvd9Icgowu2tVT5t9ToKY4G5SmapyvFFt8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WsfbtXFyisoTz2hCHgfLNFrz/vIR57OyGNsM1TL+igQyd1CHOHK/6XNIJiEev5rdZ
	 3rmMSzVDdRokV4aZ47dqRqRYjuM9KsnYQcaxL+XWVBl0Xyu7sEhQTQY118yjPPi1Bv
	 Yz3egqjS7PRCAsfaJ/bhzuOnSmnBZbNLbVmX7/9w/Kg7tVxLDPaiF84LrLHVWM6Tb1
	 BtQ4DqNITEohfCL5+cfjF5UdviA1G1mM4hWa7VEzmoTVRJtjA8NJBjBiLuQED3zBPN
	 8ydbkBjgMcqQ6hWhqrIGN2ZNeBCyC3mrD8s0gDJUATlMFNJG5U8GrecSIuZDJ/M1T3
	 Tj8XhuCl3MwRQ==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae6a0ffb55so142229901fa.2
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 06:26:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEOF7Qiw37UvDJh3vlXofxZofmpWvFePjNNTB9z51ZexR8151o38clz/TZVY/PcQUJkTK0Id92a0y3B@vger.kernel.org
X-Gm-Message-State: APuU4Z+NyN6MnmopKo1pAxFtEhOlqXIgurmxggwB4lVBZJcRQQLjxUaG
	sAo/8BdXj3LiRgUTPiNrtiRdK+RqTEAROd8qf4qLVjQPIo7N5F2GKCrxhbimx8CRK+TOGwXs0D9
	8m3AWqhaesW/8uUyXuQFPFpLookm6dM4=
X-Received: by 2002:a05:6512:4011:b0:5c3:7e6a:2e9d with SMTP id
 2adb3069b0e04-5c37e6a318bmr581506e87.43.1796307998843; Thu, 03 Dec 2026
 06:26:38 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203142228.35144-1-bartosz.golaszewski@oss.qualcomm.com>
In-Reply-To: <20261203142228.35144-1-bartosz.golaszewski@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:26:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLmMypB_keDYO1zgvP6ejA+11J9_vgy4t=EzbQv+fEHTYg@mail.gmail.com>
X-Gm-Features: Aa3M54qYrGyw_s_7rvLIEPAXSeaZWKJA1IiTK7YzprK4n6z5Rbk9iQKtW72jbIQ
Message-ID: <CAD++jLmMypB_keDYO1zgvP6ejA+11J9_vgy4t=EzbQv+fEHTYg@mail.gmail.com>
Subject: Re: [GIT PULL] Qualcomm pin control fixes for v7.4-rc6
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, brgl@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:22=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Please pull the following set of Qualcomm pin control fixes for the next
> RC.

Pulled in, gah so much fixes, I don't even dare to think what the big
pull request for v7.5 will look like.

Thanks a LOT for offloading me the Qualcomm drivers flood!

Yours,
Linus Walleij
