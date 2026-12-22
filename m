Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960802;
	b=EFd7GBsgnmxqO4k8WEL2G9zoTpPI1HWLDabFSTOS8CzyWwRaUYDAhB6ZpaRfOR48A4A/
	 hOFBgzQ/gaWv4BfVw/TKK+jkY+v+fnmSH9jJZhtYqq5fwOyggMmyvAJKy1ynmLe3kfjKy
	 Fnm6KuFAOVrPsxUOtkGYy7F2lvlccpr0el1lNA+G5djVF5GzxEdri1XKBRh85RVu81w2R
	 Z4ghMv8Iqy8NEM85Ss1TOdB+/exLtAqNDyysXzZjXnGBoytyO/0ql3pnh+WqG0HbzNXpH
	 2mEdqa6PF/ywGyHeAMLTvllacNx871zQsnJpUDZmnMrHLPYQ0iFnF7PAKyTsLSyNQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=s7Io/oR2fWneFAf0rEnDyZiXGjzgGFdUdZQGKMaFgIg=;
	b=1X5kEtogWxr7ii+388SoumYsyDg0iY7oI4D6mv6lN7pFcGnN97ydPoLop2ShXNegsnGH
	 PVSFIK65LQhmenfXoOJLc2nKMekuqmj7P4rGIgbWTpRfuvz3tRStAikKz/Xw/6ABkznJQ
	 XlOWDxWWn+lkS46vsez9saW2Yand+lE125cafxBIJjbQzYZDd4+waoOBAzEX40B4HhQos
	 vSKzUOo4T32EIuGhoxKljyTihCKiAsvFlMC6nICsdW+pjSOLCj7SKi+CnD/IfWYXZ1ywD
	 F5DHKC4GULVI9S2g8635XVFAfYGQWWDPs0NXwonA8UjadFoJ2h14FeO1uuEQXJyYn5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQtzbSFf;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D9F606A333
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 17:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D9F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQtzbSFf
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b91030a189so9435297b3.3
        for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 09:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960801; x=1798565601; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s7Io/oR2fWneFAf0rEnDyZiXGjzgGFdUdZQGKMaFgIg=;
        b=kQtzbSFfh8EjPH97GppuRY9/1ajhcZgj62apRPRX3aeadcNRZIJqYZ90woz0dQxBjl
         FETolE867kl43BeYqCCn/Xyg8dxKqCZOs+bbVpDT0FnRzVya1dTFzZaKvuZo8PSYQ5U3
         CpuzMaMisAC8p0jNPtUPpCKWMa2lmIStNUG25KgVAAzHIH7tm2MOefawv7yQ0Kgvs/8u
         YjKyLSai/zDoSSYfSxRsxcitrGE4v94FZ+V4Pr7kV7WzFLWrYAkU7XIm9rT7BkNKwo8B
         ZOkqScgyaBwQYP7vRoIH4VH1MR+xfYt/fpiTNb00p0J/INGrIPuGhtKSE3/X0guMBE24
         JBOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960801; x=1798565601;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s7Io/oR2fWneFAf0rEnDyZiXGjzgGFdUdZQGKMaFgIg=;
        b=auPyP9P8/mdh8PO43YGfKehQgOh/cU8x2Wd+W5kBP8BykpeqpJvVgvnAaJx+4ZR+C3
         nxzH1Ad7z6noXvTopXrr55+7hYJNvoQg0zdFffN4a0ff23wTL9fNYnPljucOdC0PLfNG
         pU2RVXy6ZJoq3/OAifIqT4TVZZ44+K9eKLYJR5zpqYm0ENLHPtjX/bsMmin/URzbs0Fe
         kVln8AvmwHMMgVqu5ozLZ5vLfXOGDyBeke/9qUPNIlZ5a2J/CwmOJBpQLXl2yvE2q9qR
         TEBm9OEM5prvZ5oDTGwq9RJRTYFFi5oWLp6Y9PcFuQYXIAs8f9HYLGTpi2txS4o/PX1B
         hRiQ==
X-Gm-Message-State: AB4q+uF4EHmV+yKYQntMMPjEK35wzbiptNYltY7IdK/83fx/cFF/dUjw
	Wj2z2pIGyN6wGj7Ch2o1Qjq9P2BnLxpjp+wnbTW0BL30JWKoa4aAFA3L
