Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646862;
	b=nhH+Q8s2l5tG7VDYx5nwAiEgt6Nlljwb+VD5x3P9USg+b9+slFqIZo0/PvOgLRPtvzxJ
	 DHNBTl9ahcsR0HoKzKjtu2BFpKf/qV/cS9/1H804FklHQurCOOL8NLW+5S99C/3Yh2T1R
	 vZqUYu+nz7fYBa2+kviN8ckKs7VCVM9/8YFzDER9o/KNt3QYeNfnyasHBY8pJi9plyECd
	 ChgF4o7bbh6ryDOj4+Sva/KvVGaccq4vvOxrzJS6GJd/tJv+h0N6bm5qNGIxA4yR9yhX0
	 n8beQkvDHBfpAEf2HqPsrM5HEVObQstWHQzgVjik/aI5WW23fAXlTTzpFjw/jMBtTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
	b=0uZ8AGDoyk32TY/xs66KfzaCXTVWTblQNafP1WswG/D6AeNrF42Saxvg5Gsna0KwTqdD
	 TLt0EshNElzQ+0YxQth8S887DOWlkcYp6Z/5hWX1+x1p+pdRvUBYKB0FAl+TboTYyLXO4
	 FBEB2RyXQW5PldKJoV2xUJ5uEeCUNVzHarvGlHW1A4dKZtxJ8xyA1yWzYVLG+FWihZCfI
	 8ae0TgQlm+w3sAITpvu3QRZmZrrZU7j13Hurqd/0FTLj7V6Z99aM/d8rl5Wq9tosWfcBI
	 XcuCuWBbg5vNdNwB5jL3FYCuPJKzOveHkq1Mb5os7F5AF2cshfIj0I0J5NG2nKJng9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDe3KLvd;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D810C606A31D
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 12:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D810C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDe3KLvd
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so2125620eec.1
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 04:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646861; x=1797251661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
        b=XDe3KLvdaoXu9ubY4O8A4PGVgNrM1fZvBCrLlTtQ/Iyg4+XWM5V0QL93UKAmxknD+O
         vROMM1OMfU5AjAxpdP12fJD653UWPpUhQkYwvyoYmw9waZsA2QT/6wBDZzZzH/j/Z60W
         J/mIb9FyAEpo09BjuZw1mYfVWwQdeBehDv58MtA1l/waQXuloWhv5uDkrKkZz5izDgOs
         HshrWlKOectv7XNaD5loTpcGfC9mGUlq2ZIjocWAcpcmiO4yfYi+25FY7ibhcBtGgsnZ
         PszFRowlXJ39qsbGX+e5leRMoSX48MZqroxuKu6kNnBJlZh9erYlzX3+kGyN08+CPjcn
         dj3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646861; x=1797251661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
        b=E36jPcufrjPYznZMMBZ7bPUfeOQLqPbY8HqvICFZEDrOnF8iG8jaoogUThTa8lBB+d
         O5DFUBq/TaTmjLPhiacjjZe8yv5dUdF+7qhvspyaOWQdQswaACjeXlPcdXqCIDYTlkum
         VMtuFgyFDpSYV7PLNqOYZo85zKpyHv/SXdyYjFi85ykzThzI6Ri4D/nam0hTe+smukgJ
         z4aLx0qDNHKVWfKdtVxEkxRYwDkvIwLPYBhzPI4ECwttJxiZNEOJXslWo5D7dXbFDkf/
         VybVL7RvNrVpJOuuWXhFa4ymEH3SgIX1W1i/VBV+O91wjKX2eI6tzodqSv+VxgPtn0VG
         /NmA==
X-Forwarded-Encrypted: i=1; AL+hErF8n7ZbR4cdRSQRzlmnB9iKEjY9gacZ7Vs4xZ28cJKLf5YIZkOelptKafx7/yOpNcv2Rg04XoGTSdW4@vger.kernel.org
X-Gm-Message-State: AB4q+uHnMkD8QHeJsH3STlQN2gDH8A3XzYcoymxDJXcJdOjGbZ0AXMj9
	YOY2b1byj6T4ECuvbLpyFuMVYy3O7E1OFniVnxgwZzjGHaFATclIWN3y
X-Gm-Gg: AZFdTZdjwFb34MzrNhld5PLBLx5L1A2RtFT0VR5+6tZ7MlJahGYmQ+X7kmPAyZz2eTN
	UxhZsSczln0koj3F/U02OeLEJY4h8bMm27kqdDKcpNEsOviZHI/KHGXSCE86+RX/S8Fe05E+sNi
	t0/Hb6TnPA+u4SFjYgE+e7OCYlk+4xwjAAMTFtNWxbNsmoZ2tqKuQpV2AT+k9esXwdbPWvfZFnq
	SgHE3pdXlU563Tp0F+6C/7lLuBBTlqFPZAEEVYcYrW4swq5FHhsMou2bfpY9nTPZo2S3GxtcTZB
	l7iShv5YqYMkpSJsSetcGJZP2hMqLtd/0DRAwbB5mRG5OIX6GcD/yQbximnLG7fzEAu5c2UV7AC
	8s11FZIsbclEeTJQZRWOfV8LBp6iSppRYrHHK4Hzwpg4qnISW2YSBBHwvwpzgXqrt9zSW8sUYcN
	/Z4P1BW8BoF34LjqGfGDzhnYcOPQHG7xSK2qCAw9uaMlpbJOEd2eODhr5YzU3siWaCU3FoE4bXs
	GGdN1E3yzQzr4QbT3wp5mwRlck2K5ewqIzwzX3x78SrOry91Jc97LGdrNq2evQoBmAwi8iAe1rZ
	Am5kdND30qr8YiFgSYVo9L1hP3r/jGDcZTmqPHNB97ttEuZbqDyhDGfp57pAdZ1jWHM+R3yCToX
	xRvAlscDbQxVR4t5wQ3tATg==
X-Received: by 2002:a05:7300:d0b0:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-3875219a763mr11358384eec.20.1796646860752;
        Mon, 07 Dec 2026 04:34:20 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:e559:6ee9:ddba:455e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm39373451eec.29.2026.12.07.04.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:34:20 -0800 (PST)
From: pg.radadia@gmail.com
To: Greg KH <greg@kroah.com>
Cc: pragnesh <pg.radadia@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 18:01:54 +0530
Message-ID: <20261207123343.9766-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120750-dock-shuffling-8305@gregkh>
References: <20261207035220.15620-1-pg.radadia@gmail.com> <2026120750-dock-shuffling-8305@gregkh>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: pragnesh <pg.radadia@gmail.com>

Hi Greg,

Sasha requested that I resend this as a partial backport of ec963d04ca86,
taking only the linux/gpio/driver.h include hunk:

https://lore.kernel.org/r/2026-12-06-1-daily-reply-0016@kernel.org

Sorry, I rewrote the commit message and used a nonstandard upstream
marker. Should I resend preserving the original upstream message and
adding a bracketed explanation that only the include hunk is backported?

Thanks,
pragnesh
