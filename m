Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050083;
	b=pxQrhVkUvvEsniizQmWtZCDvdVWk9mhvnGQf8Bnv/vwaizKxE5vUanM9jmA8Unmos/Gw
	 TZO/KGHtZIo2fkYZAHTaEq2PyEJcV8CbirDwPcl2ehk26/m4MCRqUVgtF1sOQvO14nj3x
	 5kE+vNU7Yo+3j2HafIlKume3vw1PL027LNUBvJbr++PL6bqQebf3a7iOZesCwtDLVz7qY
	 0KAH3ZSfWG3nGH5mXt7cRFQru4i0vvkaZht+VMGQXyTEQT7wGA3btV9anxtDI9QDsNmzn
	 KLP1dO8n9OWIhlgbgGdcipY+Yh88lx+u3H6JoIB8jxBOKhOp5Spi5zpgm3Pde6SKC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
	b=tH0W4jbJNyToq+ZlP5W8UBb8Uz9wtu164PCXc6D1bNXlZZCvljYEfaNxdedsNlN9kqWc
	 Z+jwLGGIqFghzoEViH0h2/kqu7rFudAsQkpEYcEJt2vy/4Xdr/afi/zAiWDV1loLnj1c9
	 xz5xM0YFIdGUFkQtTmxA97Db5IvHLCcqKctlD0Ign7ILpeV2yqvGZg5lYVXb3zFUllWRr
	 lLjGJzqkgvEUIzAmmty/IJ6PKHIO4uaO9JSY1D7yztP2hYZd2LrmsUi86dHo1waqnFiiz
	 dw9xRIq+AgRN8WkJpobmKFf8+CUFRFh5A9EkKIWb4OjtTpRD6D4EBrIh4sKrIaR4H/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkW6Y0aA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87C9606A33B
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A87C9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdVjA1mV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkW6Y0aA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8I3j2764031
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=; b=mdVjA1mVWz5gSYZ7
	14ZpNjMuQ7c2tFJk1mrT/HRrPnryt1PLaXcqX513hh/emT0s6RedjJEpdQ7bc+Qb
	WtgjmZSq1MiY7OwGC+TedIBitCgvXs+gBAAPS3mXSCv2nEd/BaHYWyYW9sv8+I23
	OpTV1zxwkxX865iiI52cZw16DwaXr+DXc5dG3LtUoI/SSaIqjdsOEWYhp8sp6vHC
	Hfiwizot5qcBacgA9qchvcPn4ZrAFC9DmZjcNl+ypMPzjXzOkGCvAs6FQfo6k0/K
	0bKAUtm9vXDq6R5RVf11oOMVC4RbhTDzn/QsPv8YvBsgbvBI6CT82X+zJJPENSfb
	7QXPNg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsgya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 14:48:01 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4b2b422c5so94931567b3.1
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 06:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050081; x=1796654881; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=KkW6Y0aAPl/yJGHgAd0rPx6D8Knk4FNt0yMAhaC7iVb+E5qe6rI594k2BrYluNjA2d
         P9NyDS05wBvau6AcjqmL6mAmV17QW36Qx/q2HylVZTiSShEVBncFj5N43VjU24uFf/UX
         VZV4zl0LyRyP4lCOvUK7su2VyizhS+ZkFnzvf6BC0CSo9wfKLdA91LpDm309hCgwpucw
         Frw9BYXJtxH1AEN13hm9UAr6eGPYx3ngKIIIOyVVra8LSnew8cLffz7tryJfnO7mmXi3
         57XBGPyBP/L+cE6XrZMd8cHDgnDfukRXDtV59El2KJgqwQmyO+Aq0HtU2omfdkvEEwGu
         ljGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050081; x=1796654881;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05HkMf4ygIqtlQzRN7ZbpqVF0GJOazAPdTl6j41Coks=;
        b=riSEwRHSDGTb88GOpbiahUZl0JobbFHFLW9OjFADuO+ZOvnm6b0b6Hj76Jl6TYAHgF
         4KCPNVsM78T53+Y+8HG/zuGi/CeoSTa9gWjpxn+RZPFeGkwTeNsLdugiKpmZINMqmHbG
         HLzSGUCLVLX0RzGMMEzOu42WJRKoJEA+g+bHoP5kugDfqYk30sItssdXVzvMa691K8/5
         JB4gMubS4UeARHHq4t6DmhZj9UM1YRJ77snNQvNeG+SzTnwVSqM9guxOAYrJdKIjNCLH
         oTFtAup63z3eYFMOP88VP0Ng6M3n9ZaWXLXKUFJxQ5vbh8+DiOtvxY/BGLSJC6P1D1Nc
         +d0w==
