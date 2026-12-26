import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.AnwendungSchlussbestimmung
import AustrianLawLean.WGG.Mietrecht
import AustrianLawLean.StGB.UebergangUrteilsregel

/-!
# Übergangsbestimmungen der Änderungsgesetze zum WGG (1985 bis 2009, dazu zwei ältere Abschnitte)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): Art. 4 (`NOR12162005`), Art. 2 (`NOR12162009`), Art. 5 (`NOR12162007`), Art. 6 (`NOR12162010`), Art. 9 (`NOR12162013`), Art. 10 § 2 (`NOR40048043`), Art. 32 (`NOR12162012`), Art. 79 (`NOR40218117`), § 16 (`NOR12162006`), § 29 (`NOR12162008`).

Die Bezeichnungen ‚Art. 4‘, ‚§ 16‘ und ‚§ 29‘ kommen im Gesetz mehrfach vor; hier ist stets das Änderungsgesetz gemeint:
Art. 4 aus BGBl. Nr. 559/1985, Art. 2 und 6 aus BGBl. Nr. 253/1993, Art. 5 aus BGBl. Nr. 68/1991, Art. 9 aus BGBl. I Nr. 147/1999, Art. 10 § 2 aus
BGBl. I Nr. 113/2003, Art. 32 aus BGBl. I Nr. 140/1997, Art. 79 aus BGBl. I Nr. 135/2009, § 16 (zu §§ 15 und 20) aus BGBl. Nr. 340/1987 und § 29 Abs 7
(zu § 14) aus BGBl. Nr. 827/1992. Die beiden letzten stehen im RIS unter der schlichten Bezeichnung neben den Paragraphen des Art. 1 gleicher Nummer;
ihre Stellenschlüssel nennen die Dokumentnummer.

Zitate:
* **Art. 4 (BGBl. Nr. 559/1985):**
  * Art 4 Z 1 Satz 1: „Dieses Bundesgesetz tritt mit 1. Jänner 1986 in Kraft.“
  * Art 4 Z 9 Satz 1: „Die Bestimmungen des § 14d des Wohnungsgemeinnützigkeitsgesetzes sind – mit Ausnahme des Abs. 5 – auch auf jene Erhaltungsbeiträge anzuwenden, deren Vorschreibung auf § 14 d des Wohnungsgemeinnützigkeitsgesetzes in der am 1. Jänner 1985 in Geltung gestandenen Fassung beruht.“
* **Art. 2 (BGBl. Nr. 253/1993):**
  * Art 2 lit b: „Eigenkapital im Sinne des § 7 Abs. 6 des Wohnungsgemeinnützigkeitsgesetzes, das zu Beginn des ersten Wirtschaftsjahres, das nach dem 31. Dezember 1992 endet, vorhanden ist, gilt am Schluß des unmittelbar vorangegangenen Wirtschaftsjahres als gebildet.“
* **Art. 5 (BGBl. Nr. 68/1991):**
  * Art 5 Abs 1: „Dieses Bundesgesetz tritt mit 1. März 1991 in Kraft.“
  * Art 5 Abs 2: „Insoweit im folgenden nichts anderes bestimmt ist, gelten Art. I und II auch für Miet- und sonstige Nutzungsverträge, die vor dem Inkrafttreten dieses Bundesgesetzes geschlossen worden sind.“
  * Art 5 Abs 3 Satz 1: „Soweit Art. I Z 1 und Z 8 keine gesonderten Regelungen vorsehen, gilt für bestehende Vertragsverhältnisse und anhängige Verfahren:“
  * Art 5 Abs 3 Z 1 Satz 1: „§ 20 Abs. 5 und § 22 Abs. 1 Z 4 des Wohnungsgemeinnützigkeitsgesetzes beziehungsweise § 10 und § 37 Abs. 1 Z 6 des Mietrechtsgesetzes in der Fassung des vorliegenden Bundesgesetzes sind, wenn die Ansprüche nach dem 1. März 1991 fällig werden, anwendbar:“
  * Art 5 Abs 3 Z 1 lit a: „auf solche auf Ersatz für Aufwendungen auf eine Wohnung, die vor dem 1. Jänner 1982 oder nach dem 28.Feber 1991 vorgenommen wurden;“
  * Art 5 Abs 3 Z 1 lit b: „auf alle mit öffentlichen Mitteln einer Gebietskörperschaft geförderten Aufwendungen auf eine Wohnung;“
  * Art 5 Abs 3 Z 1 lit c: „auf Ansprüche für Aufwendungen auf eine Wohnung, die ohne Zuhilfenahme öffentlicher Mittel einer Gebietskörperschaft nach dem 1.Jänner 1982, aber vor dem 1. März 1991 vorgenommen wurden, mit der Maßgabe, daß die jährliche Abschreibungsquote allgemein ein Zwanzigstel beträgt und daß die Vorlage von Rechnungen nicht Anspruchsvoraussetzung ist.“
  * Art 5 Abs 3 Z 2: „Unanwendbar sind die § 20 Abs. 5 und § 22 Abs. 1 Z 4 des Wohnungsgemeinnützigkeitsgesetzes beziehungsweise § 10 und § 37 Abs. 1 Z 6 des Mietrechtsgesetzes in der Fassung des vorliegenden Bundesgesetzes für die übrigen durch Z 1 nicht erfaßten Ansprüche nach § 10 Mietrechtsgesetz in der bisherigen Fassung.“
  * Art 5 Abs 3 Z 3: „Am 1. März 1991 bei Gericht (der Gemeinde, § 39 des Mietrechtsgesetzes) anhängige Verfahren sind nach den bisherigen Vorschriften durchzuführen.“
  * Art 5 Abs 4 Satz 1: „Die Bestimmungen des Art. I Z 5, 6 und 7sowie des Art. III Z 1 sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1991 beginnen.“
  * Art 5 Abs 4 Satz 2: „Eine Verordnung gemäß § 23 Abs. 4 des Wohnungsgemeinnützigkeitsgesetzes kann jedoch bereits ab 1. März 1991 erlassen werden.“
* **Art. 6 (BGBl. Nr. 253/1993):**
  * Art 6 Z 13 Satz 1: „Z 1 und 4 sind erstmalig für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1992, Z 8 und 9 erstmalig auf Geschäftsjahre, die nach dem 31. Dezember 1991 beginnen.“
  * Art 6 Z 13 Satz 2: „Für die Umsatzsteuer ist Z 1 auf Leistungen anzuwenden, die nach dem 31. Dezember 1992 ausgeführt werden.“
