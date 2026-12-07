Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608923;
	b=NsyV8AZjZ5b2/0POZ2Gy8VlGO5OoLj5eYiTOKK8KgYn49HA7U0LKFCrkxyI2mCZwmCZL
	 koucLXhPzP/1ouHkvEE19rViwrS/KwLBTvErqdqMlernsetiWdw8JAjc5YuqhIKzSx2YY
	 pfBV2aflGHvXHobHKDgSwugY3zY9grBG4ET1DZTL5vPAFeFrNgYLcR66z2XcCViLo0cTQ
	 BeyOVzC8xhgetuNIMfW4n3/gAm5bvgIVn+1zMReyAsWe8oVOa5oPZFzBE3NB7w492TD17
	 IxFqYD1na74FNyOEbO4fouJOtEc3eEzbq6R3zSpQrUs/0Zqi1Eb6jjnZlT/oTO0D0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608923;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sCLNFkjW487Ewc4MDbOHlGu8tcZDPvZ//GrfOQtd4qY=;
	b=JHGZ5EbS2CjGqmPnPr4fSs37goQ8OvXDuPIxToI9tcOHoEyNsaYuZrBFViLPmOlRw0r8
	 nxN2m1YVMHx9i8RZOX446Uo16tgT/bEJEtkxHO4NFGm2AqFnpsdc+JJod4+iub96XoC1t
	 mWLPhrZrUu7vYW9jyZZ9MDE0aWrwPY8p1zfXGaxKis2skJsLZbMKQXp3YYRg+ljWrI6rO
	 T1KXem1GGfsmsuR5c+SbSHu7RKOsvW8Ro6SejQIFZGXmDrRa8//qgbwSnulQPa2SNMBrj
	 78X2XqMJsi1xYQlsVqJnmZKX3R2ANywa9OXP6HKD4/qFAL37VD/p89c8wusCZ4lJ8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxobKuhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38942606A31F;
	Mon,  7 Dec 2026 02:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VxobKuhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37521F00A07;
	Mon,  7 Dec 2026 02:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608923;
	bh=sCLNFkjW487Ewc4MDbOHlGu8tcZDPvZ//GrfOQtd4qY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VxobKuhVkb/KDUzVKkxxdIPhmfZ22fmtlNIz3TdkAkmCNYkw5gkp1TIYM+am8xtzB
	 cboE57uelQAuzHnjxSeP/8VDJNz16UUBk0LYEPSQviE7RXNylbg3G61objDQVgrq+X
	 5LZI9KEmMMBLr1AUNB6K7yssMxOnl384gvttk4ndNiSsRAVnOclkUy3j2nCGMkjKh1
	 05AZVj5rdyW1xGwYTB5m0fcH+OgHOdmucUNkbg1AGE6eC4A1LcBqx8gp4Q4rI5RYKM
	 7PmSxGjdWzY9s6S4d6zCGqqfRzIJatuCVNH/HTJNrAKiDHGkA6fo1p5dtZ97I/orNR
	 /LrLeHQaFw+jA==
Message-ID: <7afa52b1-93e3-489d-abbc-1ee7cbd105b7@kernel.org>
Date: Mon, 7 Dec 2026 03:01:58 +0100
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
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add SM7250 TLMM
To: Petr Vorel <petr.vorel@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>,
 linux-gpio@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
