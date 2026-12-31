Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732944;
	b=o6Ba6cQ5qa8qbB4KNpUjEPmCoGwvQRiUwOlBNr0JC/f2alvH3BAPcTogSUaH/SsRUyLZ
	 DLJ9MLrgztewhIpqYDqbnyRxjwKrqt7oWiwqsrfhFUtdPlssMLGaFIbrxIrP0gDlaRh8M
	 TXjc0B7sbidG1e43hsUY32btD52CeV6hzhgAS/4zpePTLTYMk8ehxJfFvoRFJTINsy7kV
	 P8eo5Ey3pInrjkdDm3JDzzgQxKM8BESE/l4RqlorSIXDlTnorDEZvy+NyIMQBA5xu1UCN
	 i/HApKlOHagVgSV8bQVBUlEH9e7Nz926A/KLEOG2zv305t+fSBNJCMWQipM1v1Izi8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D+dJY7CqiHk+EcmmQnetAQk2RrrV79aHYHVY/ng8KVo=;
	b=0c02JThiWoGN+wytKXzlpxO0dT9ydJSEIYuM02PhC5DuvVhoPNa+AMQWwimV5gOFZB0w
	 Vdoc7+eBeNf0kcLEk3YrW/jIscBpVb8nMjszKG88vLSuFCh0QHc5UmTrv2Rp6wJI7epys
	 j5vkyq68Mscq11XTwY+0JNustpj40INtpiud99hu/cr6NrwJ3u3diPy5Vk/BiIfV9RVUp
	 dCSFM7S6gIVqAjDLpsfj+grK75fViv1ZdsYRiz3fF3WEjQkQCf/ArJSVFP/SEJfh035++
	 ThZEAfv5bEwyvNPhrGaG5PBB9WRS5CsVwx5GqgwVEseB9nwhEqfOzWxkUa23vins1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsIq3l2Z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1306606A31F
	for <linux-man@vger.kernel.org>; Thu, 31 Dec 2026 16:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1306606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xsIq3l2Z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso53575985e9.1
        for <linux-man@vger.kernel.org>; Thu, 31 Dec 2026 08:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798732942; x=1799337742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D+dJY7CqiHk+EcmmQnetAQk2RrrV79aHYHVY/ng8KVo=;
        b=xsIq3l2Zv3Df7gdwK7dJhp9R052Q863fiNgkhG27nuMB7eC73p6VkWr9bIY4nQn/EV
         1ygQhjMzsTFe5UOvUdRIX9b7Pg6Khx8pgujrsH5Fjn3aneIkKB86dGUqjSWNAdUcP4Mh
         OBR9ypIH6Lk11LEvVTnfwvjJWfOKQWXLPOhNIazqjAVfs8Ug4BDRv8z/UYZiNw+BKuUq
         xAUGO8Cpvo19Ju+r+ALtMm9n+uVlU8ZdAs6yBAq7uFXLKQQr6BAWTce+Xiskp/GKnB2/
         XOvCGgKwGmF3tvQM+W54WlzudOiKoUBk4EffVeNd2gJAzCUqbrBh2syIp3W+2X1FmgG8
         c6Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732942; x=1799337742;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+dJY7CqiHk+EcmmQnetAQk2RrrV79aHYHVY/ng8KVo=;
        b=jJ+qT48m9Oi7r9OlwOil9FU4DtACBIOVrgxoaFA7bhy1ARVeKE6B+CxOVqlILfZDs5
         gPG6KHhEQe+OvrGsE0wDLkkeF6vcdGlxGx6po7iCd6YnwfTFohp68wKsvdH+W90zVoIN
         gOMAElKhjM1JAabRh0odlGozHr6VroY+2ofuIyg4lipaf7RmR1vULU1E+6TL36Qj/NzE
         K64+Gwa5sMBkuKPvglaFxSdzbDIqVLlCuZVZAcsqrWToOhx3TQ3vuENrCCqhP+xJlFzR
         +fBREYJhOiHPHnz5nDHNsnrQHC05LhTF8fkb/ZXvQtOTsZRyDuhctcyEkVZjV2i5vFGI
         klSg==
X-Forwarded-Encrypted: i=1; AL+hErEWiy0ib3hm+IuVcLpTo6cUpOjpMgmBMuVFExFb8q+5JgwNeM1sfDteFA3p0aeAH9qFyY6W01xT7cA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeflKGDrC+EjZ/w95tIO7MpIHZZ7/0lcS77vGatjxzNe6099fG
	nKKdLiVr/Mnu/ch7cT84iuiv4+rdYE9ieaG72a6ePyeB6MYe8hPc2sLr
X-Gm-Gg: AZFdTZedfCcrc8jKuyCRZfILQletTLRtVxy8mwXUWVzd4Xg74i26COo9o0AsDfBiZSX
	Pti1b5u7gDfxp0xPTH8vmSm1OjLjBGwNX0M2hdP8D7NZ32HXiOp2PRFmmXt/lGq/yYAvyIZvCzR
	WWgt0JUiGiCw1A9ODv8gFV6/UYLQF9tcJ/2en1ndwdQ2fdDK/qJJHVr/xEC7OG0nuDPcEY1YHcN
	OMsdPqkKPq2UZ0pxzqXYMnW3itG1kViyDGV9Ix3yjqmqKavuzMiY+YhXY578m6XP5x8JLrKpOBC
	Y6rt48cOSSqnwCrKyLpalS6iMKhjDwMgyeXlZcYVT2upGmxnHidYOsQFJqTPTO+RNrEYVpRQ1Ly
	Osdur8jGqGedoz5RkfYAK7Om2daP5YVDd9MXU2jbKOv3BmG42WnK94oNIqWLaxyopdDl8jzjaMj
	w6eq+tk90wZN9g03ySMOxEeJP5KZDMgYYwufCV4NX3yVJvixZ7DrszUJerRt1D4q00Z5mce074Q
	Z+TVIWf4aZi4J72itkQHJZQ0Xnsbv4ahmCzYeWyoOdtd3QugYaxeQAHwqfcILGIxliI0sBbSFR1
	rwS98Eojz4N4H74dzfWBHo+79atDf1yPYqgKEXMXn0LsVilfOkaGvqAF1JDel70Tf4Tiu3LM0G0
	Fm/kjgfgiN2dtWOtOxgq6wbsA2KOk
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr516530685e9.8.1798732941940;
        Thu, 31 Dec 2026 08:02:21 -0800 (PST)
Received: from Eyup-Cans-MBP.home ([217.131.80.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm934860675e9.14.2026.12.31.08.02.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 08:02:21 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Raphael Bauer <raphael.bauer@atsec.com>,
	Alejandro Colomar <alx+linux-man@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-man@vger.kernel.org
Subject: Re: [PATCH v3] signal: don't wake another thread for a signal sigtimedwait() takes
Date: Thu, 31 Dec 2026 18:57:30 +0300
Message-ID: <20261231155730.29916-1-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <36E92AEC-45A8-46E2-92FD-73A6B615AE13@linux.dev>
References: <20261231152316.83997-1-eyupcanakman@gmail.com> <BFC0DAC9-6A25-4930-A611-9A92B8895C03@linux.dev> <36E92AEC-45A8-46E2-92FD-73A6B615AE13@linux.dev>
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

On 12/31, Bradley Morgan wrote:
>
> Why is this fixes tag needed? Fixes: is for when you **FIX** something
> that is broken or buggy, not for a improvement.

It's not needed, the changelog already names that commit. Christian,
could you drop the tag when applying, or should I send a v4?

Thanks, and Happy New Year!
