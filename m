Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708142;
	b=helfJprKoJ3BA9RByzE+A+hnA9JxwvicPMvsTmgZigNcncJOncSBdifneL6X0gmmV4wy
	 hhprw+xz1O1R2k0d8Zw/KhuOfVGEjgGaTvwo+2KL+tDn4qi2/59YN1EiJrQML9SiFkzIw
	 8UdhOX7n0WVHNYbPM1UzVJD61yfJT/I6F4qwfLR/iKzHnVxYCMpxjVPlHxJGa9BFaAjdB
	 4WDeqSInmFT/WJ1hqvvc3rXxUWpTtqwXdxM21LblNyeeu3JhSe3UFIMTnbyXVsdGBIfUV
	 EvvFdooDP8+t585g5sL+g82ts9bLaDX3mNDPatzK2+ik/35eNIYZUhIJ/OO+VJFR0Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708142;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lXHhst9US8D+UNfZ6+oni3r/YeofzCJk5CUzpI/YrsA=;
	b=Xd7+2HCIcbHbpJ/gsK4IMAQp47ows9aeYVaDTcddovi0pl79nyZPqo+UpzswkKc1BDiD
	 uZ5HSUZWgoaaxF2dH6CWmH9m2aPNr0SvITsDuTUVY2aeEygJ+CVMW1/LmKBnLmy7WbQkK
	 lrXQzjOh/eZaebi6KWa+UN3CQD3TGYUV9exlFNG5AbeDlDNuIyQPzXJpXXB6TOGFc0Gqd
	 y+8wxc271QN0WV1xt4iA04rGxOEXrPnPg8rsKF1Kb6BnMOgxUVlt47XvrioClluw+WrY1
	 2RUfdvPHE89AFNdhXOIz81p1M4VO7AZ2U7YZwpcl9sj5R+jKxYWEkPwtdVm76HbuW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fvX4Vaia;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3133606A31F;
	Thu, 31 Dec 2026 09:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3133606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fvX4Vaia
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798708142; x=1830244142;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lXHhst9US8D+UNfZ6+oni3r/YeofzCJk5CUzpI/YrsA=;
  b=fvX4VaiaR6qTYdOIO84fGDnb6cA82sbjVJR/EY4sPTHLmK8FcZmVrRi8
   oS5OAKaHNNhUNATkGmffujYk6Mhpg7g9S634xHHbz2j2RsPeO+ekiL5kH
   F3BdGZZGXk27XfCgH8K+ZmrBK0ju7n5Zyxj10Vjw4LWfUoSAVuxq0Cw9d
   2NwxF7H8qa8irLkeZlIkP2brimzQgEOclIZAw7TH5cDm2KeuHm/ZHwIPW
   JFWSBvcZ0bqwliZbYWaKzJeihCSLEfYSN6othu1zzI+wev+VYtuHPhegy
   0dn0sMePh8ngHrtS251WRwlvXX28Or2f2R9aKcYWR6Rs3XS8oW8XfGLmc
   Q==;
X-CSE-ConnectionGUID: VJ36snaoQliBgR0gMCz+xA==
X-CSE-MsgGUID: S0APXo65SxSY1bWtNoHUlA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7618498"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7618498"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 01:09:02 -0800
X-CSE-ConnectionGUID: 05z+vOVgS6CDqVeOCfjm3A==
X-CSE-MsgGUID: wVCHVuh/RGKOAzGPQtJizw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="18044493"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 01:08:58 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjC9Y-000000000Mx-1TAt;
	Thu, 31 Dec 2026 09:08:56 +0000
Date: Thu, 31 Dec 2026 10:08:09 +0100
From: kernel test robot <lkp@intel.com>
To: Karthik S <karthik.s@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin
 controller driver
Message-ID: <20261231100040.vh7os4vb-lkp@intel.com>
References: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230064720.2583405-3-karthik.s@oss.qualcomm.com>

