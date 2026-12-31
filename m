Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731831;
	b=wn7YfHd4+4cDGxo9o1vUiSvxEhhSLT19mKW0GM7O21xFOrZjUuTzOj6cVhe/XjHaMEAp
	 Rs9v1Kn+AyueG9CYQQLzOKkqr6Voi8H1diXNNPaZzAnHLmdOaYZfZ3qBlsrEqNrG7ZJeF
	 ryEZ9QcV1ioFWZick9Y75OgNxlRDqYx730Vhp0O2+YDyZfaLdKdJTnBDxeQr91OxB6U1Z
	 8x+WHEPl6BQB3qiFTNotH023rqSCNz4swj9NsG69NBEgNs2PEkFo2FR3FtO9aoB7JbJeW
	 3GCprT92oY++LZBhK2XRFN4enm0L8d2n0fs21ZtVMTbGFig4oZU4T5S9CIDrUa6mRug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731831;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P0wF7aAeopgdKEM6ndQq3eBxTI2p820c+bSJVHZYnpg=;
	b=nQZFpUZWGQLSsoqnQd+TzBoTXznWtNguK4YjRuJUgoWzNZ2iGjQxmG92jtmapN4IEPJ3
	 8zxqciO/+W2j/6vHyPvIE4z0ofRvnaYSTGD1yrPqjUg6z5jQch8yZB1PJJIUmS6vin6Sp
	 ohVXCPrNZKbmtNBCFKQJ26HG60UMJ0+WxXKDvraEqpPbhVIMnNbWkufxUVzk8NXsnqBWH
	 oh4uqs4xmHWdCtgzab6rs3J2A3UPvJNT66+ZgD64IN3a4XGqQy2aYwL5W4ihGKHthZKDj
	 RUnc9Ud7XfUUm19fSQHlzLB4BGixA9x4H0me1Gc71Q598N0hC8dfJvofWkUj7gWB2gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfI7a8Be;
	arc=none smtp.remote-ip=91.218.175.137
