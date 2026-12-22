Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962448;
	b=hde5gMww6FhXIQmRSHAPlcZDVW2chHPZsqfvWV6srngrXkxJ14Sd60sc8xfLzWDk14+/
	 SfWN/rZWENFTfNIr+60PAXPfir0uAr6+ITN4cwI+VmaNGVC+foZnCb7lJwiUPEEpwgXfb
	 jY7SaCyqM87JtsPil/vhvdUMcZoljf8GhPiIwx7MLNeeqlfXv22frjvgdKPK6YR5oN8dG
	 Uh+3yv4W+03afv6wKcyvxUbydxflFAe/FlO/l2RQd4wQWWx/6bxnY6aatkdwT8Wn1VLp7
	 q3Ipi1vDGiuNHde8vd4nkL6LpX0p96eGerDDYl8rUsye5iyiXFmmURvBfT01Vu98Zgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x+en7zTRS6WakZ53oJ6E0kcXJUzRi70PE+F+BUbGk3U=;
	b=GUcdyWQyq0QA1Lwq00TxXLyz3JCDmTgOK3doJRtZ32thrslW+8sMXefouHAYJWrGoNDd
	 wtCdhocmdtQsolF9w01fGi+XnLoGgnWlYP1PsgzDfsMhSoVMvZLmyEJRXZRtqG/1cnvrm
	 hbEaoSZDKSM5xj6spNh16Ss62KxzswEdhEvufHcyNiOozh1+jTOcZqQVw3h/0YA2M1npz
	 JT091uufuiVKs8xJbza5h2hNUZPc3MtQCSmMsH68kR6EjxrVcpxs8T7Qzx7OZdGhVFdvv
	 0hk61NAl92blfph125uaYmMnvyt2BV/q1RkfafYFuFQ2SbC2a9UeF9+4yossh7Fj9sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0PjodkK;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A6D606A685
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 18:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A6D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0PjodkK
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681e3bfaee2so1303229d50.0
        for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 10:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962447; x=1798567247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+en7zTRS6WakZ53oJ6E0kcXJUzRi70PE+F+BUbGk3U=;
        b=f0PjodkKHyVgsE2c4dLCteozVb180vQkJXVkqY8QiIgqo/qAR0X/A/ZpwDrWEtutzc
         567ylNswiFOtrk56VMs3u2/3TZsSPCzhy5TfuXkRZPsNPHaKxYhoCdmcdD5Ln4ltbqM+
         4qbE2B/Vw/aO9C/6P0SQqwQ/GtJluAii36YeFWqSi3H96i9q0EJyrN+tHPiOi6tfOtiR
         mMLit0u47sbjMA/TNJxCxwYcrO62AVTXp61Eq6RFKhYniwPPGyjV01iMIs7SH90WeRLo
         LF8m1V2IdwlPDqysgDM2yy1L85ezJjXuvWDrRY6qSL1RIrpu39Sb4yEcpdwWRTbE1IGo
         2eYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962447; x=1798567247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+en7zTRS6WakZ53oJ6E0kcXJUzRi70PE+F+BUbGk3U=;
        b=o5d97k2FZpJB0yq+Au2NjWVHMGUswspu59hnUgQqQoxm6OeMx0tMQ8PBfabd1kzxvW
         S48+yolhMADBiXyoYmZK8ppitS5KzCH4UT0lcHoj0ssEsKKaVCEu2VspkPLODYN4fAkk
         IGVx+J60sFzS6S1QqtEfaaONekjvxaTS6OD3Nxz8+XS4ksY9Jc5Q2cWbj0ZOy2u9SEFA
         flOfL8Ty8E+DV2HFZZW/GUhOuewrfTWO+aHOFn8FUlkiGOS4hqsskLyVlvaFeglvQ4s/
         n96qIvefEB5YOP62mFGl0s4QRL6UjlTZXKEAiaW3hfJEFF8SRgCRyiAU2pB3y2nal4bf
         aE9Q==
X-Forwarded-Encrypted: i=1; AL+hErFeYKB04QFfulI4xubQ8n+20pmiOFiR8EXoUkUIjEgJChUETqkM39pcJUCwdlb6bSg7whTENS0YDwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtclp7oZzG0aNAqe3z0rJTXUMLA6NognjYRJQHF0bT2mbVlePK
	J47iMfdLOdPxhHqxBnK03AKA38jg2AiSLGYUQ5V6MJWmhZQqoFUt9k3N