* **Art. 9 (BGBl. I Nr. 147/1999):**
  * Art 9 Z 1: „Artikel I Z 24, 25, 34, 36 und 39, Artikel II Z 1 bis 9, Artikel III Z 5 lit. a, Z 6, 7, 8 lit. a und Z 9, Artikel V Z 1 sowie Artikel VI Z 3 und 6 treten mit 1. Jänner 2000 in Kraft.“
  * Art 9 Z 2: „Artikel VII und VIII treten mit 1. Jänner 1999 in Kraft.“
  * Art 9 Z 3: „Im übrigen treten die Bestimmungen dieses Bundesgesetzes mit 1. September 1999 in Kraft.“
  * Art 9 Z 3a: „§ 13 Abs. 2 Z 3 WGG in der Fassung dieses Bundesgesetzes ist auf Baulichkeiten anzuwenden, die auf einem nach dem 31. August 1999 erworbenen Grundstück errichtet werden.“
  * Art 9 Z 4: „Entgeltvereinbarungen gemäß § 13 Abs. 6 WGG in der Fassung vor dem Inkrafttreten dieses Bundesgesetzes sind ab dem 1. September 1999 insoweit unwirksam, als sie den nach § 13 Abs. 6 WGG in der Fassung dieses Bundesgesetzes zulässigen Höchstbetrag überschreiten.“
  * Art 9 Z 5: „Entgeltvereinbarungen gemäß § 39 Abs. 18 Z 2 WGG in der Fassung vor dem Inkrafttreten dieses Bundesgesetzes sind ab dem 1. September 1999 insoweit unwirksam, als sie den nach § 39 Abs. 18 Z 2 WGG in der Fassung dieses Bundesgesetzes zulässigen Höchstbetrag überschreiten.“
  * Art 9 Z 6 Satz 1: „Auf am 1. Jänner 2000 anhängige Verfahren gemäß § 22 Abs. 1 Z 7 WGG oder § 37 Abs. 1 Z 9 MRG sind § 16 Abs. 2 WGG, § 17 Abs. 2 MRG und § 24 Abs. 2a MRG jeweils in der Fassung dieses Bundesgesetzes anzuwenden, wenn die Entscheidung erster Instanz nicht bis zum Ablauf des 31. Dezember 1999 ergangen ist.“
  * Art 9 Z 6 Satz 2: „Wenn in einem solchen Verfahren ein Mieter oder sonstiger Nutzungsberechtigter nur wegen der durch Art. I Z 34 oder Art. II Z 3 lit. b dieses Bundesgesetzes vorgesehenen Änderungen unterliegt, hat die Bauvereinigung beziehungsweise der Vermieter dem Mieter oder sonstigen Nutzungsberechtigten ungeachtet dieses Verfahrensausgangs die Kosten des Verfahrens mit Ausnahme der Kosten rechtsfreundlicher Vertretung zu ersetzen.“
  * Art 9 Z 11: „Im übrigen sind die Bestimmungen dieses Bundesgesetzes ab dem jeweiligen Zeitpunkt ihres Inkrafttretens auch auf Verträge anzuwenden, die vor diesem Zeitpunkt geschlossen worden sind.“
* **Art. 10 § 2 (BGBl. I Nr. 113/2003):**
  * Art 10 § 2 Abs 1 Satz 1: „Dieses Bundesgesetz ist - soweit im Folgenden nicht anderes bestimmt wird - auch auf Verfahren anzuwenden, die vor seinem In-Kraft-Treten anhängig geworden sind.“
* **Art. 32 (BGBl. I Nr. 140/1997):**
  * Art 32 Z 14 Satz 1: „Die Art. II Z 1 bis 3 (§§ 13, 14, 14a, 14b und 16 AußStrG), VI Z 9 lit. b und c (§ 49 Abs. 2 Z 1 und 1a JN), VII Z 34 und 36 bis 42 (§§ 500, 502, 505 bis 508a ZPO), 43 lit. b (§ 510 Abs. 3 dritter Satz ZPO) und 46 bis 48 (§§ 521a, 527 und 528 ZPO), VIII Z 5 (§ 371 EO), XII Z 1 bis 4 (§§ 125 bis 127 und 129 GBG 1955), XXI (§ 26 WEG 1975), XXII (§ 22 WGG), XXIV Z 2 (§ 37 MRG), XXVI Z 4 lit. a (§ 44 Abs. 1 ASGG - soweit sich dieser auf den § 508 ZPO bezieht), 5 bis 7 (§§ 45, 46 und 47 ASGG), XXVII Z 1 (§ 15 Abs. 3 UVG 1985) und XXIX (§ 25 HeizKG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt.“
* **Art. 79 (BGBl. I Nr. 135/2009):**
  * Art 79 Abs 1: „Art. 2 (Änderung des Allgemeinen Bürgerlichen Gesetzbuchs), Art. 3 (Änderung des Ehegesetzes), Art. 4 (Änderung des Fortpflanzungsmedizingesetzes), Art. 6 (Änderung der Jurisdiktionsnorm), Art. 7 (Änderung des Strafgesetzbuches), Art. 27 (Änderung des Einkommensteuergesetzes 1988), Art. 28 (Änderung des Körperschaftsteuergesetzes 1988), Art. 29 (Änderung des Umsatzsteuergesetzes 1994), Art. 30 (Änderung des Bewertungsgesetzes 1955), Art. 31 (Änderung des Gebührengesetzes 1957), Art. 33 (Änderung der Bundesabgabenordnung), Art. 34 (Änderung des Alkoholsteuergesetzes), Art. 61 (Änderung des Ärztegesetzes 1998), Art. 62 (Änderung des Gehaltskassengesetzes 2002), Art. 63 (Änderung des Apothekengesetzes), Art. 72 (Änderung des Studienförderungsgesetzes), Art. 76 (Änderung des Entwicklungshelfergesetzes), Art. 77 (Änderung des Bundesgesetzes über Aufgaben und Organisation des auswärtigen Dienstes – Statut) und Art. 78 (Bundesgesetz über die Einräumung von Privilegien und Immunitäten an internationale Organisationen) treten mit 1. Jänner 2010 in Kraft.“
  * Art 79 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 79 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“
  * Art 79 Abs 3: „§ 36 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2019 tritt mit 1. Juli 2020 in Kraft.“

* **§ 16 (BGBl. Nr. 340/1987):**
  * § 16 Abs 2: „§ 14 Z 2, 3 und 6 gelten ab 1. Jänner 1986. § 14 Z 5 gilt auch für alle Übertragungen in das Mit- oder Wohnungseigentum nach dem 31. März 1979, sofern § 15 des Wohnungsgemeinnützigkeitsgesetzes nach Maßgabe seines § 39 anzuwenden ist.“
  * § 16 Abs 3: „Kommt in anderen Bundesgesetzen eine Verweisung auf § 20 Abs. 3 und 4 des Wohnungsgemeinnützigkeitsgesetzes vor, so tritt an deren Stelle die Verweisung auf § 20 Abs. 3 des Wohnungsgemeinnützigkeitsgesetzes.“
* **§ 29 (BGBl. Nr. 827/1992):**
  * § 29 Abs 7 Satz 1: „Hatte die letzte Abrechnung der Heiz- und Warmwasserkosten für die Aufteilung der Energiekosten zu erfolgen:“
  * § 29 Abs 7 Z 1: „vor dem 1. Oktober 1992 nicht unter Anwendung des § 14 Abs. 1 zweiter Satz WGG oder“
  * § 29 Abs 7 Z 2: „vor dem 31. Dezember 1992 nicht unter Anwendung des § 19 Abs. 1 Z 1 zweiter Halbsatz WEG 1975 oder“
  * § 29 Abs 7 Z 3: „vor dem 1. Oktober 1992 nicht unter Anwendung des § 24 Abs. 1 MRG,“
  * § 29 Abs 7 Schlussteil: „so gelten – frühestens mit Wirkung ab 1. Jänner 1994 – die Bestimmungen dieses Bundesgesetzes nur dann, wenn alle Wärmeabnehmer mit dem Wärmeabgeber dies schriftlich vereinbaren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die ‚bisherigen Vorschriften‘ sind meist nicht Teil des Projekts (Ergebnis: die maßgebliche Fassung, `WGG.AnwendungSchlussbestimmung.Massgabe`).
Verbunden sind `WGG.Entgelt.unwirksamerTeil` (‚insoweit‘), `WGG.Mietrecht.abschreibung` (Ersatz von Aufwendungen) und `StGB.UebergangUrteilsregel.uebergang`
(Urteil erster Instanz vor dem Inkrafttreten).

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz), Volltextsuchen, je 0 Treffer: ‚Abschreibungsquote Zwanzigstel‘, ‚147/1999 WGG Höchstbetrag insoweit unwirksam‘,
‚§ 39 Abs 18 Z 2 WGG 1999 Übergangsbestimmung‘, ‚§ 14d WGG Erhaltungsbeiträge 1. Jänner 1985 BGBl 559/1985‘,
‚Wohnungsgemeinnützigkeitsgesetz Übergangsbestimmung anhängige Verfahren‘. VwGH und VfGH nicht abgefragt. 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 5 Abs 3 Z 1 lit a nennt Aufwendungen vor dem 1. Jänner 1982 oder nach dem 28. Februar 1991, lit c nach dem 1. Jänner 1982: Der 1. Jänner 1982
  selbst fällt in keine der beiden; nicht gefördert ist er nach Z 2 nicht erfasst.