X-Forwarded-Encrypted: i=1; AL+hErEOyrZE7AqVBnyuyKRNArNsnEvK5csM3FAdJbuanTejpR1/632BT8zWjfnhxXSYCRJSgmeO/EAYVX7P@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rlr9xj4xgn0GzKfZHfBuSF8PmlX7Q73hcNr0c83jFx5s+Qpu6
	VHcg99AbOX/4bpwMp8CA1t3HGhOyZlMJlnrzPa1gIYHIassixpEbG5Sx/BMiEgHr4p3bjFT33FB
	ld6zfY57DuXyBwfQ2SKQxxUFqdmei0lG4h3CuuAXUwGROfTbOsh8HxI7AmRNwc1Im
X-Gm-Gg: AZFdTZcZ0iTb5K4zrKB8dXK/kgutOjpcA1WDO1OaLB0Ptwqc/clr+uJ/6+aZo30hcIN
	YMcveibuLQFv4nAW1KEy+uUVZRJF/pTnojtIc4urbx3YT71JEEcoE+RuxFG2t+93N5tyFt3gG1X
	b3NTEorsZJ52Eg7zNHSn7DW8VhGdu2RBRvxNquR03bqXuGT3suzkiJAEsNC20swnybqg9FmvEzP
	/P82oV4tT5RtXnTGOKuoijU9YbCXUjkUM66pdtSyQz74CCxK8t+yZRVvEow7ZkoStAT2whZ6nS5
	H4EKpK+80j95nKbiVqe+Uvlkshf14xNQbxjjwfzrllAE5uMwqZgpCHObdKba2UPv//LYgBJHJu4
	o26Xhgy5pIEYr9XWLJ4GePWYLgtYQr+JQvCKVCQZFe3NjMCaX8xlhLprr0F5Yrv2nY46FIeqDx5
	pt3/WCfi/pnCHAanbsATkNkmEzc3sSWktWuOvDRsKlcYTgVrrTmg8D+zgBqpGgRkI=
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127457957b3.7.1796050080973;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
X-Received: by 2002:a05:690c:9b01:b0:8a7:6a41:12db with SMTP id 00721157ae682-8b52032b320mr127457657b3.7.1796050080595;
        Mon, 30 Nov 2026 06:48:00 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:47:59 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:50 +0100
Subject: [PATCH v5 01/10] lib: string_helpers: export and rename struct
 strarray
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
Message-Id: <20261130-fwnode-for-each-prop-v5-1-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1964;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=hYScHpsRvvGBrMd1w71TLaQh4T+I7gIpjdQzKJBQdf0=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYyasuiURyDM+ZI1JDwOGfRVdbOmdki4oLood
 hW/Ztce5TeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MmgAKCRAFnS7L/zaE
 w3+wEACjWNZtmZ253+H/f+lXCqFwcXwsX2aLWHyDhflcZwJI76A+hyHi/QhPkKvYXqqUrORsFge
 Pc5ORQaXu9GP8KN8i1lpM6630OWft+nv3Nfy3z/9XBMSGGrL5OxrGkp8zft9vrmsS0wuFeutIuM
 stxP4ehQVmL1nhqYDyFI+pjtrEpWtO040g5XyfP3B2uFtAHsxl/S7rTUUH7Up2EyOpp7qa6oxPk
 CM9i5jzsyYK3TyPbRtHOTyTjWMbv133RUkH2kAMJehcs9bHaBLPu3Kk/5RuaP8e3sI/24PB/FOe
 T6rp0UhRb9b+E28KFintCU1/s6hOSIF1XyCRRdBgsc1yVMEwCQXKg45hYhGf9VkoeW9jDOasCLX
 uLgUdnETco5nqVyEulE6kTyYPvdF9yoBVPT7OX2ohmbIMWAoE5iXsuHg9zjNxEmxw6ys/pAcCNg
 slzZ9ge5tP6zJEr2JHYC6dZ6abrwytpZb4ezVZdWaWiiCi/bUtihlMowgXmtznvl53d0VANgPQO
 BnGDD0pwnG7Wjd74xMYSBZt8OcxQ6hSfqhh1kzPM4pnrCQIaBXzXuxUwDbuZsQg9jDQeakm0VF9
 GSH3JTxslRBQuvnlmzr1yAx5j7YQk6zzoUpZ3K9nCql/7FeAO6rsGE12wIUKsfXeNjnb4wwmv2B
 qtL/wLUDGg3DiSg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8ca1 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=NBg0Ud2t-6tr7aH_vnkA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: 3wh9uYF6_4whjxwQXSKZ09vlpqdCqJsG