X-Gm-Gg: AZFdTZeiRsMqyhsQ47M9AO15fI6469Bqp/LNHlJ+bDYtIrZaasj/ZylsN2bxlbGw0GH
	LQVwxE60Oj8XTvbY+MV1skUXY2sK8E5Oed49hKwCSwi+gq2hwVUgIb0ig8FoPW+beKPlGwuUdrX
	cMTYhKEGv+AWe4EPB7kgYBIBgZ2OfS9lxpu6c292Gh2NnUkynrxH1nDz5L5P8AVv/43yoSZjoUf
	IlKaEYkqyXDQ6BnVTzmu++TS8taYIvg4QRKp6EN759biImvdmYDdxiqTmsvA69XX8I/5ciW/PXM
	MFB7ZlwBJyMnm8yFIsD8LNSFz47BfQDybEzytoJIqsKpVfByQIvmu6XB7QEB8uRQ8d4UJz56k8u
	bZ5p7zHNcZeRcbfzm0ffOUmWoD8BE2JR2v1wMxkn5RzpN0rcyYpMnvI4Vd0hH2EhGL5UqnMojqn
	QLHtp5opC3pm1zX/s6+Yl+0oLS6nm32ZB5l0NG8yUAHUwML5QfgieKNLZBTppqiNf2Bfp5u6PsV
	7zDwW9pIPWeYp3vQUBBlbEqx+Yml6UI9cMXVqlLcXhUUIPDNVASN6kz3N1kbT1Bz4jpBr6S22+c
	KCHvs5aybz3xNk/av1jL3fXQOOjB/ARgzT2xsnY=
X-Received: by 2002:a05:690e:4593:10b0:680:cc05:fdad with SMTP id 956f58d0204a3-6820884ed05mr979330d50.7.1797962446890;
        Tue, 22 Dec 2026 10:00:46 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm3625392d50.14.2026.12.22.10.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:00:45 -0800 (PST)
Date: Tue, 22 Dec 2026 12:00:44 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org,
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Re: Issue in man page fmod.3
Message-ID: <20261222180044.isjjk52z7rvhqqui@illithid>
References: <awricVBLaPdir-CL@meinfjell.helgefjelltest.de>
 <aybnVAKC9nCspu12@devuan>
 <aydiAQ3cZzrfaFPu@meinfjell.helgefjelltest.de>
 <aym8gqUpdDpW3lbt@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="zjrok6ccvhryj2bf"
Content-Disposition: inline
In-Reply-To: <aym8gqUpdDpW3lbt@devuan>


--zjrok6ccvhryj2bf
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: Issue in man page fmod.3
MIME-Version: 1.0

Hi Alex,

At 2026-12-22T01:05:41+0100, Alejandro Colomar wrote:
[...]
> > > > Without further ado, the following was found:
> > > >
> > > > Issue:    I<x\\ -\\ n*y> =E2=86=92 I<x>\\ -\\ I<n>*I<y>
> > > >
> > > > "On success, these functions return the value I<x\\ -\\ n*y>, for s=
ome "
> > > > "integer I<n>, such that the returned value has the same sign as I<=
x> and a "
> > > > "magnitude less than the magnitude of I<y>."
> > >
> > > Inlined code goes fully in italics.
> >
> > I'm not a programmer, but I used to work in science. Calling this
> > "code" seems very borderline,
>
> I agree this is bordeline.  At the moment, I draw the line at the
> point where there's an operator; if there's no operator, then it's
> purely a reference to an identifier, and thus I use bold or italics,
> according to whether it's a constant or a variable; if there's an
> operator, then I consider it an expression, and I format expressions
> as code.

That's a nice bright-line test.

> I try to follow groff_man_style(7):
[...]
> And override a few things with man-pages(7) where we historically
> differ.
>
> > i.e. this is a formular (two variables and an operator, no
> > assginement, no ";" or similar, not even a full line).
>
> Yes, this could be considered a mathematical expression (as opposed to
> a C expression).  In mathematics, italics would be used only for
> variables, and not for operators.

