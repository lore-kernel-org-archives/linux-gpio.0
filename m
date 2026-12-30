Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.151.28.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655367;
	b=ZrUk6Ms2VybvnzhcLWYWMP50lnJDxkyBroBdAZ0Evmqyn2ca8jQJ/S5dk1hhDFW1Dpb2
	 G5BzDnmGk46sYv9J8PsZGg5MAGEk+QYCokUYF6nuhBfophfAxpWGJMNvlcBMalj0vUCyY
	 relpnieNKM5T1pVTaEwv+pkz7L6j1QSNCsmgSaN7TGXpcEXsP3laRmnYPKZzy2I04G0h9
	 yy11YJT5hLIGXCS+uR6mUiOOnBuKZgAoCl4v3J8kUSnhCdrw4+s0GIxixaGCdcVIglAF2
	 wYFM3sJhPu/jPypnpEKFQpfKkm9moJRxwxkd1h4fstloSuTLm9g/by6j2RU7jWUVGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655367;
	h=DMARC-Filter:Received:Received:From:To:Subject:List-Unsubscribe:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Message-Id:Date:
	 X-Authenticated-Sender:X-Scan-Signature;
	bh=J3xa6Ktc6Wr4kvgiGIm68EtcBUhqmjXaLA0GkXmI+lg=;
	b=yZqAy0leKGzc0lyP7BaBMtAyozHwl8tVIN7kbmKH31gmElfR4NVZs9Q7Z/wKHdBm2RzI
	 AIYH6QyrTj8BfTj3h7uCtzmZR6WXhcuqPuBdzq3IuAE7BYBQ/Q2oaxUpvrVnJ7KlGjeSj
	 JQIaBy1b6X47eHeOcntQ/bijXKIZL78E2dSrXVkVBIhgIFlihWVRgIkm3bdS3kDka5BBb
	 s/4AkOMqYHcv+N4K8822+gLR0lnaTWF/eae5caaEuiYef0uJ9jtu8jDys0wVopTeCqtsP
	 8qHgTAGisB+QhnaQxQaa9nYO0PvYRgvWqQKITw54Bs/fThAhmZ3rcCS3XWxPMVUZLvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rapidregistry.live;
	spf=pass smtp.mailfrom=rapidregistry.live;
	arc=none smtp.remote-ip=185.151.28.66
Received: from relay2.stackmail.com (relay2.stackmail.com [185.151.28.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF4F606A686
	for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 18:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF4F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rapidregistry.live
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rapidregistry.live
Received: from smtp1.mail.stackcp.net ([10.4.12.32] helo=smtp1.lhr.stackcp.net)
	by relay2.stackmail.com with esmtps  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.4)
	(envelope-from <todd@rapidregistry.live>)
	id 1xiyQJ-00000002NYC-2f9c
	for linux-gpio@vger.kernel.org;
	Wed, 30 Dec 2026 18:29:19 +0000
Received: from [49.207.147.66] (helo=[192.168.68.101])
	by smtp1.lhr.stackcp.net with esmtpa (Exim 4.100.4)
	(envelope-from <todd@rapidregistry.live>)
	id 1xiyQJ-0000000B4h1-1URW
	for linux-gpio@vger.kernel.org;
	Wed, 30 Dec 2026 18:29:19 +0000
From: Todd <todd@rapidregistry.live>
To: linux-gpio@vger.kernel.org
Subject: Attendees Details Available - Ebace
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <E1xiyQJ-0000000B4h1-1URW@smtp1.lhr.stackcp.net>
Date: Wed, 30 Dec 2026 18:29:19 +0000
X-Authenticated-Sender: todd@rapidregistry.live
X-Scan-Signature: 69ed9143937b730ea081f496f1212133

Hi Vger Team,

I hope you're doing well.

We have the complete attendee list from EBACE ready. It includes company name=
s, contact names, job titles, email addresses, phone numbers, company address=
es, websites and industry segments.

Companies Included: Business Aviation, Private Jets, Aircraft Charter, Aircra=
ft Management, Aviation Services, Aircraft Maintenance
Job Titles Included: Business Aviation CEOs, Aircraft Owners, Charter Company=
 Directors, Fleet Managers, Aviation Procurement Heads

If you're looking to reach decision-makers from this event, I'd be happy to s=
hare a short sample so you can check the fit first.

Would you like me to send it over?

Regards
Todd

To stop receiving these messages, reply with =E2=80=9Cunsubscribe=E2=80=9D.
