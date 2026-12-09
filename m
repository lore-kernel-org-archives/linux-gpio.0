Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829564;
	b=5dVSnedidT/VP+XtSzNYGFTBfa9l3a1jRwr/kq9xc4tVRPp67EU50p6m+7+IfofhiGyk
	 DF2tN5rrSNNyqMCtOTGSuzvK1aWp4BwsmjbqnMfxq5/cJvBFtdZ3MI5hmwgG5EwETeDgY
	 +ejEFsQMD3A9hTG3gufGkwSFgds15y+2dYVKbLoVkPjQqVvI8En7UOuSttw86QEY2xifs
	 XXyECXTdRD+u5kqRfDdXBOrAW7sOuqofSBrhPb2kFSyJgFi4R/I6WYkrVIh2OnKbGT/gb
	 GhObLZtiJGm3ta/2RPIUWgSXBjS5yatGJk/BhSf80CUCJf9BUyqr5tN9MhhT5e0CNUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pwj95KJJUmRR4u2YZji6BbpP/Eain5P2x7nzWqzIU3I=;
	b=JK+0mfBfM+Cx3cp16LMHfj5DximFpgSz7httvG5NoM2dEWRag1ruwnrVgUJFBGyuKYr9
	 JcS1/yAFfu8u9imW6Imz/FIzhSDzeqyBFwPCuSMcuy85u0mSthfCIH8xyszx+2Ug94wZp
	 pVwh9j59tzcQui8Hi6hzXUU3k+qjjlfzFqVmaNUB7IxvltQxlpo7iTZz5xtA/2QyWS4Sl
	 RgB83Zgy8rZW/fY1eClqTGFOytT+2Q+IAn9P1MQdQHqeaFsx6T0tdFLhpl2Vh5Tpg4DcJ
	 m+ZpPrPNM91LWfKTDaywQ0zygQ9PAYFRvyBht4wPKcPrd2HoTOBQbZto+ku3z8L9eYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N3aTeYnK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hheLtnIV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3EA606A338
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3EA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N3aTeYnK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hheLtnIV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee2241658702
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pwj95KJJUmRR4u2YZji6BbpP/Eain5P2x7nzWqzIU3I=; b=N3aTeYnK60qiObID
	cZDCLsfv6VCKE+IMNnSE/ZWI7VjhGwRwZ+6pLTePNLdxy7cn4sw4lcSzILGnB7EX
	WCxKkk7No8kiOEcbKgPAn2pKfnsorEeYIl7vI7BAHQhYSmIqUgDuXs2/Xn9fdVYx
	+EWLPcBvQqYyOYY/wacdn8xC1B2wRWY11toKChxTVqLhN9GMnShwlx/btkTBuuAu
	KZH609uLdjrLfM5Nfh1pnL6EoQ4hVfE8EZ/6HSTZytlKScuQnrBQe4D0E0ni7oGy
	1ssMY6e3uU8Qv+E2O4GEPMSu33tSa9xP+0V/J5ZrZUClo3vtNziD5WOluunitbjq
	szs4BA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv86sg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:23 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02190ee9cso907158e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829543; x=1797434343; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwj95KJJUmRR4u2YZji6BbpP/Eain5P2x7nzWqzIU3I=;
        b=hheLtnIVHGrcRdG+/h/Og/AhYBmxB/KVeoizn/X1rkMsvKlJU1jxOzXOIMMCQKOS+a
         T8TwqiK5+bdeXZbs2Me71pyKgVyOsbyGdvg5Db5Fi3Y5ZCdFsh8F0TdHZsZ4UZsdyTam
         TK6AtkwWhZzj8yu7nPquMfO86iON3jRyLvFOUCWqQHrcgBnFkkIQvNbb976u4JnuROmJ
         jqjbiQbbrEmEYv04+CXm4Fmp9GmUVR65S7P4w5bCmZQwV1Uj2WYh7IK/wsjcE9H49P3D
         DwrnBFr1RzEy4NBVAreGwESODpfNCHt7+j97LQ7Gy29Z/tCvTq1t+US7ih37aITOjht9
         hbUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829543; x=1797434343;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pwj95KJJUmRR4u2YZji6BbpP/Eain5P2x7nzWqzIU3I=;
        b=MAnsHspLPGptsWzt9LT4ygaajPWJHV5rP5cM45JcpzgX3kXuvSUD5x+m1Qyw3tbnrz
         KIRsNVCtEpuXJW8PruWIq0EW6FsDdgoeXFPDcEuHKIYMVzGd9Kzqmfp3EuXYz8usm5Dk
         dp0U2OEinYdmIq1cU6oAI7P28wvrYzAZUT1ALrWf0eHQmv9hkJy5e8rckiGsPCK5jfWd
         oh0RNcxOD2K74Yi3XR9U/me35ROdzzCLi2bs//2+57FoXV/ht8wGtCZ9sdxyGXiLG7Kt
         hOW2jbuvSyGbQ09i9EBLHcJPfRfvwwH65QHhYhgpjxkBMiGbnbMNw1GiyiEBL0J1BxpY
         Wd9w==