X-Gm-Gg: AZFdTZfFMRgSb0K2bu9dFrJfxTBlsnn6VOJYCsHbTU6QHa5qgBcDMSfZzs7yA2kH2Vd
	OCkM2QkVhH4kR5QK/SVxC1pPuhtYmfFzpGdzZ0ZgKyUkk+pWE5wqVJdPUVX5MUwp2Nrhx6UE38o
	xP1Z97cpCUkLNMFT5IAc0Hmk1h68LGqltp2Ba529Y049wX8XqQsxkqBL/JKxoMNwiU9A3OqIEMS
	Z2wz1BqyVhq0Bhfr+6t8YtBWPD8yx9n//DVEjTJErwU/Oip/Eui7hLPuCK2MoouGLaFuGWxypVB
	Cs9ZoZ0Ocba7LY/M/Eza98ssgxRxRLmU0tqV4iFBNeX5WkcmoJZ8uyUu7YhqX01H6HMLR3sURzO
	g2Ykx6cIHXDNSGzAw6IKoHwztb2fXlA0eBBVDtuc9XLJxSskqjd62w5x8FZjq41bFkVoKrGJfX8
	AMF8yNMX+XBpcJUarn3Ts+8L8t+E77PoGhVCL3tDr/hVBZoeko0heWwhdPb8sFrdnnTdCGMoCFJ
	W8BzQ2G7d3U+eegsLUw1rcIXkn5aRRweEa8rTtbdjDgiH9niwbUaEG5+1O00wjlSMtqaly84Juv
	fWmo6DRMf94kS8NIJOG6YqJJei/2dpcr2tJI3hs3pO2PL3U3+SYPICecpOER
X-Received: by 2002:a05:690c:e691:20b0:8b8:fe0e:6812 with SMTP id 00721157ae682-8b9190a5d28mr6952657b3.6.1797960800909;
        Tue, 22 Dec 2026 09:33:20 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm31025987b3.17.2026.12.22.09.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:33:20 -0800 (PST)
Date: Tue, 22 Dec 2026 11:33:18 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org, Ingo Schwarze <schwarze@openbsd.org>,
	groff@gnu.org
Subject: Re: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
Message-ID: <20261222173318.y5ht67exye4ocn3i@illithid>
References: <ayhp_nBbdYQrUuWd@devuan>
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
	protocol="application/pgp-signature"; boundary="o7e5rulkun6iqwpg"
Content-Disposition: inline
In-Reply-To: <ayhp_nBbdYQrUuWd@devuan>


--o7e5rulkun6iqwpg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [linux-man] man[23]/: SYNOPSIS: Use SY/YS
MIME-Version: 1.0

Hi Alex,

At 2026-12-21T00:59:53+0100, Alejandro Colomar wrote:
> I've finally migrated to using SY/YS in the SYNOPSIS.

Congratulations and thank you!

> This is something I had been working on for more than 2 years.  It
> will significantly reduce the amount of manual work needed for writing
> nicely-formatted function prototypes, and thus will reduce my work,
> and also the work (and learning curve) of contributors.
>=20
> This initial patch uses SY/YS in a way that is compatible with old
> versions of groff(1) and mandoc(1).  A minor issue with this change is
> the addition of one space before [recte: after] the opening
> parenthesis of the function.

Right.  The original implementation of SY/YS from groff 1.20 (2009) was
a bit inflexible and seems to have considered mainly--or only--the
problem of laying out synopses of command-line invocations.  In other
words, I think it targeted only section 1, 6, and 8 man pages of
Unix-like systems.

After working on groff for several years--and at your prompting!--I saw
a way to slightly alter the SY/YS macros to give the man page author
more control over vertical spacing, at _almost_ no cost in terms of
altered rendering of "legacy" pages.

Here are the details from the groff 1.24.0 release notes.

*  The behavior of the an (man) package's `SY` and `YS` macros has been
   expanded to enable greater user control over vertical spacing and to
   make them convenient for synopsizing C language functions, not just
   commands.  `SY` no longer puts vertical space on the output, and
   initially breaks the output line _only_ if it is encountered
   repeatedly without a preceding `YS` call.  The computed indentation
   of synopsis lines after the first now also includes the width of
   anything already on the output line, so that you can precede the `SY`
   call with, for instance, the C language data type used for the return
   value in a function prototype.  The `SY` macro now accepts an
   optional second argument.  This second argument is typeset in bold,
   replaces the fixed-width space that is appended to the synopsis
   keyword in `SY`'s single-argument form, and is used in computation of
   the indentation of non-initial synopsis lines.  However, this
   computed indentation can now also be overridden with that of the
   previous synopsis item.  To do this, give any argument to the `YS`
   macro call "closing" the synopsis whose indentation you want to
   reuse.  When you're done with such a grouped synopsis, leave the
   argument off the final `YS` call.

   In a "Synopsis" section of a man page, existing synopses consisting
   of a single item require no migration.  This is the most common case.

   For others, where before you would write...

   .SY mv
   .I source
   .I destination
   .YS
   .
   .SY mv
   .I source
   \&.\|.\|.\&
   .I destination-directory
   .YS

   ...you would now write the following.

   .SY mv
   .I source
   .I destination
   .YS
   .
   .P
   .SY mv
   .I source
   \&.\|.\|.\&
   .I destination-directory
   .YS

   (That is, simply add a paragraphing macro.)

    And where before you would write...

   .SY mv
   .B \-h
   .
   .SY mv
   .B \-\-help
   .YS

    ...you would now write the following.

   .SY mv
   .B \-h
   .YS
   .
   .SY mv
   .B \-\-help
   .YS

   (That is, simply add `YS` after the first synopsis item.)

   Likely the biggest benefit of these changes is that it is now much
   easier to format C function prototypes with these macros.  Here's how
   we would synopsize a somewhat complex standard C library function.

   .B "#include <stdio.h>"
   .P
   .B void *\c
   .SY bsearch (
   .BI const\~void\~*\~ key ,
   .BI const\~void\~*\~ base ,
   .BI size_t\~ nmemb ,
   .BI int\~(* compar )\c
   .B (const\~void\~*, const\~void\~*));
   .YS