* Art 5 Abs 3 Z 1 verlangt Fälligkeit nach dem 1. März 1991 (nicht am 1. März selbst).
* Art 10 § 2 nennt keinen Tag des Inkrafttretens; er ist Eingabe.

## Befunde

* **Höchstbetrag 1999 (`uebergang1999_insoweit`):** Die alte Vereinbarung bleibt bis zum neuen Höchstbetrag wirksam.
* **Urteil (`uebergang2009_urteil`):** Die Aufhebungsgründe des Art 79 sind genau die fünf, die `StGB.UebergangUrteilsregel` führt.
* **§ 16 und § 29 Abs 7 (`uebergang1987_faelle`, `uebergang1992_heizkosten`):** Z 5 des § 14 gilt rückwirkend bei anwendbarem § 15; die Heizkostenregeln von 1992 brauchen bei alter Abrechnung die schriftliche Vereinbarung aller Wärmeabnehmer.

**Annahmen:** Geldbeträge in Cent. ‚Nach‘ ist streng, ‚vor‘ ist streng.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026, erster Stand: 263 Mutanten, 232 gültig, 232 getötet, 0 überlebt, 31 ungültig. Nachlauf der
nach dem Review geänderten Definitionen (`-j 1`): `ersatzregel1991`, `ersatzBetrag1991`, `verfahren1991`, `geschaeftsjahr1991`, `verfahren2003`:
66 Mutanten, 59 gültig, 59 getötet, 0 überlebt, 7 ungültig. Ohne brechenden Mutanten: `uebergang2009_urteil` (er spricht über die eingebundene
Funktion aus `StGB.UebergangUrteilsregel`).

## Nicht modelliert

* Die Änderungsanordnungen der zitierten Artikel an anderen Gesetzen (Art 2 Satz 1, Art 6 Satz 1) und die RIS-Anmerkungen.
* Der Inhalt der bisherigen Vorschriften und der in Art 6, 9 und 79 nur nach Nummer genannten Änderungen.
* @nicht-modelliert art2/t1/satz1: Änderungsanweisung zum Körperschaftsteuergesetz 1988, ohne eigene Rechtsregel.
* @nicht-modelliert art4@NOR12162005/z1/satz2: RIS-Anmerkung, die Ziffern betreffen andere Rechtsvorschriften.
* @nicht-modelliert art4@NOR12162005/z9/satz2: RIS-Anmerkung, die Ziffern betreffen andere Rechtsvorschriften.
* @nicht-modelliert art5/abs4/satz3: RIS-Anmerkung zur Vollziehung.
* @nicht-modelliert art6/t1/satz1: Änderungsanweisung (die Änderungen stehen im WGG selbst).
* @nicht-modelliert art9/z6/satz3: RIS-Anmerkung, die Ziffern betreffen andere Rechtsvorschriften.
* @nicht-modelliert art10p2/abs1/satz2: RIS-Anmerkung, die Absätze betreffen andere Rechtsvorschriften.
* @nicht-modelliert art32/t1/satz1: RIS-Anmerkung (Außerkrafttretensbestimmung und Übergangsrecht anderer Artikel).
* @nicht-modelliert art32/z14/satz2: RIS-Anmerkung, die Ziffern betreffen andere Artikel.
* @nicht-modelliert p16@NOR12162006/t1/satz1: RIS-Anmerkung vor den Absätzen, ohne eigene Rechtsregel.
* @nicht-modelliert p29@NOR12162008/t1/satz1: RIS-Anmerkung vor dem Absatz, ohne eigene Rechtsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen der Novellen zum WGG (BGBl. Nr. 559/1985 bis BGBl. I Nr. 135/2009) | `uebergang1991_ersatzregel`, `uebergang1999_insoweit`, `uebergang1999_verfahren`, `uebergang2009_urteil`

namespace AustrianLawLean.WGG.UebergangNovellen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.AnwendungSchlussbestimmung (Massgabe anhaengigAm wennAnhaengig)

/-! ## BGBl. Nr. 559/1985 (Art. 4) -/

/-- Art 4 Z 1: Inkrafttreten dieses Änderungsgesetzes.

    @key art4@NOR12162005/z1/satz1 -/
def inKraft1985 (tag : Datum) : Bool := Datum.le ⟨1986, 1, 1⟩ tag

/-- Art 4 Z 9: § 14d (ohne Abs 5) gilt auch für Erhaltungsbeiträge, deren Vorschreibung auf § 14d in der am 1. Jänner 1985 geltenden Fassung
    beruht. Zu Abs 5 und zu anderen Beiträgen sagt der Satz nichts (offen).

    @key art4@NOR12162005/z9/satz1 -/
def erhaltungsbeitrag14d (absatz : Nat) (beruhtAufFassung1985 : Bool) : Wertung :=
  if absatz != 5 && beruhtAufFassung1985 then .ja else .offen

/-! ## BGBl. Nr. 68/1991 (Art. 5) -/