X-Gm-Message-State: AB4q+uFKUW/Ky4EWk+KTKtIaUOI3xvJz2iJCEHAxltY5B5/qm2tUheDM
	VNrFmFjFN+RFooAUSkaU+CMYYZaOS9q40zqfMqN6wTLh/CBvkr81aM6BEu6LhxAQd025aUz+DVQ
	oS14fpk7ucWU7X85tuVV2+syW2Dy3W5/7VkNzcBBxHb5aTMZYDYrb7xg878pe1JMB
X-Gm-Gg: AZFdTZewMe7NHdDONnwOhyUg1awu6bPb+cOiHqpU9rj//KxwVAM4MugTJFnYQwtEGM1
	L1nZJMk6uYAnsOtoNnnEOMlPT1IcsVX0GgEepe25zhW3Nh1+r57FnSyOHX77FYPya3nkYWShE61
	Ysps8dw/K9v75vwJtdqjJjdZ85+YENj6dj4ZAvXrk0a5kmTmR3EzEnIGK+F62hvB5qBF6CvAtqw
	iE8waiNnVKxGt2uqVYN7N5M+ifiBsqHbBCWkBFvhzg8hIXNJwiSGpfZ6zmXfbIHR6ZDaDiUbwBi
	/03kCtgfoi4K0H9J+8cr5pt4l+i3HmpdRh/25nXOuWGjw5QegOTHzAa9qk7hwIzSzIxJnm4jyZv
	Vl1fs1zwS0YF8JAibe/wMIVdWMKWm+XMsWvcx9ibLhRIhn9qNZ3Tl/Vh7ry9q+jH/ClG2eOHn7L
	6bz93HZn6HyDDfoDsBs8oNO/WGq/MW0sEgKYm+YBFKOtsP7aRZGgjwfSAihY0DDq4=
X-Received: by 2002:a05:6122:2188:b0:5f0:d6f:75a with SMTP id 71dfb90a1353d-5f05312e23emr1090944e0c.2.1796829542592;
        Wed, 09 Dec 2026 07:19:02 -0800 (PST)
X-Received: by 2002:a05:6122:2188:b0:5f0:d6f:75a with SMTP id 71dfb90a1353d-5f05312e23emr1090907e0c.2.1796829542172;
        Wed, 09 Dec 2026 07:19:02 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:01 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:31 +0100