The foregoing example is fastidious with the use of nonbreaking spaces
`\~` between words, which make it a little noisier than it would
otherwise be.  It's not _necessary_ to use nonbreaking spaces.  One
could do the following instead.

   .B "#include <stdio.h>"
   .P
   .B void *\c
   .SY bsearch (
   .BI "const void *"  key ,
   .BI "const void *"  base ,
   .BI "size_t "  nmemb ,
   .BI "int (*" compar )\c
   .B (const void *, const void *));
   .YS

The only drawback is a cosmetic one, in that depending on the line
length of the output device (such as the terminal window width), the
lines might break at spaces other than those following commas.

To illustrate, here's how each of the foregoing inputs renders.

$ nroff -r LL=3D60n -man /tmp/bsearch1.man
#include <stdio.h>

void *bsearch(const void * key, const void * base,
              size_t nmemb, int (*compar)(const void *,
              const void *));
$ nroff -r LL=3D60n -man /tmp/bsearch2.man
#include <stdio.h>

void *bsearch(const void *key, const void *base, size_t
              nmemb, int (*compar)(const void *, const void
              *));

> Once mandoc(1) releases (Ingo, do you have any updates on that?) their
> next version, I'll apply a small patch removing that spurious space
> (using a feature available in the latest groff(1) and mandoc(1)).
>=20
> I hope mandoc(1) will release soon, to make this intermediate state
> short.

I too am looking forward to a new mandoc(1) release.  Before the scraper
bots forced it down, I used to keep track of its development via its
CVSweb interface.  Ingo has been steadily fixing bugs for years.

Further, he and I have been consistently making mandoc(1) and groff(1)
better agree with each other in fine details of rendering.

Regards,
Branden

--o7e5rulkun6iqwpg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsqtFcACgkQ0Z6cfXEm
bc4S9xAAieJ19tBMLHTjJhhUTgzOXhewLOCecLGrgU5C/sTIaHQmTtUTnR+DOs7b
MCwA2TeTTOYeu4ynMHkK8LaD4Cmq0NVb2K8M3easrAbJ/yHFdi77qYCUMNZNG3jJ
bM9fmlxJpzJLfd3CNTNBElVmGyywogIIlnPBJ654tLpyCuQ1ru+MdcH9n8YY0Ihe
PDrBrkcnnLV+Ex8wVoXEkxnUcGdaxQ3KHjQD+lMy4h2pQV+oOxE5FP4m9CkqdvUu
6XkCNjfwiDCdhNu9YvgoQjMYlbU3SV65E6UhP3u4cbvYjDbrMpUAwqjsLypXvUju
mH9E0JYfzj6ISFkYvHBP7eEI/haEwbb6NUxuIPhK0qmi6e1ql2a07STLWN8cWJfc
mcaX1eLFBli+ME8gE68QBDLpM9BbuXhHscABwUVRe/H0AO/QdpYWzj17rvn8xcOS
d5fvAkaBaxj7blLWgc2V6+7p5IQmxo95AmlVxGyHmGDwSvRtEkm8GiUDFTIotwoI
Hx3xRWyqD4tS4wYIImvE9drMJOrtel85SPsfmvByqARreNm6GpeUrTXK9hx23tm7
Fg/3UOl4RfBxP4B5+80LjU9zS1jR05c4nq/VyOwAdnySkPU8oWi2Ml0Tng1AhH5Z
h6TOOOteT78kc3yDToT0ekuHvYlaVU7AZUNaopKsXvKFivwfXhk=
=Plfg
-----END PGP SIGNATURE-----

--o7e5rulkun6iqwpg--
