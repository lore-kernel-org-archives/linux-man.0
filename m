Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366191;
	b=EiZSMLnfay+N0nNhN7hofiLvFVftkWcqbbQ4+pCoZ4b7wN23C9x8GrUPF5JeeJRCERG9
	 NWJysVvBqAN3FXyBCZBsutqpSQBmt4zy5Oew7X/6H3MxrOf+YbBMvTPwme93pPlgw0OiF
	 +NnagIs9SIrVxOS4LukfNMvzTrfj7SDrOdL3AznPG32fIBXopU7tW2nQLfsKurN3I+vO9
	 BirJNRPkuUNy0MM7C5F5c5OnuVC0Zgq61XuoIqAj697IPGIB3ndzPqNGUINHp37UOlOYJ
	 mvXLa+RCrLHX00Tkr1l0zm524uMf40sBQ8V9v0NI8UAjhtXkh9pSt4ZzpWE5lEwpMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wi1q1ZcA+mleDHk1EYYEibZqCbgrFSSBntRLcidv3ts=;
	b=rhY0rLdLthdBLzQt+5qPWDmyJblMFC7NdikOJY7zYr4UpjZeNYjuPVp8YIHox5kWBtvk
	 bfxTG2AxZEBJAwMhtAUwFxfbKXqvKVuIXt4jV7+IhIwf/EVTRAsylhA+97jGEoBoyNvht
	 ofv2P/sJayDr059SNUtenuslUf457FTLv6v2XtE4BHV5hdpiqWlBam4sBlqWy462ziW2D
	 3hRjLF/qfKl1TRs82hSCy83waUfhFM27dDIbRuqHRI+qRtB7+9sv7W8o6E1GEhh/Im+Kh
	 /iEFjN7UTlgU3yTlHSjxHOO2QlVIAd+q53yApucOtae5ta0grbsBIBbk1D/5wlOqCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEY4+0rW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B76D606A31F
	for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 10:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B76D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEY4+0rW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1549785f8f.1
        for <linux-man@vger.kernel.org>; Sun, 27 Dec 2026 02:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366189; x=1798970989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wi1q1ZcA+mleDHk1EYYEibZqCbgrFSSBntRLcidv3ts=;
        b=VEY4+0rWrynQ465r/ncBE9tfndQITFE88C7iQb0qu5ZApkR1Om6qvj2ryPIM74y3h8
         ns5PrM7QbHoKZwuXeMHUnLW3OYLFX2QbXaAKyo8lGbUCJgtTTeHUtiLgYkEi4MT30rWX
         ZYxah8Lx9XHGjl+JC1eOZAzgysbA+FXAkPFucy5tmgPUXv6RATr7ZDEEvtB1SXncjeUy
         GPKb3o9OScOWbE6Aq5RkUAVZGbbmOBsMPUXymFOr0FxLffq7MoNCXvRG2mGXlaO7QnZD
         7vxn2VjHxx9IFH//2O+EKLLjVEMjRL96Rtkl8MUe7Pbc2i9aZjdzqI8s4HMzXxCfWy6R
         sqRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366189; x=1798970989;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wi1q1ZcA+mleDHk1EYYEibZqCbgrFSSBntRLcidv3ts=;
        b=fKhOjQN10IuNwbP2sPM4l1Z5Vn6UFU+IhcS/GfmYo3umPZiEnlSCX0mWTJiWwpm3tY
         muqFTvDZ8TFs9/GkWZh7DEEb63ObRKY2e1ncwj4FQ9rmV+9OKSHcavuqQ9ZXtx5z5IeR
         scW4Hn4vSXFhzUGeZGbnRg3f4NmKyJ6Tf7+ChkLN+wWH00pqLSUS9xLGTVtW9D8cmOPh
         P6scqij8mkeuTs7K8YEvPZPeTv5H6RACnEerxPjIfrailViplO7luL3H2Q8tTIIHxpw/
         shZzV60ZphEwsQB9eFdTq684BR+Jq59PVWU5r1lh+iVqdXpVa0FZnDoi4fcsYpyqPSdY
         Gvtg==
X-Forwarded-Encrypted: i=1; AL+hErFyEJTofNLKSMiyEVBqOZ8We9Pq2F78jiOjcsdXAfCWS2fJ3oeaeVpvkb58cBsQ4d20hjdbVsJX4+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH325Mzf7huaupXcLsI1XOOGBSklo9glBerMUXZbL8n9VZMjWAl
	Go5B7b6cDTsdyhfG5IMDYYUOW/aDPUjS4ervXQPrhkkkQaTww/L7C+X4
