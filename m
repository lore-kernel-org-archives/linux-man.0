Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976268;
	b=4YZMq5PloNkkp9izieCNuAyL9GXboaWl9G7c+taz+n1taaPV33XNQYCEFR2BcDh0xaoE
	 LpeRJgXzdnrkH1/3bqhXw89i+eBjiSuT/B2hg3r93r7gPo/usr8CjP24P4JZqiygaLFbA
	 jjsB/zYcy0xO1NAu7wrulr4G0Es8ldPrLuOnDwIFqIktk2t1LSyZfrLK416pE711td87n
	 +MzE5fzJ3ouIpUHFU1MKtlNa9WxsrNm6wwBo1hYCXYQ4Rpu3WX/EufgWZoql6CEW/GYDR
	 eaaMMCTR24VRmX6vIoua0Nxwf2aDEnXUCYrM1XufClJ1GN62FbcW2OWdJZNyMtgxp/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976268;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bi+nmahpmpUVZ1JaVCaUIIyPxavGlDRMThevs6pTZCk=;
	b=a3CAoWZpGZYbCZjlry30fBO2ud5hEft1U884k+HoJWSVsVURGypQ/nzoR585po9jbA7D
	 hCffYRr667gLXIrRxMRtflnsBwJBRZdRDqsKSmIrlq4KfoSUJH+jdVi2AQSlbYEmOkpkl
	 d31FakRSfSvUaZx5kk85k4VyXUXQUSXP06pzkNwz62pzGSJ8qIdepZf4sbdBl/lUlpdIn
	 +6hRKhv8g7bCwf0mM9tq8C9RZDSTtHW0dAQD0woMyv/oJCAuX7s8TRMmm2uejrPvdpSPq
	 Nth5KV9iJ8tHMArWoQJOHHnzS+MRmDtOze1ReTbVHKsRXopHUr5f5OefoZrIMxm92Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vov4LMfN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE89A606A31A
	for <linux-man@vger.kernel.org>; Tue, 22 Dec 2026 21:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vov4LMfN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D031F000D9;
	Tue, 22 Dec 2026 21:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976268;
	bh=Bi+nmahpmpUVZ1JaVCaUIIyPxavGlDRMThevs6pTZCk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vov4LMfN2EUxTPA10tlVOS5eHgcrmoWCVSl7BgS5TIt26AycgoUcDibqo4V4tj6KZ
	 RAhMj9ghO7wzfppZd9nDhLBKZ6pI902dKPdhCDyYczj284ZG3/eo8LijsDox3asCi0
	 /XnvjBrCclGTXDiBZP98xwgg07+jiYVc6LEULZ+HkpSbXfYL1ktN5cfCU7bD7KW8xq
	 sOCgcKwAxdXSdXFXrZmUFuHkO6Bv0Pt7JTmJrC7VmvUUuLkcGni8ZpWCYfT49qoA8E
	 89FDv0udXQqMekxv3P61c5/mOYTdQHSGUDnDzrG3OmXWv4GEhgGSW0lvPWSDH0TPHx
	 1ojJewoLY7Hgg==
Date: Tue, 22 Dec 2026 22:51:05 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org, 
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org, groff@gnu.org
Subject: Re: code literals, parameters and command-line styling in man(7)
 (was: Issue in man page feature_test_macros.7)
Message-ID: <ayrvfodA8t2ZipPC@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
 <aym_NHBwmskZw_A6@devuan>
 <20261222185823.7zbqzfk7flzaxrik@illithid>
 <ayrmQkxT2uSpQfgp@devuan>
 <20261222213540.y2hkqyfpj5m6tiko@illithid>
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
	protocol="application/pgp-signature"; boundary="oxg7dpx7irhxdlhn"
Content-Disposition: inline
In-Reply-To: <20261222213540.y2hkqyfpj5m6tiko@illithid>


--oxg7dpx7irhxdlhn
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: "G. Branden Robinson" <g.branden.robinson@gmail.com>
Cc: Helge Kreutzmann <debian@helgefjell.de>, alx@kernel.org, 
	mario.blaettermann@gmail.com, linux-man@vger.kernel.org, groff@gnu.org
Subject: Re: code literals, parameters and command-line styling in man(7)
 (was: Issue in man page feature_test_macros.7)
