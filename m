Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630249;
	b=mQ6W0CqKqeU9FLqei6FhFNXEthkH2lAwMnGl6qB1zykGybMyn4AE/S+roazzFYSAYy2A
	 gh8jGRP91lWke7PIZjxk9y50EkU8A8pduBmXwkdm9Kl2Uz47JmQqKwZ++h50AEa6gErJx
	 AJ/sye0gtpEUAgVeyBjuelP6LMhIdvtOzIxxykCK2ciSqKsnxh4zvXksqG/oYc4K0+45B
	 128UzwBOdoxfcnQWU0StNs2pajhXt0KBcLqFP0uqn2ghBYYx7lUrAzHNK1ymqpla46ENh
	 V9QZVuaYeEbr2hWIA2y/RvZwMhPz8wHArbme6iq28oZOZ+4JL2CZuPz6ir1xZNRxHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Scanned-By;
	bh=TUZI4l/KNSNz2YRAVRMe++N43tpcXxm2Po8GMuOMHqE=;
	b=zdGsQoeiNQQWdix/5NQB+qc8a9al0youGGrOxxbvQSykcqlmkzBg/xhSx/+FikWh9wFX
	 f1zVgOtCs89NjPWQ3uTNev0E5mEddZa8f+RJEIBFO497t8mce9QuEbwmYX13o0kkkT1pR
	 /iee7kkDNp0MnBeoIJ5sOkNBVBn8qHMQGoR3btSj5+jWrlmSUH29CBF0PRt36nISOnQRV
	 HuiD74utzZGBPor8rqezCbG0C98ARks/tCmZh5RdcOxk5o5YIB3G7Nd634yqA687GVnjt
	 syuV+EefTIyLiQ4ulgCr2/woolRzfyKLJ02QaHUdu6IL0s+AD09Guk1987iFJqp4XEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GBrWeuM7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67C9606A335
	for <linux-man@vger.kernel.org>; Wed, 30 Dec 2026 11:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67C9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GBrWeuM7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798630248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TUZI4l/KNSNz2YRAVRMe++N43tpcXxm2Po8GMuOMHqE=;
	b=GBrWeuM7cu6Tclh3xh1YXmq8sUghE+SJZHjri8RakHoBp67nb/dlL2HyDIFrTLkNr83h25
	h4VsH4YnHZucS4ydPkZxxUT92eIjoIb85JYmG8iZcumR0Tmi2Ag1XBSV1tqFoHR/sy24QD
	GiaRPXeg+IatUdIhbRWqxeQwi6nOGgs=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-97-IR6oq-D2PsqDlaNmIh1grA-1; Wed,
 30 Dec 2026 11:30:41 +0000
X-MC-Unique: IR6oq-D2PsqDlaNmIh1grA-1
X-Mimecast-MFC-AGG-ID: IR6oq-D2PsqDlaNmIh1grA_1798630240
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4DC9B19560B5;
	Wed, 30 Dec 2026 11:30:40 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id CA569588;
	Wed, 30 Dec 2026 11:30:37 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed, 30 Dec 2026 12:30:39 +0100 (CET)
Date: Wed, 30 Dec 2026 12:30:36 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: =?iso-8859-1?Q?Ey=FCp?= Can Akman <eyupcanakman@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org, linux-man@vger.kernel.org
Subject: Re: [PATCH] signal: make sigtimedwait() sleep again after a spurious
 wakeup
Message-ID: <azTrXNsVX-ZTukaI@redhat.com>
References: <azO-Q4U-QYK2XtZa@redhat.com>
 <20261229184043.15571-1-eyupcanakman@gmail.com>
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
In-Reply-To: <20261229184043.15571-1-eyupcanakman@gmail.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/29, Eyüp Can Akman wrote:
>
> On 12/29, Oleg Nesterov wrote:
>
> > How come? That comment didn't change this behaviour.
>
> The general behaviour is older, so the tag is wrong. The reporter's case,
> one signal and two waiters, does come from that commit.
> __set_task_blocked() now runs before the dequeue and wakes the second
> waiter for the same signal.

Yes, I only meant the general behaviour (without retry).

> > signal_pending() can be true due to TIF_NOTIFY_SIGNAL. in this case
> > do_sigtimedwait() will spin "forever" in a busy wait loop.
>
> The loop ends when signal_pending() is true, so it doesn't spin.

Ooops I misread your patch, thanks for correcting me ;)

> > IMO this isn't worth the trouble.
>
> Then I'll drop the retry. Dequeueing before the mask is restored is
> enough for the reporter's case.

Agreed. I personally do not really care about the reporter's case
(perhaps I am wrong), but this change makes sense regardless; just to
avoid the unnecessary signal_wake_up() to another thread, no matter
what that thread does, sigtimedwait() or anything else.

As for sigtimedwait() in particular, the historical problem is that
it can't handle the spurious wakeups, that is all. I still think
we don't really care (and perhaps I am wrong again), but feel free
to send V2 on top of the change above, I won't really argue. But in
this case I think the patch should also handle the race with
__set_notify_signal(), and this needs ERESTART_RESTARTBLOCK as we
discussed.

Thanks!

Oleg.

