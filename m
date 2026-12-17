Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514985;
	b=rYNHdHQGAkC7T27AV/iW4mQgadslK6wsAkl1ud9nMARY0QioFKHvnYbtNSIBDLbiKARl
	 3F4d/FMyToEX/eVjTd+lfYelBoj9FFDGrMKxXGnO4dlQypT0FBBUpf+QC8+ih2MypS2Zw
	 wFWE4Vk/lR4FxyWt3/LG9E9zhUTLaz99KjlkNTS396jt8AnzBPjAOaV5vokZhRKieTm3K
	 7Lzh+DNh/OUCInJeJlEblnzuGGofdVwjCmTIHNSsnbv8CIWX0evvqG0lmKPsVsbU8t2yH
	 cYJf15h6w+gwAOcx9oixt2fX9y/sVfz2cX0oein08KyAlm+IvabVk+Hkilk6Hfdm8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tQ/GbZb5sv90I7lLlH+pNdpEIeokkSWcB20/BYCryHE=;
	b=tmbyWsc0UK3q0qoCxY9CuKqPbXn1eulRoZGKMPwwnVowWqn5CaasPqGgkQb3XR88VlE5
	 b9Hn7u/bj//bN7kBC4WtaunNg3xoNWAo7GLat/7N49JzyG0R3cyIXfQm/06XzWC4U1haH
	 NgGrwPrcQSaSy0qmEFkpKevjpjVC1Lng36SH+uEy1YgYoarfjic2oHh40ezZvbVCUdzKv
	 Bjm6QssmMyUWVLJynUGwSNbWxMJSZGSdGmCOxU5/6vQlSvLKAs70Z486X/50jX37gylFI
	 xCN6XOFfk0idPDE69ZLV6wCiZWxXRyWUkawwe3sqYudkCdMknidvRTjf1yA8goR4tpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us3M53em;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03C6606A33F
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 13:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03C6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us3M53em
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b7d898fb65so5293867b3.3
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514978; x=1798119778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQ/GbZb5sv90I7lLlH+pNdpEIeokkSWcB20/BYCryHE=;
        b=Us3M53emM84Ate87HGnJBBWQbnEbU7E18I7i6g8d5Q4TT8Z3UM3CgaE5bAGxWVjJ5K
         y7rWQJ2yYsZT+OBlF6FDx0teEbTDxBbNYN5qamUnv+J6LzXPmBfl42MN04J5/sFszDg0
         VBIphM8uXGNYXPpjbAA1RluFtRLTRJNUNxWrZ2ZTD6Tue1uyzfbCMpsB+DfrvfXBHZ9L
         /AhyHybxMj2Mum2mKWU6O+9U00w7Ebt0GD9mhvTqAu3fqiJnG6DbTsUalQuqXO2CwWXE
         7rprjLvtZgAL1BnLmKIK7LYdIQr1olhQ8+sn29FI4pnk8J2l103CFXE23Mda2DeHSv9r
         g/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514978; x=1798119778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ/GbZb5sv90I7lLlH+pNdpEIeokkSWcB20/BYCryHE=;
        b=ZxcsZAEO+6XvuKUW83Vz3YGoDU9IRLZrmPV9daPwdQSrWJfFk9wQOjlMxiyFY/Jr2o
         fYtxerZtp88oFntjN/6T6zrnd/HHBeZqfwXnAI4lNhnvnw3Uhwn9ig4M1xl9+W0lVuI4
         3McZMfqFovJtW4H3BRjgvFwilgJiu65V8XoEdvGjSTLf8ZH59YXwSu65qMcHYeenuysN
         3TVyaijCHu7eKj1b5A41qabQaNENsW0l3QNzNIkZy3gEWQMf98bz39A/OLq7S2hpKxyA
         vrOYO99j4E9l8C84gQRzMf0uAKAA+bax+STPckhzp5leF0E9XaHSMLgjNqVcPRfocml3
         wZ/Q==
X-Gm-Message-State: AB4q+uEW8ehhaCaobcUjQI07517qF1ankfHL01RK9cQ2+Wm+4bWEOgsc
	jSSwncnVFJf9aeU1xXNsFSFUF52z8EjUAQh8SIO8wN48pMzjtsN2PPPhyS8uYw==
X-Gm-Gg: AZFdTZduDpaa6kzlRJVufxJ1kiGyiKBO2J3Zh1eVNYH1l6qal1EGDZ2mGrgleWDArLh
	VVEYkXD6q/KNQXGdxHnmS4kbvfP8H+PyJDdMAy8h9LjcVmoboo4GHqpzWULWGB+5hr97EXfmkf5
	/HRhQ8w6nC0y5HAdcpbrxC4kzmrskVPsPwB04fPR9otM/VSV/pFgbW350y8qyp7qL6YBeOsS//F
	C2Qabc95LcOfybBjG0n7ccI0mpd7FwMHrpRWCkEdyLhX4JwYy6CCnyZWCvNzUQkyReW3GnLnJYH
	Vem3x/uYxiUqeWBGI6HRcdB+olGFqDE6P5CeB0egKS0P1Nq4EwXD4+99cY/WHRUKbXml3W32J3I
	oFS7OB2iLbZPnufKDFnoOYTQ013AcebhbLp7hdlPSjPH2rPf4RmqVutVbbXZZX1RLy72LnOGmwK
	I32me88vlqP4wOtBzErNPVPN9vO+Bt4iXQNsX2aao5xiIShvYZhv5V9fjBRNO4euf/FGMoJMhtu
	rVUoI2bbhRD85dMqUH6QsV7PheL07NodtsP1cO2CKk0LNcisgom/5HXyIZ3e6NoTGjevxbJNCL9
	XxvRwOzpVLy9RmyR3DNDhA1HCzWPGQU9mrBKLQ7z96UDMtde0dC2syFOlc+5
