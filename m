Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712430;
	b=FeXFnRg9/xhQmxly2IH9yaIh5VRs/rJ7slvZNhELa4/3CsoxcvCU4aZ5TqfdBQYhL5BA
	 PdvzvhJBfYJvKTwXQ4P18EQ+vU6IcFToCtKtxsqWtkIDFqrQwQvjAIIi7Qs8K0p5I8wsV
	 UWv41LanQFYvFqmf9WAIMjnaUcomxJYjf1Dx+PYGpBSI6MkpyyB82SOq5+NGs1K/uxkVc
	 RJ93xjiK4+6tHTnrm7CzIzANH0Hz3Ib0EnTPYk6EddknjKmuz6oL0uISAV+BSJJWuHIIC
	 VgDw6Nx8uUXUaVtmojYGdM7vRyNlFhhbl+PO/LvurTvHMr0PI8ncqkkXHcxUYq1Fazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712430;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bOxFLF3GqQfpgQCLD7GN32LuBtk+F8wRdsnvQz6a5Wk=;
	b=d510tdQ7/5r6L79f+2QkgUKqLlAOgS1keumHQPIXfspaGFk2acjEX+naqqFVBgbSs4Sb
	 rp8u8LIk1seiBvYpiSH66T9+3Dl2iJQVTi7MUa/PGg8ruG0/m5QbKXJk4+9PpcTMZ4eZE
	 tfD8D9x5lqyvEbg0r4/JaBffTrot13ZetS1306HnovfnUVYW04PFOOQwmApkoB8owgbuH
	 rDGYbqlCS/SJkbrB7mef+zO9H/4IwT4nIGtSNQ4lVVvGgMRx8M/wnTx3Dgj5Ph5iMOz7Q
	 Wv26Cfkm89c6l8UjUUi93SDF2qaFssFo3AwpYH0Snk46O3YBu2tIheUk5U9lt5oVlUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8HLww+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A52606A32F
	for <linux-man@vger.kernel.org>; Sat, 19 Dec 2026 20:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8HLww+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FAAF1F000D9;
	Sat, 19 Dec 2026 20:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712429;
	bh=bOxFLF3GqQfpgQCLD7GN32LuBtk+F8wRdsnvQz6a5Wk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d8HLww+alpXg3vMvdIzeRd6ALKJbpO+vDR7pN+Rokjf+CJoTtCMAoxv7PXTRsPUc1
	 XN7GPosR8u6zNWRhYyIQYMRUkldtW9xptp5vQ5jmWpfPTks/5xScfNm57nqcRE2W0+
	 m7TrvtyP2AsBPDlsCAiLVGNf+qVb8FOxGb0jF5bFhjmX+jUnrkHEAa74t747yURcGL
	 2dd+2a/vhIawAttAzmP69V9vMzQcBmbGmwk38uE3Anb2m2mwTAXgIoIdCz/MQA+DDV
	 /wEInF9FlE49soNboKgysXRMRPLO7fjbyj6J+26OUyAdTW0PX9Uoe/FY2raYXwr7l8
	 Txap4WMakT4rw==
Date: Sat, 19 Dec 2026 21:33:46 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page fclose.3
Message-ID: <aybphvtt4sW6PGYs@devuan>
References: <awricU6E_acJaqio@meinfjell.helgefjelltest.de>
 <ayboiqHZRRo05bFu@devuan>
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
	protocol="application/pgp-signature"; boundary="h2bnisjzeyi7nx2t"
Content-Disposition: inline
In-Reply-To: <ayboiqHZRRo05bFu@devuan>


--h2bnisjzeyi7nx2t
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Helge Kreutzmann <debian@helgefjell.de>
Cc: alx@kernel.org, mario.blaettermann@gmail.com, 
	linux-man@vger.kernel.org
Subject: Re: Issue in man page fclose.3
Message-ID: <aybphvtt4sW6PGYs@devuan>
References: <awricU6E_acJaqio@meinfjell.helgefjelltest.de>
 <ayboiqHZRRo05bFu@devuan>
MIME-Version: 1.0
In-Reply-To: <ayboiqHZRRo05bFu@devuan>

