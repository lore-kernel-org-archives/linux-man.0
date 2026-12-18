Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632104;
	b=DJOBL1RZyTvgg+UBATnWeOpibp5Q64J6FZMJ06ynQyvLsQUuTAiawkdloWPQM/tbOgdj
	 T526FO/3wHl0Ctwar/SljitYfpCjSiNVLd1UhbOtOb/hLpZAH8tEg/4LTybDeiDAYuUhO
	 f03EkjH1V15NMgRL0S1wdHgZjeLxjzw7HnpjOat/SixIdv/iPsRMJmmWuiIKx1XwrlC/B
	 nEXvzD+eqKeZXnPXL8FbytQZl/onlOtnuqU4K5vMoB/eq0jpv4N+7fp9fgQHCoSkboukm
	 2SOnyIGOJU9N/My+3CnhxUIa7/MYEHPCu0oUerQmiGrXv4hwk7HmZGpkv8xlmCWJ3xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632104;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=emXCOxUYBylXkncF2OBAxge43WfCko5OT+RmcqYQuqA=;
	b=4Nx/NJIZHdxcXGFjKY1GJNA0yGylHS+4G4NlnWx5yXXigLnKew1cwngYwcPAqq9Z1/Nj
	 DE1mVrn8meZ0vfu7eZv582Qbf4GIRxp6IaANqkuAkzLLO0Jd4oR9fRWUH0DLqWeNXVUJh
	 KSp/WMI2ZDdXhVsE16vWPnk9d1wUcWktSavVrYH8+J/uwjwv7psE8h69np/WD9o4biwyx
	 itC7pKXXT9eQjgtm1Ar7XWHEJgW9gwXg/ABUfmfXN1tLfaPHhpcIhjP+b7XhVtTDz+Jg9
	 Wt7JFWaTtuyTPlOm7dMYqKi1qFSpyArg65Gp3gJw1uERBYUcW6cRpKPI/9wL1LLMBag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADHheNac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8C1606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADHheNac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C3391F000D9;
	Fri, 18 Dec 2026 22:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632103;
	bh=emXCOxUYBylXkncF2OBAxge43WfCko5OT+RmcqYQuqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ADHheNacp1MugdXMcEJhmaT1hjPGTv4L/zufBuYCKIfndKb9tMG8qVoyu8WIw/vg3
	 smsvh4aQb6w5Nd4khN3le2iwws9Awi8YM9dvxBtZkK1CtPORXzsStwEqrNFnyl2fCG
	 zplV17v/f1hIcfoDC8BCuKZkUBcQ9xxf5NwSPt5JKdRKuByIy+yTZuQxXduzji6vzU
	 +wVYqY+xUU1arWxtLscSzfxHcvos7trj9lnFyDM91p62fcRxYn59wM9VUHcy+YlJrg
	 IexeMD8NeBjnZBQ1jSMYY+mq+4+GmMTYX8Zu0b0Ki/uZm8ypacqBzw7aY1kJJVLFJd
	 19KP8zGgcbX6w==
Date: Fri, 18 Dec 2026 23:15:00 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page mount.2
Message-ID: <ayWwPfMYov5jNj8y@devuan>
References: <awriczs9xWnf0hst@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="4srh7nudo25cjknu"
Content-Disposition: inline
In-Reply-To: <awriczs9xWnf0hst@meinfjell.helgefjelltest.de>


--4srh7nudo25cjknu
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page mount.2
Message-ID: <ayWwPfMYov5jNj8y@devuan>
References: <awriczs9xWnf0hst@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awriczs9xWnf0hst@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:23+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    that this limit =E2=86=92 Note that this limit

I prefer just 'that' =3D> 'That'.  'Note' is superfluous.


Cheers,
Alex

>=20
> "Number of mounts will exceed the limit after this syscall in some mount "
> "namespaces.  This limit is controlled by I</proc/sys/fs/mount-max>, see "
> "B<proc_sys_fs>(5)  for details of this limit.  that this limit applies b=
oth "
> "to the mount namespace where the mount operation occurs and to any mount=
 "
> "namespaces to which the mount will propagate.  See B<mount_namespaces>(7=
)  "
> "for details of mount namespaces and mount propagation."
>=20

--=20
<https://www.alejandro-colomar.es>

--4srh7nudo25cjknu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslsGQACgkQ64mZXMKQ
wqmKVBAAoRCQH4fRhMQCi9p6a9+VwXJmXH4K3PSjqbzwQG5Lq5ZhLByjDqD79u9A
jUdkK0vap+dPpEAL4SHjsrmenPvoxppoP9sqIiA9a7QpzNT0NkNvJGo7h+8Otr2h
utZxMEhdkqqXkYtd10tzp/QE5TCPmHDxJVp901/CGByFS/uVNSJ6IB4+6IMVoTfr
cuzjR/Ew7ikT82Twt+8Y9Hcx2DPeTmmxCgkoh4aU2XL3vIc56Ih4IkjTqQO9MBzq
Ag0Gb4yqXF3Q1JcxsF99Zbf7maIP6bJXnqFuukg/slS4AVV3NUKTBQIr01zWqlNi
iUIwBhdiU6MSYjc6/y9jRbjorV+zGsz2eCl0j9arWuYHURjiNNcgVHnGCzIq5bwE
qTpy9U4r7erBwNloU+7toS9GBirP4LqnVLxzs/R98G2CAf7tWFigG+XGE4ntqtsV
bKqTja+kpYlWq02O9twkx3pehLERNFiITKOqEzUt9bEk9Lz/gjBeOWSYuUeFJ6pw
dwWnYihrF6EixtxwtTTJnJUSZbHhwKpFPzO6PFhiqFwGRigDU6h9N/X8FZYydAU3
F34rnEDvMwhqkCjOuOBUrvKm9NXShF3itNzTqCiURaqq2hAEfLZQuEoaQs/3yQcd
m7iXnsrLZuHsD7oPbEFmLcGZNdNjZVeG8C9KN51agE6QLbt9pWg=
=dZxP
-----END PGP SIGNATURE-----

--4srh7nudo25cjknu--
