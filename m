Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516105;
	b=biMvtCadcX1PVjKApsJNjoHIKfN7XtIQUUtpv9hWA+XOT8guL4RvhUSaouU5gCMW24t6
	 vQ56IQxE4c9v8U+zaHiceqSd6V8i+zhhCE1gtn2oRYzNpESF0plyb7N1egPqYQj80NcbV
	 ND3dj6CvUJAOaL6YGUmIuMS1pPhKERTn+DolWzDmMJOiQ7TFhLVCtFhdJH5Ltjt3Pgsf+
	 XUeg5Wbws1O3dzm7CR6dn1h8JOkt84IwT0Wjf3aCr2zLbj6J5ICvgDTQ5SzxcLAJXkfV9
	 LrE8qNtfZKhu3a323vgs1/Q4D/g9vmNWSlsVa43+/o0TIDpU4OOvaGrJq8EBaBZmG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516105;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vPNZsOFJzmZ8S28O1ksMHacl0DTUabcoXUw9r0Dc6a0=;
	b=o/XhD+lk9qjSIYkcyastlEhTJIIhuBGOVx9GxV7bh74XpFIiM9jUFfmQ7v1UG34m2OnY
	 0w5EIH66j7SGriibBmhFb9c80IFv4orIvEzV12efmR/O5kcYY6KF0+4eDAIbdQ3CgzKu+
	 9XLnk3FBnYm4fvrEkK+o+zC9EPYIyc/FwjHulGJ9cLdG9QWaR1TAEakvsZyNqO10L61tL
	 orJXvZcEsTjMxb7pIZwjbP2KatwKwHMUWrkk5mrpExk1BQWHaHmNAiWwcSv5OfOIWHUxg
	 0/i3jLRrrsD2gBWjuPocVmorarBItQaKJ9aXBfvTvcYgdfkK7tCPpIYLsL5TEyGrHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChVwgXWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5D3606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 14:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChVwgXWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5BAA1F00936;
	Thu, 17 Dec 2026 14:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516105;
	bh=vPNZsOFJzmZ8S28O1ksMHacl0DTUabcoXUw9r0Dc6a0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ChVwgXWxlqIDnaxB0nYrWvRpIG1MnsAV+KAHhQejnphF3PkLMKjXmzk9QTb15kpVy
	 AcASGVYZLUVEwpnz0aAPU52QX1k+5jNVFbUZYq1p22LJ+rPFxtdCYZUTxDDDyGAJ9d
	 hfoiZgBmlltnCJY/Ro+3AaP1qDTlVulc27kvI1kJwc9k0t0e1ra4JSols83O+QVHld
	 bmQgsmj/mE8jvXZ/1zT9CQB5hK7zmYrbUYJL4FNZvAR/wPN3A0wRllBcsN5wAEblRh
	 6MEoXEAj5PznFY1Co0BPllyMXZSxuUnSyFWkpegUrplLMk7/2EJDoASnBdMv4DrR9h
	 Uw85L8jSOTLqw==
Date: Thu, 17 Dec 2026 15:01:41 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
Message-ID: <ayPrFIM8GeJr5ocK@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131314.m3lfzysjv24utkj6@illithid>
 <ayPimR8j9igAdJfM@devuan>
 <20261217134255.5opq6oxdfh3rokgv@illithid>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vlk27lih5oopk4lw"
Content-Disposition: inline
In-Reply-To: <20261217134255.5opq6oxdfh3rokgv@illithid>


