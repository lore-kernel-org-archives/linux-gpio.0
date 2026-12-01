Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140214;
	b=f/TD5BX28LEWYj6Rt9vwYrQKkNZlc5L3PVLb6TYck3GviP0y2aoM0n53iqLp5M1gRxb7
	 JV4gpYVlFTO4nNqPJIHRfKMgqbmqf/+QfZq0q30jv1b/w1tHaQnwkzaEcnNDQrC+UbhQc
	 2hZKNQej8LIXak2wDnv603FjgNhu+vaIvgUyTTrolnG8/q27ivbzWeeH+XSADqm3lefXE
	 n3ZqNKyrCIRsWVPOqW2oWEtSVjWb2SbWlQ1c8O0LAiJfLAEu7/rKcMx3nhgM7UBVpEEGG
	 a1h1ca1ONFz2JSXFB3D+oospfvdNiSKeBJ3GzsEckxvLuONB6Wum9bJjmq/bj8hjfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
	b=bI57L+WtWEq6FiURmbZKOBFbprr1MMTlwm/Yx+MKqUXzWcrHW068wpSCL8PZVWXsZtsp
	 sKx/Uk5bU0gYIjgefzdjWxlNMhfUsOTw9a4ICK+ebxNs/jbjtbe4fPexLKcpkc/E6gBWo
	 TQ9pTtmjTXeEcC3jj2TibaxsHqPdHz4YSA7vQWWoiYvFAymhFKmqR+ofZDS9jKvn6TXL+
	 sSNEfBW04/F8Ro+4eTZ9PpC+zHkiyo6F8qyDL8RibkM2PB8396fTQvstC0No1jmLVXbCw
	 /cJ0X9JEGZVl+9q9AIugEKcpcggO9F5AvKsb3cTpz3OcYiewMII4vNXC7W2kInj27JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PV3hWLxb;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36368606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 15:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36368606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=PV3hWLxb
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50933bdf4bso2230574366b.1
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 07:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140212; x=1796745012; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
        b=PV3hWLxb3OKDAk60wW9jbL40y+SI0EaGPfcI1PODRyv/Hsw6N3mxggBl7lpPdL8Bxz
         B95Z5ZZCk/KVWNs6vJVv+CS+YrqmmuLck0pjJzTNer+1CjEByo8xaUG7k9QAyPwSi/LT
         z4l1Ejr64snipv9HmAljmm+9yssyo8jacDu3te7j52P0ETQhimWJxg6K7OIC+tqhJ10I
         zyTarrLSd8fQXhG6P5vBA3lpessZ34bfiuSbO3BRwsTYAUDwxt+diOs21JqYpIqogm9e
         s9IAb+AqDc4lGojaymfTaMZFk8h3mqp+KhDCt86LSZ/IIn0tv5qEdAr5l1PqqqkKAhwc
         MLHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140212; x=1796745012;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AqnsyW69y8cTDyIz3WU6bj6ZbBpBaK5rmjj6wo/FlLI=;
        b=LyTgBsrlBKQqImQtstwn26JNaiX+ecaffgn7YH3frcznq+Q5+TChGMYqw5uyRtZaFA
         +Dm88u01Gp1K9ll/TLhlyjgQoZfwhTNlYl1GL2RPnFOwUHaFQgHMONdzF1pNmFjR2VRZ
         VS+VC1WQ5+Pgu379DgXP6ZpzNh6Q94hXkjHe2VZ/60C2i7TMvfd0ruHStLQked4vGkTU
         tvG8V2LtjUNQ8qs7yWIeLkvY8va5HEVWiBIQe4y1jxyEGiM9sz3TSb0PBJjggbhYSIfH
         yrljn3ZIDT5UaZwIyANqTsFMjkRkMEdmFh8cxviL0qeS3m0qO7aFOqMvbVXbfLwHBI4s
         PEbA==
X-Forwarded-Encrypted: i=1; AL+hErF6TEx7rfURlOKaCgjkOzqoNaL42U2qhRBvq/CYFYGedJC534kGHACXc99S4iMDuNUN7cVF0NkqsKnT@vger.kernel.org
X-Gm-Message-State: APuU4Z+SGMTest9h8UPsNuvKfKbWjKbB/+XszIYjDPyPOgZ+TWH/JRln
	xymIC250Cs7UHtIw6THMs63PwozQuspeD4P7goYuTJnXxrenZdc9VXuA1L6fRT2QxJQ=
