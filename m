Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569662;
	b=0IPq40IGwCyXvB/bk9plVS1WyusIBxnnAu221Wu1wbfYIl4CMa/EqirKCtfp5D+AaGaS
	 PIlsEznVpe1IBkWY/FCtRT9WLeLq50LrvLRiuRuKZzDwdjFqEwm03xKRl+bNpEohfObyZ
	 oOPBQkNMbSlKDXMNzwqTeL16HhHTawza5WBRqlb0qDS2HA1S6EL0+Xf/9qM7mqOLGGjrV
	 MGvQx7wDJVKDiyvXbu5CPl31bfXmIqFkjO/2shlKfT5NOGpV+Qp8XkfpWM2K/biSNjzV+
	 47qJkWlL6lxnhHZaWo3Z0L6yTtgFrJMNwkRkVqK1Z2coO3y2Ulbtx/lQkJ5B9GH/CNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=swoOo9p2+B/utzvvoLqaCJ8LNgsHBbz/yhYhOY6Xnfg=;
	b=xNhdf764L5sZIqzmzGl1Qwy+LxLbJvKlGWQ8oqkb+cMS+IFMzFtLbehHmVXr3zwZGUkW
	 dkkOpO9q/h/Te5JocS61pjro2wJOtp4+2IhCIg9j0os3WxXwhJ3X+So858PmPI1J6XPqp
	 +CwJbGTGeVmx7OZ54K7bZaevrihNnAPUUH/yREFQb7v2ICU8kK+l8YWXTypmy92lV+BSb
	 6iWPMzuGjtShdTGqKR62i9xjxdUTTsB+P+pUd9TJTwTKVzATir1Qhd8Igzb7hA8Ojd1PN
	 RWmuRk1ozUo3aqB4w0MyYxdj2eKt5bT2OtCjnp8mdow/osq8OTOdhkx7jgSHw4WI9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cynnlahb;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03751606A335
	for <linux-man@vger.kernel.org>; Tue, 29 Dec 2026 18:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03751606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cynnlahb
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so43217675e9.0
        for <linux-man@vger.kernel.org>; Tue, 29 Dec 2026 10:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569660; x=1799174460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=swoOo9p2+B/utzvvoLqaCJ8LNgsHBbz/yhYhOY6Xnfg=;
        b=cynnlahbVV770uAxxEsUcQREVQldNCl2L5qoa30t2N8/s9iacnxJRP1EGKLjdA5RDF
         Pk+oRWvuGTJEjWxq0mZcd2ksjLCMgTtzWGzrbdjhjirKvKxgSKhKotAKycSr3JXm4TKZ
         pZrgbMB1gD9ppl3P0odm3tBItwiZ4lL9X4mv8idlpqjrpdjh9pbVLKqjHJL14UpC2QM0
         n8SP/LD1zbA0lh7MW+IHLs4gjHS2ASW9dGHr73WxM5h9GAqY7cS1WUEve83tj36dR3gM
         3gb2sYvBl1TubU1/HAw0gtFgnmYbhB0UZSKxoFnl8A+LWIQJdZdeeAFkT42mOtoIH3wS
         5eoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569660; x=1799174460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swoOo9p2+B/utzvvoLqaCJ8LNgsHBbz/yhYhOY6Xnfg=;
        b=isAX0xdIDafvmubFBWF3cNvyEfMQuaQxcSVPr4qwyho4Za/Xk11HoYGyNTpTkxVerH
         OLFFcuRT/BJjxiG/nfH/tvwu58iESWcPxVyX68Tu4uqFm5JnGUkOAlsbSLu9Yb4hbwW8
         AanwgNk7SbNOTVbnnA97S4+lQXE+27GQl0L0c8g3AK2LdCNtOIwE3rydBjcViuFNw0LE
         x2+P7NVBE1YkwX0D2w792nuH//qGaH9G0JFKV20v3O8bFE8Ge/9rGan8S2xHcXtCnJWJ
         T5f4BZX4ZTdex7z7Ne/ZhOjMOwQeAMUlhehriXVnGBGB3781Wq45ZKxCKpNZnZxZxe0R
         ed/w==
