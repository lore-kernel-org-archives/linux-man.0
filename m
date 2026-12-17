Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467324;
	b=vRTTNh/m1px1hkTSTlPunRrlx7m2VGuD02DGH/1WT4exr/bt9kJFzMyRzjIkDynqu5Ni
	 mIsjQa3Baq2YyGQ+mAn2SQyPdVav3HQVezaG9Ha2bUfsMa1MH3iSlVXDMANG5abc/Uwm5
	 QqmJxpWurBMnMymr7j07CIWMl+QhYUkitG6uYyMl8gFeo+uDaXcU+K5qjzaBbeOrD2tWC
	 mVsLOEYIOR18pnxK6JOkBR5+qoM1XWyj85FZborrJL7q9IXUQfnEc1MjibrBEhVHv0zu7
	 fR/RCqHFSvWd4AQ1luTE1rZpG8X1u3Jg/r5Nx3ZOQY2VA6wG4uPP5kXZ3dKgk/MlvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467324;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nLk7L8Up1k5WeOv/D1sh0Wde/VKKZZRl3jAM1Ufo5sM=;
	b=lHw6N8AqiRerb5GceD3qKjIEWX4T/5oGZ2UR6ji983GAwLFJzWmRpSdFVjkGGafMKB7t
	 3nh29RbQ6e3sDcRrIwmtWb0BVLtyystLc+OEhtH33mmybkIyMce9vcs+mdWn6k2Au72Or
	 gOJyTL8TOOPtswGTby6tpT0v5JBlWZqeb6K+hrG5u9kED6lhjRTVuwFQUZzYhnsHk6XpK
	 05DjbACVRA7S2OKvCRal2qAV+1OvFse6pC2Ra+Asmf9sQQS8Qmpd9U3MxjDkQTmTnYGuj
	 7gDLADLtSuWuDGbAKQvoKv8CYnRV+1QPZLPlrM2p9FNCWlVqLDNCe04HqV7ib6sPbrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXng8U3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA86606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XXng8U3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27ED41F00936;
	Thu, 17 Dec 2026 00:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467324;
	bh=nLk7L8Up1k5WeOv/D1sh0Wde/VKKZZRl3jAM1Ufo5sM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XXng8U3g2fGZ/rgRFzCWjCINFxQImP6ss9PyYoh4qIc+8nFc/8o/ARF1EEkgKEtaF
	 6ryO2/0yDmOp3wrP3Y7bn4a36Gy7YkotHru/N7/GiLRNZTgVfDG0DsWLfAc4jUTf9c
	 vZXjC/gzuX4Y2YDkwXn9ClK0g/Kfjh/i2EElcdlW7VBMPcB7+xTchavTynWIpTHyZs
	 tX9w0v2L0mWnh0qdbHmcKSRIeiuTaOCfbLk3PnBduDfGc0gFkh5PGoiKwxE/fA7qQD
	 HU2XcDWGm8XqOdK45xWECWEv8KrEHEfs8MvVhmoMOjGdd59zb9hELHGKAVqtZqkqlw
	 8cqZg9QXLLJgg==
Date: Thu, 17 Dec 2026 01:28:41 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>, 
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v3 4/5] man/man7/unix.7: Document SO_PASSRIGHTS
Message-ID: <ayMsrQU-pgrNSRSI@devuan>
References: <20261120161202.27163-1-gnoack3000@gmail.com>
 <20261120161202.27163-5-gnoack3000@gmail.com>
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
	protocol="application/pgp-signature"; boundary="3uwts4k4tshj5qla"
Content-Disposition: inline
In-Reply-To: <20261120161202.27163-5-gnoack3000@gmail.com>


--3uwts4k4tshj5qla
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>, 
	Willem de Bruijn <willemb@google.com>
Subject: Re: [PATCH v3 4/5] man/man7/unix.7: Document SO_PASSRIGHTS
Message-ID: <ayMsrQU-pgrNSRSI@devuan>
References: <20261120161202.27163-1-gnoack3000@gmail.com>
 <20261120161202.27163-5-gnoack3000@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261120161202.27163-5-gnoack3000@gmail.com>