X-Received: by 2002:a05:690c:c625:b0:8b7:8d2d:e0e1 with SMTP id 00721157ae682-8b7d897d12amr5882197b3.17.1797514977899;
        Thu, 17 Dec 2026 05:42:57 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a844d523sm39383637b3.21.2026.12.17.05.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:57 -0800 (PST)
Date: Thu, 17 Dec 2026 07:42:55 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
Message-ID: <20261217134255.5opq6oxdfh3rokgv@illithid>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131314.m3lfzysjv24utkj6@illithid>
 <ayPimR8j9igAdJfM@devuan>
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
	protocol="application/pgp-signature"; boundary="z3wd2vvzrcbwcxky"
Content-Disposition: inline
In-Reply-To: <ayPimR8j9igAdJfM@devuan>


--z3wd2vvzrcbwcxky
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
MIME-Version: 1.0

Hi Alex,

At 2026-12-17T14:28:19+0100, Alejandro Colomar wrote:
> > Date: 2026-12-17 07:13:14-0600
> > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> >
> > Normalize whitespace between `BR` macro arguments.
> >=20
> > This fixes several instances of incorrect boldfacing of the man section
> > (or "chapter"; contrast the within-page sectioning of the `SH` macro).
> >=20
> > Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
> > ---
> >  man/man2/madvise.2                   | 6 +++---
> >  man/man2/memfd_create.2              | 2 +-
> >  man/man2const/FS_IOC_SETFLAGS.2const | 2 +-
> >  3 files changed, 5 insertions(+), 5 deletions(-)
> >=20
> > diff --git a/man/man2/madvise.2 b/man/man2/madvise.2
> > index 478b068e7..6f503e9d2 100644
> > --- a/man/man2/madvise.2
> > +++ b/man/man2/madvise.2
> > @@ -619,7 +619,7 @@ .SS Linux-specific advice values
> >  or
> >  .BR VM_IO ,
> >  or secret memory regions created using
> > -.BR memfd_secret(2) .
> > +.BR memfd_secret (2) .
>=20
> This is wrong.  The space before '.' should be removed.

This change is so that I can turn `BR`'s third argument into `MR`'s
third argument, which should not be part of the link text.

I could probably make the sed scripts more sophisticated to detect and
handle this automatically, but you've already expressed concern with
both their existing level of complexity and my rather slow turnaround
time for revisions to them.

Is this a blocker for the scripted migration?

Regards,
Branden

--z3wd2vvzrcbwcxky
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsj5tEACgkQ0Z6cfXEm
bc6dFxAAnWbckAjaLfENTuJhSF2+7VATZel+ikwJwajWIv1v0tZJd6/ZljG2eNpB
6quojVTxUtahPCNGKmCe94ymj+9H4EnFp+8JrPBmAcwt+Nuvgc65NWWmaH5KBew6
zagbnt/mtYUsP5DiAUe3yzSxE2Q4iR8aZ0x7PD84jVM8fzxmXHh4kLa8Z2P3foOt
RiTKaJBKJfKykTJ9DGhlZuLDjMSJjiIObLCj05ApRylLydHficdKMX3sS4zdtmUb
QY8fJdGe6go1phUL5Bc7t0RMkP2S3aay8Tj/DzKfrkpG32PyMW2mj+qMwqrxYnej
sPrKD0Nl0AvXzeUa/eKXDhTqTNfxGbYntcsgwzeMgBqlfviWiQyKnL1ldAIPjrIQ
/MHKXoYT8pzahRXXN0PC3+haNIc9gOJUIt3iI4rg2A2WF1yJiq3WKb69tFA5zWni
v5HYCadgEPGAUNO6Gfwg1qa1UPEYVxATPwNHIslxuBe+3N4P8+sNlJfpuDX9i5Bw
mYBKYnnpqekf6kRKjFQmLkn+FcJCVThrDzHyYSDDgv1AHwGPMw1/Zbhxa9xb1XsL
vT62a5uapRE183bSXKhDXHuKomNZc/acLZ83ODITYnViyMsKuLvsArew18PAKazZ
RN1Vm6TXdFhr7Qta8dp7+YGgUOuMNEWSe0fGcgrFe9DNjJnXGI4=
=9zWr
-----END PGP SIGNATURE-----

--z3wd2vvzrcbwcxky--
