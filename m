Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305646;
	b=IKReRuUIhqITZMyx5lDapuvxx3vGNVxEa080Vr4jcDZ6pa3bXhcImLrg1wv5YdG4JHZg
	 QFfnfcIEY7O1Sa9EqDcPQ5ydpZdplwcIduxrq49nStFrv6v21LQhbpNrsPqe303dslrul
	 EBzQXeXWlTMXprg/mbSQC06modqSgtI1Drsvb23T5H2Q1tMZp1+IQJaGgQaEAhXHQozx8
	 fPqMFEkCVqGzgOvmk5EWNDHB5r7+jKSpG8EOONjhyZfgMxfMepFTgIod7ICdaUofWSTTe
	 0GpfqyGLaxRtcAeXzRoGIhNc+jaOd+mATJlTnyf7YcQQ7NbK2VaTNngrzxp7gn5n4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305646;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=5KasIWb/fcIHV2hcllv4rqiY406ICYUmQgKNJ5QJ3fw=;
	b=aBhwDx7aSzowzd2XQoDQl7+RPI9ex9USAHDRZSorg9ocDwFhrQ60WopdYGr8iItO0QOm
	 FlvjpFNZN8Uo/Ns3EaozIuo1jX4ZNFvzh9aDc5qH4ikF4+AXF3lBzQDjLtVL9eXWV6m37
	 EXZ2rrmW7cWURNGaWPb6Rgd3EF3H8bVIPe3DxrbwpgLwUlvq0mvR7aozEtbOCD5WurtOR
	 oBlo+CjUUFQa355NqWEE22kQdATudSqq5vZgg4KGJxvBHM08EEiRrek/IrZ1xnPHvdthV
	 S3QkKjbODrDfXgRZxlWgEX9g26dD6Y4j75LbedX3V7ScpUogQDBVFGBF1HG3V9ZrbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="nNzq/GXS";
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DC3606A31A
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 17:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=nNzq/GXS
DKIM2-Signature:  i=1; m=1; t=1798305643;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWdwaW9Admdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:vnMQM697BmCmvpLrTTyp1uaMzKMk
   Mw7M5oU5toP5JX1bgHupiZ/i2i6X48FLnfNxlGCc5JuiwQyB/+zOIajQonjy7QXKwrThq8Lzdbj
   P+XfsKoSmArXkwk4mRXfzQJuJC05POLzjS1tjDa009tgdNJm7Rivlbg5j6lFV+IK1a7PQDrZ6Za
   7SLuINZfmzhGds3LLnKngGscOZXQGSVEUApsL2wlUSaHUACym3+nHLlKIIk+81q39Dpz30LD61u
   iISPeEHBZFyizLkT4SPc4jlLpwKaMrSK45kZ9el818pZtGt5tRLQWJ+kdErtsHlSN6lQ/DYhemg
   nA8/mDB19FC4LA==;
Message-Instance:  m=1;
 h=sha256:
   qelUKn2O3sh7ZG7KUU/AmNFLjmRO4BO3CPIqZeoIjD8=:
   lKDrDbEfvNT9mGDCpJN+YvBVwUPLSfq7Ejej/awWukk=,
  sha512:
   WWDZLrXZGt5RO8MHezVxcocC47ouHfrmVBhLfgjXd9jmfZ/TeiGnKxqS77S1KaSHL77pXyRnXR3mRJYk6w1dog==:
   w7q5wjMQxnJ8yWru8zJj61yjsX6CV80EHI0rkluKwd5vsTVB184UdJC9gsKOUqm/VToH2pNdRXjK5h3BPNB9VQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798305617; x=1798910417; i=markus.elfring@web.de;
	bh=5KasIWb/fcIHV2hcllv4rqiY406ICYUmQgKNJ5QJ3fw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=nNzq/GXSY+zMJDJSyXvM/rzTzvT8AsVgcyr+UzywuJkKUTePEVWhQ+jWyz25LKTT
	 HSzmnD5poPQmXbV0NUhxntmh4IdX59O2pTkJVVSO4loTrEdZxZqfuwHx+GuYrw6pT
	 bWtc6jKp38Xyog/D07KWuTCde9iQACjLwwq/8NHtpK6lEFZ+B5MsS3qgONN5R8/y9
	 R6ObM27cez5EXq/tudM/X/fOmpgex2G88rp4I0P/66IdRjkBJpIAlyY2LMVjrkTzy
	 mNP4hS85k+3ew3RNE26ZiD+VSF1o9v1pqMWDVLWZoeuIK2Kcyyc39xOlRRTlAnD25
	 yxVKUdWXUoYjsB4XfQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1Mo6Jl-1y96283yKB-00qZpS; Sat, 26
 Dec 2026 18:20:16 +0100
Message-ID: <1664d06f-f20b-4c36-a05c-cb4162163be7@web.de>
Date: Sat, 26 Dec 2026 18:20:12 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 07/11] ASoC: rt5677: Provide a bias path for headset
 buttons
To: Maurizio Casciano <mauriziocasciano7@gmail.com>,
 linux-sound@vger.kernel.org, linux-gpio@vger.kernel.org,
 Mark Brown <broonie@kernel.org>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
 <20261226120410.773986-8-mauriziocasciano7@gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Cezary Rojewski <cezary.rojewski@intel.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jaroslav Kysela
 <perex@perex.cz>, Kai Vehmanen <kai.vehmanen@linux.intel.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Oder Chiou <oder_chiou@realtek.com>,
 =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Takashi Iwai <tiwai@suse.com>, Yauhen Kharuzhy <jekhor@gmail.com>
In-Reply-To: <20261226120410.773986-8-mauriziocasciano7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:SOAkfLX5sMR6MoEg0gCrSamFTIPus6MELJHN7hEMJ7/mlw5QLZz
 5LPnziYp2lBUCPSQaDOfru54ywBUbbAahARQfSb/goOasgX0++gMa+3EtrIuBwZ8BWutdax
 WbBJ+OqTIe6/tSMDq7WwRc0bceWwmHI1FM5UWYD3XUNlUJxI5tBCC4rWRmI/m1GpDl84b4V
 wKy6oux1Jy0iWjRM7XARQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Ps4FJsAp8jg=;O6eFXcG9giIAXoPy4A0NIHbcVVK
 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
 +lw=

=E2=80=A6
> +++ b/sound/soc/codecs/rt5677.c
=E2=80=A6
> +DEFINE_GUARD(rt5677_dapm_mutex, struct snd_soc_dapm_context *,
> +	     snd_soc_dapm_mutex_lock(_T), snd_soc_dapm_mutex_unlock(_T))

=E2=80=A6

Can a similar macro call become helpful for further software components?
https://elixir.bootlin.com/linux/v7.4/A/ident/snd_soc_dapm_mutex_lock

Regards,
Markus
