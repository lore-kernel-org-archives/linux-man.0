Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730607;
	b=hT6R2Yr4VHkGA21BT5wic5fssQB77g0I8sR/7Qkddhb5EOn4ASrFn/0tJC+WgQFRedSK
	 NDNJXlJ2w2kDGBwpSaYCkWuQDFResc0s/lYcR730HpXXNaWo3y7NvZEAdUX2xq7jRrymn
	 CEyJiH15akoxZ4r2XPoWgRcFyYCjue2LnjNPXSQ06bsbkNLIPC5Xu0ma18TtMllO3c83j
	 T8TF8o2zFw/aIz8kQASShEUeBQmpElZpGZgVMA8fRGpW62T99O6c8h4/wn2hWRA0zkHE0
	 xiPBSK1ZN7H5XbbJoZBqXDb+HZQL7mumRUB3sixqUDCB9TTSQzvlrjkVCQPHuSrnB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0mAHPn9Q2uLhoXMSpcj3EaceSY8Jva3sZk2AIQHX84I=;
	b=PT5+SEZQjidxk4tGSHRl0QuxQNMBrUeV2Kgo0tHPDM2nC62vwFX7GHbSbc4fCgpqR62v
	 eTjRD+Ei8U+q7T5Y3jpzdnAXl3lGjCb/tIKIHKCgJi59QWG5WEv0ylTM8qeU4kx/+h8hn
	 yl3z1t4k29UDtpJ4oOqFIcrihPxVOGm+2EEH4WknPKOi0gbIT71uuL7+F/AveMPD03ywo
	 1KN3LBH91hOZval94gclzS4YFTvufzeHrBRRgATkq4+FpD4yve6gSGh63siFqF15mCM/n
	 3tXccZ2izMRUdc1tWC3fyvrhFlTKCTI3JfN7Dbn/wxWo1F60NvU6icyWHzXxo9hqMCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPZ4B+dt;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827E7606A683
	for <linux-man@vger.kernel.org>; Thu, 31 Dec 2026 15:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827E7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPZ4B+dt
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so55592735e9.2
        for <linux-man@vger.kernel.org>; Thu, 31 Dec 2026 07:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798730605; x=1799335405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mAHPn9Q2uLhoXMSpcj3EaceSY8Jva3sZk2AIQHX84I=;
        b=oPZ4B+dtbajYL6kPX0rzQwna00Ogh07qgG/XdRRDGeC9/mRmifl7xzQz58cY/psv3T
         WTjXrYiae0gXWPDIL7oQdkmbMVoVs5QmXNBO6w/5NS3nf4JD+J0kPTY2kuL8sL6/4Oa7
         tciw6vSPX8hpOiHNB6XjCjIcO/z3wTfVBqrutt0aaS5j81EnhWVquI0NqEOHyeE/QOvC
         cQg9JMEkCn9l+ZffPoPw23ZU0nvCJ9tjiXZ6I3aLo8Iq7rGnUTs5Sq5vXUiLUHPsEtzd
         vLVicXoH9vw/q0aXSr0GpWN8uomQQLJbm4MZHmWuj/K6msgKcSSQYcNlQZd8GUNshBji
         ZGoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730605; x=1799335405;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mAHPn9Q2uLhoXMSpcj3EaceSY8Jva3sZk2AIQHX84I=;
        b=XsSrAgOfyK2k2TSQ4dMKZnGYs7Fgp8pLlrPYvVh/VauKHW02/JLTv3WC3UA9nAjtbX
         N4s1eN0++mrkvma4QWAKegqgQstZF1SEBpEy8eUB9iDTATOUw/RlFg+h6MRv6480oKLh
         vFRpBgHCrciNBQxrJ9j1IndjBEgIZwlRUP/t9ROHXDHx/fdQs+m2KZI0iXFNKEUWEGhS
         PE6+Arwztr0L6qk+8y8U9yEqeNDKYrg9qjhKOVRkpPDw/2FMl2okBuR4+Qnlyl6yfjGT
         kBqzrFS5fsEWl9jbGztsrxNvKJDQ7bWaCklO6oQMC1PJXjWehitbpSgd535hvuy/1jZH
         eAaA==
X-Forwarded-Encrypted: i=1; AL+hErGSjerSjStjxg8pdDS6mBb8MwVC58arrjwoIvk0EtuYUbnGsz7vdGRBfdEzFBrPxcCTn55pQEsb10g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF98sDdPY6LraFXRC0mCyfxic+IszV5Cy6WPmrpbCRKJ7DFCyF8
	xfhp1fK5aOWKGW9cFm+EusNIVqwpVu7vXCLHd+i1YTkzsiQTC0B+Du1Z