/-- Art 5 Abs 1: Inkrafttreten.

    @key art5/abs1 -/
def inKraft1991 (tag : Datum) : Bool := Datum.le ⟨1991, 3, 1⟩ tag

/-- Art 5 Abs 2: Die Neuregelungen gelten auch für vor dem 1. März 1991 geschlossene Verträge, soweit im Folgenden nichts anderes bestimmt ist
    (Sonderregel: nicht hier entschieden).

    @key art5/abs2 -/
def altvertrag1991 (abschluss : Datum) (sonderregel : Bool) : Massgabe :=
  if Datum.lt abschluss ⟨1991, 3, 1⟩ && sonderregel then .nichtGeregelt else .neu

/-- Die Behandlung eines Ersatzanspruchs nach Art 5 Abs 3 Z 1 und 2. -/
inductive Ersatzregel where
  /-- Die §§ 20 Abs 5 und 22 Abs 1 Z 4 (bzw. §§ 10, 37 Abs 1 Z 6 MRG) in der neuen Fassung (lit a, lit b). -/
  | anwendbar
  /-- Anwendbar mit Abschreibungsquote ein Zwanzigstel, ohne dass Rechnungen Anspruchsvoraussetzung sind (lit c). -/
  | anwendbarMitZwanzigstel
  /-- Die neue Fassung ist unanwendbar (Z 2). -/
  | unanwendbar
  /-- Art I Z 1 oder Z 8 regeln den Fall gesondert, oder es ist weder ein bestehendes Vertragsverhältnis noch ein anhängiges Verfahren: hier nicht
      geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Art 5 Abs 3 Z 1 und 2, für bestehende Vertragsverhältnisse und anhängige Verfahren (`bestehendOderAnhaengig`), soweit Art I Z 1 und Z 8 nichts
    Gesondertes vorsehen (`sonderregel`): je nach Fälligkeit (nach dem 1. März 1991), Zeit der Aufwendung und Förderung. Die Grenze ‚vor
    dem 1. März 1991‘ der lit c braucht keine eigene Bedingung: Spätere Aufwendungen fängt schon der vorige Zweig.

    @key art5/abs3/satz1 art5/abs3/z1/satz1 art5/abs3/z1/lita art5/abs3/z1/litb art5/abs3/z1/litc art5/abs3/z2 -/
def ersatzregel1991 (bestehendOderAnhaengig sonderregel : Bool) (faellig vorgenommen : Datum) (gefoerdert : Bool) : Ersatzregel :=
  if !bestehendOderAnhaengig || sonderregel then .nichtGeregelt
  else if !Datum.lt ⟨1991, 3, 1⟩ faellig then .unanwendbar
  else if gefoerdert || Datum.lt vorgenommen ⟨1982, 1, 1⟩ || Datum.lt ⟨1991, 2, 28⟩ vorgenommen then .anwendbar
  else if Datum.lt ⟨1982, 1, 1⟩ vorgenommen then .anwendbarMitZwanzigstel
  else .unanwendbar

/-- Art 5 Abs 3 Z 1 lit c: Sind Rechnungen Anspruchsvoraussetzung? Nein nach lit c; sonst sagt Art 5 nichts (offen).

    @key art5/abs3/z1/litc -/
def rechnungenNoetig1991 (r : Ersatzregel) : Wertung := if r = .anwendbarMitZwanzigstel then .nein else .offen

/-- Der Ersatzbetrag (Cent) nach lit c: `Mietrecht.abschreibung` mit der Abschreibungsquote ein Zwanzigstel; in den anderen Fällen richtet sich die
    Quote nach der Aufwandsart (`none`). Annahme: § 20 Abs 5 idF BGBl. Nr. 68/1991 rechnet wie die heutige Fassung (vollendete Jahre, kein Ersatz
    nach 20 Jahren, die bei einem Zwanzigstel ohnehin nichts ergeben); `Mietrecht.abschreibung` rechnet die Abschreibung.

    @key art5/abs3/z1/litc -/
def ersatzBetrag1991 (r : Ersatzregel) (aufwandCent jahre : Nat) : Option Nat :=
  if r = .anwendbarMitZwanzigstel then some (AustrianLawLean.WGG.Mietrecht.abschreibung aufwandCent .zwanzigstel jahre) else none

/-- Art 5 Abs 3 Z 3: Am 1. März 1991 anhängige Verfahren (Gericht oder Gemeinde) werden nach den bisherigen Vorschriften durchgeführt, soweit
    Art I Z 1 und Z 8 nichts Gesondertes vorsehen (`sonderregel`, dann nicht geregelt).

    @key art5/abs3/z3 -/
def verfahren1991 (sonderregel : Bool) (eingebracht : Datum) (erledigt : Option Datum) : Massgabe :=
  if sonderregel then .nichtGeregelt else wennAnhaengig (anhaengigAm eingebracht erledigt ⟨1991, 3, 1⟩) .bisherig

/-- Die in Art 5 Abs 4 Satz 1 genannten Ziffern der Änderungen. -/
inductive Ziffer1991 where
  | artIz5 | artIz6 | artIz7 | artIIIz1
  | andere
  deriving DecidableEq, Repr

/-- Art 5 Abs 4 Satz 1: Art I Z 5 bis 7 und Art III Z 1 erstmals für Geschäftsjahre, die nach dem 31. Dezember 1991 beginnen; zu anderen
    Bestimmungen sagt der Satz nichts.

    @key art5/abs4/satz1 -/
def geschaeftsjahr1991 (z : Ziffer1991) (beginn : Datum) : Massgabe :=
  if z != .andere && Datum.lt ⟨1991, 12, 31⟩ beginn then .neu else .nichtGeregelt

/-- Art 5 Abs 4 Satz 2: Die Verordnung gemäß § 23 Abs 4 kann bereits ab dem 1. März 1991 erlassen werden; zu früher sagt der Satz nichts.

    @key art5/abs4/satz2 -/
def verordnung23Abs4Erlassbar (tag : Datum) : Wertung := if Datum.le ⟨1991, 3, 1⟩ tag then .ja else .offen

/-! ## BGBl. Nr. 253/1993 (Art. 2 und 6) -/

/-- Art 2 lit b: Eigenkapital iSd § 7 Abs 6, das zu Beginn des ersten Wirtschaftsjahres, das nach dem 31. Dezember 1992 endet, vorhanden ist, gilt am
    Schluss des vorangegangenen Wirtschaftsjahres (Vortag des Beginns) als gebildet. `erstesEndendesJahr`: es ist dieses erste Wirtschaftsjahr.

    @key art2/litb -/
def fiktivGebildet (erstesEndendesJahr : Bool) (beginn ende : Datum) (vorhandenCent : Nat) : Option (Datum × Nat) :=
  if erstesEndendesJahr && Datum.lt ⟨1992, 12, 31⟩ ende then some (beginn.vortag, vorhandenCent) else none