Right, but mathematical typesetting has its own headaches and legacy
practices just as programming typesetting does, and old habits linger.

Two examples:

1.  Mathematical _constants_ should be set upright, not slanted.  This
    includes Euler's constant, pi, and the imaginary unit i (and
    the electrical engineer's synonym for the last, j).  Nevertheless,
    one still frequently encounters these symbols typeset italic, partly
    due to historical limitations in TeX fonts.[1]  (Anti-troff
    partisans tend to imply that TeX does everything perfectly, and
    therefore better than troff.)  One more reliably sees the universal
    gravitational constant, G, set upright.

2.  As you note, operators should be upright, not slanted.  But it's
    still common to write the "d" parts of the Leibnizian differential
    operator in italics just like the variable of differentiation.  At
    least in scalar contexts: at a level of math above my competence
    dwell things called "exterior derivatives" that set the "d"s in
    their operators much more consistently upright, or even in bold or
    using a different font family.  I guess this is to clearly
    distinguish them from scalar total differentiation.

    (I haven't noticed whether "d"'s counterpart in partial
    differentiation, =E2=88=82, gets set upright or slanted.  I've sometimes
    seen the lowercase letter eth "=C3=B0" drafted into service in this rol=
e,
    though as I understand it, real mathematicians discourage that.  An
    advantage of eth is that, since it tends to come from text
    typefaces, it consequently is more reliably available in multiple
    styles--bold, italic, bold-italic, and boring old roman.  On the
    other hand, since partial differentiation is everywhere and always
    an operator, there's no reason, puritanically, to set it anything
    but upright.  So if U+2202 is available, use it!)

> However, being a manual for programmers, if something could be
> considered both a mathematical expression and a C expression, I'll
> probably consider it a C expression.

I would not bind the discourse of programming or even Unix system
operation so tightly to the C language, but I am an admitted iconoclast.

> I'm open to discussing these lines.
>
> Branden, what do you think?

There you go.  :)

> > Otherwise, everything is code and we can forget about markup
> > alltogether.
>
> As said above I differentiate code from simple mentions of an
> identifier when there's an operator; that is, when there's anything
> other than a simple reference.

The use-mention distinction[2] seems salient here.

Regards,
Branden

[1] https://nhigham.com/2016/01/28/typesetting-mathematics-according-to-the=
-iso-standard/
[2] https://en.wikipedia.org/wiki/Use%E2%80%93mention_distinction

--zjrok6ccvhryj2bf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsqusMACgkQ0Z6cfXEm
bc4d8BAApC/XENZjKgLTYd94lXm/UGIe+D3wRquQ3HbH/ywbAc9GLbWAqpzLpgXB
IL6gfNQwSfnd+DzGlwEsv+EY1knqXUHX+K1kdW/aaIcyrGXECjxZn2VGAsphqdQM
nUTBNMUdGeolKlAtH7jmBq29ewPUnGanD/po3/tHwaYYuJXTs8JJWEYczAYBcbPd
ADQ2XEzxlLgzMGMfiGFVbw3eqMHmMg4ZnIRO6mhMpFt5kN73FUAGcoSi5qcb/K7v
lSGePmGH/bIWFPi+iEcpJsH91bZijiLFvNwEpxNIVeVZh20c2M/kKHwHFM7QkUyc
8heg4EZ+/9iLjw7kriMA62V2bix9ZfDzwqOGmjdaiAFZXHdjNWapZk8phmkOKmeA
4jwJ5w1RH0/NSyVNgalOm6hez1vwCrW6kHpkhJqCC53Puols44gi0P2y8o8Zb5Dg
ER4QlY5Htuufk2hQiFq38y2JKWS3vCt21JmQ9FlZz1Ga7lecMnthGTjXGISNp+n0
g70ZHV4XA7KqhtAV+BgDwuEPMffKv/7EMdnzUYxIZgMEef6lVOQGvkf2K70vFMaU
DPOm8BaDzByXQTpU6Q1XlyXm1Cb4mCQXh7QGKWuRuMLCcem5nTsBIvXQAPrma0xt
OM4LX8nU92U0GDegAbWL52Z4BA3crwMysOs6+0A8LYCLBFdmSRs=
=JkpZ
-----END PGP SIGNATURE-----

--zjrok6ccvhryj2bf--