Hi Karthik,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261229]
[also build test WARNING on linus/master]
[cannot apply to brgl/gpio/for-next v7.4 v7.4-rc7 v7.4-rc6 v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Karthik-S/dt-bindings-pinctrl-qcom-add-QCS615-LPASS-LPI-pin-controller/20261230-121719
base:   next-20261229
patch link:    https://lore.kernel.org/r/20261230064720.2583405-3-karthik.s%40oss.qualcomm.com
patch subject: [PATCH v3 2/2] pinctrl: qcom: add QCS615 LPASS LPI pin controller driver
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261231/20261231100040.vh7os4vb-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231100040.vh7os4vb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231100040.vh7os4vb-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:31:12: warning: unused variable 'gpio8_pins' [-Wunused-variable]
      31 | static int gpio8_pins[] = { 8 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:32:12: warning: unused variable 'gpio9_pins' [-Wunused-variable]
      32 | static int gpio9_pins[] = { 9 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:33:12: warning: unused variable 'gpio10_pins' [-Wunused-variable]
      33 | static int gpio10_pins[] = { 10 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:34:12: warning: unused variable 'gpio11_pins' [-Wunused-variable]
      34 | static int gpio11_pins[] = { 11 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:35:12: warning: unused variable 'gpio19_pins' [-Wunused-variable]
      35 | static int gpio19_pins[] = { 19 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:36:12: warning: unused variable 'gpio26_pins' [-Wunused-variable]
      36 | static int gpio26_pins[] = { 26 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:37:12: warning: unused variable 'gpio27_pins' [-Wunused-variable]
      37 | static int gpio27_pins[] = { 27 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:38:12: warning: unused variable 'gpio28_pins' [-Wunused-variable]
      38 | static int gpio28_pins[] = { 28 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:39:12: warning: unused variable 'gpio29_pins' [-Wunused-variable]
      39 | static int gpio29_pins[] = { 29 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:40:12: warning: unused variable 'gpio0_pins' [-Wunused-variable]
      40 | static int gpio0_pins[] = { 0 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:41:12: warning: unused variable 'gpio1_pins' [-Wunused-variable]
      41 | static int gpio1_pins[] = { 1 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:42:12: warning: unused variable 'gpio2_pins' [-Wunused-variable]
      42 | static int gpio2_pins[] = { 2 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:43:12: warning: unused variable 'gpio3_pins' [-Wunused-variable]
      43 | static int gpio3_pins[] = { 3 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:44:12: warning: unused variable 'gpio4_pins' [-Wunused-variable]
      44 | static int gpio4_pins[] = { 4 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:45:12: warning: unused variable 'gpio5_pins' [-Wunused-variable]
      45 | static int gpio5_pins[] = { 5 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:46:12: warning: unused variable 'gpio6_pins' [-Wunused-variable]
      46 | static int gpio6_pins[] = { 6 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:47:12: warning: unused variable 'gpio7_pins' [-Wunused-variable]
      47 | static int gpio7_pins[] = { 7 };
         |            ^~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:48:12: warning: unused variable 'gpio12_pins' [-Wunused-variable]
      48 | static int gpio12_pins[] = { 12 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:49:12: warning: unused variable 'gpio13_pins' [-Wunused-variable]
      49 | static int gpio13_pins[] = { 13 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:50:12: warning: unused variable 'gpio14_pins' [-Wunused-variable]
      50 | static int gpio14_pins[] = { 14 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:51:12: warning: unused variable 'gpio15_pins' [-Wunused-variable]
      51 | static int gpio15_pins[] = { 15 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:52:12: warning: unused variable 'gpio16_pins' [-Wunused-variable]
      52 | static int gpio16_pins[] = { 16 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:53:12: warning: unused variable 'gpio17_pins' [-Wunused-variable]
      53 | static int gpio17_pins[] = { 17 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:54:12: warning: unused variable 'gpio18_pins' [-Wunused-variable]
      54 | static int gpio18_pins[] = { 18 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:55:12: warning: unused variable 'gpio20_pins' [-Wunused-variable]
      55 | static int gpio20_pins[] = { 20 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:56:12: warning: unused variable 'gpio21_pins' [-Wunused-variable]
      56 | static int gpio21_pins[] = { 21 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:57:12: warning: unused variable 'gpio22_pins' [-Wunused-variable]
      57 | static int gpio22_pins[] = { 22 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:58:12: warning: unused variable 'gpio23_pins' [-Wunused-variable]
      58 | static int gpio23_pins[] = { 23 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:59:12: warning: unused variable 'gpio24_pins' [-Wunused-variable]
      59 | static int gpio24_pins[] = { 24 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:60:12: warning: unused variable 'gpio25_pins' [-Wunused-variable]
      60 | static int gpio25_pins[] = { 25 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:61:12: warning: unused variable 'gpio30_pins' [-Wunused-variable]
      61 | static int gpio30_pins[] = { 30 };
         |            ^~~~~~~~~~~
>> drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c:62:12: warning: unused variable 'gpio31_pins' [-Wunused-variable]
      62 | static int gpio31_pins[] = { 31 };
         |            ^~~~~~~~~~~
   32 warnings generated.


vim +/gpio8_pins +31 drivers/pinctrl/qcom/pinctrl-qcs615-lpass-lpi.c

    30	
  > 31	static int gpio8_pins[] = { 8 };
  > 32	static int gpio9_pins[] = { 9 };
  > 33	static int gpio10_pins[] = { 10 };
  > 34	static int gpio11_pins[] = { 11 };
  > 35	static int gpio19_pins[] = { 19 };
  > 36	static int gpio26_pins[] = { 26 };
  > 37	static int gpio27_pins[] = { 27 };
  > 38	static int gpio28_pins[] = { 28 };
  > 39	static int gpio29_pins[] = { 29 };
  > 40	static int gpio0_pins[] = { 0 };
  > 41	static int gpio1_pins[] = { 1 };
  > 42	static int gpio2_pins[] = { 2 };
  > 43	static int gpio3_pins[] = { 3 };
  > 44	static int gpio4_pins[] = { 4 };
  > 45	static int gpio5_pins[] = { 5 };
  > 46	static int gpio6_pins[] = { 6 };
  > 47	static int gpio7_pins[] = { 7 };
  > 48	static int gpio12_pins[] = { 12 };
  > 49	static int gpio13_pins[] = { 13 };
  > 50	static int gpio14_pins[] = { 14 };
  > 51	static int gpio15_pins[] = { 15 };
  > 52	static int gpio16_pins[] = { 16 };
  > 53	static int gpio17_pins[] = { 17 };
  > 54	static int gpio18_pins[] = { 18 };
  > 55	static int gpio20_pins[] = { 20 };
  > 56	static int gpio21_pins[] = { 21 };
  > 57	static int gpio22_pins[] = { 22 };
  > 58	static int gpio23_pins[] = { 23 };
  > 59	static int gpio24_pins[] = { 24 };
  > 60	static int gpio25_pins[] = { 25 };
  > 61	static int gpio30_pins[] = { 30 };
  > 62	static int gpio31_pins[] = { 31 };
    63	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
