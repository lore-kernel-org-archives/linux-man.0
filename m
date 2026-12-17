Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518181;
	b=e7m+aNFQq0bjNCwD7wfBZsTEnJE8dJKfXo2VH0CvZhPVwA2OqNJXVb0xz6tnjuN7is+u
	 RYGOeR68jJplKv9FfjF8DpJ2xSQGEWwUResd9e2uMhAOjfxbK/80JWfgD5jdRZuSGyiR6
	 +cP+lTXO57Szqoiht9KypsyhCqcGDCXcjAg9dKqqtZxCU+kz8H9uR31MCm5M1wURHyn0z
	 mcinWV8YRwSBcSMsppZkslEOGGEu84W8phyP6Rswr+dbmz81cYxjx2As+/cARfhRQQFYn
	 n4hiJ8bQ0h3SbF/N+JTnFaMvIGIGLK7XzHrrrx9wp85c2V3mNU1gKR8+Hl1Dw6ObAIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xLqfvkJ5oUAv3lIfkgcJdxNNw/adlRqZGoHQEzU1BEI=;
	b=ONuWX64IoYn1wziAZGttT5XuQDL6P/+rCsPm9DYn5ZQ0vCbKp/inMnVIKq5UeQAEJ6km
	 VAAcdZIK4sFhRQ7JxQaAfznf3LjG5qyNrYDhqWb/QV/6ox3FMbdA6IhpBuGtN1e8UZc6t
	 K2btBA0IQtwQmaeTeRjoVcbVvXa90Ieu5hE1ADq3cbtv2CuUbOW6sCs67b1Zzx2h1SmsO
	 a/mlVDKfNZ7bNpGwQT2eWlX9z9MplH1sBXa9KKF34TghsaW3GiQ1d7slwnaFL5N1e8kWc
	 Cjuo0s8xDcNm8tUbwQCws6lvvsM8rUbaThSyVNkjr+YTU3fxiT6otSSIWui9+mxXoAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lt5EAw9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82180606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 14:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lt5EAw9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2ED71F00936;
	Thu, 17 Dec 2026 14:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518181;
	bh=xLqfvkJ5oUAv3lIfkgcJdxNNw/adlRqZGoHQEzU1BEI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lt5EAw9rMF41an4vnZ3fiYfxwmOBnbYq3oWvuAoTkeppLwAosNNfOTYtKo8/BHFFw
	 RlG4gbXsMUGqXtyId7AOGejob/DAnWuZZxA3dP4ciBzxi+cWAUL+DVf0nYCaR7rNet
	 nVcWYFJ0i7C70SDLQxjYArtTSCTlcJGYG/TIR8dnSOMO8lXNdvUx7DVDt55r8cIEWo
	 Sg1E0A7z4WD8K64p08LN8HkyBnPU7Gj/2VbFvBfwddZSQdjxZDQKmG6NANlkDEehqn
	 T51KZTd4v0Qvb+HkDQPwd+bTczWNu1ynSrSHKtBf5GVYmwtwYaj/zf595t2c8aIv06
	 XykmBCYFVOA5w==
Date: Thu, 17 Dec 2026 15:36:18 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <ayPzWNDLhy2AXCwu@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131330.xmvgbfnxvqvr5h46@illithid>
 <ayPmMBWJ3oxe_iub@devuan>
 <20261217140148.6fzljhcww22e2b55@illithid>
 <20261217141500.dtrvfoxzfrfxrmh7@illithid>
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
	protocol="application/pgp-signature"; boundary="esk7fkuu7xbttenm"
Content-Disposition: inline
In-Reply-To: <20261217141500.dtrvfoxzfrfxrmh7@illithid>


--esk7fkuu7xbttenm
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <ayPzWNDLhy2AXCwu@devuan>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131330.xmvgbfnxvqvr5h46@illithid>
 <ayPmMBWJ3oxe_iub@devuan>
 <20261217140148.6fzljhcww22e2b55@illithid>
 <20261217141500.dtrvfoxzfrfxrmh7@illithid>
MIME-Version: 1.0
In-Reply-To: <20261217141500.dtrvfoxzfrfxrmh7@illithid>