X-Gm-Gg: AZFdTZf6GbDfzUtPvnjyFf2Y6G6aI5xt7SLbqcF6IAUTWqPf9ssTJ1MR64YBNP5pzzA
	OeOGJvzHJPanj4UJfNMvxR2LliqBzKkASC9kX9j6qARbMNMMXJmDvKGnUZ04iNdhlQ1TI0T5gYt
	cE+f/VV1QI4obvbst54HoAgv4XOxWKVrFJLzFG2brti6SA362VpIgXO5S8srH80W4XpgqFJaDKj
	36fSXpGICIEwONhmVIteQF8cjCuKIwQDyrc05F4AZm2X/dvPuSIX3i6zn9faJo2ytO9Ay+jxAUJ
	ld6YT+7O5pBV8M4Rtbwva6mbhubg19n1CrKo1z3qwvq2mzRXQucS5X3zSQpSjr+HsMX8h5s0ePe
	VkWG2dy/BUfkhQRIe53csRpbeHbLUaMzrePdSU90jYKh2Mgpcl0hv3cZ3KRTQVEVlSo+1wKZbE+
	kblNjzVrdaD883ZW60GxFFgEtcDihXmoVVGkOJDhnXi08m2I5XEBqg7iil/WulCAAlFDv3uN5cT
	5cpmDi/fjS4BVUq7fZTWHIcDmbOQq7/uq8QgE6ll0aLFkHVRL9oyyIk7s1FXxAG6LDHPgdaZmI7
	BNPKbwjKBWHMpX2eZdJu3NQ/X0A4S5CHCS9HyHbA4HhEPIrnZe+BL5fM3zS82gM0H/LBBxKDZA=
	=
X-Received: by 2002:a17:907:8e95:b0:c46:9745:ac13 with SMTP id a640c23a62f3a-c5131a79f69mr3080483266b.32.1796140212561;
        Tue, 01 Dec 2026 07:50:12 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm286373366b.32.2026.12.01.07.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:50:12 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 16:50:11 +0100
Message-Id: <DN9IKE5D9JUJ.3IB3FPSIH4RHU@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Sricharan Ramabadhran" <quic_srichara@quicinc.com>
Subject: Re: [PATCH 1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop
 nonexistent gpio167 from pins
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Bjorn
 Andersson" <andersson@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>,
 "Linus Walleij" <linusw@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Luca Weiss" <luca.weiss@fairphone.com>,
 "Sivaprakash Murugesan" <sivaprak@codeaurora.org>, "Selvam Sathappan
 Periakaruppan" <speriaka@codeaurora.org>, "Rajkumar Ayyasamy"
 <arajkuma@codeaurora.org>, "Konrad Dybcio" <konradybcio@kernel.org>,
 "Martin Botka" <martin.botka@somainline.org>, "Srinivas Kandagatla"
 <srini@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com> <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>

On Tue Dec 1, 2026 at 4:47 PM CET, Bartosz Golaszewski wrote:
> The Milos TLMM has 167 GPIOs (0 to 166), pin 167 is UFS_RESET. The pins
> pattern wrongly accepts gpio167. Limit the pattern to gpio166.

Whoops. Thanks for fixing this!

Reviewed-by: Luca Weiss <luca.weiss@fairphone.com>

> Fixes: fd7dac34fda4 ("dt-bindings: pinctrl: document the Milos Top Level =
Mode Multiplexer")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.ya=
ml b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> index 0091204df20a0eca7d0d0e766afcb8d08042b015..f14cb48edfbbf0690df167721=
c18279d347bc5de 100644
> --- a/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> +++ b/Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml
> @@ -57,7 +57,7 @@ $defs:
>            subnode.
>          items:
>            oneOf:
> -            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-7])$"
> +            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-5][0-9]|16[0-6])$"
>              - enum: [ ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data ]
>          minItems: 1
>          maxItems: 36


