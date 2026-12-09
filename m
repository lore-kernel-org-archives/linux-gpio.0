Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807497;
	b=RQiQQoFN+ehFUP0ntCAIMr0WirRgT/wYx4WJilz8PJ+qUTLbsH7Zs7pcPi1gE+akocUH
	 SOA7DKUTciCxdGHEqf2HYm61sxuKCiB2RPiDmN2o6OlfaWloFJHWJCzke56vWjrJUOY5/
	 L/3hncOdrjDeJQyT1oRN0xp28OHnqltI4ziQKpEqzL2FQmHwvaWai1nRMRrZIzi7Txv9L
	 qWIbwrvTNLC2VYRpP20c03cZqc4zAJmZtOAP+EH5e0QE63mqKbbrAhr+M2/4NmJioum7m
	 kb9hO2dUG5ZYouSMpjKxHLmahohYCy6weFyZx+Tbzw9sfdYMjQJ260oWy2zByuUicDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
	b=heKLfEDqTIDmmnS7bTbt6ysfKAPH7/4eTuBe5Ks7TuxHJ3ftbNMgzU37y36ZwMiaHvH5
	 2FObiWDntiLwh/XAIS1PCjQ4fdeM5Z04FlDdbrsblJVXALw3EeVniZOGXAO9MZeJjntJL
	 g4VApI6K2abtucMb7pAXMJ7Q6NxtsERcabx804WoBBo5TDcYEdHjq3M0+4F/2tbQZCqCw
	 JybsQh/CdY4HDKcIbrejRfHmHKaKCWbaaYIQo6ZvwwWOUjde8QieVWZuq3wELsRjgb4cr
	 DKlt8c/50igR9V5upoIiY2cpitekHjaj4/S2vPRlm9Z3Myb0ElEhha0UniBL6EwY3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fuKIe/At";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jApaIe6E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30380606A32D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 09:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30380606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuKIe/At;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jApaIe6E
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aCQU502687
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 09:11:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=; b=fuKIe/At7vOIVYQx
	As1AN/ozEwfedaye/M9VW3YblGTQlGCbwohicBPSqtjBIyksQ9W5WEH+f+/Sv+9p
	GK3qygaT+i5dDIFniRKT6K8zyxBMgjmSx2gnYQD79vnw80cC+vL2gZSys74ATgMW
	S3HG9kLKKtETDLlFZhrjfDCS9eLC6VKNpRbmrlHyBiDcdq8KKR+6AILX1ZeN/4rr
	i51iFuS3ChZMc308NcBF1TvbsAcDG/j3WO7HzJMzoU2ai70iM8pm1Dxn8tdd6pEC
	GLstRObtOfy585y4JoZiOQhsUOLUjKP22jDcZ2LPMtPnYdDwODJYW0hRWND7lWg6
	AVcd5A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmseb7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 09:11:36 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210bbc04abso13248656d6.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 01:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807495; x=1797412295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
        b=jApaIe6EDU3lcrvWqbjVFNhs06nJsqqaEaliDfXNCuclKoAT+z9wRv0qAbvaricSFS
         PONYRpcrQqNxihid3NDiApJuJHdttdBvtHmUVW5Zk4PmHZThJxxgGf8AyrR7ftpfVX5T
         GCyzcjqtCpD/yzWG/jtv4IBmx7FJc7v2T1t3TGepHOYxY6Fs9yWg+JLSjRoZcyQCx9Ym
         JVvJbPGCOeZ4bzcgz2Fm8ZvxK1VKTTB8N1k4VcF6XrB1usKRJdrdLKSOZvOhqzpXblpz
         y8b1BZVQidRIuOCUsVTAR/poeVllUa4qtW7tQku2ZORtTyVWIXXl+xrO222BDwA8+1XE
         waLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807495; x=1797412295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
        b=cqBQFoNeAvCG4Jc5PwJ5iRVcBQXqWF0VSZeMOI3a/mcQwTyIBn87pnEYmO4aXEvsvn
         Nwhti/LUxYryhmYQsH9BEYNDp53JJjIZNEY7nMDw2pyPcl+Ft3Yd0hNblEEtgjd6J/Hl
         S9PEp1UYv1Ijm3q+/OsCdCoU07NaefUa5C3iHGMB9ZEEL3ezXs6PvjE4oivENDZQShu4
         EvzVlwJ+jFqF/8a7xg5pg4LDk6tRqdXxSTAI/Kze9Lgoz+/LaK9WPJVh4xsW/3XA2YT3
         iilv4Q10EnAmhK/dxSpttycgEp3UpEa9M0T0KoI6mkKcpmfUkDwDuK1qrHuDRLGGHrTD
         Cqhg==
X-Forwarded-Encrypted: i=1; AL+hErGi3ys7MgFDYgXd4aogyD+S4I+O0qrE/8m95OcLfE6IZSXefrt2tCo570vkR3qacVmHpVhlBogVQspT@vger.kernel.org
X-Gm-Message-State: APuU4Z+XEHKJsHBjpR5jBYJtg7uPzXjf6Y0CgUXeVVF4LguloFygMeOn
	SHKOXvB1rj7vqFK7XBTKDn7tRWjSdjSqxukvqfdOwOnlWTGO1qceJaBnwdFDrCh48Pfac3N67z5
	UsHidv0Yhjjox2fFTVvA1R2Y4fwmY8QM27OLaamUC3BFSO0GOsVZJxL52SDhlnd0AtMnb+bWu