References: <20261204141059.90918-1-petr.vorel@gmail.com>
 <20261204141059.90918-2-petr.vorel@gmail.com>
 <00ce2e7a-b411-46a8-91fe-b65f272e0a40@kernel.org>
 <20261207000546.GA132320@pevik>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 xsFNBFVDQq4BEAC6KeLOfFsAvFMBsrCrJ2bCalhPv5+KQF2PS2+iwZI8BpRZoV+Bd5kWvN79
 cFgcqTTuNHjAvxtUG8pQgGTHAObYs6xeYJtjUH0ZX6ndJ33FJYf5V3yXqqjcZ30FgHzJCFUu
 JMp7PSyMPzpUXfU12yfcRYVEMQrmplNZssmYhiTeVicuOOypWugZKVLGNm0IweVCaZ/DJDIH
 gNbpvVwjcKYrx85m9cBVEBUGaQP6AT7qlVCkrf50v8bofSIyVa2xmubbAwwFA1oxoOusjPIE
 J3iadrwpFvsZjF5uHAKS+7wHLoW9hVzOnLbX6ajk5Hf8Pb1m+VH/E8bPBNNYKkfTtypTDUCj
 NYcd27tjnXfG+SDs/EXNUAIRefCyvaRG7oRYF3Ec+2RgQDRnmmjCjoQNbFrJvJkFHlPeHaeS
 BosGY+XWKydnmsfY7SSnjAzLUGAFhLd/XDVpb1Een2XucPpKvt9ORF+48gy12FA5GduRLhQU
 vK4tU7ojoem/G23PcowM1CwPurC8sAVsQb9KmwTGh7rVz3ks3w/zfGBy3+WmLg++C2Wct6nM
 Pd8/6CBVjEWqD06/RjI2AnjIq5fSEH/BIfXXfC68nMp9BZoy3So4ZsbOlBmtAPvMYX6U8VwD
 TNeBxJu5Ex0Izf1NV9CzC3nNaFUYOY8KfN01X5SExAoVTr09ewARAQABzSVLcnp5c3p0b2Yg
 S296bG93c2tpIDxrcnprQGtlcm5lbC5vcmc+wsGPBBMBCgA5AhsDBgsJCAcDAgYVCAIJCgsE
 FgIDAQIeAQIXgBYhBJvQfg4MUfjVlne3VBuTQ307QWKbBQJp2mE8AAoJEBuTQ307QWKbeaIP
 /ihHTkTW4KsN/DQ945JJbyu5tI0J80Wue7QyyLPglyKfhgb5cLLNPpOC8cCIJsc7+W3i2P38
 s2c1cOH6CYGE7E9ur3Vfme8NW2S2I/Z8VC7bZnzyS23wT17LrsdS/qCpx4o8U+pt/xdXDKph
 EGRYrIEmMpUWvyYzyYKGIe25FtaayIIKpq8eZYyFcp2f/sG5IkOW5uZzHPMPdcm87jU7fyuQ
 rAU2vx9r+ulUfQ/q9Z2roC/ode3l7t2pN7BCBCsUDp6JCrUyZrtT1e7EbA0ZRP3aOBNk2P2E
 DQOgJGjGdO5Yx2Y9LFtltu6JbsBJHi1syGRX3AtQYOMc4Y1WGoeZJmMlvKj2ZqqXNkcWi2DS
 IQEWB0uW6CqFsBBIMGDa+6OzdaVO/uAVXWDWml02Men3CILdI1MbVjoh8ECqYUY7OQ+JJvNN
 vnliuq5WM3Ghd3jg/LZZrxXjdIginRHFQCjIJYLKpLZWm1/iDFedcfzqRNYmTtqscdCNHW41
 oT3Z7BmO9xwdjuwBS6nmS6JJwkbf5Ot2QR4pB/DRU7ZwjT1qHe+9r9gF32wXVQatHNGK/VVu
 sfwOnkdxCWkp/qb2gdQRmZh+SedStWshigH6sNfuHBloF/q+hjMRc8b2m326OZdrbSHwY1Sz
 vti8Hn7n8NjdHO9LKB7BIdjkA9DA5WsqOuVCzsFNBFVDXDQBEADNkrQYSREUL4D3Gws46JEo
 Z9HEQOKtkrwjrzlw/tCmqVzERRPvz2Xg8n7+HRCrgqnodIYoUh5WsU84N03KlLueMNsWLJBv
 BaubYN4JuJIdRr4dS4oyF1/fQAQPHh8Thpiz0SAZFx6iWKB7Qrz3OrGCjTPcW6eiOMheesVS
 5hxietSmlin+SilmIAPZHx7n242u6kdHOh+/SyLImKn/dh9RzatVpUKbv34eP1wAGldWsRxb
 f3WP9pFNObSzI/Bo3kA89Xx2rO2roC+Gq4LeHvo7ptzcLcrqaHUAcZ3CgFG88CnA6z6lBZn0
 WyewEcPOPdcUB2Q7D/NiUY+HDiV99rAYPJztjeTrBSTnHeSBPb+qn5ZZGQwIdUW9YegxWKvX
 XHTwB5eMzo/RB6vffwqcnHDoe0q7VgzRRZJwpi6aMIXLfeWZ5Wrwaw2zldFuO4Dt91pFzBSO
 IpeMtfgb/Pfe/a1WJ/GgaIRIBE+NUqckM+3zJHGmVPqJP/h2Iwv6nw8U+7Yyl6gUBLHFTg2h
 YnLFJI4Xjg+AX1hHFVKmvl3VBHIsBv0oDcsQWXqY+NaFahT0lRPjYtrTa1v3tem/JoFzZ4B0
 p27K+qQCF2R96hVvuEyjzBmdq2esyE6zIqftdo4MOJho8uctOiWbwNNq2U9pPWmu4vXVFBYI
 GmpyNPYzRm0QPwARAQABwsF2BBgBCgAgAhsMFiEEm9B+DgxR+NWWd7dUG5NDfTtBYpsFAmna
 YUkACgkQG5NDfTtBYptX+BAApg32CkxwNucNEi8WfWA8oKkW0y8YDuY6ORMo9FWNGiT/OTy0
 vyJrLocrpn86zwfjVp+eCrssPYh8eqJfnWqmYv6ACQtHPYzPZQ3mSo8H97Z01oUxITzCxpXm
 ZkLgPIqtDPcC2E3dPM/fVxcyowM8XsaMA9wcsaUYrta8toOq2b9tKcjleKMfMrm0gQ9u7wUc
 QbLkwj6TCLOwucb07GXzLTNF9PZmaDUpKAZjMjmrW+le+SFvQbhamx0rxLWPR0NWntXpbCn+
 +ACch03p/JyTBVktxFsFyCt7pTPE1kEaeuXBTe/a2D9iQvRxRW19LvuO2e59/u1wYUiH/orz
 wbIC2S4dBsPAPihL3ztOU1yE86GPyQtSE0kU+/7snnLt4QGi6PChf3t5gnNjAzjUUovO8rgI
 c+5yN5heq5loYHgK6OQ9OlHzsPHO9e9MOQcKlFycs1pyijFGzDwdNUm/SchK8iWT2QApTx4A
 K9bCVaboTA2T77QYkRcRJYSsO1alGX0ome/hMLD1daXlkrNUp1HWa3K4iytLRXjCSIorWiGs
 n+q3krnpXu3TFkA8qtOFZMdnIiFuiq1yLT8hptsV5xh1TA2nsVvSYiaCr3q4s4BKjS/KrLDb
 qoxzw8ISjdUp4pA85vb6YLCmb39NgidD+7PmAr65lBNveIFynTgsja1rRQ4=
