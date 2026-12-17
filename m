Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484287;
	b=GWcsdpD0eKMQyF0wubI3JwlwZ/3tsI7qYjUXoRDtnHN80fgODLkKU3IhAB+3O8cLziUL
	 0WernHm05zOxOK3HMW6ZLwPqhSVQUjqdGyqJtCR9AM8j7y1wVgKLCGwGiUPWsIeXHv3rk
	 LOcrAKdLNobhg0qyRjug3bewGu+Uy4NpF940xegtOeHssQvsVPzrGARFOe25CsHE02IN9
	 hV+WaEvFTQV44Yaknn1AwALPZxVca15s55HR/x+qnMhnxqc7qb8dC6lxL8TdGuuTrSVqt
	 0Tmbgll03ohGRMHMPj8Q0p96Ucn/6sotuiz2hhrurT1KsUhgcZdWfw1fAiarXnDyeBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
	b=2AdNFZLu73usucWmFlOndefjK43BstretqWhoec6WGo6IMimbBpiOBCI4fz8S12UaD0I
	 vCbu9lKjZ7eJ8q/UXqZVdjjQAIJ2oX5ElxmMmU3njYodi7ruJKOlFYSwt/0YS9RQJhiHU
	 v64CD7kFAf2TjkGtADoMpPY7h6Y6JzUIgw3ap2nrqpMgaoKabamTa0pd+7985EpSXajXk
	 k8UMMikTP5GZS6sTn1IAHij0Vmi764b4XHaysF0YR+mvq1ItnptpIIwt0dRzIk8VwXwn1
	 5Wk9pG5UTmGxMohCnLyWGl+6YpBffZJTiI7kT30WFZZWpTDFKRyiXSuwAPAVJm+teog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKHlHLUL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FE3606A329
	for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 05:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FE3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iKHlHLUL
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so367473a12.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 21:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797484285; cv=none;
        d=google.com; s=arc-20260327;
        b=Fqiig/xXD/AVknGGNPZ4Gl51ekorMjquFIYBsxsMqt93PncMOmyxG81lhSwPD3QcW7
         Q0a3VU+qxjBKkrF4mCKe5chLiFaC/fZZI2jmUXke1LkqkkEeXHR0SCgE6NYIiS2okPQy
         rX3WrkLNWfRBb4H2/2rtMwJNdOWk+Oi7+h4kBohWj3IALoFk8kYORMJcRcNilHS4mSyA
         9TyqSuKivV0NK8qcW6G5ZACJG2VHshVFi/TIcY3kd5GDhYkHOIqoqMAAbgiTNYOreNgg
         Iyvvxj2ymdPSrePeUOvAUPhtxFAY/8d50XDKOB3QqkpSQ9DiGFooQzTyEEuSq11gpkZT
         DrMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        fh=45ZEnrheUW73VEJ463b+k1s0lk5x5zWlRBNfYItUS8g=;
        b=JOZgzKJPX/3v3NdGoyGtGEkpB/AiBfw/TAo6Ey/nEGog+DisRwuTCeoCtR4Y1KxhRd
         cqspbxjeV8jURfSoRDmZvgpPJsyF/V1NgpcfNCE/Vvwsda/WqyI08x9f3ewa4Yv6STPa
         c/EVGwz2BWJAPitCjH5QZbDEkIYkTYuG+I6J/NYOzOFH2j65p4CLLvx44GPxNPbHL3Ho
         Z8tx4edzgOYuZ9d/L+uYmyqWLLJV2Zc0HfW8uTtyBpdYbGBw2Dk6xfF2r9Wc2TmWBV6l
         1LJXb/zdX1R7sABBVn3XmTtXOCCoofihvCkZjZ8unbqmlbrIoawUjCDCjmiUWD9MoaTZ
         fMxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484285; x=1798089085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=iKHlHLUL/W5NDkFJR+V0nFbBPGgLB9P59EMiso3/yOi5sX1WNQokFkK2dcg/FcC9iY
         gp5j9FUZLVo/IA5tlZZxjsKIEW28028weJ+tLNn2uJEz3dOmeNRNAyr3wbcS3YSdHTcd
         77htoFg/US7UfG7hCDIJJAKGdtVycPPzMNu6Zhk5AExmf7aMWI9eNplbKR5SBJHg1zGk
         kU9owaRn8vdEWRNoHP7eNQOt1qk1GrcQ4ZzLKJPznldWlq6d/mzCslaLjpaqu2lWlR30
         O3JLv61NlKIlK2kg4RVcvr2h+go6AG7Poj9GfKKMQeMyRBNn9RPgO3OxjddSTeTQOKIP
         rcHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484285; x=1798089085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=XOeE9VW+0p2Vuwl8WYgMTPM0xvnGsuifBMeiQn9OY0FsK9CJiUaEU9GaiD/JFX03Fg
         WTLew8eAyOQRB/yrw1g0aeXXmVmgopJClEejyU3IRCTkkGOb2fztcZvJys5L5EBP7zoW
         7u6d1djAXYDo2TiBCGgXXwHQ4Gy3UC7I0VQTnkmQbrrwh3RKHBQC/NgQxS00xQFC5yUf
         8eUQ2tqM7xPwgoF1iJCFOzq4Ndfm+dsaQOLzfdjAx6DuXvMtyMIQ8gJYCQRKNJODa/go
         d1rLzlA+evGHy5mLw5J6ZNb9cfy/jtsqBmhfalW6xC8z0CrE53UezaCta39F5SCNZw2g
         6eWQ==