Message-ID: <ayrvfodA8t2ZipPC@devuan>
References: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
 <aybEKUoDhzo_2Pj5@devuan>
 <aydg0xy0b4pozxKt@meinfjell.helgefjelltest.de>
 <aym_NHBwmskZw_A6@devuan>
 <20261222185823.7zbqzfk7flzaxrik@illithid>
 <ayrmQkxT2uSpQfgp@devuan>
 <20261222213540.y2hkqyfpj5m6tiko@illithid>
MIME-Version: 1.0
In-Reply-To: <20261222213540.y2hkqyfpj5m6tiko@illithid>

Hi Branden,

> Date: 2026-12-22 15:35:40-0600
> From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
>
[...]
> > If we consider --onto=3Dorigin/master to go in bold because it's all
> > literal, where do we draw the line between that and a full command
> > being considered as code and thus go in italics?  Is the difference
> > the command itself?  I find it more consistent to differentiate
> > between mention and use.
>=20
> You're not wrong, but, at least on terminals,  we face an insurmountable
> pigeonhole problem--if we restrict ourselves to font style selection as
> a semantic indicator.
>=20
> groff_man(7):
>    Font style macros
>      The man macro package is limited in its font styling options,
>      offering only bold (B), italic (I), and roman.  Italic text may
>      instead render underscored on terminals.
>=20
> Consider the following combinatorial chart.
>=20
> 	literal	parametric
> use	1	2
> mention 3	4
>=20
> Now consider a fifth variety of language, "other", for ordinary prose
> like the following.
>=20
> Reads and writes may be intermixed on read/write streams in any order.
>=20
> Thus you have 5 kinds of text you want to distinguish, and only 3 faces
> with which to represent them.  (4 if you use a GNU troff extension, the
> font `BI`, which lacks macro support.)
>=20
> I don't think this problem is solvable on Unix terminal emulators in
> general.  We must instead decide what compromise our style guides are to
> recommend, and cope with multiple pigeons nesting in some holes.

I think a reasonable compromise would be to use italics for uses of
options, including parametric ones (since it's often obvious from the
context what is parametric, and also they're rarely parametric), and
carefully and tastefully use exceptions where italics might remain
ambiguous, possibly using bold/italics or italics/roman.

But in general, I prefer using mention/use as the distinction, with uses
going fully in italics, as the default.


Cheers,
Alex

>=20
> Regards,
> Branden



--=20
<https://www.alejandro-colomar.es>

--oxg7dpx7irhxdlhn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsq8MIACgkQ64mZXMKQ
wqn10A/6AiElZEA9uuA/A/VwZ7OAu86y+HqKBW3eHPuinYXl27LQVkF+o05c28Rc
LxvKvQZUEWcxBpfHaLPZK82RNEjwrfoiABfbMypCzE0F/w5r3VmjQ/E7WGdFah16
E33esUqf8yf8lcKRLvtrodfMoqJ1C5iJiPZzAcE4GuegJITO4qlzZ1U6PGheaQyj
+820GW2kGlBE8GsZcypFbM8Tz5JQ8wSyRZHyM606I/jdcOxjv7FGvFW6VBti50oM
lcWCspAKZzV6zNOhSoaA7wENYNFKS4JRB5i0It5N1g5v5TCPGkp1bQwwdaD42GIf
POkl/IGi9b03RpV9FT0J4ITm4wKy6vw7z7BQwuTFH3TfA0pl2VFtdce988C68tiW
IslhxurFCgwcBZPkdWLx7U6FLxet5pY2Bz+3kst167oUNHUB7hJiHywHhDEc5MrU
3e1aFKEXRDuasa7mFAnNoioedCSPs56H3JaWQ77dgjriNe238CUBUW8ywZQy7Q7A
rr9wmQg7FTa6HSVicdQ2Mx35hWx690vPH+HgUqmI8n6YjrQe/8/mUpbhYrNApI/F
Nh2UpY+jELjz1OzHSSbAJNLbsMYt235/739t8VWzRosho9W0Bjdab3JGBJyNAOsB
9zbAlo5REGYLU7dlQllEsGBXd7XIb22wbuaKn8CmzdF4B+7t1X4=
=oBoy
-----END PGP SIGNATURE-----

--oxg7dpx7irhxdlhn--
