Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468710;
	b=CiaoKQmA8V8lijJZF+jSBWzJOGsOGg6oJcjaxWJhZQ9qqRvrgRPn/svhzjF7CQQWDnqy
	 SkIiam5RGLnwtDPiu/wB5fsIzjMxrfrEfVLJ8I99Ii1n26OeBavSWZfOae9bgpHDVzfH1
	 bk+6kfmVxze07RoYNtyghqpoD1OuZ2rGWy0z+uliIasD9CspzGMxcCQ8zsBVrg3ag6VXn
	 SeD6N6mOd7Ln0fsm0AmxjFEZvdep6HRbOul9Py8/daVVXrfkCNjHq6eMCbP3mZzn0BkdC
	 RVjy4s22/5HHYHqWlIX8GhwzxuL3GdKBY1hpS+Qvm1dfr9tOsafUu76xF6P+Kr7JjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468710;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZGf2nAeclVUM+QQsd2J8T/N5fw43OD+5NFdL5OZoHH8=;
	b=S5WT6CQ1ejqJPIOD+UHVrXcyMVUnS82NPma5gFF7ANGPA/WvSmHCEM0e9HrK26Rp1oft
	 0teEI/ZuN/HcHy+AUuHEhU9yPwT8/bwK7oMiRlpD7gz0TnG/kxpbeBzgw/jaTeduAIa81
	 LpYd5zA1dMMdyc3amzJ3AhfU25Qcy8Cw5vD/OvdrAvEQUL5gv49EvPBPLJTily6lefdvA
	 +bqhPu7tfiiD2FACszuVJfCk2fIX4DmuBcCyoWWjhxoBCtkbHB7JyakmIizchnY3GLGi7
	 QowVj6D27P0lghm4gTbOQwLxz102UHVN1H7Yr1gjW2/xFluQNbeEapkE4WM7tWmW64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mki8SGir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBF8606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mki8SGir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2F01F00936;
	Thu, 17 Dec 2026 00:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468710;
	bh=ZGf2nAeclVUM+QQsd2J8T/N5fw43OD+5NFdL5OZoHH8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mki8SGirXbLW0zlh09+KWB4aoAcHBlahO50m9Nz+rhOoH/tTztTSR7AKinrsAaTXI
	 r+Gp4+XOIbsKSH2KMSei61eOM15eUBA+TULN5TPlgZOqe7r1GerOk0/z2/C1HVtwJ0
	 nyP+22oLj+7jWhuCxq365z4j+KsytSEZ0cjOEuXQZ1CLYvvVpcCbsE1Olb4bcmpUvX
	 45YnlYKFGNbMQEh5mI4HqN4bVvqxls79MfAIllKphQbWA+2xNvC9vd8DggKUJLNkyX
	 gu8M18z006LRWqvzrZ8NV8Qha5yt9MHxSjO/ACZx6Zao39bnkVhgPDdZ1Cxye/OOqH
	 OENddhWGqV+lQ==
Date: Thu, 17 Dec 2026 01:51:47 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Michele Dionisio <michele.dionisio@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH v1 0/2] man/man7/tcp.7: Fix the 255 limits of TCP_SYNCNT
 and tcp_syn_retries
Message-ID: <ayMyDTL1pOWgR4Ew@devuan>
References: <cover.1796568595.git.michele.dionisio@gmail.com>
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
	protocol="application/pgp-signature"; boundary="3wgv4mm4qjmkjqkm"
Content-Disposition: inline
In-Reply-To: <cover.1796568595.git.michele.dionisio@gmail.com>


--3wgv4mm4qjmkjqkm
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Michele Dionisio <michele.dionisio@gmail.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH v1 0/2] man/man7/tcp.7: Fix the 255 limits of TCP_SYNCNT
 and tcp_syn_retries
Message-ID: <ayMyDTL1pOWgR4Ew@devuan>
References: <cover.1796568595.git.michele.dionisio@gmail.com>
MIME-Version: 1.0
In-Reply-To: <cover.1796568595.git.michele.dionisio@gmail.com>

Hi Michele,

> Date: 2026-12-06 16:01:09+0100
> From: Michele Dionisio <michele.dionisio@gmail.com>
>
> man/man7/tcp.7: Fix the 255 limits of TCP_SYNCNT and tcp_syn_retries
>=20
> Michele Dionisio (2):
>   man/man7/tcp.7: Fix the allowed range of TCP_SYNCNT
>   man/man7/tcp.7: Fix the maximum of tcp_syn_retries

Thanks!  I've applied both patches.


Have a lovely night!
Alex

>=20
>  man/man7/tcp.7 | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> Range-diff against v0:
> -:  ------------ > 1:  295a86837ca1 man/man7/tcp.7: Fix the allowed range=
 of TCP_SYNCNT
> -:  ------------ > 2:  906d15de0296 man/man7/tcp.7: Fix the maximum of tc=
p_syn_retries
> --=20
> 2.43.0
>=20
>=20

--=20
<https://www.alejandro-colomar.es>

--3wgv4mm4qjmkjqkm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjMiMACgkQ64mZXMKQ
wqnFfg//fxbNXtOh7bAHRlinjlhruaDo8tx08XoKAXuRW99Iv6DyApk9p3U7dHd3
OetVINw6WsfspmsWFUog3uOlm5BSATIPy3XsPsDu75piBUeApkHMJGU0+3C5Ncio
Ual4DEMH4/OuY6B7RCOg9q9Vs6EYsAm61eU2bKHGWPHlcbTDn1QsGXWfkaX02JdZ
uhwgY+HInOibGLRe17gnvyqLqRIXlrKwtiqPV6HYnUvj2EK+xZpqFyrXrrLs6YD+
uM/D3bH11ekPtKGgPGyCyLnq8QxyFPmNCWT987SenxH+YHDnrpkspOeKNmzwBwFr
az4c8TUpXR9mGptXDSeXFqQvv/bwlmik/fJo1P6rYuQf7YRl7SMgGh7eHVbjp9jA
sawHSAlCc7YTniaHZN0ze4oW3vpFzsJwQrUMM7jBGb922L/B98PsA3t1Cdxfv/54
5k9TsTfkC2hA0cYJR7lmQTmCK5xJ2gjzT5d54pxtLMuaZAtG5yh6C3+0OClgKK3r
gmHVms91BzJaS+E0biatYkj0V24AkAv4G4sfFQ5Ivvs/x+Qz9tG51zgrNoWjqCwo
e6d6CG8OCuPqCXLF8v9s+lLiowqw+F8G7eR/rVxhe5pczps1s2vc31DE6NgU+m5a
F15bzSb00p26jlhHiYB830OmJtlxV1xwYPvL8VTQGc8KxvCY7rg=
=buF+
-----END PGP SIGNATURE-----

--3wgv4mm4qjmkjqkm--
