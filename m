Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922217;
	b=vCpwsXHTIoFhCGIEZAI+BJiVF4EWD8xWAL8yxFMIQwBVRqIVWKUhdzLNIQ+GkwF82OLo
	 3lTe0Q9EgjflNHybslJkjtdXAon38OjoMKSkZXmRoSb/iLE3po+rHa96wnmq8EmQoXTHJ
	 5QwTxZNAfKi3l4Rjm3U6oarDeKuGvv//rMD/bo3UCqzS2Oiun4aEkRI1VLBb44u5DYzcW
	 xRwtfbux91IW7DdT7K0tgywB9KkefGEmqMvN76xZC0aUo+F3g0M+0zIuK2Fgci3UAwMby
	 RgifCqC2nlYG3H2G4tnbcGPNAclhfiGnkZ9jEGm5Jg3YDRsuAWzTeWDq6RNoR4QEM4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Zur+gCuOVoOsFfFZrVxl7MwZGIkA0QGugo5HqOM74BA=;
	b=YiFhSblhZTT98gZ4pV24LySjG7TUieq1A0BAqDlO67l8ZJf9x+T92uGN0f2UcigR76Ym
	 GBQmWFxXc0vZVl64GmDG8Bta/RjHpZlAwQvNhu2GVixg5xN+qQ3CxCRTTTgO1nx2dt7/v
	 d4P2iFajqMKWfZPXzXfbB/gbrdoqXXp2n3pJ/ALq80Glit4fW+LKQz96gKHVfVMkkQwQx
	 rKTzcp1a1kox47WLskx46ELKLMs3+xgbtc6PxnXNg2zJyd7ONJrBJ/Jse7HIDiR7TC5oc
	 fk6gjQeU1scLZH0a/Dp/PqTXcFljH7+LP7er2bKKDAjZxruw4grlytUjAHCvx2j5v4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUumIs+I;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DEC606A31A
	for <linux-man@vger.kernel.org>; Thu, 10 Dec 2026 17:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUumIs+I
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1697459f8f.0
        for <linux-man@vger.kernel.org>; Thu, 10 Dec 2026 09:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796922215; x=1797527015; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zur+gCuOVoOsFfFZrVxl7MwZGIkA0QGugo5HqOM74BA=;
        b=jUumIs+IRezBV6aT104G9w6eLq4s5fjSVZGGFbMjjUHR8GIsMwHfOlSfrBviT1G0r1
         RJ5yx+YgaWbvEjlH7A77SmTKiox+Dm7RSFX7M0gkrtrR+Atw6MKBA3WlQQHwhZXpeG3Y
         Zx1DGcTrNzQM/vJP7aaoT9bbhHs3HaYS3a3xDZqRm2iIUoGpmIVxG8Wp49dQY/Qj+vQo
         Ik829U/9kDkjrKZPRESRQdle2bM8UG9Qk1AejrmAzptxK11IvxaZ+RSSEwgKYrBfrufN
         v5+IEbyCZGNydBgJz9DtsbKKNjkaIM1MgDipbuG/75+S3Z2IWEOPsX2PvGyW+/iKocd9
         pSjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922215; x=1797527015;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zur+gCuOVoOsFfFZrVxl7MwZGIkA0QGugo5HqOM74BA=;
        b=YXDOHwk/BoUHPtxkpj9OwUC9eMbB/4fr20hZVl+fo+H4Lbg14PcGpeKspGBzjHpi5M
         UP5Wu/AbUU5zGoJFT5Cl62sB2n5prjlJLrg7/H9WZGNTs9SILX9nNH0Z+pZBoc/gajcL
         VO7JfyyrmoCZmKpDW+n5ILGJEDWhza1fYxDavpn1XGIg/3KzAOAaNzRFw4vjguI5x/os
         y3dMCbkgCUDufVwT7153Ss9UGOq1wIKmZMzaEmva3fvSfky+BnGA9xCHEk7+6pCOlKLc
         GcndK7B6mRKVQuHqlqL3+HOVv2A0r3oLu272CPsDztT1itAJK9pU5IxyyzPV3AYoO3Ig
         lEWw==
