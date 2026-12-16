Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433242;
	b=BK0QCFwE+mBy+RWyncs4dEI7iaGoEwpnpND5rT6nleTgQzHafDxYT/Ui3UVAAyBK/3PY
	 QgX0dJaYzPp/hvY/p61KQKuTiECXrqxWC2ka4jcZ8ge6G3zcHqeSpVdq5/pjVp7P8AN5C
	 0umwclCzCnWe6HLtFQMlMrWqcqcTBXWvuZ1cK6fPGSbCGQK0uC+fw82TbFvmMtbc+p9xW
	 n8YLjdqOLUZzlV4R2yGMCdEw656hf5sZBz8J2Ok3+9NFHbM7LA1cJUE9RAOy8lLxcOYXs
	 zJULIlCs0/jEmRlt0MZzCb9eKx/e5abtljB/RmkcWPz7822eAQcQAaUmjd2l3yjwKyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433242;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=V6eYLVvNuVK1BJaJkJhd5w/tuQE4ZX3fmjp15QHr9g0=;
	b=Q96x/7Omro5sfH0V1jAw5hbp/w5lSyrbWFejw8Xhok2lDW9llTyD+i2rMuprQhi7iZJL
	 byCTvZFWKKlK3yLvFQoRmNl4SpwoJ24kHweqOaIkUZ7vxj5ApKSvgkB7vrHkxcU+k32Hv
	 4wIkW//7GOPVjLTf6qFp9lPLNSrYzHTJSYVK5M5ZdD+AwmsDABO+hwqGoUAPcqIN78W1Y
	 OMwYGdKYgr522xjWCHg0OQBgR81q1UiTKeN60CndmFWWfWCqlcbnmPU9bhmhg7KYJ50Dq
	 H7NTkg1QG+HN80Ws/WsW1Tiqd72U6f/VnQR7DzR0RZbetQfQobalJ4GAZMADKd/SMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=pRU+TX3s;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=07H4Pz1Y;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A15D606A321
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 15:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A15D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=pRU+TX3s;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=07H4Pz1Y
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 114C9EC021D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 10:00:40 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 10:00:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797433235;
	 x=1797519635; bh=V6eYLVvNuVK1BJaJkJhd5w/tuQE4ZX3fmjp15QHr9g0=; b=
	pRU+TX3sm2KMi+WKf9gGcZPn/hKIFHsc3heTHZOg2AJGseymRmz2rAlYOKvSY1bA
	Xxkfbk4xbJ9PVRXDrFq2Yh82auZk1j0WyyghkRpmOlMTP74ZVrDwSqaeo0/k7CYd
	fEDS5IBfdsnDo+MQFZD2PQUBh2P4AHre2jbq5iRt41iVh8UbqFrDSmXhfCPiI//S
	VJtQfWGpztvdrEB6iBGHYwM9VjMdhdWAYMfaqai5DVev2ptItAJk6hVdAwp7CpHu
	VF7ZRZK1Z3KQ/5RgPAnffPJ8UVtDTjcH7MHwPR5Sybs8vcbKwaJNPrgZHOATUYEJ
	JIYLIYGIcg/tkLdduxYglg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797433235; x=
	1797519635; bh=V6eYLVvNuVK1BJaJkJhd5w/tuQE4ZX3fmjp15QHr9g0=; b=0
	7H4Pz1YOTwQc5bjKJ8WqCl5iG/Y+ExUyRmp7ss4guQJsOXyPewbcB6k/3TK1hNJk
	HmYhvP9MVZxF5r0TnuQM3EQPR7WSPVP4f+7ctIY/nCGxHygPod3ASXLh9WlLbabp
	DE95Kef5gHKhBZ1/B8EMhnKGs2mgT+csMt98yDEZr80dk34O8nrLGvtpwm2pS3N0
	xmGGUzASVkPOuYNyn0j/bCdleSbUVcc+q8V84MEA7Cg4rWuOjgVtlt0O3BY0idhu
	uegfoE3csU032gIbnha4wOzzVvhA79BLkJWzA+csU0OtaSItO28M5jUu/3kVvXMv
	eQO02xH9rJYNLbLAGmGag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797433235; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWdwaW9Admdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:PtE2pjXvrideEgProBjDRcsjf5CTxmHQKXqwwpqk4c0KZoL
	WPm/Gojsfdw6HZR11rgydAlsYZMwdU29nHpnCelTqFDzcg99qYDSWNbJJUPl9oE4
	7GDiGwZ7j/2qthc0LIu6A3HQ6XSuL7tVioG4btnnVl14yjhxoVV3sLFG/ba/Gbtx
	aUSkg5YzzgNmSawq443n8C7r3ds7uo/laGDxgKegVLrfGbK78Us1XU1FQlPPrm8y
	IoaPA2ELNXahjex6TQ/TES1m8YVJzuJeanFjmiM6m0sVA1Wqfkk0SqsNiLCW6af8
	PuSA0scDL7Gf0RwXxi9Y7v/rZKJT1fziK+M3G+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:l7GznrKZB9PFitEnjR07kB6DBtHO/6Ltwz6WG3MSZrM=:DpION5mOXSSdQMLtbGFrkAwLHz9Jqtiytt1Itup3G6Y=;