> Date: 2026-11-20 17:12:01+0100
> From: G=C3=BCnther Noack <gnoack3000@gmail.com>
>
> SO_PASSRIGHTS was added in linux.git 77cbe1a6d873 (2025-05-23;
> "af_unix: Introduce SO_PASSRIGHTS."), in Linux 6.16.  It lets a
> receiver refuse file descriptors passed with SCM_RIGHTS, so that an
> untrusted peer cannot leave it with file descriptors whose final
> close() blocks for a long time (for example, a file on a hung NFS
> mount or a FUSE-controlled file).
>=20
> The option is enabled by default (unix_create1()).  When the receiving
> socket has it disabled, unix_dgram_sendmsg(), unix_stream_sendmsg(),
> and queue_oob() fail with EPERM if the message carries file
> descriptors.  The check happens at send time, so messages that are
> already queued are unaffected.
>=20
> Also add the new EPERM case to ERRORS.
>=20
> Link: [1] <https://uapi-group.org/kernel-features/#disabling-reception-of=
-scm_rights-for-af_unix-sockets>
> Link: [2] <https://lore.kernel.org/all/20250519205820.66184-1-kuniyu@amaz=
on.com/>
> Cc: Kuniyuki Iwashima <kuniyu@google.com>
> Cc: Willem de Bruijn <willemb@google.com>
> Assisted-by: LLM
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>
> ---

Patch applied; thanks!


Cheers,
Alex

>  man/man7/unix.7 | 37 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 37 insertions(+)
>=20
> diff --git a/man/man7/unix.7 b/man/man7/unix.7
> index 22fd3b3c6738..0f014fcb1c40 100644
> --- a/man/man7/unix.7
> +++ b/man/man7/unix.7
> @@ -337,6 +337,35 @@ .SS Socket options
>  .BR getsockopt (2)
>  is an integer boolean flag.
>  .TP
> +.BR SO_PASSRIGHTS " (since Linux 6.16)"
> +.\" commit 77cbe1a6d8730a07f99f9263c2d5f2304cf5e830
> +This socket option controls whether the socket accepts
> +file descriptors from its peers in
> +.B SCM_RIGHTS
> +ancillary messages (see below).
> +It is enabled by default.
> +When it is disabled,
> +.BR sendmsg (2)
> +calls that pass file descriptors to this socket
> +fail with the error
> +.BR EPERM .
> +The option is checked when the message is sent;
> +disabling it does not affect messages
> +that are already queued on the socket.
> +.IP
> +Processes that do not expect to receive file descriptors
> +can disable this option.
> +Once the file descriptors have been passed,
> +closing them is the responsibility of the receiving process,
> +and this may block for a long time,
> +for example for a file on an unresponsive network file system.
> +.IP
> +The value given as an argument to
> +.BR setsockopt (2)
> +and returned as the result of
> +.BR getsockopt (2)
> +is an integer boolean flag.
> +.TP
>  .B SO_PASSSEC
>  Enables receiving of the security context of the peer socket
>  in an ancillary message of type
> @@ -874,6 +903,14 @@ .SH ERRORS
>  specified a datagram socket as the remote address,
>  but that socket is connected to a different socket.
>  .TP
> +.B EPERM
> +The sender passed file descriptors in an
> +.B SCM_RIGHTS
> +ancillary message,
> +but the receiving socket has the
> +.B SO_PASSRIGHTS
> +option disabled.
> +.TP
>  .B EPIPE
>  Remote socket was closed on a stream socket.
>  If enabled, a
> --=20
> 2.56.1
>=20

--=20
<https://www.alejandro-colomar.es>

--3uwts4k4tshj5qla
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjLLgACgkQ64mZXMKQ
wqkOqw//dL8c7NU9tQwPiMOxS2/AQ0BKnCI5ohseN14LgCXVF2PhwQ9kW4h4C7f2
8RMOOaM7K8LXFEViyBEvLFIVTGgVzkkGv6/wZrZCICq0Bos8YGOJwHy04FcWy0kc
Ecg2DoKjUi5rK0ahpBOKUNgFtj5VrPpkS4ZasNybAmLvB+xxlHItFxzykQnFn8yT
dfY4T18xtc0j3kLodjOcMbLPlF8l8tcbDW7/vjfJ9WKnGj6FT7f50kKJPbgrg2jr
VC53yPXoQRkMG5p9vXlbSkTm4vV+MMEc1RlPlFVOWs9az2nnqsdIZl8joRiKHkZB
6AmLKdCXYa/hC5oMbvBOIFPP5Vsy/Y6dr65juXkm5UqRCY4Vv2UyXqogQNpKfoaj
Ko/eYPe8s8A6+o8bU9r7Di1lw2BWLdgnZ1Zcu3bCzj8c28GL09NORwRvAgfVfksf
ZNvhh234RwULh0N03TNG9FUpMUADv96xilfJsq+1WAy1QjAVg25o5rQaLbM5A7W+
c3iJCU87ybg6TM9Q4byVSujitfAtut8of5Xq0X7Tmf6TnMMGpkBq3kUxRtTFCH4J
BUx1m+7J5Qs6IcR94XfyqynVr/gBUdpQ08IuKaUlnkmGxMy7UzpEK/NgA/weO7dq
bdZ8GNC/J/fTIqxvrRIs33krbxUHt3oud2wca8pF3/G7VEXF2fQ=
=sPvV
-----END PGP SIGNATURE-----

--3uwts4k4tshj5qla--