X-Forwarded-Encrypted: i=1; AL+hErGZ5Xvz4VKXRzfB3fEIMO58kgiQhJu40Y1wNjH5J1Jpvrt2iRqChqMcC3zXpxrNAOd5g1tAstOIJkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIGQFkpy02heCobSmOzNchQsMILXrCDDDdQi+Zwv/bSUbbSnGX
	4jNXAFtbS3V0vCbf/cQSYY+4KtnbGXIteTMrVNnfgMPVPpoljpe2qa/Y1I0g3DZ4OEgrshQ8ova
	Pt+pnHmIa
X-Gm-Gg: AZFdTZdbpdX/zpGOUaLYut1hGSD8S3GPAtZqR91xra1WtS8pKt2POpYFePc4OyzSZ9e
	UzhFWjO/igb2eUvVpfEJTh61LOfQAzz3l8+/VXnlQBXkEkW7Yy2fExgN1ToGqp2optuXJpqnfDG
	u2iGLo6b7fP1N2jbxQvN2U5W62sxYW/zdpDxy9tbKaXxuPTPs3tss8UqJGzFPz+x9Q5mlb1YwYN
	20fuZOvJN/e6pL2oCukc5YTtK8Hll6TZ2/bYWvHboNr1A+tq93+TmubJy43csgkn2O4w76kemvJ
	PDaMNcXXj27FV2w+S1KiKMAuXxaC8p9mB3fIwiaeeK8ytxhbtedMiVwXo9KfTrwkbpJn8EGMOZp
	UA046HKhbXOZy+cNcFMs6zjtcFkS+Eng+FSp27PUpNLIP3iuVjjIGVwOuTfq6SPaiZ5natWTy1R
	flGhwdCnsXJvUHsuha/ReoNuKJBjo2Q8HhBitP/OKWw/ZLuxWYjnNo8iU1SjGwn7ufXB0GUm1+C
	uJ2sDyCfcbF7WVwxfxH9cGIw1GAX9GWvuMJ5gerxSEzFNqbypFd13I9jASdt8So0FR8uFA7A3FS
	0idQ0mBm7UU7cMiHCkCVrEVMKR+iq9Oz3bqBCE/HeqG+DgRm1yc7T5SSAugVQ++udOwLrtrpshG
	r9oMeRw==
X-Received: by 2002:a05:6000:2482:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4e0496eb65amr11499328f8f.24.1796922212671;
        Thu, 10 Dec 2026 09:03:32 -0800 (PST)
Received: from google.com ([2a00:79e0:288a:8:6661:bdeb:70c0:d2d6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm14363221f8f.42.2026.12.10.09.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:03:32 -0800 (PST)
Date: Thu, 10 Dec 2026 18:03:27 +0100
From: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: Alejandro Colomar <alx+linux-man@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH v3 0/5] unix.7: Socket Options and SCM_* fixes
Message-ID: <axrbX4Ym8RzJu83T@google.com>
References: <20261120161202.27163-1-gnoack3000@gmail.com>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261120161202.27163-1-gnoack3000@gmail.com>

Hello Alejandro!

On Fri, Nov 20, 2026 at 05:11:57PM +0100, Günther Noack wrote:
> This is patch set (B) spun off from the "Documentation fixes in
> unix(7)" patch set [1], which is now split into these three parts:
> 
>  (A) Miscellaneous fixes, mostly in unix.7, one in socket.7
>  (B) Socket options and Socket-level Control Messages (SCM_*) <-- this one
>  (C) sock_diag.7
> 
> This patch set fixes unix(7) documentation related to socket options
> and SCM_* control messages.  The first 5 commits are fixes and factual
> corrections, the last two commits are documenting two relevant new
> features (PIDFD passing and SO_PASSRIGHTS).
>
> [...]

Thank you for your reviews so far!

Is there something still missing on the last three commits in this
patch set?  Kuniyuki reviewed them already and I carried them over
unmodified from the previous version of this patch set.

Thanks!
—Günther
