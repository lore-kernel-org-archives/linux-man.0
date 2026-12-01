Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136457;
	b=LJ3plaOovCyvRb0gV7Sk8DopsPusBh7z3L6m3R+UG0FkX2ya2ynK1J3Gf9oLo8WVOeF5
	 vGeNO77RpRgwYkU5RR7ieeYOt4QNYBkzGvXBPw04gQOgExddQEKn2GLlqSmW4e5Qt76UW
	 a0PngtApAN0Dp4emCG+w9Xp/uTAFCK6To34j4aumhiBDxObCDjiadgss7zFYTl7XRDOvj
	 KwajWYanxSVtQTTlyvqb+DL0buTT/kxQJ4erxWuq+ROCImXra+rQh59DVZiIbbeQzcIOi
	 GluAd6C2quP8YzpPyfDWLvVy86kPpy61NsVnreQAhcmHzCYqM6RlXBdyrrNoUnFJzKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=60AlBzpL6wi4D45h2XUrYx6PF47Cg7PT5+XcpmIfylQ=;
	b=0cPunoMQ3On0mYMfgUxUVewwRS/C/grlkXJDsnbPa43HQDRl/kZ8eQF+bZwOA88+IJq/
	 3l989n8S47Xsuu7iKjcV3R3Y31QGKbQI0xlJTY9nIvrY1o/zD87n5ECVRK5CRjSvF0Has
	 PLq7OSSV6U2OYnT5OriNRu1n4ri8KN5A5EIW1AWNiWOo/JjTu/YekFutNQEcNYjxHfBJq
	 tdqf2R69Pu+mfal0aZOs5wUV/4JJsyOCNli1sIhPzBLfN6oLd9XZzh7d5HCwLUyM0rV4k
	 rqywgjo/H2l5xDg81pyHvhIu1KpvPx+G4HomQjkSWM5+u9FxknvdBxYgDHwBDe/Qisg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0iZOcui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A069606A31A
	for <linux-man@vger.kernel.org>; Tue,  1 Dec 2026 14:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0iZOcui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8309C1F00898;
	Tue,  1 Dec 2026 14:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136456;
	bh=60AlBzpL6wi4D45h2XUrYx6PF47Cg7PT5+XcpmIfylQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M0iZOcuiNeINQM/fRJ4r0NcRyJHJ7GOo+dJ9t5KyxOca4wb5M81lgTwI+ISXNT0iK
	 RVt0b8fA8wFOlO2CXIKH+SPHW5/CEB6l3EG0WWPII98zFfIqrOIy1AZjr5plGt98Cp
	 ToYb3SvkGnAZ7tGs/vt4KvmTGI3F0MLZ0+Tq1XU37Q92S94k8t8h9eds2Ph4gQEW5u
	 VlwdTotM+GuVW+LeShhxknCIwgwZ+xlNlvCmwD7acS2aRwkJRWatXzaQoYFrOn0uSh
	 PYDJoVjsUzLHCdDRu68+WhXUCOYf21x9fHQj8gzmi1RcuWlQH/TIGHCpUpHX9IcYDm
	 91hnKML0IqyAg==
Date: Tue, 1 Dec 2026 15:47:32 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Carlos O'Donell <carlos@redhat.com>
Cc: Alejandro Colomar <alx@kernel.org>, 
	Xavier Leroy <Xavier.Leroy@inria.fr>, linux-man <linux-man@vger.kernel.org>, 
	Michal Schorm <mschorm@redhat.com>
Subject: Re: Two copyright notices missing in 6.20?
Message-ID: <aw7da6d3idmbHvgf@devuan>
References: <9d4eec62-bfab-4cf9-ac48-c77dd57b60ac@redhat.com>
 <aukT75oZFuvhwiEd@devuan>
 <0b9233b7-3c3f-4209-9d01-a1c94aaa8439@redhat.com>
 <aun6mEuYKQG-1IKv@devuan>
 <40697762-75d5-4d08-9740-4e68b379d80b@redhat.com>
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
	protocol="application/pgp-signature"; boundary="axp6x6t4crqvdogo"
Content-Disposition: inline
In-Reply-To: <40697762-75d5-4d08-9740-4e68b379d80b@redhat.com>


--axp6x6t4crqvdogo
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Carlos O'Donell <carlos@redhat.com>
Cc: Alejandro Colomar <alx@kernel.org>, 
	Xavier Leroy <Xavier.Leroy@inria.fr>, linux-man <linux-man@vger.kernel.org>, 
	Michal Schorm <mschorm@redhat.com>
Subject: Re: Two copyright notices missing in 6.20?
Message-ID: <aw7da6d3idmbHvgf@devuan>
References: <9d4eec62-bfab-4cf9-ac48-c77dd57b60ac@redhat.com>
 <aukT75oZFuvhwiEd@devuan>
 <0b9233b7-3c3f-4209-9d01-a1c94aaa8439@redhat.com>
 <aun6mEuYKQG-1IKv@devuan>
 <40697762-75d5-4d08-9740-4e68b379d80b@redhat.com>
MIME-Version: 1.0
In-Reply-To: <40697762-75d5-4d08-9740-4e68b379d80b@redhat.com>

Hi Carlos,

> Date: 2026-11-03 13:02:01-0500
> From: Carlos O'Donell <carlos@redhat.com>
>
> On 11/3/26 10:28 AM, Alejandro Colomar wrote:
> > Hi Carlos,
> >=20
> > > Date: 2026-11-03 09:55:31-0500
> > > From: Carlos O'Donell <carlos@redhat.com>
> > >=20
> > [...]
> > > > Did I miss any?
> > >=20
> > > Yes, 3, but I will also note the remaining 4 topics that came from th=
e audit.
> > >=20
> > > (1) Copyright statements for Michael Kerrisk
> > >=20
> > > sync.2:
> > > \" Copyright (c) 1992 Drew Eckhardt (drew@cs.colorado.edu), March 28,=
 1992