/-- Die in Art 6 Z 13 genannten Ziffern der Änderungen. -/
inductive Ziffer1993 where
  | z1 | z4 | z8 | z9
  | andere
  deriving DecidableEq, Repr

/-- Art 6 Z 13 Satz 1: Z 1 und 4 erstmals für Geschäftsjahre nach dem 31. Dezember 1992, Z 8 und 9 nach dem 31. Dezember 1991 beginnend.

    @key art6/z13/satz1 -/
def geschaeftsjahr1993 (z : Ziffer1993) (beginn : Datum) : Massgabe :=
  match z with
  | .z1 | .z4 => if Datum.lt ⟨1992, 12, 31⟩ beginn then .neu else .nichtGeregelt
  | .z8 | .z9 => if Datum.lt ⟨1991, 12, 31⟩ beginn then .neu else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Art 6 Z 13 Satz 2: Für die Umsatzsteuer ist Z 1 auf Leistungen anzuwenden, die nach dem 31. Dezember 1992 ausgeführt werden.

    @key art6/z13/satz2 -/
def umsatzsteuer1993 (z : Ziffer1993) (ausgefuehrt : Datum) : Massgabe :=
  if z = .z1 && Datum.lt ⟨1992, 12, 31⟩ ausgefuehrt then .neu else .nichtGeregelt

/-! ## BGBl. I Nr. 140/1997 (Art. 32) -/

/-- Die in Art 32 Z 14 genannten Gruppen von Bestimmungen. -/
inductive Gruppe1997 where
  | aussstrg13bis16
  | jn49
  | zpoBerufungRevisionRekurs
  | eo371
  | gbg125bis129
  | weg26
  | wgg22
  | mrg37
  | asgg44bis47
  | uvg15
  | heizkg25
  | andere
  deriving DecidableEq, Repr

/-- Art 32 Z 14: anzuwenden, wenn das Datum der Entscheidung zweiter Instanz nach dem 31. Dezember 1997 liegt. Ohne Entscheidung offen; bei älterem
    Datum und bei nicht genannten Bestimmungen sagt der Satz nichts.

    @key art32/z14/satz1 -/
def entscheidung1997 (g : Gruppe1997) (zweiteInstanz : Option Datum) : Massgabe :=
  if g = .andere then .nichtGeregelt
  else match zweiteInstanz with
    | none => .offen
    | some d => if Datum.lt ⟨1997, 12, 31⟩ d then .neu else .nichtGeregelt

/-! ## BGBl. I Nr. 147/1999 (Art. 9) -/

/-- Die drei Gruppen des Inkrafttretens nach Art 9 Z 1 bis 3. -/
inductive Gruppe1999 where
  /-- Art I Z 24, 25, 34, 36, 39, Art II Z 1 bis 9, Art III Z 5 lit a, Z 6, 7, 8 lit a, 9, Art V Z 1, Art VI Z 3 und 6. -/
  | z1Liste
  /-- Art VII und VIII. -/
  | artikel7und8
  /-- Die übrigen Bestimmungen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Art 9 Z 1 bis 3: Beginn je Gruppe.

    @key art9/z1 art9/z2 art9/z3 -/
def inKraft1999 : Gruppe1999 → Datum
  | .z1Liste => ⟨2000, 1, 1⟩
  | .artikel7und8 => ⟨1999, 1, 1⟩
  | .uebrige => ⟨1999, 9, 1⟩

/-- Art 9 Z 3a: § 13 Abs 2 Z 3 neu für Baulichkeiten auf einem nach dem 31. August 1999 erworbenen Grundstück.

    @key art9/z3a -/
def grundstueck1999 (erworben : Datum) : Massgabe := if Datum.lt ⟨1999, 8, 31⟩ erworben then .neu else .nichtGeregelt

/-- Art 9 Z 4 und 5: Entgeltvereinbarungen nach § 13 Abs 6 bzw. § 39 Abs 18 Z 2 alter Fassung sind ab dem 1. September 1999 insoweit unwirksam, als
    sie den neuen Höchstbetrag überschreiten: der unwirksame Teil in Cent (`Entgelt.unwirksamerTeil`). Zu anderen Vereinbarungen und früheren Tagen
    sagen die Ziffern nichts (`none`).

    @key art9/z4 art9/z5 -/
def unwirksam1999 (zeitpunkt : Datum) (alteVereinbarung : Bool) (vereinbart hoechstNeu : Nat) : Option Nat :=
  if alteVereinbarung && Datum.le (inKraft1999 .uebrige) zeitpunkt then
    some (AustrianLawLean.WGG.Entgelt.unwirksamerTeil vereinbart hoechstNeu)
  else none

/-- Die Verfahrensarten des Art 9 Z 6. -/
inductive Verfahrensart1999 where
  | wgg22Abs1Z7
  | mrg37Abs1Z9
  | andere
  deriving DecidableEq, Repr

/-- Art 9 Z 6 Satz 1: Am 1. Jänner 2000 anhängige Verfahren der genannten Art: § 16 Abs 2 WGG, § 17 Abs 2 und § 24 Abs 2a MRG neu, wenn die Entscheidung
    erster Instanz nicht bis zum Ablauf des 31. Dezember 1999 ergangen ist (`ersteInstanz = none`: nicht ergangen).

    @key art9/z6/satz1 -/
def verfahren1999 (a : Verfahrensart1999) (eingebracht : Datum) (erledigt ersteInstanz : Option Datum) : Massgabe :=
  if a = .andere then .nichtGeregelt
  else if (match ersteInstanz with | some d => Datum.lt d ⟨2000, 1, 1⟩ | none => false) then .nichtGeregelt
  else wennAnhaengig (anhaengigAm eingebracht erledigt ⟨2000, 1, 1⟩) .neu

/-- Art 9 Z 6 Satz 2: Unterliegt ein Mieter oder Nutzungsberechtigter in einem solchen Verfahren nur wegen der Änderungen (Art I Z 34, Art II Z 3 lit b),
    hat die Bauvereinigung bzw. der Vermieter die Kosten ohne die der rechtsfreundlichen Vertretung zu ersetzen; sonst sagt der Satz nichts (`none`).

    @key art9/z6/satz2 -/
def kostenersatz1999 (verfahrenNachSatz1 : Massgabe) (unterliegtNurWegenAenderung : Bool) (gesamtCent vertretungCent : Nat) : Option Nat :=
  if verfahrenNachSatz1 = .neu && unterliegtNurWegenAenderung then some (gesamtCent - vertretungCent) else none

/-- Art 9 Z 11: Im Übrigen gelten die Bestimmungen ab ihrem Inkrafttreten auch für ältere Verträge; für die Z 4 und 5 und andere Sonderregeln
    gilt das nicht über diesen Satz.

    @key art9/z11 -/
def altvertrag1999 (sonderregel : Bool) (inKraft zeitpunkt : Datum) : Massgabe :=
  if !sonderregel && Datum.le inKraft zeitpunkt then .neu else .nichtGeregelt

/-! ## BGBl. I Nr. 113/2003 (Art. 10 § 2) -/

