Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782858;
	b=cBUbxKHzVQN0LqSRwvZyc8DTlp5uLEMFcbop3nBRikDGI0sL/mkB/MtNf/kU7bCsYvzF
	 8Ie+Va1KzxjWrGR2slQmqhJGB68jBYaI7ALl3WXueSj7Hw1zilFASWCJBgGZpmY5nsn4j
	 r8JrOrK+616HVzhhUI1cTcO1XKnbJrLJxp35mQ/7KTb1zAJ9Dm5lkhPIQoE6A/LNVDSJs
	 PIxyWRpOQ+E5mT9u7/RycUGxTzQsRM6hvjp3AZ5+1vOilrD1haEYp3yKpPxmBTRSFm4KK
	 iws7qjXwoaHK1k/4bdHVJsBe7ZPTqncR/Z74FMv/m2KFndBOTMIQaG+c4r5s/7w4vdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
	b=knpPkaBw5VGw04WoukEsZpqFGv6IU3ejkFIbQCorj5B/ZH2KIBxFnA+NxuBFbct8s3ml
	 WW/iGM8eQhgONezacgUU+DAApu5CVbtNSoiF5yJ4qsjvTHmhs3CR2c43i/hTC75jWJlvD
	 iopYU9QsVuibDbLbXGaxEKGf55tshRUlv2W0cP+N8Ws6zoJCF8OKChiOr8ru1DiItDb71
	 3h7Yylw9FIiS2Pp8FdoomsyyexPRjrxUrjY4ke6fJdkjigGwhINhMXLjLzndrTSAicr6R
	 DuRyq3hlLUJ6ODvNTHuCIAfbKpmvtulU30cWjO1e4XTUvJa2KVHHYlbOdAgdCSvJ96g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5228E606A333
	for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 16:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5228E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8910d8f6so3818415e9.3
        for <linux-gpio@vger.kernel.org>; Sun, 20 Dec 2026 08:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782857; x=1798387657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=sQHExIkefIr/8AONFcSNLjAIyBsREO1ax+V2VAbBFA0L5HAtHJqTHppEsJyTw3XQYk
         0l33EhI2CeH83lOnljOrqhMkOvgm2dZAnAJcVL+5HCA+9NJ9kfgxqvjx1dHvGDd4vsWd
         ANMjQekHY0pKLPI/1MgA7dMygKy3xdKP3xaDJbD5pBbv5GDSXBmJL6l0NyupklnHphLl
         twxPL1mXCWMimokUb1+XVHN/wAFbsC4Vr8ixAt5T3QQQiRFOUGMrsO94dK9J8B5OM0b9
         XSc6N/1eIZx5dRM/ui96L73NqxMx+wOybs3lKe/K8XwDD8Vc0bgAtPZe4VpTb8PG7S/A
         U+uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782857; x=1798387657;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=TOS6iHjSJScysUcQgZxn94/k2Y3XZiu62oU6mp1g6WemPCsAHroeS85j/aPP8Iwqxs
         L6aIlrzp8OZ9D9v3zt3zfBSk0rSkY3CEsFGtp7SrpwMU16OKZulzbvKpckmMucjS613z
         31MSNT7NCv1bvcHKANZbnsby7KhL7v6cFiGzP6xgu5sFJdbykdjuX8ZmzxWtP6Vh16Mj
         egP8uJ4EGnOoxhHyrdamXQ3uUztzPKzNqtWg2OOzYZXyCr7TMBtIdfoN8zxkeEqUi2Q5
         3IeFOeZ8EfU/XnGBI62ruL1EH3YaT1MLWrQgGsFAbnTodYuC6uevdem39blHmqRdnf4p
         oL3w==
X-Forwarded-Encrypted: i=1; AL+hErF5kN4wFCFVyzdp46IO8GNfPVt/Y+SYi01WtNJebJn5nW0zwOyElRIqUg4RAGef7u61qklYDZvMO519@vger.kernel.org
X-Gm-Message-State: AB4q+uEHHk1f7i7AXTt9NlSNMx/18vNq7VtRoJ8nMjtnAU9/Ys+17Lhf
	LMS2mBw9jMGNTqh99MyNvnr8RUmfoUZKnHsbKuMdOSxBs5Cr5GVBMf4Y
X-Gm-Gg: AZFdTZdOC/XdHukrCUAcWYges04bOEG6sQDm1/utqywPY1uX211l1fWtbmZecSlVPNS
	T0REKD2sm6cEcuHlg8lYGEaPKn018oJJO2IAGLsTH08oLMc31J33xnTfz0mpDAe2WWnfUXCKn9Y
	dDak8SDgQb0Tj6Yfl/mZecDlmYVVCQhu1bLSLH5b1tHniJ2U9sa69zCJeglrbsA2c7fT7ZrfiLo
	iy45xgcZbFAV4ruIHaMG/9xbzoENyifqKRTDj54G0YJ7/Z7qCj75Cm2JSDUFXLw9o1UDKK0RuGP
	ct6Xind2q6gXCb4vtXht0E1WJ61iEKI0dGsIdbm8ZRA0IeQ00YEgu7xI6EiTEuGiF9mOFKOmd97
	H9VfkxngzImZ/p9UwgFw+aN//NwwQGUaHUmcjT73u0L64rLN0t9rthJ5fDYCn26rz4/gvUf0F7r
	Xppfla8ZSpGVWFLwEc1Y+/IYoJSvWpReBpPT0PJVL0zeze0Ivz6HDqmvVQnNQTpqdXbES4uFbMF
	MIxjmmdTx+ilJcM6I7MuglluXFLRhhf0rCT9X3fSTKvD3PoVEonWLUAVOwK2bmbDvS3kN/93rGY
	R7sUrhwW438VSPzkhqfBpCVFGIGI2f8Wi3pVriSC25+5pER1XZYjBNdoD4S94aWKMHX/OjzSqDR
	9aspFZ+UMdh/PVh1tbXeEGL643cpUeLYg2aU=
X-Received: by 2002:a05:600c:4e92:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bdb247b66dmr78282285e9.0.1797782856506;
        Sun, 20 Dec 2026 08:07:36 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12590361f8f.15.2026.12.20.08.07.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:07:35 -0800 (PST)
Message-ID: <4b0ebbbd-7417-41f7-bc83-cdfd227b5da2@gmail.com>
Date: Sun, 20 Dec 2026 18:07:33 +0200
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
Subject: Re: [PATCH v4 0/2] pinctrl: qcom: Add Camano TLMM support
To: Aditya Choudhury <mail@inferno0230.in>,
 Konrad Dybcio <konradybcio@kernel.org>, Bartosz Golaszewski
 <brgl@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): camano-tlmm probes and the
phone boots to userspace from UFS with it. I did not exercise individual
pin functions.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
