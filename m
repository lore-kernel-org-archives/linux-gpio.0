Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655693;
	b=DYHJmcgM/FK9n8zX4UIkbzJKKt83wUavbpA98JF39dnvYUP5BdjHm7YzZNB5MT1+8S9/
	 L5KZxPjN9nwNKL+w+qlJ+qwUq/M6T1wDw8EAFgWEvh+pmEOuywG9qXEDwRnuHQOeH9zU9
	 YU2qWVe2lIdFPJlqENZKw3XZ9CPlYe8qdG3TMBLjtxcKu1Zp49cff55lCGUyLBmA4wB5T
	 6b6MkM5aPEiW7Wc8ZuEySv5Xo7r1KdYi5604AqWFPUE7vn3VAgoTHLANvpVZO/AetmSmz
	 7O3PacJmVGbAiKL9iwzoKemop5UgyygNhtPetwz5ucat+UvgmIuYUqWBe7XvsJPvt8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655693;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S3IDkiItDZzb7rjZUv1XMdORhhMwPHb/9I7Ja09EF4g=;
	b=czomU1NzujBIDRfl24G3oa0I7Yd2Xp3uNVeuzDPHRVGWbIe8mkthXpvzSpqoUa+qvQyy
	 yKE7l+LKJCFaOzkWhp2a+JAt9kmxeSRsu3w78DcHT+l5fqekXy7lWpT35FYAOhwxkzP3k
	 RADiLnL7lmXjl9bfcpsbCmb9sn1vLnssLAXeHeRqjMlbe+HI7ha9Jt/rVgJfs1qW0jwyX
	 pnpTfyThKCKyNasj5JEq+OoJG94qtApRRr92noOgauW8ejt7wgN0vELr7IZb2htYIrl74
	 Y0ojxDpkWwxxE8Rz+ZLqxPHQUqD+VvcVEusl0iBbYi++uYjrJp6VIImf7sQFReyfcBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yinhe.ht;
	spf=pass smtp.mailfrom=yinhe.ht;
	dkim=pass header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=kPxXV4zg;
	arc=none smtp.remote-ip=115.124.28.125