X-Forwarded-Encrypted: i=1; AL+hErGF6gfkjlOxdS+hzn5/NDCngrcXE4jnQmeirEEH0gMC/hKY5s/tuw+If50+eOlbLdeloAnrPnML0/XI@vger.kernel.org
X-Gm-Message-State: AB4q+uEEsHHYMJG+W3iMgoZ7n2RXxpBbRf8xa+xTuLKvzsASzYSPL3hf
	3WTnQJoL8rPxiLD8D6Ysfgi0m+yb0JMsJ+4a9bTQWgKX7GD330NzjHDcu8xO/VHn/NG2cEZmW4p
	X0P2DD5k1RauF3Nr9qXRZ9KWgfPv36oI=
X-Gm-Gg: AZFdTZdQ0K66IUyn20WqvJLrAuaJuC5cshbQQSQyTcFkU8lEyO3NICijLL/p4OYxZZ5
	RZojuMfBWb/bvywfLYxIZi5v97xRx1BzlHwB0tzvsIs3rbsOiJAxHGki39fjlaOWp7Q6r283KaR
	qoAd1MVybY2pq8UKXY3+0cILs8taWAyi9Y3cnT9FC0GGNyXlYjnW4JkZXzBJS8tOjf9K7To7RKG
	4jKYv59/O0slxEBFm8rnXKLEvS+64EHPm9giC7cHAcwPdFdomzJ0/MG3ndF8AxEP4YTqIyYfN/L
	4AMk/w1oSmXsx8XXNEcPOR6UzkOsmqdbir8M9cNzAiEHlkiHXTMjHSFg7xzQV8dfb2HpOsHcEcG
	eiMcdSeaFjjkJREJcWowVaY4AC5978wwkpBR4o52MlgZckX3dDINctedhhpTrevoABcqDazarab
	a5SxfWMfbMHXqOOF+dHrxmnAoW2d58wb0SbPsyUGBxeUrCXMu1D7mjQTYONd4Wqrhv0khSMF/yi
	9nPgbp9mjobTRLUDS88miImuqakkHK4k1wW+YJqeVjW/rVfoRoOyy2gr4JXETiBQ556VWu455g4
	QONPKtOg4hXfqtSA2KYNulUM8MSJs5g=
X-Received: by 2002:a05:6402:450b:b0:6c4:4384:49f0 with SMTP id
 4fb4d7f45d1cf-6cb349b2505mr378095a12.13.1797484284815; Wed, 16 Dec 2026
 21:11:24 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260312193717.12221-1-rosenp@gmail.com> <7jwgbrijeldghk44tdg2be5q7o7vuj5np3nlbl2pxuln6c7ll7@ntuquxxdnfmm>
 <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
In-Reply-To: <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 21:11:13 -0800
X-Gm-Features: Aa3M54og8V2MOI7wnOTfK4a4tCVxVilSVGgdmGodprgqTdqXnivP7TJ0Lbf5RaE
Message-ID: <CAKxU2N8ysWykVBcrwJ3s3vkKgv3M3b4THg1ihrfsA3pr1E8zdQ@mail.gmail.com>
Subject: Re: [PATCHv3] gpio: virtio: remove one kcalloc
To: Linus Walleij <linusw@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, linux-gpio@vger.kernel.org, 
	"Enrico Weigelt, metux IT consult" <info@metux.net>, Viresh Kumar <vireshk@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"open list:VIRTIO GPIO DRIVER" <virtualization@lists.linux.dev>, open list <linux-kernel@vger.kernel.org>, 
	"open list:KERNEL HARDENING (not covered by other areas):Keyword:b__counted_by(_le|_be)?b" <linux-hardening@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Mar 16, 2026 at 7:01=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Mar 13, 2026 at 7:09=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro=
.org> wrote:
>
> > I wonder if it is worth it anymore. Why combining allocations is better=
 when we
> > are ending up using more memory ?
>
> For the same reason we are starting to use Rust in the kernel, despite
> it sometimes will take more memory essentially. __counted_by() enforce
> the same type of runtime size checks as Rust do on arrays.
There's no runtime checking of this. The variable is unused.
>
> Yours,
> Linus Walleij
