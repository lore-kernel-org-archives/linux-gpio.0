Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388342;
	b=pbCfqY6ewuPHHfa+VwShq9yn+bYA0JYGK6fUo/r1Z9918BCVLAYoPZP6AVKDoBDbKWJm
	 WcGJda9pWgXmN/vc9DEP/138/xQYApbB6AtuwLzj+5uq6mpQcwlYVskdubHWZSSU63dvQ
	 IgWXVFwWVz9AWB/5I9eNT211pAo0dSAFlIRDXlbPjRHLmSUohFPdV9rUw7X/Ac3/fKXIZ
	 zW8ZLNmhDQlj8iisOrBLCJad/C/hEAHx3DlNj/K0DSTB3nNvul54mjdR0bds9SwEcwMPw
	 PV8YgXB3fITYX3+pBNOd7ng910uhxlzMdiWAyCdX5I9DILGPGt9r6116GAlqhu5WdWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
	b=xqDOW6eFBXr/IaXcMzAsa/pYvfkALGpQBcTpaALJtgV27ifR6aa940h5CJvcGCMbZ36b
	 Tx4pnawMO+CrMtzSVovWSDLEqPnST1XEhKKBycDE9osB02YB6QI0Du4dcbN3ZuaVzNfGn
	 maGC9qwguwbWmgIshhY1dtk0PYGDZpvVDuYpYzH+FdhOaWDyNEmVS9ZccUPLG0gK35WDy
	 GSmawHeGJVPMdCGuOTrs2XKmjyJwWeqr8ltQXc0H7KXyUj2tQFF8NlSsVBxwVPZCUvm6l
	 8vtPdvGzvfGtSjc9hEAX93GporGW3kkN2kk13yHVaJRExk4n2RVzAPs18MMo77LHytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsFqwFLg;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B868606A32D
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 12:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B868606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsFqwFLg
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so618118b3a.0
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 04:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388341; x=1796993141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
        b=WsFqwFLgHIVZshJKsiZUGFAfixRvUWoRN9ZVt0nKsZUJlTxTvQojWdpNlPidE8YjQS
         v0HSPjL+dTWQU7kkLTauejrzDp6vjvte+uNeOC4CRNWZz3Ep8k6xcx/keMHeCSvytfTT
         r4PWU0/q4coUcCnvdeovBYd0aoW0SEtuVUMe5dQlgV4R5qfXjKV+AnczQLQD4wEqKwpK
         khc8IjVJlA6QVStPceqMA3/GTxMZfECXC8MgbE/bozPLuIyQyZOOOC8TYbO9orth/uAK
         +GxpF5Iu82niSN9/89mT6i7M/1jt0d6F5t3BbkFMBTg/J+19w1hJnUHSZIvRZTgswnb6
         tJmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388341; x=1796993141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
        b=QpSqUUpJdBqukQeH2h+xGZr6zeduWl2SpWexqFQ9pRcnSCbOVrmyJerrq2rShhm8Bm
         JVh6IhS70qKwx8Lp6rp1MwsMln53aZmuI9AELxIEfadU0sEc4vpvHnoiR5kCk8XOg62L
         DASztJEhX0vLNmxJmhdPshTQGG0Jt0Hoqs7vwSCJRVFwY+QObLF1T8Du1TiPRyfhdS91
         LA352/iQPcoMsAFx+OeDG7Jqr8BikenHLOoiq1n+o5EdLDgY2G4BmdG+sFkY9GFPggYB
         mwGAcxderqsdVtMsOA0pXaHzG2bZ8eOveRjqnfkG/0aReJgx8rNn9Vm8Xc9MBd229DDR
         BRrQ==
X-Forwarded-Encrypted: i=1; AL+hErGPupRU7NqqrAeeFKXjg9lK4mPJxGDI1jGyMle702eWtVkoD9F1g5fdY/DH51XvnALCU0B8v+f9ewCz@vger.kernel.org
X-Gm-Message-State: AB4q+uG217g19Eo3xZ9jrRiv9CZZ6omQrYcSz0iTP7Dn9J6bi/MLPDYz
	h7FhztoOsH+4e1wqev7E7WkpMKsgf5Hl05QjpVqH4hX46EY8ql2hBFEG
X-Gm-Gg: AZFdTZfauDjP54qGDadjUrozMVHGRqmU8tDLcN2g5FBAH3ysGaX4G6T0LxqfM9t8REH
	q7uqDVXFNWqWbu82iIYunguIlpcDM9f4gF2bQSGFATFAmczMvPtGitK0L6vtPzhUJfM0+7GHtT9
	+gitemomqixsH5vM93Q4fqG3yvFJPrHVmbeER5ZHQb/rwMAZGSumX2/rFcJriVslWUua1V6vlGN
	VNoMAHEV/FfymD8nFIEUSnePRHADwMLzTG7tOtk41OSQB0rY6esLmEdilHuAXCEX3dgU7w3d+vL
	mwXpnGW5YQF+POhjJTxABr9YF5oryDl+0otl38n+9QyJRp2fMPQqbN3FFAkMfdt8hgrdx5GHuHI
	F3phowcAkqrebPG0D68h7FvD106e73Q+2LfhMnHy4buOkmzPATDJwfbPsufS0lv/mWY9kTg5qkg
	u2+StQPLT1Lk/PAzy4vGQcJ3lnZ5uun8oVTV2GmISSx0NPubIjvdWvP1Js2PHl1yb+egdp1KWVo
	YhKo7E1bmZSN2zXcoU+A7dFANNAD95aXVM5sLtWzApLKV2RvjhnE+9ge9FYuwo7FzNX379Q+IE1
	yHILUwASOzfV3wARntBVvv6xUgn2HjTQl0lQBSc/TndL+ai//Ld1cEtzY1f6Q3xdpMq1phsA/pv
	z8w==
X-Received: by 2002:a17:90b:4a06:b0:3a4:77b8:1770 with SMTP id 98e67ed59e1d1-3b5e063ee0emr1757844a91.15.1796388340599;
        Fri, 04 Dec 2026 04:45:40 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:40 -0800 (PST)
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
Subject: [PATCH v2 0/2] pinctrl: starfive: jh7100: validate pins/pinmux groups
Date: Fri,  4 Dec 2026 20:45:29 +0800
Message-ID: <20261204124531.80365-1-zhiqizhangg@gmail.com>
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