X-Gm-Gg: AZFdTZcOLdN+p/Ap1TUV+EDHmjwHEYcedAgL+cg5il8AskHDMzjg+jFl5LbCM0AI2X2
	U6B8CycHCG7VAs+vQjXNJTPO3GTgaLeTlo0CxrbsgJQBx9pVoJky01mC8KWEj6WfWYnANKr9md8
	18ONz8TnsAm+fGlTLcEInEVx7XSom8wBAx94a9SJVx0l8IrxnalUn5pEnzy9Y/xaEg8NA+cGmZh
	oDmqyWRHdI8R9Oa5qBwdc3RoTL21KBH2YskNCyHsrg6IelpSHV6PADaBflqvaxzVryrl61MBQLX
	nRn/9UgQQSfNF2M1LBSgLWOJlExetSmrBwfLf12d0fWmdcJBEM8bBCBaT0/26wbIHGzCnXurwRc
	kBQilmZ/vBr8igE27ry0a8sxOMm0IMHaGOBH+3DnugD/3aIidMPRoDNxpc+Zrt+/aLs6RzZCAVa
	LpsPhJ8l92mXCfLnjlBsyPIML/yOE0C9s1p0ETaUOAw1UV7POHVWglEP/W355AqXYp0hPzkVSeg
	ryFCskxwcsHUFG6D+GZrZ0llPBxF55JmrlZeGudmrODdGi5nMCJJ5CtFhXh5OIf3+0NiosAGwPi
	1yorWcWDingMCKlEcvgnRwXH8q2ekCUaIaAQ1WkG6LG6N0S4+dNXB20oqHXmv6tgWUw2Ld1jjUm
	rMwDYIBufm9g/Rk2FY7S8x2SqRpZGI5THZW6Q3gup9rr1qiakdw==
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr443767875e9.9.1798730604959;
        Thu, 31 Dec 2026 07:23:24 -0800 (PST)
Received: from Eyup-Cans-MBP.home ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm805393435e9.1.2026.12.31.07.23.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 07:23:24 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: [PATCH v3] signal: don't wake another thread for a signal sigtimedwait() takes
Date: Thu, 31 Dec 2026 18:23:16 +0300
Message-ID: <20261231152316.83997-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a signal wakes do_sigtimedwait(), it restores the blocked mask
before it dequeues the signal. If the signal is shared,
__set_task_blocked() finds it still pending and newly blocked, and
retarget_shared_pending() wakes another thread that doesn't block it.
That thread finds nothing to dequeue. If it was in sigtimedwait() or
epoll_wait(), the syscall fails with EINTR.

Dequeue the signal first, as the code did before commit b182801ab35f
("signal: do_sigtimedwait() needs retarget_shared_pending()"). Signals
that are still pending after that are retargeted as before.

This is an improvement and not a bugfix. Spurious wakeups are possible
anyway, so epoll_wait() and other syscalls that don't handle them can
still falsely return EINTR. Raphael Bauer's test, with two threads in
sigtimedwait() and one SIGALRM, no longer fails in an arm64 VM. Oleg
Nesterov's variant, which sends the signal in a loop, still fails within
a few milliseconds.

AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
the patch, the tests and this text. I reviewed it.

Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")
Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
Link: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
v3: say that this is an improvement and not a bugfix, and use Link:
    instead of Closes: (Oleg). No code change.
v2: https://lore.kernel.org/lkml/20261230231401.16316-1-eyupcanakman@gmail.com/
v1: https://lore.kernel.org/lkml/20261227100942.65860-1-eyupcanakman@gmail.com/

 kernel/signal.c |   6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index 8539cf3aaa7c6763774355d625d7a3cc2f1171bd..e6ee15abf2ff59efd1e9fcaf82c1765174e4147c 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -3850,9 +3850,13 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
 					       HRTIMER_MODE_REL);
 		spin_lock_irq(&tsk->sighand->siglock);
+		/*
+		 * Dequeue first, or __set_task_blocked() wakes another
+		 * thread for the signal we are about to take.
+		 */
+		sig = dequeue_signal(&mask, info, &type);
 		__set_task_blocked(tsk, &tsk->real_blocked);
 		sigemptyset(&tsk->real_blocked);
-		sig = dequeue_signal(&mask, info, &type);
 	}
 	spin_unlock_irq(&tsk->sighand->siglock);
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.0