X-Gm-Gg: AZFdTZfwWzYExE42vR4UqwQOXybxJf9akGWixtE0LINkcLX+drBdoaS0eDKhtM7uOTZ
	FH1pXtvf6mjQhXKsno5lrJIgYn0QpFBI5YE8sqylMzFkrUTANEoUsoQOdIzqf4GyJdbRIRI4ORI
	egZsvjGWPR59MuCojCgXeZHCHsBxNpPVYP7neXRIpB9OSRZqUIvT25yPd7JKVHMpaiAqNhPTnzo
	bE7At3HtsXTFnwYbUAlF1wGMfOp8Jfd05t6vaEO+7Y5drCcHBxRQUo69bSgapU/Z2TGidOtPzYU
	tb7muA4thY83GKOZ+FsJbj1zS+fXIQTXn/BKC5xo/695Sfu+6iQEpBpUQp8QocWjQQy14m+11G8
	ce3gdNX1Mhq2D4ZqbRCfLTlb9yFVmbW36YpMeaCd1hahlAGTbFLwS9tGVGSGr/2RkxisGS7dQKg
	KdvlMzHQUE414wC9xiNYz5TG7/bM4jq6Z3fY8FFmKw75IRoBBfWIRuE9l6/fZuuBOOMbU8d3Blc
	vZhGYWG76V3Dm4b172dt62iJ6EVTX1s/Kw/nBkkW6hQwYBygQh5XED7XZ4QchmMc1D12mtFtihS
	GxkP6DeF4LGLaW2L5Bb6mtInHOR18k+ewszJNtC4vS8QQoVA6i9ePDhLA+9VroAauIdlvq+Jplk
	OQEy3M9lqFSdrCtcxXtFkCgnroqPKx0yB
X-Received: by 2002:adf:fe41:0:b0:4ef:f31c:9a0a with SMTP id ffacd0b85a97d-4f00e1d5176mr20237210f8f.44.1798366188960;
        Sun, 27 Dec 2026 02:09:48 -0800 (PST)
Received: from localhost.localdomain ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm26670542f8f.29.2026.12.27.02.09.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 02:09:48 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: [PATCH] signal: make sigtimedwait() sleep again after a spurious wakeup
Date: Sun, 27 Dec 2026 13:09:42 +0300
Message-ID: <20261227100942.65860-1-eyupcanakman@gmail.com>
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

If two threads wait in sigtimedwait() for the same signal and it is sent
to the process, one of them gets it and the other fails with EINTR at
the same moment, although no handler ran. It should keep waiting until
its timeout.

The thread that gets the signal restores its blocked mask before it
dequeues the signal. __set_task_blocked() then finds the signal still
pending and newly blocked, and retarget_shared_pending() wakes the other
waiter for it. That one finds nothing to dequeue and returns EINTR.

Restoring the mask after the dequeue is not enough. With several signals
pending, a waiter is still woken for a signal that another one takes. In
a test with 8 waiters, 5 ms timeouts and two signals about every
millisecond that order gave as many wrong EINTRs as before.

Go back to sleep instead, unless the timeout has expired or
signal_pending() is still true after the mask is restored. Use an
absolute timeout, so that sleeping again does not extend it.

With a shortened version of the reporter's program the second thread
failed with EINTR in 10 of 10 runs, and now times out in 10 of 10. The
test with 8 waiters had 7129 wrong EINTRs for 10680 signals before and
has none now. No signal was lost in 3 runs with 1000000 signals each. A
handler, SIGSTOP and SIGCONT, and a ptrace interrupt still end the wait
with EINTR.

Tested in an arm64 VM on mainline at a79543c10b20. The sas,
mangle_uc_sigmask and posix_timers selftests pass.

AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
the patch, the tests and this text. I reviewed it.

Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")
Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
Closes: https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 kernel/signal.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index 83dd7c162..c0f283c41 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -3820,6 +3820,8 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 		if (!timespec64_valid(ts))
 			return -EINVAL;
 		timeout = timespec64_to_ktime(*ts);
+		if (timeout)
+			timeout = ktime_add_safe(ktime_get(), timeout);
 		to = &timeout;
 	}
 
@@ -3831,7 +3833,7 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 
 	spin_lock_irq(&tsk->sighand->siglock);
 	sig = dequeue_signal(&mask, info, &type);
-	if (!sig && timeout) {
+	while (!sig && timeout) {
 		/*
 		 * None ready, temporarily unblock those we're interested
 		 * while we are sleeping in so that we'll be awakened when
@@ -3845,11 +3847,17 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
 
 		__set_current_state(TASK_INTERRUPTIBLE|TASK_FREEZABLE);
 		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
-					       HRTIMER_MODE_REL);
+					       HRTIMER_MODE_ABS);
 		spin_lock_irq(&tsk->sighand->siglock);
 		__set_task_blocked(tsk, &tsk->real_blocked);
 		sigemptyset(&tsk->real_blocked);
 		sig = dequeue_signal(&mask, info, &type);
+		/*
+		 * Stop on timeout or a pending signal. Otherwise another
+		 * waiter took the signal, so sleep again.
+		 */
+		if (!ret || signal_pending(tsk))
+			break;
 	}
 	spin_unlock_irq(&tsk->sighand->siglock);
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.0