/-- Art 10 § 2 Abs 1: Das Gesetz gilt auch für vor seinem Inkrafttreten anhängig gewordene Verfahren, soweit nichts anderes bestimmt ist. Ein vor
    dem Inkrafttreten erledigtes Verfahren (`erledigt`) ist nicht erfasst, die Erledigung am Tag selbst offen. Der Tag des Inkrafttretens ist Eingabe.

    @key art10p2/abs1/satz1 -/
def verfahren2003 (andereBestimmung : Bool) (anhaengigGeworden : Datum) (erledigt : Option Datum) (inKraft : Datum) : Massgabe :=
  if !andereBestimmung && Datum.lt anhaengigGeworden inKraft then wennAnhaengig (anhaengigAm anhaengigGeworden erledigt inKraft) .neu
  else .nichtGeregelt

/-! ## BGBl. I Nr. 135/2009 (Art. 79) -/

/-- Art 79 Abs 1: Die aufgezählten Artikel (anderer Gesetze) treten am 1. Jänner 2010 in Kraft; zu anderen Artikeln sagt der Absatz nichts.

    @key art79/abs1 -/
def artikelInKraft2009 (artikel : Nat) : Option Datum :=
  if decide (artikel ∈ [2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78]) then some ⟨2010, 1, 1⟩ else none

/-- Art 79 Abs 3: § 36 Abs 1 in der Fassung BGBl. I Nr. 104/2019 tritt am 1. Juli 2020 in Kraft.

    @key art79/abs3 -/
def paragraf36Abs1InKraft (tag : Datum) : Bool := Datum.le ⟨2020, 7, 1⟩ tag

/-! ## § 16 (aus BGBl. Nr. 340/1987) -/

/-- Die in § 16 Abs 2 genannten Ziffern des § 14. -/
inductive Ziffer1987 where
  | z2 | z3 | z6 | z5
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Z 2, 3 und 6 ab dem 1. Jänner 1986; Z 5 gilt auch für alle Übertragungen nach dem 31. März 1979, sofern § 15 WGG nach Maßgabe seines
    § 39 anzuwenden ist. Was die Sätze nicht nennen, bleibt offen.

    @key p16@NOR12162006/abs2 -/
def gilt1987 (z : Ziffer1987) (zeitpunkt uebertragung : Datum) (paragraf15Anwendbar : Wertung) : Wertung :=
  match z with
  | .z5 => if Datum.lt ⟨1979, 3, 31⟩ uebertragung && decide (paragraf15Anwendbar = .ja) then .ja else .offen
  | .z2 | .z3 | .z6 => if Datum.le ⟨1986, 1, 1⟩ zeitpunkt then .ja else .offen

/-- § 16 Abs 3: Die Verweisung auf § 20 Abs 3 und 4 wird zur Verweisung auf § 20 Abs 3; über andere Verweisungen sagt der Absatz nichts.

    @key p16@NOR12162006/abs3 -/
def verweisung1987 (absaetzeVon20 : List Nat) : Option (List Nat) :=
  if absaetzeVon20 = [3, 4] then some [3] else none

/-! ## § 29 Abs 7 (aus BGBl. Nr. 827/1992) -/

/-- Wonach die letzte Abrechnung die Energiekosten aufzuteilen hatte. -/
inductive Regime1992 where
  | wgg14Abs1
  | weg1975
  | mrg24
  deriving DecidableEq, Repr

/-- § 29 Abs 7 Z 1 bis 3: Die letzte Abrechnung wurde vor dem Stichtag nicht unter Anwendung der genannten Bestimmung gelegt (beim WEG 1975 vor dem
    31. Dezember 1992, sonst vor dem 1. Oktober 1992).

    @key p29@NOR12162008/abs7/satz1 p29@NOR12162008/abs7/z1 p29@NOR12162008/abs7/z2 p29@NOR12162008/abs7/z3 -/
def voraussetzung1992 (r : Regime1992) (abrechnung : Datum) (unterAnwendung : Bool) : Bool :=
  !unterAnwendung && Datum.lt abrechnung (match r with | .weg1975 => ⟨1992, 12, 31⟩ | _ => ⟨1992, 10, 1⟩)

/-- Die Geltung der Bestimmungen des Gesetzes BGBl. Nr. 827/1992 nach § 29 Abs 7. -/
inductive Geltung1992 where
  | ausgeschlossen
  /-- Die Sätze nennen nur notwendige Voraussetzungen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 29 Abs 7: Bei erfüllter Voraussetzung gelten die Bestimmungen frühestens ab dem 1. Jänner 1994 und nur dann, wenn alle Wärmeabnehmer dies schriftlich
    vereinbaren. Ohne die Voraussetzung sagt der Absatz nichts.

    @key p29@NOR12162008/abs7/s1 -/
def heizkosten1992 (voraussetzung : Bool) (zeitpunkt : Datum) (alleSchriftlichVereinbart : Bool) : Geltung1992 :=
  if voraussetzung && (Datum.lt zeitpunkt ⟨1994, 1, 1⟩ || !alleSchriftlichVereinbart) then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

/-- Die Tage 1985 und 1991 stimmen mit den Zeilen Z 5 und Z 7 der Tabelle in `WGG.Inkrafttreten` überein. -/
theorem uebergang1985_und_1991_wie_tabelle (t : Datum) (k : Option Datum) :
    AustrianLawLean.WGG.Inkrafttreten.beginnEingetreten .z5 k t = Wertung.ofBool (inKraft1985 t) ∧
    AustrianLawLean.WGG.Inkrafttreten.beginnEingetreten .z7 k t = Wertung.ofBool (inKraft1991 t) := ⟨rfl, rfl⟩

/-- § 14d: nur die Beiträge aus der Fassung 1985, nie Abs 5. -/
theorem uebergang1985_beitraege :
    erhaltungsbeitrag14d 1 true = .ja ∧ erhaltungsbeitrag14d 4 true = .ja ∧ erhaltungsbeitrag14d 5 true = .offen ∧
    erhaltungsbeitrag14d 1 false = .offen ∧ inKraft1985 ⟨1985, 12, 31⟩ = false ∧ inKraft1985 ⟨1986, 1, 1⟩ = true := by decide

