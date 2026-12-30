Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672446;
	b=lZDXWBm2tCP/5TPFvzADLDYRW6fGccW/PDbTywQf498XktdipAdbIQNpMV25hFEkYlr8
	 u1EGjDWSzJOH25IW1eyHQnIBsU0l65fBbPBB3FCfD8mIXWognC0IHt1buKTPSrptuDvlP
	 2FvBouRFgHF9lL/okNnKxlBAVvLA7fMvce4+/dYLAdV10mvMDVRH1QyBi6eMZa+/datfp
	 lSu690oFREiCE2d4o+dZGedqfy14XyvrMBBg5x0S/itghQUi/+rhj73JKW1+R9oE4cDQX
	 0ekuInMSqKooYITteRDa2ppcO5tO0juyYHSQc4DlUSh6E0mbPobMU91nJr+xeUwTI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ibDVvN33fMIsE2/k1P+8+Zq0WusSdw7+HCbUS5SnqZQ=;
	b=QfTG28FIR/Ty2LCsHadXZ14DQp3/j2OjD3iN4IXZwJymXxtt4LUZpJJfWpW10c0ix1uk
	 uqX1RBuh7C/QNrE0zppYfnK9RChhLuS2zAjhuH64+tUYzpFBsagly56wcDTpFPGnAj8tU
	 wmB3JfnFjC7GT5F8uPH1qGKxtRDMscThdMsMH2sb+HX29tM9awbZ06Y0PhfXKLeLSOCjO
	 ZTcgZsBiqRtixYFgUaN7YmlsWpd1BQsUVcYpqW3sMLi6HOzVsvbadMSpSIrrAgolOnoyC
	 V7oyAKVfs2dLOibbMrCLdOupyxtQdWWti8G8g0ZnYZUcrsh9vTTNr0RfRlXcO9CYO2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebekKvQE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710A0606A31F
	for <linux-man@vger.kernel.org>; Wed, 30 Dec 2026 23:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebekKvQE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso25588775e9.0
        for <linux-man@vger.kernel.org>; Wed, 30 Dec 2026 15:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672445; x=1799277245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibDVvN33fMIsE2/k1P+8+Zq0WusSdw7+HCbUS5SnqZQ=;
        b=ebekKvQEXHHIX4nZdR0bCx7hlx/Gc1oPjHZemTs/1OBMuA1fBqAswK8uuXBNU9Yj0p
         CywXCuS7/ZcpP0QT83d3VZDl3jbMM38AwaEKvnc60tOQD5KkeBb613+fPHy/TkWLkMN0
         6d38AcOGmaGXT3BVCFuEqHglIIcGHFmECvF/qPo7aoGDxwsEWWq97/rxYmB7QaC3nk/C
         mt7wic5pozEMdPAc4Z7LMafdWUzh9WhEFMzctsZ3ENBqOxHIvi7ym8Dlxc+AH14sgNWq
         jL8TApZ+ZHcT50QoTVTFXcy8OURgx5do2ykQyX0iHLbZMoGHrmkMCqJFWSeP9ieHKgL4
         zjww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672445; x=1799277245;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibDVvN33fMIsE2/k1P+8+Zq0WusSdw7+HCbUS5SnqZQ=;
        b=XhJmL+uaBKtV3EC5Lqe3L1R5DU3UrMcJ7dxTuN2tpZFARwcTBNXOgITT070AqQaYPf
         7huXEUU9bPueuK9gIyXOJOovY6fMeYMmHVBVvQOWBajnU4dZumRES4zxUg9pAhFJwcXA
         eGbWHn2wmTo2uGfyDQxKRrzXUKgoHM4OfeegRgG+sM2DeZ9c5d/bzktE8fk8y1mSkMVm
         L+9S6R4L0fLxpEQd6ZkrVhRxE8oLj1PwUZyieAPf/wJzxVYcRWVho2vE1jAMSck7oxlO
         6KbCTLxWeO9LY54IKMgsqKDTPjZa3BZSlDgX7TaYTDJeT3e6P6TgCFBbFrGKpiUg39Se
         mNsw==