Received: from out28-125.mail.aliyun.com (out28-125.mail.aliyun.com [115.124.28.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B81606A69A;
	Mon,  7 Dec 2026 15:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B81606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yinhe.ht
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yinhe.ht header.i=@yinhe.ht header.a=rsa-sha256 header.s=default header.b=kPxXV4zg
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=yinhe.ht; s=default;
	t=1796655681; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=S3IDkiItDZzb7rjZUv1XMdORhhMwPHb/9I7Ja09EF4g=;
	b=kPxXV4zgeOzehw4/t3cfiwXv4gVHogGsPt0bFyK/MvfYwBqfB1o1jcXZcj0oKfn38k3eDcWVxi/T9Xkg5GqOf8pp0C3OBRfkBEfWG57IAl/Tv96ypM9UBDMtt8YpwekY3iqZBspLenL62ydqQJBx4r0fuW9aRDdIIdV8gd9ezSiy4r4uSPWomBfO4XiSij1VehzLa+chE883Z0MSW4QyOEJW5jfzggfm/jxqiGy3SGCxKGRWnwtY9PGod0xZBTY98IcqO6TTAd5OfzTeDMbRjUyrDKMhbR0P+/pOf+fGGiltpdzDVCu6YBNEQNiBNn1NrMEvf7rK8xld1wDhJ3ptGg==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00684578-0.00124546-0.991909;FP=14488494767385087423|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=chunyuzhiqiang@yinhe.ht;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kIXEi.F_1796655680;
Received: from galx..(mailfrom:chunyuzhiqiang@yinhe.ht fp:SMTPD_---.kIXEi.F_1796655680 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 23:01:21 +0800
From: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
To: Bartosz Golaszewski <brgl@bgdev.pl>
Cc: Linus Walleij <linus.walleij@linaro.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] gpio: bound the gpiochip ID allocation
Date: Mon,  7 Dec 2026 23:01:15 +0800
Message-ID: <20261207150115.83858-1-chunyuzhiqiang@yinhe.ht>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

gpiochip_add_data() allocates gdev->id with ida_alloc(), but that ID is
used as the minor of the GPIO character device and alloc_chrdev_region()
only reserves GPIO_DEV_MAX (256) minors.  There is no upper bound on the
IDA allocation, so the 257th concurrently registered chip receives a
dev_t outside the reserved range.  Another driver can then register the
same major/minor, and the resulting device node points at the wrong
chardev.

Allocate the ID with ida_alloc_max() so registration fails cleanly with
-ENOSPC once all 256 chardev minors are in use.

Fixes: 3c702e9987e2 ("gpio: add a userspace chardev ABI for GPIOs")

Signed-off-by: ChunYuZhiQiang <chunyuzhiqiang@yinhe.ht>
---
Reproducer

Kernel: 7.4-rc1, x86_64, CONFIG_GPIOLIB=y and CONFIG_GPIO_CDEV=y.
gpio_ida_test registers 260 fake gpio_chips with ngpio=1 and base=-1.
chrdev_collision then tries register_chrdev_region(MKDEV(gpio_major, 256), 1).
The initramfs loads both modules, reads the GPIO major from /proc/devices,
and stats /dev/gpiochip255 and /dev/gpiochip256.

    // SPDX-License-Identifier: GPL-2.0
    #include <linux/gpio/driver.h>
    #include <linux/module.h>
    #include <linux/slab.h>

    #define NCHIPS 260

    static struct gpio_chip *chips[NCHIPS];
    static int nr_added;

    static int __init gpio_ida_test_init(void)
    {
    	int i, ret;

    	for (i = 0; i < NCHIPS; i++) {
    		struct gpio_chip *gc = kzalloc(sizeof(*gc), GFP_KERNEL);

    		if (!gc)
    			return -ENOMEM;

    		gc->label = "gpio-ida-test";
    		gc->owner = THIS_MODULE;
    		gc->ngpio = 1;
    		gc->base = -1;

    		ret = gpiochip_add_data(gc, NULL);
    		pr_info("gpio_ida_test: add %d ret=%d base=%d\n",
    			i, ret, gc->base);
    		if (ret) {
    			kfree(gc);
    			break;
    		}
    		chips[nr_added++] = gc;
    	}

    	pr_info("gpio_ida_test: added %d chips\n", nr_added);
    	return 0;
    }

    static void __exit gpio_ida_test_exit(void)
    {
    	int i;

    	for (i = nr_added - 1; i >= 0; i--) {
    		gpiochip_remove(chips[i]);
    		kfree(chips[i]);
    	}
    	pr_info("gpio_ida_test: removed %d chips\n", nr_added);
    }

    module_init(gpio_ida_test_init);
    module_exit(gpio_ida_test_exit);
    MODULE_LICENSE("GPL");
    MODULE_DESCRIPTION("gpiochip gdev->id IDA bounds test");

    // SPDX-License-Identifier: GPL-2.0
    #include <linux/fs.h>
    #include <linux/module.h>

    static int major = -1;
    module_param(major, int, 0);
    MODULE_PARM_DESC(major, "GPIO chardev major to test");

    static int __init chrdev_collision_init(void)
    {
    	dev_t devt = MKDEV(major, 256);
    	int ret;

    	ret = register_chrdev_region(devt, 1, "gpio-ida-collision");
    	pr_info("chrdev_collision: register %u:%u ret=%d\n",
    		major, 256, ret);
    	if (!ret)
    		unregister_chrdev_region(devt, 1);
    	return 0;
    }

    static void __exit chrdev_collision_exit(void) {}
    module_init(chrdev_collision_init);
    module_exit(chrdev_collision_exit);
    MODULE_LICENSE("GPL");
    MODULE_DESCRIPTION("GPIO chardev minor collision test");

    // SPDX-License-Identifier: GPL-2.0
    #define _GNU_SOURCE
    #include <dirent.h>
    #include <errno.h>
    #include <fcntl.h>
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>
    #include <sys/mount.h>
    #include <sys/reboot.h>
    #include <sys/stat.h>
    #include <sys/syscall.h>
    #include <sys/sysmacros.h>
    #include <unistd.h>

    static int load_module_args(const char *path, const char *args)
    {
    	struct stat st;
    	void *buf;
    	ssize_t n;
    	int fd, ret;

    	fd = open(path, O_RDONLY);
    	if (fd < 0)
    		return -1;
    	if (fstat(fd, &st) < 0 || !st.st_size) {
    		close(fd);
    		return -1;
    	}
    	buf = malloc(st.st_size);
    	if (!buf) {
    		close(fd);
    		return -1;
    	}
    	n = read(fd, buf, st.st_size);
    	close(fd);
    	if (n != st.st_size) {
    		free(buf);
    		return -1;
    	}
    	ret = syscall(SYS_init_module, buf, st.st_size, args);
    	free(buf);
    	return ret;
    }

    int main(void)
    {
    	DIR *dir;
    	struct dirent *de;
    	int count = 0, has256 = 0, fd;

    	mkdir("/proc", 0755);
    	mkdir("/sys", 0755);
    	mkdir("/dev", 0755);
    	mount("devtmpfs", "/dev", "devtmpfs", 0, NULL);
    	mount("proc", "/proc", "proc", 0, NULL);
    	mount("sysfs", "/sys", "sysfs", 0, NULL);

    	fd = open("/dev/console", O_WRONLY);
    	if (fd >= 0)
    		dup2(fd, 1);

    	printf("RESULT: loading gpio_ida_test.ko\n");
    	if (load_module_args("/gpio_ida_test.ko", "")) {
    		printf("RESULT: module load failed: %s\n", strerror(errno));
    		goto out;
    	}
    	sleep(2);

    	dir = opendir("/dev");
    	if (!dir) {
    		printf("RESULT: opendir /dev failed: %s\n", strerror(errno));
    		goto out;
    	}
    	while ((de = readdir(dir))) {
    		if (strncmp(de->d_name, "gpiochip", 8))
    			continue;
    		count++;
    		if (!strcmp(de->d_name, "gpiochip256"))
    			has256 = 1;
    		if (count >= 250)
    			printf("RESULT: dev %s\n", de->d_name);
    	}
    	closedir(dir);
    	{
    		struct stat st;

    		if (!stat("/dev/gpiochip255", &st))
    			printf("RESULT: gpiochip255 rdev=%u:%u\n",
    			       major(st.st_rdev), minor(st.st_rdev));
    		if (!stat("/dev/gpiochip256", &st))
    			printf("RESULT: gpiochip256 rdev=%u:%u\n",
    			       major(st.st_rdev), minor(st.st_rdev));
    	}
    	printf("RESULT: gpiochip_dev_count=%d gpiochip256=%d\n", count, has256);
    	{
    		FILE *f = fopen("/proc/devices", "r");
    		char line[256];
    		int gpio_major = -1;

    		while (f && fgets(line, sizeof(line), f)) {
    			if (strstr(line, "gpiochip") &&
    			    sscanf(line, "%d", &gpio_major) == 1)
    				break;
    		}
    		if (f)
    			fclose(f);
    		printf("RESULT: gpiochip major=%d\n", gpio_major);
    		if (gpio_major >= 0) {
    			char args[32];

    			snprintf(args, sizeof(args), "major=%d", gpio_major);
    			if (load_module_args("/chrdev_collision.ko", args))
    				printf("RESULT: collision module load failed: %s\n",
    				       strerror(errno));
    		}
    	}
    out:
    	sync();
    	sleep(1);
    	reboot(RB_POWER_OFF);
    	for (;;)
    		pause();
    }

QEMU:

    qemu-system-x86_64 -kernel arch/x86/boot/bzImage \
        -initrd gpio-initramfs.cpio.gz \
        -append "console=ttyS0 rdinit=/init panic=-1 loglevel=7" \
        -nographic -no-reboot -m 2G

Before the fix (gpio_major is 254 in this run):

    [    3.959681] gpio_ida_test: add 255 ret=0 base=767
    [    3.961764] gpio_ida_test: add 256 ret=0 base=768
    [    3.969587] gpio_ida_test: added 260 chips
    RESULT: gpiochip255 rdev=254:255
    RESULT: gpiochip256 rdev=254:256
    RESULT: gpiochip_dev_count=260 gpiochip256=1
    [    5.993997] chrdev_collision: register 254:256 ret=0

gpiochip256 exists with minor 256, one past the 0..255 range reserved by
alloc_chrdev_region(), and another driver can register the same major/minor.

After the fix:

    [    4.123416] gpio_ida_test: add 255 ret=0 base=767
    [    4.123546] gpio_ida_test: add 256 ret=-28 base=-1
    [    4.123567] gpio_ida_test: added 256 chips
    RESULT: gpiochip255 rdev=254:255
    RESULT: gpiochip_dev_count=256 gpiochip256=0
    [    6.166732] chrdev_collision: register 254:256 ret=0

The 257th chip now fails with -ENOSPC and no gpiochip256 device is created.
 drivers/gpio/gpiolib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index fbdeda2f27871..64708c91d147c 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1191,7 +1191,7 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	gc->gpiodev = gdev;
 	gpiochip_set_data(gc, data);
 
-	ret = ida_alloc(&gpio_ida, GFP_KERNEL);
+	ret = ida_alloc_max(&gpio_ida, GPIO_DEV_MAX - 1, GFP_KERNEL);
 	if (ret < 0)
 		goto err_free_gdev;
 	gdev->id = ret;
-- 
2.47.3