/-- Ersatz 1991: Fälligkeit, Zeitgrenzen und Förderung, beidseitig. -/
theorem uebergang1991_ersatzregel :
    ersatzregel1991 true false ⟨1991, 3, 1⟩ ⟨1985, 1, 1⟩ false = .unanwendbar ∧
    ersatzregel1991 true false ⟨1991, 3, 2⟩ ⟨1985, 1, 1⟩ false = .anwendbarMitZwanzigstel ∧
    ersatzregel1991 true false ⟨1991, 3, 2⟩ ⟨1981, 12, 31⟩ false = .anwendbar ∧
    ersatzregel1991 true false ⟨1991, 3, 2⟩ ⟨1982, 1, 1⟩ false = .unanwendbar ∧
    ersatzregel1991 true false ⟨1991, 3, 2⟩ ⟨1982, 1, 2⟩ false = .anwendbarMitZwanzigstel ∧
    ersatzregel1991 true false ⟨1992, 1, 1⟩ ⟨1991, 2, 28⟩ false = .anwendbarMitZwanzigstel ∧
    ersatzregel1991 true false ⟨1992, 1, 1⟩ ⟨1991, 3, 1⟩ false = .anwendbar ∧
    ersatzregel1991 true false ⟨1992, 1, 1⟩ ⟨1985, 1, 1⟩ true = .anwendbar ∧
    ersatzregel1991 true true ⟨1992, 1, 1⟩ ⟨1985, 1, 1⟩ true = .nichtGeregelt ∧
    ersatzregel1991 false false ⟨1992, 1, 1⟩ ⟨1985, 1, 1⟩ true = .nichtGeregelt ∧
    rechnungenNoetig1991 .anwendbarMitZwanzigstel = .nein ∧ rechnungenNoetig1991 .anwendbar = .offen ∧
    ersatzBetrag1991 .anwendbarMitZwanzigstel 20000 5 = some 15000 ∧ ersatzBetrag1991 .anwendbar 20000 5 = none := by decide

/-- Verträge, Verfahren, Geschäftsjahre und Verordnung 1991. -/
theorem uebergang1991_verfahren :
    altvertrag1991 ⟨1991, 2, 28⟩ true = .nichtGeregelt ∧ altvertrag1991 ⟨1991, 2, 28⟩ false = .neu ∧
    altvertrag1991 ⟨1991, 3, 1⟩ true = .neu ∧ verfahren1991 false ⟨1991, 3, 1⟩ none = .bisherig ∧
    verfahren1991 false ⟨1991, 3, 2⟩ none = .nichtGeregelt ∧ verfahren1991 false ⟨1990, 1, 1⟩ (some ⟨1991, 3, 1⟩) = .offen ∧
    verfahren1991 true ⟨1991, 3, 1⟩ none = .nichtGeregelt ∧
    geschaeftsjahr1991 .artIz5 ⟨1991, 12, 31⟩ = .nichtGeregelt ∧ geschaeftsjahr1991 .artIz5 ⟨1992, 1, 1⟩ = .neu ∧
    geschaeftsjahr1991 .artIz6 ⟨1992, 1, 1⟩ = .neu ∧ geschaeftsjahr1991 .artIz7 ⟨1992, 1, 1⟩ = .neu ∧
    geschaeftsjahr1991 .artIIIz1 ⟨1992, 1, 1⟩ = .neu ∧ geschaeftsjahr1991 .andere ⟨1992, 1, 1⟩ = .nichtGeregelt ∧
    verordnung23Abs4Erlassbar ⟨1991, 2, 28⟩ = .offen ∧ verordnung23Abs4Erlassbar ⟨1991, 3, 1⟩ = .ja := by decide

/-- Novelle 1993: Eigenkapitalfiktion und Geschäftsjahre. -/
theorem uebergang1993_eigenkapital_und_jahre :
    fiktivGebildet true ⟨1993, 1, 1⟩ ⟨1993, 12, 31⟩ 100 = some (⟨1992, 12, 31⟩, 100) ∧
    fiktivGebildet true ⟨1992, 1, 1⟩ ⟨1992, 12, 31⟩ 100 = none ∧ fiktivGebildet false ⟨1994, 1, 1⟩ ⟨1994, 12, 31⟩ 100 = none ∧
    fiktivGebildet true ⟨1992, 7, 1⟩ ⟨1993, 1, 1⟩ 100 = some (⟨1992, 6, 30⟩, 100) ∧
    geschaeftsjahr1993 .z1 ⟨1992, 12, 31⟩ = .nichtGeregelt ∧ geschaeftsjahr1993 .z4 ⟨1993, 1, 1⟩ = .neu ∧
    geschaeftsjahr1993 .z8 ⟨1992, 1, 1⟩ = .neu ∧ geschaeftsjahr1993 .z9 ⟨1991, 12, 31⟩ = .nichtGeregelt ∧
    geschaeftsjahr1993 .andere ⟨1999, 1, 1⟩ = .nichtGeregelt ∧ umsatzsteuer1993 .z1 ⟨1993, 1, 1⟩ = .neu ∧
    umsatzsteuer1993 .z1 ⟨1992, 12, 31⟩ = .nichtGeregelt ∧ umsatzsteuer1993 .z4 ⟨1993, 1, 1⟩ = .nichtGeregelt := by decide

/-- Art 32: die zweite Instanz nach dem 31. Dezember 1997, je genannter Gruppe. -/
theorem uebergang1997_instanz :
    (∀ g ∈ [Gruppe1997.aussstrg13bis16, .jn49, .zpoBerufungRevisionRekurs, .eo371, .gbg125bis129, .weg26, .wgg22, .mrg37, .asgg44bis47, .uvg15, .heizkg25],
      entscheidung1997 g (some ⟨1998, 1, 1⟩) = .neu ∧ entscheidung1997 g (some ⟨1997, 12, 31⟩) = .nichtGeregelt ∧
      entscheidung1997 g none = .offen) ∧ entscheidung1997 .andere (some ⟨1998, 1, 1⟩) = .nichtGeregelt := by decide

/-- ‚Insoweit‘: Die alte Vereinbarung bleibt bis zum neuen Höchstbetrag wirksam. -/
theorem uebergang1999_insoweit (t : Datum) (v h : Nat) (x : Nat) (hx : unwirksam1999 t true v h = some x) :
    v - x = min v h := by
  unfold unwirksam1999 at hx
  split at hx
  · simp only [AustrianLawLean.WGG.Entgelt.unwirksamerTeil, Option.some.injEq] at hx
    omega
  · contradiction

/-- Beginn, Grundstück und Höchstbetrag 1999. -/
theorem uebergang1999_grenzen :
    inKraft1999 .z1Liste = ⟨2000, 1, 1⟩ ∧ inKraft1999 .artikel7und8 = ⟨1999, 1, 1⟩ ∧ inKraft1999 .uebrige = ⟨1999, 9, 1⟩ ∧
    grundstueck1999 ⟨1999, 8, 31⟩ = .nichtGeregelt ∧ grundstueck1999 ⟨1999, 9, 1⟩ = .neu ∧
    unwirksam1999 ⟨1999, 9, 1⟩ true 500 400 = some 100 ∧ unwirksam1999 ⟨1999, 9, 1⟩ true 300 400 = some 0 ∧
    unwirksam1999 ⟨1999, 8, 31⟩ true 500 400 = none ∧ unwirksam1999 ⟨1999, 9, 1⟩ false 500 400 = none ∧
    altvertrag1999 false ⟨1999, 9, 1⟩ ⟨1999, 9, 1⟩ = .neu ∧ altvertrag1999 false ⟨1999, 9, 1⟩ ⟨1999, 8, 31⟩ = .nichtGeregelt ∧
    altvertrag1999 true ⟨1999, 9, 1⟩ ⟨2000, 1, 1⟩ = .nichtGeregelt := by decide