In-Reply-To: <20261207000546.GA132320@pevik>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 01:05, Petr Vorel wrote:
> Hi Krzysztof,
> 
> First, thank you for your time and comments.
> 
>> On 04/12/2026 15:10, Petr Vorel wrote:
>>> Add device tree bindings for the Top Level Mode Multiplexer (TLMM) block
>>> found on the Qualcomm SM7250 platform.
> 
>>> Assisted-by: LLM
>>> Signed-off-by: Petr Vorel <petr.vorel@gmail.com>
> 
>> Please run scripts/checkpatch.pl on the patches and fix reported
>> warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
>> patches and (probably) fix more warnings. Some warnings can be ignored,
>> especially from --strict run, but the code here looks like it needs a
>> fix. Feel free to get in touch if the warning is not clear.
> 
> I actually did before sending (I do use it for kernel patches, I even recently
> contributed to it). And I verified that the ones reported are only strict ones:
> 
> $ ./scripts/checkpatch.pl --strict -f --terse drivers/pinctrl/qcom/pinctrl-sm7250.c

That's not how you run checkpatch. Checkpatch is executed with patch as
an argument.

> drivers/pinctrl/qcom/pinctrl-sm7250.c:27: CHECK: Macro argument reuse 'id' - possible side-effects?
> drivers/pinctrl/qcom/pinctrl-sm7250.c:27: CHECK: Macro argument 'id' may be better as '(id)' to avoid precedence issues
> drivers/pinctrl/qcom/pinctrl-sm7250.c:91: CHECK: Macro argument reuse 'offset' - possible side-effects?
> 
> which are also in many others, including a recently added one:
> 
> $ ./scripts/checkpatch.pl --strict -f --terse drivers/pinctrl/qcom/pinctrl-molokai.c
> drivers/pinctrl/qcom/pinctrl-molokai.c:14: CHECK: Macro argument reuse 'id' - possible side-effects?
> drivers/pinctrl/qcom/pinctrl-molokai.c:14: CHECK: Macro argument 'id' may be better as '(id)' to avoid precedence issues
> 
> Sure I could use brackets for i: (i):
> 
> -		.ctl_reg = REG_SIZE * id,		\
> -		.io_reg = 0x4 + REG_SIZE * id,		\
> -		.intr_cfg_reg = 0x8 + REG_SIZE * id,	\
> -		.intr_status_reg = 0xc + REG_SIZE * id,	\
> +		.ctl_reg = REG_SIZE * (id),		\
> +		.io_reg = 0x4 + REG_SIZE * (id),		\
> +		.intr_cfg_reg = 0x8 + REG_SIZE * (id),	\
> +		.intr_status_reg = 0xc + REG_SIZE * (id),	\
> 
> which would silence MACRO_ARG_PRECEDENCE. I have no idea (yet) how to silence
> MACRO_ARG_REUSE. I wonder if it's correct or false positive.
> 
>> Please use scripts/get_maintainers.pl to get a list of necessary people
>> and lists to CC. It might happen, that command when run on an older
>> kernel, gives you outdated entries. Therefore please be sure you base
>> your patches on recent Linux kernel.
> 
> FYI I do use scripts/get_maintainers.pl for kernel patches.

Then I do not understand why you decided to ignore certain adresses
which are required.


Best regards,
Krzysztof
