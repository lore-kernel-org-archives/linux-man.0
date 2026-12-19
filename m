Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712772;
	b=M1PS4+pihiQ5HTBrr/58JTGNxavxYgkPa9HnAStV8ls4/mRWANymoI6ZXdz/35SZL6SR
	 Q7Ap2o80Vrcuw16KQRMv0dl57FYCDqv4jC+MHObrW+rQNr3tfvMTV+C5TSDxe415mjUdb
	 G58b/rDoxhdNmDUkyk0WpsutG5kTnhaPmG9o1/FaJGVqjiba7iBPnKZsk7bBLnRTskzs1
	 oybhav+m7Sfd+14ITGeEaq0XicYxp24RVfvt9lqYca+YBR9IklUGzJBo0zInrW+NIgWDb
	 PW6pRtbD+pQ0gaLwyEGe6NT8oNqThxAyyC+L22x9eD2oogJmzsEYbkkO44MwHSNhGoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712772;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VKnSuiIrL+A2PCRqT2/YTXq9Xc3MnLUJMAAFG8c7EKI=;
	b=qfbk5XFrafcJgjyxzbq1QUfGB9a4OgcwF/Jys/OXamTuOCixRABa1kRT54VEisX46Z3s
	 a23Q9kV7KCFBQU1vFFSYn6uF69yefydml6yyb5H5bdSs4Vukc+gbNVmqD5BOVkTuPWZ2r
	 T+pxjbJdB4qpURpKoG8roi2nW5biyNqXl+Q9bdeYEHtBjc7jc9rKqz3W+1yIaEjD1v5yc
	 UCgQPi9GIj/F7jR0dYp/6opDwVvhkWdNuPAcwLy+OJmeE0phn7Kx+u+3B8/BzD5u4Mf64
	 8/rqBLaF9F9oB9BD64p5wyYi5X9l6vsMhmnKHfFrXY0qdiCdVeFufVqbLvWr1xCNMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTWoukpq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50086606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTWoukpq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30D931F000DB;
	Sat, 19 Dec 2026 20:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712772;
	bh=VKnSuiIrL+A2PCRqT2/YTXq9Xc3MnLUJMAAFG8c7EKI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MTWoukpqbpVxtTlr29A35sgeTBaVbI1ptPIC56HGv2d6C/4ALJUcFbLVJQL0dAkEt
	 y7IGSuZooWovptnbsvrw3YSG7apQ8xZYcNF52kNPX29Ke/f68Vu8if27VXn1eZemaU
	 HVrYjgBpXFMuwqHLZFvLD0IxFNaBgQQH/zrTYnR4vDZCw4CzILcXEui0ftOn4WhXDY
	 wXQvlltKi9I56a/Gz66kXrjh0mcko/CUiDx8CuDPDgdz31Wjvej+1SD814HFQhQHL7
	 bqSfPHRfVvlvxri3p9REwx3AmdzvLdG+jv+F7oSo0j7nKtXYUvionVnNNfn0pIGJZr
	 5+76TGH4ZbsTg==
Date: Sat, 19 Dec 2026 21:39:29 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ioctl_fat.2
Message-ID: <aybrO4Fay0TQhx0K@devuan>
References: <awricuT_Wyto4DQf@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="5r4tij6c3bo3o7jd"
Content-Disposition: inline
In-Reply-To: <awricuT_Wyto4DQf@meinfjell.helgefjelltest.de>


--5r4tij6c3bo3o7jd
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page ioctl_fat.2
Message-ID: <aybrO4Fay0TQhx0K@devuan>
References: <awricuT_Wyto4DQf@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <awricuT_Wyto4DQf@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-11-28 14:17:22+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Without further ado, the following was found:
>=20
> Issue:    Colon at the end instead of fullstop?

I don't mind too much; both are valid (I think).  We don't have much
consistency about this, I think.


Cheers,
Alex

>=20
> "The B<ioctl>(2)  system call can be used to read and write metadata of F=
AT "
> "filesystems that are not accessible using other system calls.  The follo=
wing "
> "I<op> values are available."
>=20

--=20
<https://www.alejandro-colomar.es>

--5r4tij6c3bo3o7jd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm64AACgkQ64mZXMKQ
wqkYEA//XFn/89sxi0aHQD6lnORtwi1roBVXBM45hyhFbEZugoXbzfCiv3E0iVpj
qRlKk5yEbGffknIcIa2HdqGY0R5uqFBAbkYna5D/7GUq3b4+kp+SaX3mTyDn0RC0
0izCP9lbHnw+sC9crfNlpya7xe0v0JxPU/WqxJehn39TRM2oDU+AC3hRUVJ+As8I
awjsglGErsS9e7wHg8Y9zgwIeLU75SP5g3QNpTG/T1Kkru2Y3lPrdvCeyVZC0Hjh
4DGlkMWSStpjdK+QllbCIUVAd81UAN9SRLNXe7TH0OmsW+74vT06omIUjWibz6uq
11/7wQRMn+UVFnie3VdxUeGc8I2rzY3UuZu6cxy0erZJvIYrsv+PpISLgzLErbOm
knIu9pUzgiKRKTmKaMPNYnGeGqjbUUlzuZe02j69WOrxDaGy12xZTTgHBOvtUhsh
s1+AFew3SrmUQbifQlserQz19igqeDAx8ppUBypXKyogEsX5N9MnWxXXFSTF7S2N
CFpQEGp5eMQMdoyDMcndvy/qXd8398jjRuA3SosHBxbiyqF0AHG0cwpphKqoqr1T
Xv/3JaK3BgKAj5bYQWGMkldtXE5FX+P15nI39A7Gv+bM5UgXj0wkbv1O3cXt+HCB
pGkWa0inQik8UohMo4or2Z/xQqTGLm1R9P/r8iWcFrvcXHvTc3w=
=wqYD
-----END PGP SIGNATURE-----

--5r4tij6c3bo3o7jd--