/-- Verfahren und Kosten 1999. -/
theorem uebergang1999_verfahren :
    verfahren1999 .wgg22Abs1Z7 ⟨2000, 1, 1⟩ none none = .neu ∧ verfahren1999 .mrg37Abs1Z9 ⟨1999, 1, 1⟩ none (some ⟨2000, 1, 1⟩) = .neu ∧
    verfahren1999 .wgg22Abs1Z7 ⟨1999, 1, 1⟩ none (some ⟨1999, 12, 31⟩) = .nichtGeregelt ∧
    verfahren1999 .wgg22Abs1Z7 ⟨2000, 1, 2⟩ none none = .nichtGeregelt ∧ verfahren1999 .andere ⟨1999, 1, 1⟩ none none = .nichtGeregelt ∧
    kostenersatz1999 .neu true 500 200 = some 300 ∧ kostenersatz1999 .neu false 500 200 = none ∧
    kostenersatz1999 .nichtGeregelt true 500 200 = none := by decide

/-- Verfahren 2003: vor dem Inkrafttreten anhängig geworden, noch offen oder danach erledigt, und ohne andere Bestimmung. -/
theorem uebergang2003_verfahren :
    verfahren2003 false ⟨2003, 12, 31⟩ none ⟨2004, 1, 1⟩ = .neu ∧ verfahren2003 false ⟨2004, 1, 1⟩ none ⟨2004, 1, 1⟩ = .nichtGeregelt ∧
    verfahren2003 true ⟨2003, 12, 31⟩ none ⟨2004, 1, 1⟩ = .nichtGeregelt ∧
    verfahren2003 false ⟨1980, 1, 1⟩ (some ⟨1981, 1, 1⟩) ⟨2004, 1, 1⟩ = .nichtGeregelt ∧
    verfahren2003 false ⟨2003, 1, 1⟩ (some ⟨2004, 1, 1⟩) ⟨2004, 1, 1⟩ = .offen ∧
    verfahren2003 false ⟨2003, 1, 1⟩ (some ⟨2004, 1, 2⟩) ⟨2004, 1, 1⟩ = .neu := by decide

/-- Die Artikelliste, § 36 Abs 1 und die Grenztage. -/
theorem uebergang2009_tage :
    (∀ a ∈ [2, 3, 4, 6, 7, 27, 28, 29, 30, 31, 33, 34, 61, 62, 63, 72, 76, 77, 78], artikelInKraft2009 a = some ⟨2010, 1, 1⟩) ∧
    (∀ a ∈ [1, 5, 8, 26, 32, 35, 60, 64, 71, 73, 75, 79], artikelInKraft2009 a = none) ∧
    paragraf36Abs1InKraft ⟨2020, 6, 30⟩ = false ∧ paragraf36Abs1InKraft ⟨2020, 7, 1⟩ = true := by decide

/-- Art 79 Abs 2 Satz 1 und 2 sind die Übergangsregel der `StGB.UebergangUrteilsregel` mit allen fünf Gründen: Ein Urteil erster Instanz vor dem Inkrafttreten,
    das besteht, schließt die geänderten Strafbestimmungen aus; nach jeder der genannten Aufhebungen ist nach §§ 1 und 61 StGB vorzugehen.

    @key art79/abs2/satz1 art79/abs2/satz2 -/
theorem uebergang2009_urteil (inkraft d : Datum) (h : Datum.lt d inkraft = true) (g : AustrianLawLean.StGB.UebergangUrteilsregel.Aufhebung) :
    AustrianLawLean.StGB.UebergangUrteilsregel.uebergang AustrianLawLean.StGB.UebergangUrteilsregel.gruendeMitErneuerung inkraft (some d)
      (some .bestehend) = some .nichtAnzuwenden ∧
    AustrianLawLean.StGB.UebergangUrteilsregel.uebergang AustrianLawLean.StGB.UebergangUrteilsregel.gruendeMitErneuerung inkraft (some d)
      (some (.aufgehoben g)) = some .nachParagraphen1Und61 :=
  ⟨AustrianLawLean.StGB.UebergangUrteilsregel.bestehend_nichtAnzuwenden _ _ _ h,
    AustrianLawLean.StGB.UebergangUrteilsregel.aufgehoben_genannt _ _ _ _ h (by cases g <;> decide)⟩

/-- § 16: die Ziffern ab 1986, Z 5 für Übertragungen nach dem 31. März 1979 nur bei anwendbarem § 15, und die Verweisung. -/
theorem uebergang1987_faelle :
    gilt1987 .z2 ⟨1986, 1, 1⟩ ⟨1970, 1, 1⟩ .nein = .ja ∧ gilt1987 .z3 ⟨1985, 12, 31⟩ ⟨1985, 1, 1⟩ .ja = .offen ∧
    gilt1987 .z6 ⟨1986, 1, 1⟩ ⟨1970, 1, 1⟩ .nein = .ja ∧ gilt1987 .z5 ⟨1979, 1, 1⟩ ⟨1979, 4, 1⟩ .ja = .ja ∧
    gilt1987 .z5 ⟨1990, 1, 1⟩ ⟨1979, 3, 31⟩ .ja = .offen ∧ gilt1987 .z5 ⟨1990, 1, 1⟩ ⟨1980, 1, 1⟩ .nein = .offen ∧
    gilt1987 .z5 ⟨1990, 1, 1⟩ ⟨1980, 1, 1⟩ .offen = .offen ∧
    verweisung1987 [3, 4] = some [3] ∧ verweisung1987 [3] = none ∧ verweisung1987 [4] = none := by decide

/-- § 29 Abs 7: Die Stichtage der Voraussetzung, der frühestmögliche Beginn und die notwendige Vereinbarung. -/
theorem uebergang1992_heizkosten :
    voraussetzung1992 .wgg14Abs1 ⟨1992, 9, 30⟩ false = true ∧ voraussetzung1992 .wgg14Abs1 ⟨1992, 10, 1⟩ false = false ∧
    voraussetzung1992 .mrg24 ⟨1992, 9, 30⟩ false = true ∧ voraussetzung1992 .mrg24 ⟨1992, 10, 1⟩ false = false ∧
    voraussetzung1992 .weg1975 ⟨1992, 12, 30⟩ false = true ∧ voraussetzung1992 .weg1975 ⟨1992, 12, 31⟩ false = false ∧
    voraussetzung1992 .wgg14Abs1 ⟨1992, 9, 30⟩ true = false ∧
    heizkosten1992 true ⟨1993, 12, 31⟩ true = .ausgeschlossen ∧ heizkosten1992 true ⟨1994, 1, 1⟩ true = .nichtGeregelt ∧
    heizkosten1992 true ⟨1994, 1, 1⟩ false = .ausgeschlossen ∧ heizkosten1992 false ⟨1993, 1, 1⟩ false = .nichtGeregelt := by decide

end AustrianLawLean.WGG.UebergangNovellen
