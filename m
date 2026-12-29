Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553165;
	b=AU9IjGCfC/dZ2jsd4ZlFNHmDGRopOqAihhFI5JqKW1DabERAHec7QhY/aAr67rBxISJE
	 UZMjv+7CysvcmbwUjd/5O2emkstnK8/OuHYoj8wDvMN+x+tdvxnlTY/oeFIFmmhDR9zwu
	 lzpXEmiiR2Kccfvolmd+t2FUgcGGW6FsDP8MmE8eP2GQGL8a0v28uUjl0epTnD7PH5v+P
	 3hvcDBCXqOpwfT1WWEVi6MG50HAD0de5lZmZqw1aPF2h0jQBxhnbT/yIWBrM5qFZ2ICNx
	 PkJHn5v22mhAqXhAoAfaKM6Qp4KtAV3Whng2WcAO1KaxnRt1peocb7UZDR+eCTXkUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553165;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Scanned-By;
	bh=XobN7pf0caHQq6YqWgVsg1qBPz5EEANzRXDOfoLQ4EU=;
	b=2bg08XJ0llpWWqPQP1Bt2vAe+idTRwOfzyHQIKkFl61C4CXQekn+rF6TsKYAXlJrLD7d
	 xtN+bqkt+S3QpDCdLNfzBqpSC1IG7XAr+w+nf3PfZUIWoD+ie0ADyozlNnmkN2FJD4+aX
	 wZIp3/3vCwoeTQ+Ap+rimdG4KYMe2QcHgZa8rBOGwS0nnJQTjTIBeIJehrw4AOALN0erE
	 2IJzWwWi494et4Ej8NsEZvRBg0UhBv179VPiWQZSNUIXNOJ8cf9n9lcWU1bS5UMupvYWJ
	 6ruM7TPmRfCNWr0ckOJbMWWLuRhVmlBhsAOLj21BRzNhYpLV2dw6vdwE1t6QEFUU8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbwxAQov;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF857606A689
	for <linux-man@vger.kernel.org>; Tue, 29 Dec 2026 14:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF857606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EbwxAQov
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798553163;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XobN7pf0caHQq6YqWgVsg1qBPz5EEANzRXDOfoLQ4EU=;
	b=EbwxAQov/ucq0xA5He0SjkO6R/mUnUEUoWLD88rvMj6A0WZAVyuUUBZy63knoXUghq8X1m
	OpyHicaJAqU62BWIJz4F/UWXcoYvUlJ9q1/vRU39SHCBlsYWJiRCqIWfO+or+/kgVorVD2
	GdqT+Az6yanreAWTQgTZag+zmMDtOfY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-651-X60VVgD_NNq36E1RN2xP1w-1; Tue,
 29 Dec 2026 14:06:00 +0000
X-MC-Unique: X60VVgD_NNq36E1RN2xP1w-1
X-Mimecast-MFC-AGG-ID: X60VVgD_NNq36E1RN2xP1w_1798553158
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 99D481800473;
	Tue, 29 Dec 2026 14:05:58 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 8E59F1956086;
	Tue, 29 Dec 2026 14:05:56 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Tue, 29 Dec 2026 15:05:58 +0100 (CET)
Date: Tue, 29 Dec 2026 15:05:55 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: =?iso-8859-1?Q?Ey=FCp?= Can Akman <eyupcanakman@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH] signal: make sigtimedwait() sleep again after a spurious
 wakeup
Message-ID: <azO-Q4U-QYK2XtZa@redhat.com>
References: <20261227100942.65860-1-eyupcanakman@gmail.com>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261227100942.65860-1-eyupcanakman@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/27, Eyüp Can Akman wrote:
>
> If two threads wait in sigtimedwait() for the same signal and it is sent
> to the process, one of them gets it and the other fails with EINTR at
> the same moment,

Well, this is even simpler. A thread T sleeps in sigtimedwait(), a signal
comes and wakes it up. Another thread calls get_signal() for any reason
and dequeues that signal. T returns EINTR.

> It should keep waiting until
> its timeout.

Please see below,

> Fixes: b182801ab35f ("signal: do_sigtimedwait() needs retarget_shared_pending()")

How come? That comment didn't change this behaviour.

The current behaviour is very old and nobody complained, I think it predates the
git history. I agree, it is strange that do_sigtimedwait() doesn't retry after
the spurious wakeup. But I am not sure it makes sense to "fix" this now, this
may break some application which relies on the current behaviour.

In any case, this patch doesn't look correct,

> @@ -3831,7 +3833,7 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
>
>  	spin_lock_irq(&tsk->sighand->siglock);
>  	sig = dequeue_signal(&mask, info, &type);
> -	if (!sig && timeout) {
> +	while (!sig && timeout) {
>  		/*
>  		 * None ready, temporarily unblock those we're interested
>  		 * while we are sleeping in so that we'll be awakened when
> @@ -3845,11 +3847,17 @@ static int do_sigtimedwait(const sigset_t *which, kernel_siginfo_t *info,
>
>  		__set_current_state(TASK_INTERRUPTIBLE|TASK_FREEZABLE);
>  		ret = schedule_hrtimeout_range(to, tsk->timer_slack_ns,
> -					       HRTIMER_MODE_REL);
> +					       HRTIMER_MODE_ABS);
>  		spin_lock_irq(&tsk->sighand->siglock);
>  		__set_task_blocked(tsk, &tsk->real_blocked);
>  		sigemptyset(&tsk->real_blocked);
>  		sig = dequeue_signal(&mask, info, &type);
> +		/*
> +		 * Stop on timeout or a pending signal. Otherwise another
> +		 * waiter took the signal, so sleep again.
> +		 */
> +		if (!ret || signal_pending(tsk))

signal_pending() can be true due to TIF_NOTIFY_SIGNAL. in this case
do_sigtimedwait() will spin "forever" in a busy wait loop.

I think a proper fix should use ERESTART_RESTARTBLOCK, but again,
IMO this isn't worth the trouble.

Oleg.

