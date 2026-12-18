Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631473;
	b=dzJxkZYTy7wozD8SCQ1hHa0ntnn7WEqfJBykVyulFDrCAa7zW7Src2nZbn37OoJwqXRO
	 ocO2oyiPjqYVWyifZFjAyPB/K3i7UkC7UCcjNuA7Lc6aE9QrY35/beazJ20ZBlWK2Dwv6
	 ku/u+H2Aq3/cUTIPF6YhL82FMRhLJNWIb36BKQ5gphpx8eG5u6/cm8G76FzoefUZ1dTZo
	 AdOBzjbBZz2WJGD7EG8KrcBQs58rZ7f5/mT4eQZo2a8xu4UQrgnd7nuwgJz5BU9ID14Bb
	 07tQM8LNh0tIHV4hgDY6B52EFcTfrYe7xGYEj+Ih+pptNO6EfleXTdTYEVXjksrd/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631473;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fwsRZVx52BT9O3K0gU35DlrEmDtd/fNA97ik1vr7vn8=;
	b=fXGxXix+wXxq3BZ028Hoq0ZjZRp9L056N5Xk7j2wUBhSSYhwaok5xvRTgEWim+53sPlw
	 ESUtBlsIUPa92yJJhKsweFNBKXvnRpm+uPkYfRRAW7pfSn1YtLnbVy3vK+o1lOE/a8b/R
	 iP42vv/vwqctIBMss44r47ygHA7NmBgl7ixqQ5TSd/qX4AqSA4eefY4YyISfcrhnmQ71H
	 Gaqp9qMw4sXahg3OfnyAH5a/zfqWC7pzQBk6xk3f3iNjQ9f8G3YbYoWHx+YKgvEt+pcBl
	 99TimgozsYX/kKHbIdTRWmeL+SyUuvHeX09K+Ubl4FqhJsRlnG5vVvFU9pXkuh9EtTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZwqCJPp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7154B606A32D
	for <linux-man@vger.kernel.org>; Fri, 18 Dec 2026 22:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZwqCJPp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523A61F000D9;
	Fri, 18 Dec 2026 22:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631473;
	bh=fwsRZVx52BT9O3K0gU35DlrEmDtd/fNA97ik1vr7vn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TZwqCJPpGnK5PYtg4CSeX6VQp9V87Y2GO0EyQ/LCBU7KH5Vzy3L2jKVoOtPDlip5V
	 z2zoGe+sS+cYlpjt0bpemcOhtEDFYz7khPef28TmbPVhtgOA9Fk4bQL/rvBmGjfmjd
	 y8V7QUZSxiD+XCh+/6O852S7sXDIgr7hJONNc+6A997Hqj9R+JNx7JQ4DQOYHPoa4j
	 L8y5jE4XyNMEIjEkbgXek3DZGFwPWQTqIfpqforzEIxS2a7gu0eZbpjcAfyGD7TKXT
	 AqUXrPLd1qGjPwL1ZssQuJJSnDSrGdJdh/ifx+R4zUwc1peJ02balUA0n6Lf+q4CGk
	 NWA2btXZQRdAQ==
Date: Fri, 18 Dec 2026 23:04:30 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayWs4XKDG91eBVXr@devuan>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
 <ayNLCRP7bs6j_5_7@devuan>
 <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>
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
	protocol="application/pgp-signature"; boundary="a4xw76ncptrpu5hy"
Content-Disposition: inline
In-Reply-To: <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>


--a4xw76ncptrpu5hy
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page printf.h.3head
Message-ID: <ayWs4XKDG91eBVXr@devuan>
References: <awridPFLGV_tpbc3@meinfjell.helgefjelltest.de>
 <ayNLCRP7bs6j_5_7@devuan>
 <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>
MIME-Version: 1.0
In-Reply-To: <ayQKkT55JUD66cmw@meinfjell.helgefjelltest.de>

Hi Helge,