X-Proofpoint-ORIG-GUID: 3wh9uYF6_4whjxwQXSKZ09vlpqdCqJsG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXzPk5IG4bZB6K
 dqmWd2RGN0K3KLA1Vw8TIsPvbeokTtiY+zHL6WQ77lCSmbzcxOxQ7ZGul7ys8jKLnESxxGyhc29
 axuQgnu7LIt9YzeNuxej55HgRPVIyKo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXwzHUV/gPoHkI
 dZ+nzt5deLh8hG3WQhJRqhDDnZQismctpUjW+vF4Ss0xjdkfEDCwbnyrawRQXOse5+7Znn4eFMK
 EwcXWGt3PODepEUg04V7NGuzUtvhS+LsH2bE1pblggNjyUXHvCdfb/XkxIodbkUKz8sY0ab2i33
 lLvnqXiuMtYxTDre0fAGgPPfamj52EK1rEwk3xbXZBrZuwUtEunomQr97uAuVMfStooXoggVror
 uLbkvP4l3UfqQ7zCScGeNm7aMaICKSAhC9p+ONgZJW3KYYNmWgevQqLLygzor10J++49XDGr9bC
 06c6Js2dxL/6oB9OqAC2QmYptTI1BWgLZ7Ya+ggnelEbOFMQJm7sCAPJ8rlPEuniUXXdpRH16DQ
 vVNHgv541C12NxduHsgMWGGgm9jpFMfToMAsnWHpxlMT8CG9fXmKpjOWq8KFdoODh/rHKxmeBNC
 YmMvC7WK3XNYQYJQ/pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Ahead of introducing a CLASS() for string arrays, make the existing
struct strarray public in linux/string_helpers.h. Rename it to kstrarray
to avoid any potential conflicts in the future and make it clear, it's a
kernel type.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 include/linux/string_helpers.h | 5 +++++
 lib/string_helpers.c           | 9 ++-------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/string_helpers.h b/include/linux/string_helpers.h
index 3fb88a1e989833ad5ea1a46858efa16e3971bf08..c9f08066439bdd33cc26e2054dbe1ba2e867aee7 100644
--- a/include/linux/string_helpers.h
+++ b/include/linux/string_helpers.h
@@ -116,6 +116,11 @@ char *kstrdup_quotable_file(struct file *file, gfp_t gfp);
 
 char *kstrdup_and_replace(const char *src, char old, char new, gfp_t gfp);
 
+struct kstrarray {
+	char **array __counted_by_ptr(n);
+	size_t n;
+};
+
 char **kasprintf_strarray(gfp_t gfp, const char *prefix, size_t n);
 void kfree_strarray(char **array, size_t n);
 
diff --git a/lib/string_helpers.c b/lib/string_helpers.c
index 98d6ed0eaab7e9f3d54e420c404629a28b925bf4..8ec7ff6dac1212fe8a1f242654944ba6e5568e20 100644
--- a/lib/string_helpers.c
+++ b/lib/string_helpers.c
@@ -804,21 +804,16 @@ void kfree_strarray(char **array, size_t n)
 }
 EXPORT_SYMBOL_GPL(kfree_strarray);
 
-struct strarray {
-	char **array __counted_by_ptr(n);
-	size_t n;
-};
-
 static void devm_kfree_strarray(struct device *dev, void *res)
 {
-	struct strarray *array = res;
+	struct kstrarray *array = res;
 
 	kfree_strarray(array->array, array->n);
 }
 
 char **devm_kasprintf_strarray(struct device *dev, const char *prefix, size_t n)
 {
-	struct strarray *ptr;
+	struct kstrarray *ptr;
 
 	ptr = devres_alloc(devm_kfree_strarray, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)

-- 
2.47.3