X-ME-Sender: <xms:jacia0vdVv22Ec5rAW8PPp1a0XVe__sNKKTkLh5RR5gQ6AGfloTIDQ>
    <xme:jacia8RugM9QfqE4JbSMlVVLw1kJakKTFxSpTtfoGtlqmOhvArxLXNLCVB9Qe50Sl
    BckVIwO94Xc6vYi5xctsFpRpfvROR4JWJWPIxjEOlLQE4Gsi2rIWvi8>
X-ME-Proxy-Cause: dmFkZTGP6vN7qeiU0VmdEZnoEmiZJ1Vv7boBkznFXjm8hQp/R4EAf21xiTaX5ItZXFgYS8
    SxDqT5WxcFt+2MjD4SUGuyJVAYmq4E0aEoRY3jZE22Yk4SDU5Avxu0jA46O4T7Yfo9WYoN
    F2jihscebfkI+CeCxHWpeoVHAUTBVhwiAZKWWEgCk9vRedboEMNbT+OO2efV52BZo1WH1D
    CuXeGi1j2kqHGOyt2ZP/0b8kwRK/lkv/8f6ZnN0EqheBELM9HgApQb+i4SvxjQdYWbQ1WG
    p3gp82TE4Jx2+GxWbyVyWqM72IVrFTxYJiNsepm/axIZ+ywLzQdLnVr4zHPJ+AFqIvZYhe
    OfocUwWlS94wx5OcrwdLZ7Dd4mDSgNrdHg7tilfz+2HDgM0+gNuBBz3vqlmjNvqc3AQlis
    wISbzJSrtFKvL6Qs+VVpq+nIt9poR5GzoZFyjQbG+nvrNLqJ8G/NXhYEgMLvG2fWsmycjZ
    v+uK3Ef55nwLB8kJ3+jBYkSZK7MzORLkfl2sN68qEdz1teQVUrhwJZfW3H9giB2lIG3hSn
    rm22M6aHKuEbNRcmaw+G9cLC1/REHkP28VngoGw+OTGeUAQDRuBvEu7cSCP/eVLkaGJDpi
    Bw9iEzoOsSZy1ybzxGD4G3/JHrohheKFeUCA8Z05elhJeI5eC7Vq1/LiaL/g
X-ME-Proxy: <xmx:j6cia9mVWy6bzR1yu1hsBtwuvi9HEvIeDzBrAvwri219yprVLmfbFA>
    <xmx:j6cia4YCyvUHuRsIqG4L6YvNmB3fv1ZuEdhU6xyADjYoL7MG9DwKjg>
    <xmx:j6cia38KS4__Wu3cAOYSSZpqZSCMsCs-FKitxx3vDjoo5X3CcRgy6Q>
    <xmx:j6ciawESVn4Vv1EYB3cpflhH6f3UJLQ4kM-g0WX86JDB7gUc2pr7YQ>
    <xmx:k6cia0F7GAbnsdmJPNo7DrTmrcqPoyX3SnlL4Im17bbW9vtgvMNsRILD>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 78A7732A009C; Wed, 16 Dec 2026 10:00:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AHaruv5fOK0o
Date: Wed, 16 Dec 2026 16:00:09 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Bartosz Golaszewski" <brgl@kernel.org>
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Linus Walleij" <linusw@kernel.org>, "Chen-Yu Tsai" <wenst@chromium.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "James Clark" <jjc@jclark.com>,
 "Will Deacon" <will@kernel.org>,
 "Thorsten Leemhuis" <regressions@leemhuis.info>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 "open list:GPIO SUBSYSTEM" <linux-gpio@vger.kernel.org>,
 stable@vger.kernel.org
Message-Id: <cd2f519d-ad9b-4a50-8ac9-f8aefe384f9f@app.fastmail.com>
In-Reply-To: 
 <abb3foljdga6bdhhicsixgp6jj5mh2s5dytuprjgs76whimlgj@aazyg6weu7xw>
References: 
 <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
 <35af0b6f-1c9e-4907-bc2f-717e44525490@app.fastmail.com>
 <abb3foljdga6bdhhicsixgp6jj5mh2s5dytuprjgs76whimlgj@aazyg6weu7xw>
Subject: Re: [PATCH] gpio: shared-proxy: make the module built-in if building the
 onboard USB hub
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 15:37, Bartosz Golaszewski wrote:
> On Fri, Dec 11, 2026 at 02:34:28PM +0100, Arnd Bergmann wrote:
>> On Fri, Dec 11, 2026, at 14:17, Bartosz Golaszewski wrote:

>>  config GPIO_SHARED_PROXY
>> -	tristate "Proxy driver for non-exclusive GPIOs"
>> +	tristate "Proxy driver for non-exclusive GPIOs" if !USB_ONBOARD_DEV
>> +	default y if USB_ONBOARD_DEV=y
>>  	default m
>>  	depends on GPIO_SHARED || COMPILE_TEST
>>  	select AUXILIARY_BUS
>> 
>>      Arnd
>
> Yes, this looks better. Do you want to send a patch since this is your
> idea?

I'd prefer if you can take care of it. You can add
'Suggested-by: Arnd Bergmann <arnd@arndb.de>'.

If that makes it into 7.5, you can also send a revert of the
revert of your original patch to soc@lists.linux.dev.

     Arnd