X-Forwarded-Encrypted: i=1; AL+hErFqkIVoCXkq4hVc+/Ex4X8i+bqenQqAlaptn8cbm9RQgywPh3ph6NrztMrb/YolOijhmQw+9eQvCv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uECFX6KwZQlcEuUMxrNu2daXjHw03qBdLcG4LPdZJ2jkykl9dru
	Ab6hXaI4/bB/fhZhGklwk9V6ogmstSeV/CtA0YOF7XJwPhnoK3RBI5MGVAyxJmjNlfjAmA==
X-Gm-Gg: AZFdTZd3CfVZfVjfF5XXiWrAgOrenjjYHz/0uswjwjAPeI+QDYiX+1O+5X6p0SI3Smw
	CeCy13VWWNK24diTOc9i1bRAy9FCIo6McBChyufw2MmWznOx8JFr+EtmEniqRwrtM2ZM1I7prAN
	/sCmYzVo/IapaHxFuCMvxSR6/9/hv8LdAEbu5sDL1jYQg1QMvZ5Zb2MbmZJzhjlpie40FtHYEiP
	TMzbwCp2fDAxGwSHlT18e6u/rdlERuewCxjDyCuk2wcWj1I+J6pe4R/Bye9L+7CLuzTLxKTL7Kr
	T/5TMbUdQydPagrC4Jjytd6f4lajTPUpKylzJQFdNLOGRvYeVtkEzuzHU16VFp68FSDKThhcYNp
	JKeyIHD6G0P+4ayR0RsfuTFaJn/jOXn80ONSAs5hCcTajTTbPSab6JTV1UhTeV/EL8bsUHb2beG
	cZPUDw1dLmzBSC97BlL+IjK0tbNRj82QjOqoJG/0IJmpK35GMgTmxozmlRTSLTQaxG2uOuCZA28
	wb7rK/F1jF1p3n3kws9q7NBEhXQsCQJEWRcYTw05QEhtFqTNp5WGLILenusPmCLNq6ygaT9MgO/
	Hj67bEgen5+CaKR37wNzM4nhe3XxH76AJAgHBOSPc9Kwtbq+8V2s1CKL6kkeqWhEOjVzG0ifkeE
	iABIWwW8xVGCjMlJOfz4tJDXkdjcG
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr423627915e9.28.1798672444797;
        Wed, 30 Dec 2026 15:14:04 -0800 (PST)
Received: from Eyup-Cans-MBP.home ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm70233285e9.13.2026.12.30.15.14.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 15:14:04 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: [PATCH v2] signal: don't wake another thread for a signal sigtimedwait() takes
Date: Thu, 31 Dec 2026 02:14:01 +0300
Message-ID: <20261230231401.16316-1-eyupcanakman@gmail.com>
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

When do_sigtimedwait() is woken by a signal, it restores the blocked
mask before it dequeues the signal. __set_task_blocked() then finds the
signal still pending and newly blocked, and retarget_shared_pending()
wakes another thread that doesn't block it. That thread finds nothing
to dequeue.

If the other thread sleeps in epoll_wait() with the signal unblocked,
epoll_wait() fails with EINTR although no handler ran. In an arm64 VM
this happened in 50 of 50 rounds, and in none with this change. A thread
that waits in sigtimedwait() for the same signal gets EINTR too, which
is the case Raphael Bauer reported.

Dequeue the signal first, as the code did before commit b182801ab35f
("signal: do_sigtimedwait() needs retarget_shared_pending()"). Signals
that are still pending after that are retargeted as before.

As before, sigtimedwait() can still return EINTR without a handler if
another thread takes the signal that woke it or if TIF_NOTIFY_SIGNAL is
set.

AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
the patch, the tests and this text. I reviewed it.

Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")
Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
Closes: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
v2: drop the retry and only move the dequeue, as discussed with Oleg.
v1: https://lore.kernel.org/lkml/20261227100942.65860-1-eyupcanakman@gmail.com/

The reporter's program got EINTR in each of 10 rounds in an arm64 VM and
no longer does. Three runs with 1000000 signals each lost no signal and
delivered none twice.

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