> > > .\" and Copyright (c) 2011 Michael Kerrisk <mtk.manpages@gmail.com>
> > >=20
> > > select.2:
> > > .\" This manpage is copyright (C) 1992 Drew Eckhardt,
> > > .\"     copyright (C) 1995 Michael Shields,
> > > .\"     copyright (C) 2001 Paul Sheer,
> > > .\"     copyright (C) 2006, 2019 Michael Kerrisk <mtk.manpages@gmail.=
com>
> > >=20
> > > epoll_ctl.2:
> > > .\"  Copyright (C) 2003  Davide Libenzi
> > > .\"  Davide Libenzi <davidel@xmailserver.org>
> > > .\" and Copyright 2009, 2014, 2016, 2018, 2019 Michael Kerrisk <tk.ma=
npages@gmail.com>
> > >=20
> > > May you please add these 3 back for Michael?
> >=20
> > Sure; thanks!  Will do tonight.
> >=20
> > > (2) Removal of Linux Foundation copyright statements
> > >=20
> > > There were ~116 of Linux Foundation copyright notices present that we=
re removed.
> >=20
> > I'm waiting for them to approve it formally.  I expect they will.
>=20
> Thank you.
>=20
> If you need any help there please just ask and I'll see what I can do.

I haven't gotten any response from them.  If you can, please do your
magic.  :)

>=20
> > > e.g.
> > > a1eaacb1a5 man7/signal.7     (Alejandro Colomar    2022-11-09 16:36:3=
6 +0100    1) '\" t
> > > ^fea681daf man7/signal.7     (Michael Kerrisk      2004-11-03 13:51:0=
7 +0000    2) .\" Copyright (c) 1993 by Thomas Koenig (ig25@rz.uni-karlsruh=
e.de)
> > > f527d6fe30 man7/signal.7     (Michael Kerrisk      2020-11-12 16:36:3=
4 +0100    3) .\" and Copyright (c) 2002, 2006, 2020 by Michael Kerrisk <mt=
k.manpages@gmail.com>
> > > 743bc3957a man7/signal.7     (Michael Kerrisk      2008-07-04 14:36:2=
8 +0000    4) .\" and Copyright (c) 2008 Linux Foundation, written by Micha=
el Kerrisk
> > > 743bc3957a man7/signal.7     (Michael Kerrisk      2008-07-04 14:36:2=
8 +0000    5) .\"     <mtk.manpages@gmail.com>
> > >=20
> > > a1eaacb1a5 man7/signal.7     (Alejandro Colomar    2022-11-09 16:36:3=
6 +0100    1) '\" t
> > > 73ec1f03be man/man7/signal.7 (Alejandro Colomar    2025-11-21 01:08:0=
5 +0100    2) .\" Copyright 1993, Thomas Koenig <ig25@rz.uni-karlsruhe.de>
> > > 73ec1f03be man/man7/signal.7 (Alejandro Colomar    2025-11-21 01:08:0=
5 +0100    3) .\" Copyright 2002-2020, Michael Kerrisk <mtk.manpages@gmail.=
com>
> > > f99f884ddb man/man7/signal.7 (Alejandro Colomar    2025-05-17 15:18:2=
6 +0200    4) .\" Copyright, the authors of the Linux man-pages project
> > > ^fea681daf man7/signal.7     (Michael Kerrisk      2004-11-03 13:51:0=
7 +0000    5) .\"
> > >=20
> > > Did the project get permission from the foundation for the removal?
> >=20
> > Not yet.
>=20
> Until that approval arrives would you consider reinstating the copyright =
notices
> that belong to the Linux Foundation?

Apart from this, could you remind me if there's any other issue
remaining?


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--axp6x6t4crqvdogo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsO3f4ACgkQ64mZXMKQ
wqmypA//dWNh6OfmLYyq6+XcuVWwBEzwHyvQjsyPA7K/CiSh2e1RL2/SccpWFoQ9
1tjxgYjA+rqm/nDNdwKH7zMZDXIYy92cTizzQRpExHqieVrgMZwcbGfSgVWRAQ4T
l814xzpx0AqqiJMPKNDRC/QGxJGgWTXYfx5FqkNf9n7wyx7Faa2y9s5bTdTkrjY+
IvnXi6CQLUspmtADdwssn9W26AZdjacXA4g0gkfcYKtciO3qNxugEtA9HurUeuxR
jdHlj9RXyVl2Y65P1WgnJ+LI9HjN/8VdN2Ts72m+ASX+S99P/wVkipnFU2qMR7Z6
8dvWXrPJBqOmqR/dlyjjJpvfoHWMQackJkfX8fTxu4oVLBVCfm5IeNI4GK/kFYh+
Vu6LNCgYONv2639xzwERYgIUwS1MsCWX9xyQhqFzQT5kY1X+9hZrQsuYMhdSj8dA
6NlVUPF3YI8bSc4CLKKVJmj3Hat1APTymRtS3nXFGWQpGmrj2bz6AR3wg4wNsV2h
3ISIj5gT2rXzA8uoGEYFfwHxWSEtZoQRDdS0nCthMPnxZGyZWmgCyE1CYLY+A//J
q1uochZO0YK8ezBzQWFqr7lwXb6mo3hXVisFkuucIGdVpACWuD74so+wV2T/sh/q
fGiRvQu+H+Hch+JvIUOfZo9tVs3BSo4htvVnrTLkMWUrj4rRyR8=
=l+FK
-----END PGP SIGNATURE-----

--axp6x6t4crqvdogo--
