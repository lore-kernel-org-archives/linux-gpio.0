Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811325;
	b=IxAOKmOOxc5NKz/voZE9uN6eFOxQPBUuH9xukcYcEH0dw6b4Zfx0XWL5w/Ya+ffOnQba
	 Uo4taBzfu+CV3ED2iwCm+OTAwOCB6x4DcVnBZFDqIh30D5ZLwaW5fpFIDhiy+rTkrXK74
	 OI57uFJrN256iKBDQwY3R7AI8S1Q0GNIf+k8QB+jszo3tuogGSSLWc6fl2mwN4Od2gEsC
	 WIU8vZL4V6ctnF3BIOfFFmPwpNjMkHeV5WgAogcaJKwRwGmzN1j/mCFwkg3wVuYHVusWJ
	 YP+7T+lkBI0vXPQd6HHYWRQdsIbAcJYPZ/n33Gz8WuhLHDw7zP+8CPSITsQfOo32WbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811325;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=t/l8apGedrCUvS2hY1W524eBIMPhwT1eoyprMKFp0xpXj5YeTruxE37JFCXyIjcuAlJB
	 LXO13wU4ZMnY5iVlU2IRagRBqh95OgY4lpEGdogJGjNnlq3MJYoVdaC/qlrhhlEuP6gbo
	 sobnty5wVtf4e6m0nuEAM3S+j7ekFsV5hr5kbD+Tuv9LB0THtlYQplbQTwiNWbHxeqDtz
	 +fhQFiBkt5DeB/ZP6VsdIi3JtFG61gY+w26TIEY28AL9kFYvslwaZP2CdW7vCH4J2vBLg
	 DIEpMtDeCijde+fHSNCqbj8jtOdqDE/NHuF22RRGQ0/kwHeKnfQfBElXqlnlxGfpQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=p5l0gpWD;
	arc=none smtp.remote-ip=54.240.8.53
Received: from a8-53.smtp-out.amazonses.com (a8-53.smtp-out.amazonses.com [54.240.8.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FFB606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 10:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FFB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=p5l0gpWD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811324;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=p5l0gpWDt3NysX5C6kuCK7+mY6byAxN9KMcQKph4ZzHXzbn35MiyafYwh8/3WE33
	wkjGRF+I4WEbBM37moadrGEc3FNSKYTSjSjTChEKlu24HERxx+xQI+EX5fh+rfkOVAw
	AI+DD6orHsLXZCrfVIyrE5JyWN585WdqsMG8fOFQ=
From: Customer Billing <support@mslogicmx.net>
To: linux-gpio@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8D?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4cf9c9-f0067eec-949e-48e3-8a24-6a87b953aa80-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:15:23 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.53

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
