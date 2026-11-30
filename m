Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073097;
	b=BAVS+I/y0m5QCF9k99bWCW0o70EMnnXUfz+/8/1K81sDyZbHDdZLrDbMrRuL+rvC+Fyk
	 +Zx1C8viZkSwpTF52wbQx1g+SCpgTm4aMHSO2N+A6tOe3ur72zr4j6/0wy3wMI/CJyP0e
	 BlevTbsPMQmfzWEUUzCV4WAmmItHg0Ie0kdT7bBslOkz/ZT/SBKj0/G8EsyHKZhC6qqzY
	 BHFQ3LQz8Cm1acxNG6FLS8D60e/9v/mIiryXaawLCFYtw5ePOjpinrblQaUS5PVR+G06G
	 9qrxogLuOg8W8uNdvFsiRzh1NKaxqoD6v56p8VBHZXKjK0dKbMYXx34ybWAC3SyRNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073097;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6226+1RnrhcZwuvPX1roRqIFh85gyfBDZ+rU1PgEbzs=;
	b=D0fObFOr2PMTeSKAW0vxJV7A1D4KTovcRS73kIcYrNZwJ4h78YioklaBHI6ePGrvRIF/
	 rCZ2runlv+GRWGJpyYhTuMDozVI6g3sKoIaFyQ8Sq8tfZip+tf7nSIUn4iRfU2Ygo2VWX
	 KoJFaZEK5TCLF6XhzLVDfzL0T3v0a/Y942DQn0WrBEgksj+IuwC/7IH3O76EpIJtHxRnH
	 Uu00KzTWuO93hqOQjZxkdCdZqohWgByiJvd69a6a3JCEfAzz3r/Z12w0y/7ox9JMCy8IH
	 kkrFAFBx3mqHRV62YNYQ+vMFXMWUQ5PZFBrNqGnT69uHsCrgz5eh7JHAVvCYTkAtChw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb+Gpvzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEF9606A31A
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 21:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb+Gpvzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC4D1F00896;
	Mon, 30 Nov 2026 21:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073097;
	bh=6226+1RnrhcZwuvPX1roRqIFh85gyfBDZ+rU1PgEbzs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Sb+Gpvzd0NcdHey5yduND+tYGoCv3df0kJ4bmxnfU4LIQaUU3vDaF1d8e53VsaI1G
	 XZh2jULICw7TUERmxmsN1fJKyys+cu3JQ9I87Y3oxtRLvJ6ZWoi2wPuCpoqoYjxTKW
	 vdgQ1EnlyjBQiTGT5X6guWag2fCbJskrF8bDsIZZr7hDIOLgnKaL3iLvErSfwiVsyU
	 63P9FSnkWz2pJVyKDUN0BiiVesRWq1MWzPzs4L2l2OYbnO+diq7DQb/6DbshazIUxW
	 gQWQt65lAFfbNp0Fd2jcyKXT+Bcz24pbq0X0BDZZMqOvD+LbCepC/R3OaK4hjUY5Sx
	 7zr8JBtEPbwLg==
Message-ID: <e8828439-9c3e-4612-a518-25b677405ee3@kernel.org>
Date: Mon, 30 Nov 2026 15:11:34 -0600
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
Subject: Re: [PATCH] pinctrl: amd: Correct irq-enable readback poll timeout
Content-Language: en-US
To: Linus Walleij <linusw@kernel.org>, Takashi Iwai <tiwai@suse.de>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
 Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
 Linkai Gong <gonglinkai@kylinos.cn>, linux-gpio@vger.kernel.org
References: <20261119202909.7363-1-tiwai@suse.de>
 <CAD++jLn+QkdT6Gi5Uv_fHJfssrZAeM=wb+FytR5sSGLQbnjkuw@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CAD++jLn+QkdT6Gi5Uv_fHJfssrZAeM=wb+FytR5sSGLQbnjkuw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/30/26 15:00, Linus Walleij wrote:
> Hi Takashi,
> 
> On Thu, Nov 19, 2026 at 9:29 PM Takashi Iwai <tiwai@suse.de> wrote:
>>
>> On Thinkpad T14s Gen6, I can't wake up from suspend via the power
>> button any longer, and the git bisect pointed to the commit
>> 44c232e80adc ("pinctrl: amd: add timeout to irq-enable readback").
>> At a short glance this commit looked harmless, but the problem was its
>> timeout value 1000: supposedly it's meant for 1 second, but
>> read_poll_timeout_atomic() takes the argument as usecs, so it's 1 msec
>> -- which is way too short.
>>
>> Correct the poll timeout to 1 second to fix the regression.
>>
>> Fixes: 44c232e80adc ("pinctrl: amd: add timeout to irq-enable readback")
>> Signed-off-by: Takashi Iwai <tiwai@suse.de>
> 
> Patch applied for fixes because it seems correct to me.
> 
> Mario is a new reviewer of AMD pinctrl patches so looping him
> in as well.
> 
> Yours,
> Linus Walleij

Thanks for looping me in.  Interestingly enough Sashiko flagged it too.

https://sashiko.dev/#/patchset/20260825030428.1685182-1-gonglinkai%40kylinos.cn

