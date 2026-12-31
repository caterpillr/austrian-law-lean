---
titel: InvKG § 2 verweist auf „§ 1 lit. d“, gemeint ist § 1 Z 3 lit. d
bestimmung: § 2 Abs 1 Z 3 lit c Investitionskontrollgesetz (InvKG), Genehmigungspflicht beim Erwerb wesentlicher Vermögensbestandteile
art: Verweis auf das falsche Ziel (Ziffer im Verweis fehlt)
issue: keines
modul: AustrianLawLean/InvKG/Genehmigungspflicht.lean
kurz: § 2 Abs 1 Z 3 lit c verweist auf „§ 1 lit. d“. § 1 hat keine litera d; gemeint ist § 1 Z 3 lit. d, der Erwerb wesentlicher Vermögensbestandteile. Der Fehler steht schon im kundgemachten Bundesgesetzblatt.
---

## Wortlaut

[BGBl. I Nr. 87/2020](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2020_I_87/BGBLA_2020_I_87.html), § 2 Abs 1 Z 3:

> „b) im Sinne von § 1 Z 3 lit. c unabhängig von konkreten Stimmrechtsanteilen ein beherrschender Einfluss erlangt wird oder
> c) im Sinne von § 1 lit. d durch den Erwerb wesentlicher Vermögensbestandteile ein beherrschender Einfluss auf diese Teile des Unternehmens erworben wird.“

## Folge

§ 1 ist in Ziffern gegliedert, die litera d steht unter Z 3. Ein „§ 1 lit. d“ gibt es nicht. Lit a und lit b desselben Absatzes nennen die Ziffer richtig („§ 1 Z 3 lit. b“ und „lit. c“), und lit c beschreibt genau den Inhalt von § 1 Z 3 lit. d. Die Absicht ist damit erkennbar.

## Rechtsprechung

Keine Entscheidung zu diesem Verweis gefunden. Die Rechtsprechung zum Gesetz steht im Modul.

## Was das Modell tut

Das Modell liest den Verweis als § 1 Z 3 lit. d (`Erwerbsart.vermoegensbestandteile` in `InvKG.Genehmigungspflicht`). Den Gesetzestext ändert es nicht.