X-Forwarded-Encrypted: i=1; AL+hErFe3mceP7Y3Bb/XtkL6PeDvh8FNSg0coke+ZBbAtFQWrSSEyG00P4WJQ3pUTPT/Yu8e6CTOniznRk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG49o40AdHiKB9RcdLG9z0VWoNF2qJ12dFMlv+SsSCuGGNiAZiJ
	zvmruX9LBs22PLPDOBO7vXdQRCbfL8jQ47lwJpSlN8F6tHPK5q+ABEBf
X-Gm-Gg: AZFdTZcwItHkyElSKFeKshA5grZTWz/yinlrSGkBqMieHWCaDablbmXQHwZPLOl0+uw
	8yz+Pt4teF5719i592XW/WrGAqzJMpz8uHIoj7FoETnkvJoKJnuorAdiyg7HeFmJrz96DGNaYy8
	ahdhVNaOKx3FnvZaAcYONR+fruE4WyTZrtHVGc8B8tsvzYWb2gk6NRGb7sRAFJ36JB02A+R9HBA
	zjwM8QYBy+94duN9u1wnm620oU4gXJNz8/6wP8IBuS33bO1yioADI/rz8yFqXKHkXDZGu+ul5qk
	CI8gFa10EPgzSclxcM2lec0/rqxTJmnxF6XUjILv/TaOx/VEoM1DPsoxllMAML1Sq1q+thTkDzh
	J7xqfrs9Z2598+qrmzO7RB0CbHDgQ0uTArAjQsZQlTc7nHFRArLHq1a32vKcqElBqzB4x7755Ky
	USi3Z3nlWyYs8StZuVfJygQ8Qyy40tFUbK9KEsjxcA+TlIjENh74b6tesvisEgrMXCHMK33CQI+
	bFWZETEOTZkZsedq5fgwOdJoiWrK+JyjXW0SceaR2bisVz4va6rgI1PEVmV6rNPVvvTeg+YNIyg
	TGMIw26KExdj2LDsNw6tMz9vI2+ZhquEZ9piPqYTMi4el2khp2ghtAaP9vqqS2Jb+5oZbOXGQbR
	5UZQ2NQVHxKgKcdsk76JA8ubNpXIr7Hz6J8C6xrTE0FhaeKlTmIs/Sg==
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr383152425e9.22.1798569660258;
        Tue, 29 Dec 2026 10:41:00 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm618307655e9.2.2026.12.29.10.40.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:41:00 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: Re: [PATCH] signal: make sigtimedwait() sleep again after a spurious wakeup
Date: Tue, 29 Dec 2026 21:40:43 +0300
Message-ID: <20261229184043.15571-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <azO-Q4U-QYK2XtZa@redhat.com>
References: <azO-Q4U-QYK2XtZa@redhat.com>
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

On 12/29, Oleg Nesterov wrote:
> Well, this is even simpler. A thread T sleeps in sigtimedwait(), a signal
> comes and wakes it up. Another thread calls get_signal() for any reason
> and dequeues that signal. T returns EINTR.

I can reproduce that one too. It gave about 12000 wrong EINTRs in 20
seconds, and none with the patch.

> How come? That comment didn't change this behaviour.

The general behaviour is older, so the tag is wrong. The reporter's case,
one signal and two waiters, does come from that commit.
__set_task_blocked() now runs before the dequeue and wakes the second
waiter for the same signal.

> signal_pending() can be true due to TIF_NOTIFY_SIGNAL. in this case
> do_sigtimedwait() will spin "forever" in a busy wait loop.

The loop ends when signal_pending() is true, so it doesn't spin. With an
io_uring timeout during the wait, sigtimedwait() returns EINTR at once,
with and without the patch. That case would need ERESTART_RESTARTBLOCK,
as you say.

> IMO this isn't worth the trouble.

Then I'll drop the retry. Dequeueing before the mask is restored is
enough for the reporter's case. It failed in 20 of 20 rounds before and
in none after. With more signals pending, wrong EINTRs remain.

Would you take that smaller change, or should I leave it?