> Date: 2026-12-19 21:28:53+0100
> From: Alejandro Colomar <alx+linux-man@kernel.org>
>
> Hi Helge,
>=20
> > Date: 2026-11-28 14:17:21+0000
> > From: Helge Kreutzmann <debian@helgefjell.de>
> >
> > Without further ado, the following was found:
> >=20
> > Issue:    behaviour =E2=86=92 behavior  (according man-pages(7) america=
n English is used)
>=20
> That page is generated from the Linux kernel source code.

Oops, I was confused.  I thought you were talking about the use of
'behaviour' in bpf-helpers(3), since it's the only one currently
existing in the manual pages.

	$ git grep -i behaviour man
	man/man7/bpf-helpers.7:the helper\(aqs existing behaviour, so a frag\-need=
ed result

The use in close(2) was fixed

>=20
> 	$ cat CONTRIBUTING.d/external_pages;
> 	Name
> 	       External pages - pages imported or generated from other projects
>=20
> 	Description
> 	       A few pages come from external sources.  Fixes to the pages
> 	       should really go to the upstream source.
>=20
> 	       tzfile(5), tzselect(8), zdump(8), and zic(8) come from the tz
> 	       project <https://www.iana.org/time-zones>.
>=20
> 	       bpf-helpers(7) is autogenerated from the Linux kernel sources
> 	       using scripts.  See man-pages commits 53666f6c3 and 19c7f7839 for
> 	       details.
>=20
> 	See also
> 	       CONTRIBUTING
> 	       CONTRIBUTING.d/*
>=20
> And the Linux kernel seems quite inconsistent in that, so I don't think
> we can fix this easily.  I could send them a patch for that specific
> occurence...
>=20
> 	alx@devuan:~/src/linux/linux/master$ git grep -i behavior | wc -l;
> 	4311
> 	alx@devuan:~/src/linux/linux/master$ git grep -i behaviour | wc -l;
> 	1897
>=20
>=20
> Cheers,
> Alex
>=20
> > "The behaviour of B<fclose>()  is undefined if the I<stream> parameter =
is an "
> > "illegal pointer, or is a descriptor already passed to a previous invoc=
ation "
> > "of B<fclose>()."

I don't see this text in the project, and it has never existed, so
I suspect it's Debian-specific text.


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--h2bnisjzeyi7nx2t
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsm6ioACgkQ64mZXMKQ
wqm3+w//QE0szlfoc3W8I+LUHLWaOcT0YRJ+NUu13hlWPVZXRHAnijJAiPlNFLqd
Zqv3K9MO99ACEYcRJeZMJNqCFLlyh/6/2mKtDevZip+UmEMgZutEMGv/0qmoCcab
JRdvH9YbLOofraBeTy+suM9BMrfwwexT1dS1TLFbUK4Yx1BhKWWaX6i1iJpAeUSq
+HJlyQtTdCSgK6A0QathoTXaj0k8cuJboJ8OqpMF1MVIRgGvJYnlTkVA7v0Kdmvo
nHDW+q+3T8PGAxFPjTzf3KqVJQAvY4lJM4ORvePzL0qAa44WF0yV3IuRldfJ4kIc
oP1+WGjcAj6+k3YDJAe20+M2x2jtJggx6aSgB24Gk6ydQaxLj9rNPSlgNPq/KYTS
9Bmbbda4RJ8T/2qDc1D5lwHQ3+ERY3bEZp8F2zBK6q1nzxg0wZRGUFNb+YMv3563
vLrWtPdfRxz1V8Licb12O7xwRn7xWSeQtDp9D/W2Y7J3ZvV36U/T1CnTEEqulmWu
HkH5i50UX32mshrPXNrkHArYzLfeE1nolY70NHssR/+LTAgUWcbWACkThM59PhxG
etZghE/+n0j2Mqjw8H4T1Mhc3DdCMTKgYaofmhojb0Os1MxGOfQybxHZYK29wBX5
AK7sZeAx30iBwZlo5ocNDmYGQUHlr7sxn3YUqv7/csWZE3XlRjQ=
=xfA7
-----END PGP SIGNATURE-----

--h2bnisjzeyi7nx2t--