Subject: [PATCH libgpiod 21/38] tools: gpionotify: fix the error message
 for invalid event types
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-gpio-tools-fixes-v1-21-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=969;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=GUYVUeTn0DMNR4lBY5PF1nZ67LkXrvwiJ9FKQbQXxTw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE9JPDUWIHHpgiXUyk6S8GrAtCfNN03sqB8v
 3EqZLh4M5qJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPQAKCRAFnS7L/zaE
 w3FJEACd4A3Yzjs7MYTpnXDgHHbNT68Z/lEatxijZD51aY0Oz3gc0LzduZ1uAOZLuvSDPHThF7Y
 b8r43lIWvfhApq6vtAFT84orx6JoomjYjlcGhLIPoC0pxzzHOxGUtJ6jBOvj8PNtpkwo3ISx5RI
 bHsqbLO3auQknvwzlnDtMYQiSWSYe9tqerSrnKq1G5DizaZr2lSehPJenyt22ML6GackNYj6uyb
 Q61DVK+lzP8ZF56ZzYA219vBemZV9DS4MTDpCqzEtbCMLiuRwFNfJJ4K/RjiNoJvg+Q9M3rBjJu
 /XEgwEgS4PptEplU5vxd+KTTS0BjqD46Evt8CM8T1wnNRMMAL3mDvqFEkJr/36Ft7k5YIFu9/k1
 548aT2kSvPVxsi46ww1aay19auXxNyb4zt1FL8c8H+81HTVIrPwRD1pjMQoC9tbbZX1ZG6Qms7J
 +gIuNyqr7r28L8VenlZcBbbIOSQYvYN1p+5Y70eoRdXrhfbtL0WTnDskLQBI6Hj51CqB0T4uctX
 xlgo6z0mZ7lmXUzmBmxtmTZNxgMJRV7WvgzYFqwioGFRZTa8q6WrZucNLb3sShLFHZvfSMYq1uj
 sEvhJ9Mq9QNMEfC7KQhPggEPbtR8hBjinMsIRiMfSMjvtoqUmmzd2v2HeQA+1VHFpbNHAZXCbzk
 qSv5vHqxUIvN62g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXxoB9ch+RHu1a
 2Yi68JXZ3nbGVFKOidB4R7YmA7mtDyHQ+wkDKuviijAwSb1Wrry6cceQ9IodQV00O1Gn23r6hEs
 bVYdU0pdmNtdMHs+CYFBHLCUsIUMnsc=
X-Proofpoint-ORIG-GUID: g1qV0cMIqUmMwZS0ABx5H8IyD_VlGc_H
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19717b cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=eB93Bkzi6JLx4pAYwNkA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: g1qV0cMIqUmMwZS0ABx5H8IyD_VlGc_H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX4c5yryXG497X
 A2kdj+m73QHTgFZhvtXTiR727Eyj2nT1tTMfmnYM7UHXO5bQqLAof4uPB9WLd287kSEzDBtg/BO
 8qdu3CKz3PksKnDhxgH+aiiNJ8oncH5Y8Y3tBBYjHGmQDdHxm/MgSKsNosw0E2UcOHMDNbdz7yQ
 QXsadEFpkQwwpy3o8arBHJ+Ra4HIkyJwwNyRm2j9PC1DU/cnCSeOolmy01WrZQVbrZ0n7lp3O71
 E8mExoV9elYohpq2slUBdVdEjXdYyUatNvsMWOC62fy4PEtGARfnrvRlkhyH1PMJ0tK16ql0Z2C
 x+cvmQw8qthlLFHLxSP8dbT5TXLN377egAYVfEu/FQJGEHe4Dk+UpH1kT0QB25xchLcMtLhS+ZK
 8qySD0fSc38wcOb6LaPr8VaDRBgymu/aMyqga/VF7tsUZ/sgXMeaJ0N9MdPL9YDu3OiTz9fajIh
 Vg5ETJ8JGSVWjKbxhIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

An invalid argument to --event is reported as "invalid edge", which
was copied from gpiomon. gpionotify watches info events, not edges, so
the message is misleading.

Report it as an invalid event type.

Fixes: 5f194b001ae6 ("tools: add gpionotify")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpionotify.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/gpionotify.c b/tools/gpionotify.c
index ea4b0ca79bb7b710c9090cb524c0c12b96f176e7..44e435e6ce10ceab408b33a060471343725c166e 100644
--- a/tools/gpionotify.c
+++ b/tools/gpionotify.c
@@ -77,7 +77,7 @@ static int parse_event_type_or_die(const char *option)
 	if (strcmp(option, "released") == 0)
 		return GPIOD_INFO_EVENT_LINE_RELEASED;
 	if (strcmp(option, "reconfigured") != 0)
-		die("invalid edge: %s", option);
+		die("invalid event type: %s", option);
 
 	return GPIOD_INFO_EVENT_LINE_CONFIG_CHANGED;
 }

-- 
2.47.3

