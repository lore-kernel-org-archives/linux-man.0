Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758646;
	b=Zo+sznyAkzDGv8lXqW7D0lX9L2kQLH8R4DQGLFlcblzjPmxxM7QKZLxw+S1WIw0g0wud
	 TIRwOHV+aalUNHmVKIbIkciJSLwe/mWcbUEWx2t6hZPwlba7pTVsXjX5CL21LXrSUe88o
	 asHyEwlEtak6C1KqNjvC1rCjDJUbLLbZmt+ThTrx6BZO7nfGqLf8/3ndt3L1ftRgidxML
	 aMBKKXJ7nWGgOlud3q3LE/WnzQxrxAFunF0wwQLnilkri8ahchgpaNgd1QMIr0lUjUltx
	 Hth7l5TLEzl0zBw6t5+ahXQ5JvP6kLG+KdG9lx51JHfiMrK7MspyBKipEI1G/QKOO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XMih28A4vt5wZpmZYpCxzdx+zN8+aSX4icW6XLRoC4A=;
	b=icbVljp+uHJUs7lpImzRe79zYzFHHdYyo3woin+82wW9D9MjN0/Thjr27E9oGaeBwwHC
	 cedLGQqik7BFeMWvRs879szVOirgxSXRWRvYtGiwKdUueMUtVLfd7/ztLT9uolUQkK9+C
	 iINUtXZRzBxRDqe71PmZ1TEL/zzzfSnV80fFVFi7AIerGF32J832dMoC1zqS8NxJGdRq6
	 tRU1eGEn2nCNLv8GdTOhWqBgF0GL0bjTJSnqaaI3RwJJv2LAqPCtTaOoSM7N2l/WZ0Q3o
	 lIknMqhZZ2Nt+f0j59bffbT+CvfCjMo0OilJzey2A630Hh3ZxTQwyaSnKiTEbMa0XNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSZfsmM+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F075D606A31D
	for <linux-man@vger.kernel.org>; Tue,  8 Dec 2026 19:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSZfsmM+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6E71F0092B;
	Tue,  8 Dec 2026 19:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758645;
	bh=XMih28A4vt5wZpmZYpCxzdx+zN8+aSX4icW6XLRoC4A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RSZfsmM+xsPFFP1Er1Yk266jzaY2yNRRRYSSROfUZZFBdCFd1biX0DQzrpRqD3v0E
	 Z/ow9lUIAwYs6OKiZ5d8BA2XzSfNIiZaCCPnD/1TD+Hqzft7E0ywD2+uqG3pxit/if
	 DelX1g2dOQIwtZMuMdHIQ/rWb1EeaD9sNh1Vcvxmvh0OVzD3iMQAfruQnW7P7KWqn/
	 IAl2TC5WfSMAAJLeKXZcy/Frb9UhTLWch19ECyFKD+J6G4nQFhaWRV1h+P+/hoxENt
	 WZ4scnOf5VXKKC0Z6W6yktdOGoMmpfceXbkWV+XWK1SpCfwb4+giJgYP2SJ9si1lHN
	 7wXmf7jRgIA+w==
Date: Tue, 8 Dec 2026 20:37:22 +0100
From: Alejandro Colomar <alx@kernel.org>
To: fiizemanperez02@icloud.com
Cc: g.branden.robinson@gmail.com, Xavier.Leroy@inria.fr, carlos@redhat.com, 
	linux-man@vger.kernel.org, mschorm@redhat.com
Subject: Re: copyright year ranges and "collapse" (was: Two copyright notices
 missing in 6.20?)
Message-ID: <axhcUmL0AfhR8zin@devuan>
References: <DB79169A-2B18-40E6-89DE-2F1FD0AC7314@icloud.com>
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
	protocol="application/pgp-signature"; boundary="zrbfl6sbdptmu2g2"
Content-Disposition: inline
In-Reply-To: <DB79169A-2B18-40E6-89DE-2F1FD0AC7314@icloud.com>


--zrbfl6sbdptmu2g2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: fiizemanperez02@icloud.com
Cc: g.branden.robinson@gmail.com, Xavier.Leroy@inria.fr, carlos@redhat.com, 
	linux-man@vger.kernel.org, mschorm@redhat.com
Subject: Re: copyright year ranges and "collapse" (was: Two copyright notices
 missing in 6.20?)
Message-ID: <axhcUmL0AfhR8zin@devuan>
References: <DB79169A-2B18-40E6-89DE-2F1FD0AC7314@icloud.com>
MIME-Version: 1.0
In-Reply-To: <DB79169A-2B18-40E6-89DE-2F1FD0AC7314@icloud.com>

Hi,

> Date: 2026-12-07 07:00:33-0600
> From: fiizemanperez02@icloud.com
>
> AURA gov.puebla.mx
> Enviado desde mi iPhone

I don't see anything in your messages.  If you said anything, I'm not
receiving it.


Have a lovely night!
Alex

--=20
<https://www.alejandro-colomar.es>

--zrbfl6sbdptmu2g2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsYXHIACgkQ64mZXMKQ
wqma6Q/8CazIW3eApCnlORNLJF3i+KIUviaThbHjIClJDA6UcKRuwEYE86A4/IfM
2c6MiAF19mAT1t+8o30D77wN57gNT0Te+C2bA5SqZLp8sbaTq02NsQTuwXEzLARG
595HK63UTCy+yKZWGRZXoDwhxBVvONwrT2svWVSPDyo8bZB6DtxZ9FQMghxDni4B
NicCnmHNT6vaxBRQI++0tT5RlmQAGOl8MxeGKgkZnfEAytP0KA3BHoz4V0pmRJdy
DfEAaDjY30oQwN8IWfzt91h4cIDrT1uA+1fnFicDXFOu5FF60aMYsxGQV7AJD3ig
LwFkVidDahyG9gGKrMzQfoEHlfeuTOmYRXm8/92mg7mGODhaCzAGORS2XfMRiEYR
kPlMiQW7QEqj4H2Fo1RjA6u3NF7foEkrv5vNL3KoeAGOK4RNNfR34qMsj3WFMyW9
EG/pWWGVgEVmw9vVtGdIk57hJhxVotpZh18YEAjIXgnjS9F5bjE5x78RmQO6A4pn
94QD9ZaY6Zi+Ut1HXlKp11cMN4CpoT9WNnj0HLoOnd79wRwV43HgV6nFJ6GjVVb3
8KRNA/IE75wdvpZv1v9o3CpsIYUlLkW68ZMxp0tSvRSf/Zi4Tm4u+l636ruB9ncg
bxrxkjRhQ6N65n6xVgfs7ufmtYWyKm8HH+Zwn12cYN5zH2FUixo=
=G1wo
-----END PGP SIGNATURE-----

--zrbfl6sbdptmu2g2--