> Date: 2026-12-17 16:15:13+0000
> From: Helge Kreutzmann <debian@helgefjell.de>
>
> Hello Alex,
> Am Thu, Dec 17, 2026 at 03:38:35AM +0100 schrieb Alejandro Colomar:
> > Hi Helge,
> >=20
> > > Date: 2026-11-28 14:17:24+0000
> > > From: Helge Kreutzmann <debian@helgefjell.de>
> > >
> > > Without further ado, the following was found:
> > >=20
> > > Issue:    Is it possible to split the Code into separte parts?
> > >           Would help (translation) maintenance.
> >=20
> > If you clarify how you would separate it, yeah, we can do it.
>=20
> Some years ago, long code listings were several paragraphs in our po
> files, I'm not sure how this was realised in groff, though.

I would like to understand how we can help you.

For example, here's how we write the code for one of the functions in
that file (I've indented it with an extra tab for the email):

	static ssize_t
	b_print_number(FILE *stream, const struct printf_info *info,
		       const char bin[UINTMAX_WIDTH],
		       size_t min_len, size_t bin_len)
	{
	    ssize_t  len;
	\&
	    len =3D 0;
	\&
	    /* Print leading zeros to fill precision */
	    for (size_t i =3D bin_len \- 1; i > min_len \- 1; i\-\-) {
		if (fputc(\[aq]0\[aq], stream) =3D=3D EOF)
		    return EOF;
		len++;
	\&
		if (!info\->group || (i % 4))
		    continue;
		if (fputc(GROUP_SEP, stream) =3D=3D EOF)
		    return EOF;
		len++;
	    }
	\&
	    /* Print number */
	    for (size_t i =3D min_len \- 1; i < min_len; i\-\-) {
		if (fputc(bin[i], stream) =3D=3D EOF)
		    return EOF;
		len++;
	\&
		if (!info\->group || (i % 4) || !i)
		    continue;
		if (fputc(GROUP_SEP, stream) =3D=3D EOF)
		    return EOF;
		len++;
	    }
	\&
	    return len;
	}

I suspect you want to translate the comments /*...*/.

If you clarify how we could improve something to you, we could imrpove
it.

> I perfectly understand if this is low priority.

I wouldn't say it's low priority.  If you can clarify it for me, I can
work on it.  I'm just unsure of how I can improve this.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--a4xw76ncptrpu5hy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslre4ACgkQ64mZXMKQ
wqkIzA/8Dk9lgJ05S2riahkuWXO+1OhiPN0EQs0faq0GelAr+SBm2Xtc0iBxS3gq
+zGQFK2eBBZc88qzWJP0AkwCGBU63/rvlopch/zev+6L9qDW6ehuNo5g5NuDSmi9
nxgxOiDQh8uZYAf8dA+9aSBxEiKCTAcxKhdLzw3HmMz+2fT3KsnMHVn8uwJNX7c/
joJBoXbdExjZHy617JqiMiC76R9WiJuqwcEPRr9iqnl4Ks6L02Xw9mOZAt9pxbOW
HUX8kztbdq7Wf5ywzrxyVDPaCSnG4locXBJYdwZvcq3yaemSsH9c22f/zJyzgyly
WLvECKdItkBu9xknFJArrjIJ81eUKeQR2seMrdl/Ur8ob0503ZqXIWIbdC0bXwkr
dxlnURULRSlyj9eoL5SnlvS4zAZgE+iISwBBrR6XcgB5HluexBuLoNKAROj+/5Uo
PfWdYV7NAnQ8Ixt8droq/eo8UlIC8RcHMwytneZN/qw/HKCBNJpOYxoKNx3wFRdS
3c50Tg9nLEpvBZ43C0blpsbGOAuPXJ18vxgu/pZLN11bmocsRKpYiE7hOPJfXJ8Z
8doMY1+jvcmSA8Sbl8wxjvNcNfufKtkM+w/16Q8PmKb+yjDMwhHwIa9HQYX2p1bD
ywVOObYv//Jmum6jU7UOWv+UaRkS2XbEcyBerNvk1khEZoakipY=
=5ySP
-----END PGP SIGNATURE-----

--a4xw76ncptrpu5hy--
