Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208056;
	b=WqV9Snit69LhDRvlxLH+WpjYHxqCZ/BOF/QVGmTUEB4TMHWJdzcQnH6YK5y+PAh3vOLC
	 RJczHH8uTFKD5Q99qu/nixZaD9tEpcQTiYawTm07Vcv6sxVPOn9bSqrgfM9hXyWFnPjXT
	 NJDUHTtGjUKm2ZrXTuMXOuKvUpAixUrkwg+lLBIVFQU1DvCfjZKlTkA+G+As56lA8p7oj
	 kiHNmCwHRnsenmYJoEDr7LVf11y8qVzfkTzpEJ11uqSPppZE5IOM33YwARPEr7xSrbTlJ
	 5f3cMRm/21m+m4pdMngch2DM5rp/mTdduWHnoe3oUuyZosbeAx+lwXA9/tcLc4nomdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
	b=QWkkWcLV+le46Ecz9Rbr0B4ECH4/wGLY8hI1S5B2txUmxG/fjx4wRji7Wb4ZD/v8x0rj
	 BMh9fi6bopAsX1pjBltQb3wpfAgQkg2vLZt2DHCTkxHCQOLUUq+og9mZqNLV25GK4OBhC
	 I6JZU36ZhB6C89RtnyC3TP+sTkJiEjBCCh0+FeohnT7iltGTgwS8sA7AgeDbHz+n/ax1B
	 alEOjcjCg7Wy0qE8ho3VtSXAKvweqqlvMp2MXWZfhVXmLRrebSRyirjxqkz79vQKZbGP9
	 euWMDyqj14Jjt1ECLKpQ1IGZmori2KW0PvGppbYyAgeiVQ2AFvvW2MSxQF+fvzPHPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a2++MbJi;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82B8606A68E
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 10:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C82B8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a2++MbJi
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c336eab8so10458100eec.0
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 02:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796208055; x=1796812855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=a2++MbJi3AEABX3/p/2b5mdN+7gHIwtxV7ZMNP0C8foJVfcDn9gZOG7w5ZWOyhpwsB
         b0o1mrIDD/jywRsvxYXduSn7zWkZxwrHNnxA5AKJVyJ3nP65nHOU8jX2VYSYOfgTGrPg
         wMVAOOoT7wHAxwI2g1xt3uIs4GbvD58QRVHI37RvuosmnEKGKBqwup/Y+4yQxFL6eObk
         Sya6TQpl8MfadUd8cXZ4rv8A/WJcqNXnWcfmlxdq0TUXKRcfx2X1jbWfTfr6fYktnxwS
         dH4oTtTC6Ftv6Xrqyupz4TbWavJ4Hnci9IgQy3OXm07ogQLUBLltC0QaviWR+DDCb4Fl
         S21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208055; x=1796812855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKQd+D5cshGB/4vKV1Y9hZiWFalxmTQNMp2HoqZBHDs=;
        b=rzjKwoxD6ZgcPGAXACPZ7kkjUiCFifsqPuSyQs6QA7CSweMTeWHooU0xsxy2u/hTCx
         RVbIhjuwHIxNhgxg2ue4wW1PXHJQtRO9pU7lbMTQsxLIR9hYZxGhYZRB+1e0MCOHlFq8
         csS0PArq7ll9jqc4bvNssKr7qDZTzFiJYrzVV32533klUvRu1WrnbFSOp9dcN9EJuSth
         BXYnpG0bPzgUOoMYDa4iCI0KmX58XKOWRTrw9EdmpVzi2OBb7OzCloNP3sZnZG3IaS7K
         XGcPtlmADwZ/FrKSs5AGDl20u/09P1LucARMhK5fF64tjcnqXs08so1ybyO4Mv1qK/z4
         qGlA==
X-Forwarded-Encrypted: i=1; AL+hErFvVF57zEhflrfN364fql4nhhxxkmGQyFgtUhEC+JiCNGvOhgAFv/wGb7vveKDWSQUhsKC0YQ3LiHeO@vger.kernel.org
X-Gm-Message-State: APuU4Z9ivaX4b55jbz3V7LcwryKXrMA2f3tltwnhcnuaEIVBWQ+xWaMD
	wmwVnq6xDR0cN3rLic9vnkI7dYoo+rVoFI0kOz/YvrG8Xh7bCnRL4XJWKe9eCa/11Q==
X-Gm-Gg: AZFdTZdZj9gOB/tlqZ88H6X3YfmGzB5uE7pK1V9j49g24uGOGjP0YWxJn++eelfzSw2
	DrAcd0/4Q8WFrjaPK/XfizUjkBsLcjnw1Dsg95nTHTc6wnTzfziPFlKQ6L/4tSlG79keG/375EX
	CdWemDriEz7vAODa9hwF500j0P1nzTqmvzYWbdfW7x+wTFOoJi2bItb3eKBWGwnlvOxSN9csLNQ
	WqDH86QjaJ6Z6pUSpAn7mmTYPYreuUjKTHg3d5MXtBOnthJ9w38uY6PbMR07p3C2y9QydBLQXIF
	Be5ahoGup8zsm98HDPVbFg6uJHjRE3j15DbU79RH230Za4QP6WPo+0itjT2iVHAgGRvcZCTZKEs
	9G1xNzVe196OsPPKR9hAClIq2MkyImukdv/Sh+pc3JOwRiTHFXzTM9ZqxcfW1rVz0aBB5zJJczH
	HpaPDnA0BXzeYe1C4YvCnfJRUtTL4smaPfmoSVZ1GGTg/4ZB39I3F7mxZlKr6Oa4g3oe+T8b0P8
	gnpP8yFogboT5SMbA6xaO7ODj5DkB8/2nuGsZ6ad/e9qyjLA/Vx6u76yrhUaeFAOANthDqxv6vP
	t+Z268kMDbacnp3NWoFwndGjeh4ZklShWVedxB7Tz9nM3IEP57xlV96893I4LrczpAIGvqt9FI7
	AstMgGGX8Pjpam6ddLQ==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr55952547eec.5.1796208054778;
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm78720800eec.0.2026.12.02.02.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:40:54 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Matthias Kaehlcke <mka@chromium.org>,
	Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bastien Nocera <hadess@hadess.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v5 2/2] usb: misc: onboard_usb_dev: don't defer probing after the device is configured
Date: Wed,  2 Dec 2026 17:40:49 +0700
Message-ID: <20261202104049.3885787-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
References: <cover.1794018128.git.jjc@jclark.com> <e0e60a57c500ffbdb6addc268d41b7dcc4cf6c4a.1794018128.git.jjc@jclark.com> <6c9a5589-914f-4330-b3cc-4ccd7d82fb59@leemhuis.info> <2026120143-earplugs-cyclic-e886@gregkh> <9a10ba9d-d6b1-4d85-9b38-eb1e2acba09b@leemhuis.info> <20261201115842.3173386-1-jjc@jclark.com> <2026120147-snuff-praying-afca@gregkh> <1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info>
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

On Wed, Dec 02, 2026 at 11:10:30AM +0100, Thorsten Leemhuis wrote:
> James, given that we get closer to -rc6 and you seem to known how to
> submit patches, could you be so kind to submit such a revert?

Done.

https://lore.kernel.org/all/20261202103853.3885406-1-jjc@jclark.com/

James
