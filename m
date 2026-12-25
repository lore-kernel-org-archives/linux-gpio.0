Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163521;
	b=ivVXa4RyGhnOkQ9QSshW08y+XgPA7JsrgHpzN31Zqjt/+KX0giAbw678rOQBn/ovhJpv
	 iGIEt1hAwS8mkEu6U2l4nKVjzkp4NX0tdlXEzAKZMCTdbpF6sQ2sBtRZ/6R3dwgBANdr2
	 pmgXYUlIhenpZCf2Cb1sJ3lVwEK9CcN6qebi8H5JCScN/HKxn6e/W2itqJHzZk/t+8cA9
	 w1AOpQhInYNl7WTqcpF7CZVdgl34cdZsri0duJinM28t2o3zoyr9NzTXJhrxN29mbKJ5g
	 LSkrPknho3niH0uqE8tVbOO8ULmh2Qz1VYpRGMC+OrEpUl2Z30u8ods/x8AfcNUCw9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163521;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iQkuZk2uvY2FrSXrodnFc7KuF2oNYtihW+RtFYyZN0k=;
	b=KCEsrexlMH6+32FZu6pPJNm7x2CCndbLoDJvB96myfsMj3UP40qydecYZ0ZY0JbNskev
	 8rrzyAO2Wbgv3E/WMRCRcSZ4oDeookPBisNP7qIKjwff8GXMnuFhTTVD3bjF65Ao6LUpt
	 o2PQmskezxDdRE4HbruohwiPQE5uHgXsn3I0icDHyOk5bXkWbsq3WjsRAGY1iHRpqE3j0
	 dSDULonvihjC1fiVZDAiUaxMee86JJZSN8VOYVaKMUQMrgHRglxoU6IiBOPDvJj878elN
	 JY0cr5phY1kgfY4Oc7HbEpWyHlHoVyqjsmI+84HuFHlyLG6IwIYJaAwcqM+NMYRDQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I0gp4D1+;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C94C606A31F;
	Fri, 25 Dec 2026 01:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C94C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I0gp4D1+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798163510; bh=iQkuZk2uvY2FrSXrodnFc7KuF2oNYtihW+RtFYyZN0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I0gp4D1+NoQqFUf8xyxU4HPU+QUK6JuXQfsS63NEkFRExMDl7VItYjO6t3WXfiQ6J
	 f6zF38EJR+ChWN26X8tJoNk6yfSwlSktBhAc3exMWXsDJfe1WF1xvM6k8wKU/RLl6P
	 niTCSWAOzBzeoVLyq1tofEUZd9QNeRNkvGoN7IWg=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id CEEAFC35; Fri, 25 Dec 2026 09:51:46 +0800
X-QQ-mid: xmsmtpt1798163506t61udy8eg
Message-ID: <tencent_B69FEC0D0C43A77CD5F2FBD9A1DDCBC34605@qq.com>
X-QQ-XMAILINFO: OTDiW3m6JtSJbshqCQTmc5+9xENBCqyOIz4kSCn+O/EGisJ6jLlhSKgSaw5aQ4
	 RYe3pmf8Zgwg1NTKUgMc+EXjeWU6DJnIcRr5lE4e3eukzkt7+/2rIy4MkjFJVRhpwiaKcJUKr5am
	 CgvamckpUKbvibLYMuAbwcxsvXdnVP982q0N75S4v8plgR6iY588rcm81imAv7YMosNqGxUzco5F
	 GiNiu73FDpgcqW77elRUG6aRPa0R0b7I4t5pYtnF0oFtpA7kJLB+gjPZ25VfBemWw3vH8iDZ3Ttg
	 M/slW60LHYw2gr5Of7O6v7kvIoWlAZm/gz6k8An18G62uIS4Zr/JWK3UoDMjcmuJUJj5zCPENSqY
	 8ScrSpp7U+JA0QVhzkacd7h9vcFt+tLuZ90+w0Uy4SYwoAQDsMkmlKHz12cAeNFhnpoDSvGAJr5N
	 9O82xYj4G9LSyi85sqTkrVSm6HH5gQNy+XCH+oZ6Sj2FvtutMM32KKdJJI/vrKa8LV/S70b+pZZI
	 ZFFG3YSm/2SgAh2Qsn/TF2Iwfm5WyayduEV4FWczkOzdWpogf+kThsqc4uzg+5Hk10eb9V/JS/Sw
	 mSDEO05VtjcK7KVFkMavNSQeyKAofXaLGk1jNA0DF43rVptqpTbhuxTPD0FLTNXnUC6mnqwPYQBg
	 mjAgqSDnfsyrJjLOjq3a1cBsNmJyN5AJko6XZlq7mvF3VQ4hKNZDk5eR/P+KyPvEUHj2XrL7osOH
	 UcNd7z2CvKN33IjaPz7CLmGA4Bb3ShqzDUwUW3278qZS2euHYBq/mJ3uPZuEpwiSAQNmSPjMZ3rh
	 hOtDMt2YNMaFfwATQjgylUXuOWgrsoWJ8B2P8J+UlHJDPtd0xQr/5oiDgH+xn/Z7yDwy3YM1S0uX
	 UMdB3ERqSkb54C6T0ge2ftr1ma0l1dnb5cNb7YpLknyxfEKh2Ilx7q4ZfuypJgveZOOa8AWU95ep
	 anwy/5VqjJsBrS/hU4WNMzS7pHQhqqytKyPgRkpVSRzayOKroFZ/iudgZ/2HJvL29oeehDeJZFW4
	 5qcG8o10SG5+JWgWnVakbl00/zybXyflyw1eMQ/ZPrTCHVOxmli5Vu0j1Zjrm3ClerQJk4fb840v
	 J+OwswGry+Tkto5L9siGhVvJuLEsPAm6hjsgA2whts/QqwFxwyEEKttH5yyUT8hCqWgc5m
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Zhentao Lin <173039613@qq.com>
To: krzk@kernel.org
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	dmitry.baryshkov@oss.qualcomm.com,
	895761900@qq.com,
	dave.stevenson@raspberrypi.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	173039613@qq.com
Subject: Re: [PATCH 1/6] dt-bindings: Add freenove vendor prefix
Date: Fri, 25 Dec 2026 09:51:12 +0800
X-OQ-MSGID: <20261225015113.689-1-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261224-lush-reasonable-zebu-bf0add@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com> <tencent_E4488F0C7DAA37600CCF721D4B97E7B37607@qq.com> <20261224-lush-reasonable-zebu-bf0add@quoll>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 24, 2026 at 11:36:39AM +0100, Krzysztof Kozlowski wrote:
> Google finds Freenove, but no such product, so maybe different
> companies?

Freenove (https://www.freenove.com) is the vendor. The prefix matches
the company name and the freenove.com domain. This is our new product,
and we will list it after the PR is merged.

The commit message is expanded in v2:
https://lore.kernel.org/all/tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com/