> Date: 2026-12-17 08:15:00-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
> [self-follow-up; I was wrong]
>=20
> At 2026-12-17T08:01:50-0600, G. Branden Robinson wrote:
> > At 2026-12-17T14:41:35+0100, Alejandro Colomar wrote:
> > > > Date: 2026-12-17 07:13:30-0600
> > > > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> > > >
> > > > Drop prefixed hyphenation control escape sequences from man page
> > > > cross references; the `MR` macro ensures that man page names are not
> > > > automatically hyphenated.
> > > >=20
> > > > Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
> > >=20
> > > How about removing the \% after the migration to MR?  Or does MR not
> > > work well if \% is used?  Doing it afterwards would make sure that the
> > > pages read well at any point in history.
> >=20
> > According to the test I just ran, deferring `\%` removal causes no
> > rendering breakage at any stage in the 6-step series of sed(1) migration
> > scripts, so I reckon that's okay.
>=20
> Nope.  I'm wrong.  There was no regression but also no migration; the
> ones changed by this 1/2 patch remained unmigrated.  That's why there
> was no rendering difference.
>=20
> I can resubmit, noting that this set of man page (cross) references
> will become susceptible to automatic hyphenation.  But when they migrate
> to `MR`, they'll become protected again.
>=20
> $ grep '^-\.BR' drop-hyphenation-escapes.diff
> -.BR \%git\-bisect\-rebase (1)
> -.BR \%git\-bisect (1)
> -.BR \%git\-rebase (1)
> -.BR \%git-rebase (1).
> -.BR \%git\-bisect (1).
> -.BR \%git\-rebase (1).
> -.BR \%sched_getaffinity (2)
> -.BR \%sched_setaffinity (2)
> -.BR \%pthread_cancel (3).
> -.BR \%sigsuspend (2)
> -.BR \%assert (3),
> -.BR \%_Static_assert (),
> -.BR \%register_printf_function (3)
> -.BR \%register_printf_specifier (),
> -.BR \%register_printf_specifier ()
> -.BR \%register_printf_function (3).
> -.BR \%ldconfig (8)
> -.BR \%ldconfig (8)
> -.BR \%glob (7)
>=20
> Would that be okay?

Sure; thanks!


Cheers,
Alex

>=20
> Regards,
> Branden



--=20
<https://www.alejandro-colomar.es>

--esk7fkuu7xbttenm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsj82IACgkQ64mZXMKQ
wqlt0xAAsffV8yiAxb+6o2hmGMUrKgUVq/az8ZVQtKPH159GjEYwcm+wOita++nr
bfE0KqQ02wN6A+dbNbkiw8mJn4HipunptdKzkzhYgidhvySk/a8AQvBzcjLdtPdB
NnCeMNpohgaqTFC6mEcObJsI7ox05yCCYBcxuYm1tqq+XV5J10hTcldMixBwR+7q
/deWBSvmdI+8T9mqP26RgO3akJgnJtQExZ8/bpu8JT2+jVJXF1/Z4PkBGn+M0GiK
Tgo58OJZUCOfyKIvmOzNtAC+yI+9HwovaA7D9wNrvE2FKyXnjy8EZIPv6yBvOAh7
TC6SZCf1J7QwQH8TtcPq4Fb+YjPMZC1a3OvR8PN7h+8AbOD0SXkcNjEh0bex0ZTP
tFK/lXyptUPTmuYun7yDu6Y0lmYSYCAp/8rAfbammy5pHDmp3zPonZzd23gTsfj/
QQZjGioieNo3n7JPJHsJvyEzP96XRkMHRJQjL1+oUgSwI9TlaRD8/yIoKiBBNXt3
6Ui/afYPwr/BohATNELQMlK9JV7YdLXFfg8V18WEurI2anrvhf6dlTCY6Cib27lc
oFoncpaAyPiRM/9l2lj+gDnipSv4BLuGITE80FwzS0FUYYheidUjRqUK4un+wh+N
CixWRGROOx1QqPo/L014zYbhfm8fjtxMqqBJR3aUQ7AX+70e2v0=
=MRKu
-----END PGP SIGNATURE-----

--esk7fkuu7xbttenm--