Received: from out-137.mta0.migadu.com (out-137.mta0.migadu.com [91.218.175.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74749606A31F
	for <linux-man@vger.kernel.org>; Thu, 31 Dec 2026 15:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74749606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AfI7a8Be
X-Envelope-To: linux-man@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EPa/1dpmx45BlIVgL6ko3tQOZ26MViykGuY2E3kvX3o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798731828; v=1; x=1799336628;
 b=AfI7a8BeXk6wPAzrYFRG6r1A8zN2uDqh02YOC7oPm8GLdtWjOZSk6tsi/OArQVoiqJi0snLe
 rKA7Au4w72gzzrFjXrxzB5VJYheS6FVVc7cc7Lot/P7rOe/Vjn0mXW0IsuVr1XAiSjJRNZNsdGV
 5ih773DRtQU49Ss7jl6wQRFs=
X-Envelope-To: linux-man@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 19c625261a5f035f;
	Thu, 31 Dec 2026 15:43:48 +0000
X-Mizu-Trace-ID: 19c625261a5f035f
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 15:43:45 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: =?ISO-8859-1?Q?Ey=FCp_Can_Akman?= <eyupcanakman@gmail.com>,
 Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>
CC: "Eric W . Biederman" <ebiederm@xmission.com>,
 Raphael Bauer <raphael.bauer@atsec.com>,
 Alejandro Colomar <alx+linux-man@kernel.org>, linux-kernel@vger.kernel.org,
 linux-man@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3=5D_signal=3A_don=27t_wake_another?=
 =?US-ASCII?Q?_thread_for_a_signal_sigtimedwait=28=29_takes?=
In-Reply-To: <BFC0DAC9-6A25-4930-A611-9A92B8895C03@linux.dev>
References: <20261231152316.83997-1-eyupcanakman@gmail.com> <BFC0DAC9-6A25-4930-A611-9A92B8895C03@linux.dev>
Message-ID: <36E92AEC-45A8-46E2-92FD-73A6B615AE13@linux.dev>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 31 December 2026 15:39:13 GMT, Bradley Morgan <bradley.morgan@linux.dev>
wrote:
>On 31 December 2026 15:23:16 GMT, "Eyüp Can Akman"
><eyupcanakman@gmail.com>
>wrote:
>>When a signal wakes do_sigtimedwait(), it restores the blocked mask
>>before it dequeues the signal. If the signal is shared,
>>__set_task_blocked() finds it still pending and newly blocked, and
>>retarget_shared_pending() wakes another thread that doesn't block it.
>>That thread finds nothing to dequeue. If it was in sigtimedwait() or
>>epoll_wait(), the syscall fails with EINTR.
>>
>>Dequeue the signal first, as the code did before commit b182801ab35f
>>("signal: do_sigtimedwait() needs retarget_shared_pending()"). Signals
>>that are still pending after that are retargeted as before.
>>
>>This is an improvement and not a bugfix. Spurious wakeups are possible
>>anyway, so epoll_wait() and other syscalls that don't handle them can
>>still falsely return EINTR. Raphael Bauer's test, with two threads in
>>sigtimedwait() and one SIGALRM, no longer fails in an arm64 VM. Oleg
>>Nesterov's variant, which sends the signal in a loop, still fails within
>>a few milliseconds.
>>
>>AI assistance: Claude Code (Claude Opus 5.6) found the cause and wrote
>>the patch, the tests and this text. I reviewed it.
>>
>>Fixes: b182801ab35f ("signal: do_sigtimedwait() needs
>retarget_shared_pending()")

Wait, crap, sorry, forgot a small question,

Why is this fixes tag needed? Fixes: is for when you **FIX** something
that is broken or buggy, not for a improvement.

>
>I did a terrible job on V2 and didn't respond, sorry :(
>
>Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
>
>
>>Reported-by: Raphael Bauer <raphael.bauer@atsec.com>
>>Link:
>https://lore.kernel.org/lkml/e5bf3143-20f3-4eff-80de-bff8d40ffd93@atsec.com/
>>Reviewed-by: Oleg Nesterov <oleg@redhat.com>
>>Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
>>---
>>v3: say that this is an improvement and not a bugfix, and use Link:
>>    instead of Closes: (Oleg). No code change.
>>v2:
>https://lore.kernel.org/lkml/20261230231401.16316-1-eyupcanakman@gmail.com/
>>v1:
>https://lore.kernel.org/lkml/20261227100942.65860-1-eyupcanakman@gmail.com/
>>
>> kernel/signal.c |   6 +++++-
>> 1 file changed, 5 insertions(+), 1 deletion(-)
>>
>>diff --git a/kernel/signal.c b/kernel/signal.c
>>index
>8539cf3aaa7c6763774355d625d7a3cc2f1171bd..e6ee15abf2ff59efd1e9fcaf82c1765174e4147c
>100644
>>--- a/kernel/signal.c
>>+++ b/kernel/signal.c
>>@@ -3850,9 +3850,13 @@ static int do_sigtimedwait(const sigset_t *which,
>kernel_siginfo_t *info,
>> 		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
>> 					       HRTIMER_MODE_REL);
>> 		spin_lock_irq(&tsk->sighand->siglock);
>>+		/*
>>+		 * Dequeue first, or __set_task_blocked() wakes another
>>+		 * thread for the signal we are about to take.
>>+		 */
>>+		sig = dequeue_signal(&mask, info, &type);
>
>I really like this patch for some reason, like the comment and the code,
>like how it's styled, great job.
>
>Oleg do you agree?
>
>> 		__set_task_blocked(tsk, &tsk->real_blocked);
>> 		sigemptyset(&tsk->real_blocked);
>>-		sig = dequeue_signal(&mask, info, &type);
>> 	}
>> 	spin_unlock_irq(&tsk->sighand->siglock);
>> 
>>
>>base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
>>
>
>--- Thanks!

--- Thanks!