X-Gm-Gg: AZFdTZex1FWvo61bI6XzpqDcd8QO6AqylNQRcLb7xNKfRpqRzhLBR8TjAg6bFGbfnd8
	9aCVPT6E39JFcJ8Y+xuKunKSB8szqyd15o2cJ42fvPPeMOdwi9tDnZAaP+RZZMPnIa2a/4NsISF
	vlw2L9v4HVL2QfAzgbZ5Yeh/zGQUnUP1rmogDe3Fv97tYuHvFebiYPjps9bLnFJFAGJsfvHvJRt
	rEi+Vwm/C7S9YRY+7YOaM5i88Uto7EBLWilONr0D/Gog6v6ek1jZpfNLiRDj9gV5B/ADhnpeELB
	xWVk/roG7dzgMcpapuKOQJYXks8tHeVhuolIhyTASH22SgDUaWVODomUq81r/hVQpQcmqtCiqWZ
	o0rAk8wns6iuBeaM0ncPdEk7OmbJVJZYHJspDUpiDiDF8MzyAnGH2yMUv1QZnZ11viWABfKV4a/
	djBjdBqDVne3n5/LYdrH//rQ5YXxW81kOkrJQlyWPAQ/lndvvwWUL1Djrl93SGWw==
X-Received: by 2002:a05:622a:4d03:b0:536:458d:525e with SMTP id d75a77b69052e-55e7d9f061bmr24781611cf.37.1796807495096;
        Wed, 09 Dec 2026 01:11:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d03:b0:536:458d:525e with SMTP id d75a77b69052e-55e7d9f061bmr24781261cf.37.1796807494526;
        Wed, 09 Dec 2026 01:11:34 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ced1easm21137005e9.8.2026.12.09.01.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:33 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Kent Gibson <warthog618@gmail.com>,
        Linus Walleij <linusw@kernel.org>, l1za0.sec@gmail.com
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Wed,  9 Dec 2026 10:11:31 +0100
Message-ID: <179680746623.8330.7474076147657705498.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126124751.3184158-1-l1za0.sec@gmail.com>
References: <20260922-gpio-cdev-stack-leak-fixes-v3-1-7a0c7a4299d5@oss.qualcomm.com> <20261126124751.3184158-1-l1za0.sec@gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b191b48 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=b_j4O1mCYFW_sobya38A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: ZkvYXU6L9FdfVa-Hma1lcZJWD8T077Cc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX11tmOHhi51KC
 5pNwMBQNFzWNrYcHTkohN0LHNkjs0Y23IeCjqTQDT5/Lq3jiRLxRNzOThuVR9TLxEM6dvij7xPh
 KlN35zjRtmVWKEcdwSQc6fQEPZh53us=
X-Proofpoint-GUID: ZkvYXU6L9FdfVa-Hma1lcZJWD8T077Cc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX23aEqUcMSduz
 VuGT+oxu4ltEZR5z8pWp0GTF/+Q/jJUMAwzvsPQTZhXNUSkpkCpaNe2SY4PfiBeDOffGI1cjx8c
 5Vm88JeGmNAE6ZQdsQSNMhsOFwZpmgVEEx43SMCk6jXNh9tv4OAHuBl/cHzGV9zPPwNLS6mohLH
 9Cfkze8H7kKS/cexLFPCuh7hEUndd1gjy/iaqhncoL3exnUaRckUJGe8MEo/5/SEh5zLyn5Ny1Q
 yQ2qo1FDzCKeP7kSBo4gvdfOLotUI6GkDCq27zEDoMBA1Czg5uggoQY8zlV4wBqpOEFxOoXX786
 9CqlNLjxAHn5xlYsucUIokHZxq3p8ZlXGjObOPjAAgXVXBmIesQa/s29jx+tfPb62BtwjouzpOF
 3Os8L6iaR9SeO9qFxx/J9xewy+lqB6x25ime+IXqroJsSneUNP3BytIwOq0gv59X55ZnX22dZHN
 7ShaadZ3lGzdOjvvuvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090033


On Thu, 26 Nov 2026 20:47:51 +0800, l1za0.sec@gmail.com wrote:
> Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> user-space in error path") made gpio_desc_to_lineinfo() return an error
> when the GPIO chip guard cannot be acquired, introducing a new error
> path in lineinfo_changed_notify().
> 
> This error path can be reached when a watched line changes state while
> its GPIO chip is being removed. The state-change path may decide to
> emit a notification while the chip is still present, but before
> gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
> gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
> then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
> Driver unbind, hot-unplug, or device-tree overlay removal can create
> this race with line request, release, or configuration changes.
> 
> [...]

Applied, thanks!

(This is one hell of a commit message for a one-liner...)

[1/1] gpio: cdev: fix memory leak in lineinfo_changed_notify
      https://git.kernel.org/brgl/c/b7ec917b515d0d3cdafc248d7b823b408ee1181c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