--vlk27lih5oopk4lw
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>, linux-man@vger.kernel.org
Subject: Re: [PATCH 2/2] man/*: Prepare for migration to MR macro (2/2)
Message-ID: <ayPrFIM8GeJr5ocK@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131314.m3lfzysjv24utkj6@illithid>
 <ayPimR8j9igAdJfM@devuan>
 <20261217134255.5opq6oxdfh3rokgv@illithid>
MIME-Version: 1.0
In-Reply-To: <20261217134255.5opq6oxdfh3rokgv@illithid>

Hi Branden,

> Date: 2026-12-17 07:42:55-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> Hi Alex,
>=20
> At 2026-12-17T14:28:19+0100, Alejandro Colomar wrote:
> > > Date: 2026-12-17 07:13:14-0600
> > > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> > >
> > > Normalize whitespace between `BR` macro arguments.
> > >=20
> > > This fixes several instances of incorrect boldfacing of the man secti=
on
> > > (or "chapter"; contrast the within-page sectioning of the `SH` macro).
> > >=20
> > > Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
> > > ---
> > >  man/man2/madvise.2                   | 6 +++---
> > >  man/man2/memfd_create.2              | 2 +-
> > >  man/man2const/FS_IOC_SETFLAGS.2const | 2 +-
> > >  3 files changed, 5 insertions(+), 5 deletions(-)
> > >=20
> > > diff --git a/man/man2/madvise.2 b/man/man2/madvise.2
> > > index 478b068e7..6f503e9d2 100644
> > > --- a/man/man2/madvise.2
> > > +++ b/man/man2/madvise.2
> > > @@ -619,7 +619,7 @@ .SS Linux-specific advice values
> > >  or
> > >  .BR VM_IO ,
> > >  or secret memory regions created using
> > > -.BR memfd_secret(2) .
> > > +.BR memfd_secret (2) .
> >=20
> > This is wrong.  The space before '.' should be removed.
>=20
> This change is so that I can turn `BR`'s third argument into `MR`'s
> third argument, which should not be part of the link text.
>=20
> I could probably make the sed scripts more sophisticated to detect and
> handle this automatically, but you've already expressed concern with
> both their existing level of complexity and my rather slow turnaround
> time for revisions to them.

Ahhh, I see.  Please document that in the commit message.

>=20
> Is this a blocker for the scripted migration?

Nah, I'm okay with this patch, as long as the "weirdness" is documented
in the commit message.


Cheers,
Alex

>=20
> Regards,
> Branden



--=20
<https://www.alejandro-colomar.es>

--vlk27lih5oopk4lw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsj60UACgkQ64mZXMKQ
wqkkxRAAl9CzmxjfKP5NqBIovtd3lB/bN3fQLVWhc4xcYOjRxHb1T8l5DWIG21dW
piiHaZZmJFllwa1mua0iru8FelHUi1l72yb/gzlHgipJUKAMHXeJG06Ju53mc84r
d5jNhGsa9UdNlH21d0pWKGZOJdd4/nHVH7Srm9nAK2N19KhZtIXtVvMfLRfJnY8n
NEbRtIo9cNT7ZhA9XZKSSb2q1ahC4QEsVWrmFtBFV6xQtc0sLVDqcj7VGkrjDPII
wf5sowzcsvwOKoG8aSwOpQklNKTeU5IxeaoRpAzO2OB1N6NndvMtu5xsA66LjsMi
ypOfmmGSN9OcgoyZ5uhB0dCl26U/K5bFi/DodiGWdYT9C+cqk4ZCS2qjS9x9IpQc
JoSd839ONsChnBo+ooJAFPFgfGNh1VxGZz9jK+TVD+DRjGx0LEVmcHwOEvNHcXRy
f03W9PB7fXqke4cz1lJRXc+8IdpvM910jo9X+EcAmt2LV2UvtoTy7ufNoJmUO/m1
gchE/cLc0TSa3QfTPJR66POE3Xq0d2eiNZy8DLXqf+rWtJ5rRFrGwBvX8rgbc997
fDVSiq1hLPIbShZszbvfkdHcc6qnUrqrq13WMGKmcVIJi5slMH7vb2pyHdYNNNIf
Vkf4RD/BYoarAenyLfi5zc1ZuKB/+dJYRq9iyT99CTMFPlNZQhY=
=atL4
-----END PGP SIGNATURE-----

--vlk27lih5oopk4lw--
