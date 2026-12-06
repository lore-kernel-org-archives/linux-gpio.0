Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524245;
	b=fSnW1APlDzkFfD0zEKbkPd74H6ogmnCVjf2vhX2OVsKeWwhP7yKnlwgc5J1u9VsOTa8B
	 avVsWQjnlT1IKLHuz5e5vYPTRr8wqOr+guCgQH+JRfjTe/ElKahPJfn+rDYciOb4NzM7I
	 7C3wwOqyZIBvR0XZtyZYfxSnJamLRt6fBm8ZpTg3o4+kY99U/hbQu6VNKOeNszwSqfpMv
	 wnAbiaHtqFh2fX/O6Y7Av9qS/PUyZb6JA2X0p3HAC+eZOruD50vGuG0j3XOn1Bh/Tr/gY
	 RWQwf7x7iBIfE8p7iFYW/alUq44jguy9WQUzs2UAqK/y1zZJ8u3PnZRy+8VbSdYhjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
	b=cIHxF5hnyN6w6mjOA+0khh+9kQxtdvLlA4YxveFi0B8d1gKu7JukcX6h6WUKdqDm0N12
	 bulDNqtmXwL3rBTzrd1ZKDO6LyPsdWnyAWs0IleyOS1TJDdLAEnJj54jiK8Ea3+fC76Yf
	 JuIegReRT+7A0b+hcFZgoNamXodYTbNr92Ulvlz0sUjRsbe9CLb5VZQbDBPiD56NGaj4b
	 5Owctq6QxotMmhZ7j7rLXPYu0TWrhJAn97eXbRUsEUiUFCArgEnQqXlgz4dQ0XugGDnTF
	 CtXUwI9Llp/TRW8GMU0OyvXi4fMiXmouQlN/R/s07ZvUKEUXha2r998ENKRHpZ970pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m13xSjNQ;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0B4606A31F
	for <linux-gpio@vger.kernel.org>; Sun,  6 Dec 2026 02:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m13xSjNQ
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso55451b3a.3
        for <linux-gpio@vger.kernel.org>; Sat, 05 Dec 2026 18:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524245; x=1797129045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
        b=m13xSjNQ1oYkpKtLFDowRtZGeDIoIAYttCxe1EzjMNaZFhWtkQdOyZcrAR88C8418q
         SgjEAzAZVwegfZW5q8jZrlJpCBTqiqPpo3ZU9U6JXlFlVHz7HrWpw+O0nd8rikkBF+HR
         JlqQRhesREJ7KxPtyH6Ivkp2hv3BxaH7k33jNIGLIc3wnO1+VWClRiLMq9PcAr+FiOu1
         sxv8A3hJhRFm32bdtWn/zq3PJkrLRmniIueYB+zjI9hS7SZdZSyS6BDxnoPYgXUpzEKD
         3VRbzsqkTK1ICbKTjJKZzRk+zSpQKKKhisx1Y6GynSjae9k9kwSRHzhcqvXfwXhDCC4V
         9pQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524245; x=1797129045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
        b=eQlzNvd0sUn7fxeb19JUH4JRtpOaQN+m+6qPEytdXot30I9Da1c6onqub4N1Wri6x6
         GrXXRA/eQcJHnX2B4XxOabonx2OlGNwuQv4yn6m2pFdW1OCs+wYUr/ZpF4k8RRBj3s9/
         Fd8LsYhT2PRGERj1xaCTmj1C2YEnrEteU3Z4nC0D+mRNfNmv2QxIfiAc/FWBupxHGWb6
         RqH+tAoDztPZwNLn4sw+561qUiDHoBpfevkobF/6SyJPa4Mqcu61tMekDq2rXCvhnm5o
         mAeqoLMvV3xTPQJvBz5d8TkukWf2IX+96Sbzj2d0I9sG/wm3OQM23IjtVwdX2Dg2I9fv
         2kow==
X-Forwarded-Encrypted: i=1; AL+hErEVDqaoK1NvfqHYMnI/2J5c1ZaCyHpX7l4gbHwMq11dX2RAvoG6wyPUdtnpNcFdQnNhYE6pSH1x0KOi@vger.kernel.org
X-Gm-Message-State: APuU4Z94BCzK2HcwZsGWwARf53SaT3lMj5SkNcctFqCDXc+j0EYu+ElS
	nJ5ddppGxjs1DHSMtOpGUg61lhp5gya1C5RvqlW5jpSZgyacVghr0cJO
X-Gm-Gg: AZFdTZflYGFB80vpOEAcMufoK7UNErkE6gfH9DcHTM1LhSDmvJSVvg2PSxMgCKDj5Yc
	Twz/OA44Ib4GBxpRhf9PJuJR48ADA3zSWTCJKtPCofED0RTUzwMpRncYwTRdYDGTw9ySjmjJ0WN
	m1Goihq8cclaGNmdUSwHHOasZCbvhu3vGegq9T+2LTMKDqonxQBAdfpOuJt2KFSrvZTrEIcCOry
	nGDwAgQ5EL+zzOB+t+cP1TzJjjvQpOV8pK39pK1EEXRXDKHhqI18VdPt9uXN51oLFEi2/MUxmKr
	Afwk418MkZJQQOd3x5QUri16uyQtsmPJlnWRGwUuc3zDTAr38zcgUqj80EshNHl+pnM/lHc5ofD
	Z2Z4BcGnL0MvXmE2z3Evl/HNbW35wiyNhcoil/XkQScfNNJB6B6zmsP4rd/AXV18eu5vBkZsNWn
	qtFDJin7X52/N2BNqAhRjKyY/SJDmEpXj6y26Ewx6uddk7XAiK0vUQXOMvycTSCDJJNwEHys+Fl
	fbEgtqK0XvKfpTqLaRrjRy6eb/a7S9dBq3SB9ajJEO7lHKDk6J3p5qxDMHSOLMhdD9YsuzIDBUb
	TRSSHVRD5aHXnpvQYu/juS+q/dBIP6T0Y5W487Y3JrCAOErO1D34Duhwx0B6EKx55kynS3Vbp9k
	9l3cQ3wwVDMV953W0M5HXR2w=
X-Received: by 2002:aa7:8892:0:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8e091dc9b1fmr1441276b3a.22.1796524244798;
        Sat, 05 Dec 2026 18:30:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:43 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 0/2] pinctrl: starfive: jh7100: validate pins/pinmux groups
Date: Sun,  6 Dec 2026 10:30:33 +0800
Message-ID: <20261206023035.36598-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The JH7100 binding documents each pin group as using exactly one of
"pins" or "pinmux". This series encodes that rule in the schema and
keeps a small driver-side validation helper so unvalidated DTs do not get
silently accepted.

OpenAI Codex helped draft this revision, and I reviewed the result.

Tested with:
- scripts/checkpatch.pl --strict --ignore UNKNOWN_COMMIT_ID --git HEAD~2..HEAD
- gmake DT_SCHEMA_FILES=starfive,jh7100-pinctrl.yaml dt_binding_check

Changes in v3:
- Fix the dt-bindings patch Fixes tag to cite the binding commit.

Changes in v2:
- Add schema validation requiring exactly one of "pins" or "pinmux".
- Factor the driver property presence/count checks into a static helper.

Zhiqi Zhang (2):
  dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
  pinctrl: starfive: jh7100: Reject malformed pin properties

 .../pinctrl/starfive,jh7100-pinctrl.yaml      |  6 ++
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 2 files changed, 49 insertions(+), 18 deletions(-)

-- 
2.54.0 (Apple Git-157)

