import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Strafbemessung: Grundsätze, Milderungsgründe, Berauschung, junge Erwachsene, Geldstrafe statt Freiheitsstrafe (§§ 32, 34–37 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 32 (`NOR12039034`), § 34 (`NOR40017123`), § 35 (`NOR12029577`),
§ 36 (`NOR40177250`), § 37 (`NOR40177251`).

Die Strafdrohung wird mit `Bausteine.Strafrahmen` beschrieben. Das Gewicht der Strafzumessungsgründe gegeneinander ist eine
Wertung des Gerichts und wird nicht berechnet; modelliert sind, welche Umstände überhaupt zählen dürfen und die festen Grenzen.

Zitate:
* **§ 32 Abs 1 StGB:** „Grundlage für die Bemessung der Strafe ist die Schuld des Täters.“
* **§ 32 Abs 2 Satz 1 StGB:** „Bei Bemessung der Strafe hat das Gericht die Erschwerungs- und die Milderungsgründe, soweit sie nicht schon die Strafdrohung bestimmen, gegeneinander abzuwägen und auch auf die Auswirkungen der Strafe und anderer zu erwartender Folgen der Tat auf das künftige Leben des Täters in der Gesellschaft Bedacht zu nehmen.“
* **§ 34 Abs 1 Z 1 StGB:** „die Tat nach Vollendung des achtzehnten, jedoch vor Vollendung des einundzwanzigsten Lebensjahres oder wenn er sie unter dem Einfluß eines abnormen Geisteszustands begangen hat, wenn er schwach an Verstand ist oder wenn seine Erziehung sehr vernachlässigt worden ist;“
* **§ 34 Abs 2 StGB:** „Ein Milderungsgrund ist es auch, wenn das gegen den Täter geführte Verfahren aus einem nicht von ihm oder seinem Verteidiger zu vertretenden Grund unverhältnismäßig lange gedauert hat.“
* **§ 35 StGB:** „Hat der Täter in einem die Zurechnungsfähigkeit nicht ausschließenden Rauschzustand gehandelt, so ist dies nur insoweit mildernd, als die dadurch bedingte Herabsetzung der Zurechnungsfähigkeit nicht durch den Vorwurf aufgewogen wird, den der Genuß oder Gebrauch des berauschenden Mittels den Umständen nach begründet.“
* **§ 36 StGB:** „Für eine Person, die zur Zeit der Tat das einundzwanzigste Lebensjahr noch nicht vollendet hat, gelten die in § 19 JGG vorgesehenen Strafdrohungen.“
* **§ 37 Abs 1 StGB:** „Ist für eine Tat keine strengere Strafe als Freiheitsstrafe bis zu fünf Jahren angedroht, so ist statt auf eine Freiheitsstrafe von nicht mehr als einem Jahr gleichwohl auf eine Geldstrafe von nicht mehr als 720 Tagessätzen zu erkennen, wenn es nicht der Verurteilung zu einer Freiheitsstrafe bedarf, um den Täter von weiteren strafbaren Handlungen abzuhalten.“
* **§ 37 Abs 2 StGB:** „Ist für eine Tat eine strengere Freiheitsstrafe als nach Abs. 1, aber keine strengere als eine zehnjährige Freiheitsstrafe, angedroht, so ist die Verhängung einer Geldstrafe von nicht mehr als 720 Tagessätzen an Stelle einer Freiheitsstrafe von nicht mehr als einem Jahr nur zulässig, wenn es nicht der Verurteilung zu einer Freiheitsstrafe bedarf, um den Täter von weiteren strafbaren Handlungen abzuhalten, und die Verhängung einer Geldstrafe genügt, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 32 (204 Treffer), § 34 (337 Treffer), § 35
(29 Treffer), § 36 (15 Treffer), § 37 (47 Treffer); mehr als zehn Treffer, nur die ersten zehn gelesen. Nicht abgefragt: VwGH und
VfGH. Eingeordnet:
* § 32, OGH **RS0130193** (`ECLI:AT:OGH0002:2015:RS0130193`, 15Os75/15s, zuletzt 2026-06-24): »Das Doppelverwertungsverbot ergibt sich aus dem in § 32 Abs 2 erster Satz StGB enthaltenen Gebot, Erschwerungs- und Milderungsgründe nur soweit bei der Bemessung der Strafe zu berücksichtigen« (`zuBeruecksichtigen`)
* § 32, OGH **RS0090945** (`ECLI:AT:OGH0002:1995:RS0090945`, 13Os150/95, zuletzt 2026-10-21): »Ihre Berücksichtigung als besonderer Erschwerungsgrund verstößt folglich nicht gegen das Doppelverwertungsverbot.« (Umstand über die Qualifikation hinaus: `doppelverwertung_beispiel`)
* § 32, OGH **RS0090975** (`ECLI:AT:OGH0002:1990:RS0090975`, 11Os27/90, zuletzt 2026-09-03): »Die Wertung der - bereits strafbegründenden - Urheberschaft an der Tat als Erschwerungsgrund bedeutet nur dann einen Verstoß gegen das Doppelverwertungsverbot« (`zuBeruecksichtigen`)
* § 32, OGH **RS0091126** (`ECLI:AT:OGH0002:1995:RS0091126`, 12Os54/95, zuletzt 2026-09-23): »ist nach § 32 Abs 3 StGB in jedem Fall bei der Strafbemessung zu berücksichtigen.« (Abs 3, Gewichtung nicht modelliert)
* § 32, OGH **RS0088028** (`ECLI:AT:OGH0002:1989:RS0088028`, 13Os106/89, zuletzt 2026-08-05): »soll die Strafzumessung nach der Größe der Gefährdung (§ 32 Abs 3 StGB) überhaupt noch einen Sinn haben« (Abs 3, Gewichtung nicht modelliert)
* § 32, OGH **RS0090597** (`ECLI:AT:OGH0002:1996:RS0090597`, 11Os182/95, zuletzt 2026-09-23): »Die Tatbegehung während einer Probezeit ist bei der Gewichtung der persönlichen Schuld der Angeklagten zu berücksichtigen, stellt aber keinen eigenen Erschwerungsgrund dar.« (Gewichtung nicht modelliert)
* § 36, OGH **RS0088501** (`ECLI:AT:OGH0002:1980:RS0088501`, 13Os41/80, zuletzt 2000-12-14): »Das Vorliegen von Milderungsgründen steht der Verhängung der Höchststrafe nicht entgegen« (Abwägung, keine Rechenregel)
* § 34, OGH **RS0091460** (`ECLI:AT:OGH0002:1995:RS0091460`, 13Os122/95, zuletzt 2026-10-29): »Der besondere Milderungsgrund des § 34 Z 17 StGB wird bereits durch den wesentlichen Beitrag zur Wahrheitsfindung begründet.« (`Milderungsgrund.z17`)
* § 34, OGH **RS0091585** (`ECLI:AT:OGH0002:1951:RS0091585`, 5Os714/51, zuletzt 2026-04-29): »Ein Geständnis des Tatsächlichen stellt keinen Milderungsgrund dar.« (Z 17 als Wertung)
* § 34, OGH **RS0091488** (`ECLI:AT:OGH0002:1970:RS0091488`, 12Os76/70, zuletzt 2026-03-24): »Ein Geständnis ist nur dann ein ins Gewicht fallender Milderungsgrund, wenn es sich auf Umstände bezieht, die für das Strafverfahren von Bedeutung sind« (Z 17 als Wertung)
* § 34, OGH **RS0108961** (`ECLI:AT:OGH0002:1997:RS0108961`, 15Os104/97, zuletzt 2026-06-30): »Verbrechen nach dem Suchtgiftgesetz sind Gefährdungsdelikte, die nicht in den Bereich des ersten Falles des § 34 Z 13 StGB fallen.« (Z 13 als Wertung)
* § 34, OGH **RS0090709** (`ECLI:AT:OGH0002:1980:RS0090709`, 9Os16/80, zuletzt 2026-05-06): »das Unterbleiben solcher Verletzungen ist hingegen kein Milderungsgrund.« (kein Milderungsgrund außerhalb des Katalogs)
* § 34, OGH **RS0114926** (`ECLI:AT:OGH0002:2001:RS0114926`, 13Os76/00, zuletzt 2026-09-03): »Wurde durch die zu lange Verfahrensdauer Art 6 Abs 1 MRK verletzt, ist dies bei Ausmessung der Strafhöhe ausreichend zu berücksichtigen.« (`Milderungsgrund.verfahrensdauer`)
* § 34, OGH **RS0135337** (`ECLI:AT:OGH0002:2025:RS0135337`, 13Os8/25p, zuletzt 2026-05-19): »ist als Frage nach der Gewichtung des besonderen Milderungsgrundes des § 34 Abs 2 StGB nicht Gegenstand der Sanktionsrüge« (Gewichtung nicht modelliert)
* § 35, OGH **RS0091056** (`ECLI:AT:OGH0002:1993:RS0091056`, 11Os140/93, zuletzt 2023-08-01): »kann nur ausnahmsweise mildernd sein, nämlich nur dann, wenn der Vorwurf, daß sich der Täter in einen solchen Zustand versetzt hat, die durch den Rauschzustand bewirkte Herabsetzung der Zurechnungsfähigkeit nicht aufwiegt.« (`rauschMildernd`)
* § 35, OGH **RS0091073** (`ECLI:AT:OGH0002:1977:RS0091073`, 12Os176/76, zuletzt 1998-08-27): »wirkt jedenfalls dann schwerer als die durch den Rauschzustand bewirkte verminderte Zurechnungsfähigkeit, wenn der Täter, der berauschende Mittel genossen hat, zumindest nicht bloß theoretisch« (`Rausch.mussteMitTatRechnen`)
* § 35, OGH **RS0091054** (`ECLI:AT:OGH0002:1979:RS0091054`, 13Os102/79, zuletzt 1997-09-25): »Der Vorwurf des Versetzens in einen Rauschzustand überwiegt nur dann den Milderungsgrund der dadurch herabgesetzten Zurechnungsfähigkeit, wenn der Täter beim Genuß des berauschenden Mittels auf Grund konkreter Anhaltspunkte rechnen mußte, eine Straftat zu begehen.« (`Rausch.mussteMitTatRechnen`)
* § 35, OGH **RS0091087** (`ECLI:AT:OGH0002:1981:RS0091087`, 13Os135/81, zuletzt 2002-05-28): »Eine Vorverurteilung wegen einer (einschlägigen) Rauschtat hindert die Wertung der Alkoholisierung als mildernd.« (`Rausch.mussteMitTatRechnen`)
* § 35, OGH **RS0090988** (`ECLI:AT:OGH0002:1980:RS0090988`, 13Os136/80, zuletzt 1997-10-16): »Alkoholisierung (jedenfalls) dann kein Milderungsgrund, wenn dem Täter aus seiner bisherigen (kriminellen) Erfahrung bekannt war, daß er im Zustand der Berauschung zur Begehung von strafbaren Handlungen neigt.« (`Rausch.mussteMitTatRechnen`)
* § 35, OGH **RS0090903** (`ECLI:AT:OGH0002:1985:RS0090903`, 11Os28/85, zuletzt 1997-09-25): »die Alkoholisierung bildet jedoch keinen Erschwerungsgrund.« (`rauschMildernd` kennt nur mildernd oder nicht)
* § 35, OGH **RS0110801** (`ECLI:AT:OGH0002:1998:RS0110801`, 13Os137/98, zuletzt 1998-09-30): »Die Feststellung bloßer Berauschung reicht für den Milderungsgrund nach § 35 StGB nicht« (`rausch_offen_ohne_feststellung`)
* § 35, OGH **RS0090992** (`ECLI:AT:OGH0002:1990:RS0090992`, 15Os92/90, zuletzt 2022-10-18): »Unbesonnenheit und heftige Gemütsbewegung können nicht als mildernd gewertet werden, wenn sie Folgen einer vorwerfbaren (§ 35 StGB) Alkoholisierung waren.« (`zaehlt`, Ausschluss der Z 7 und 8)
* § 35, OGH **RS0091254** (`ECLI:AT:OGH0002:1985:RS0091254`, 9Os32/85, zuletzt 2003-06-24): »Die einem (die Zurechnungsfähigkeit ausschließenden) Rauschzustand nahekommende Alkoholisierung ist ausschließlich unter den Voraussetzungen des § 35 StGB zu beurteilen.« (`rauschMildernd`)
* § 36, OGH **RS0091277** (`ECLI:AT:OGH0002:1984:RS0091277`, 11Os101/84, zuletzt 2022-01-19): »Neben der Anwendung der Strafbemessungsregel des § 36, erster Satz, StGB ist nicht auch noch der Milderungsumstand des § 34 (Z 1) erster Fall StGB heranzuziehen.« (`zaehlt`)
* § 36, OGH **RS0119279** (`ECLI:AT:OGH0002:2004:RS0119279`, 12Os84/04, zuletzt 2017-05-23): »bewirkt § 36 StGB eine Änderung des Strafrahmens an sich.« (`strafdrohung36`; zum Teil über §§ 39 und 41 siehe `StGB.Strafrahmenaenderung`)
* § 36, OGH **RS0117077** (`ECLI:AT:OGH0002:2002:RS0117077`, 11Os145/02, zuletzt 2002-12-10): »Die Sondervorschrift des §36StGB ist dann nicht anzuwenden, wenn der Rechtsbrecher das gleiche Verbrechen vor und nach Erreichung der Altersgrenze begangen hat.« (`strafdrohung36`: Alter am Ende der Tat)
* § 37, OGH **RS0125293** (`ECLI:AT:OGH0002:2009:RS0125293`, 13Os44/09h, zuletzt 2026-02-17): »§§ 28 f StGB nachgelagerte Umstände - wie §§ 39 und 313 StGB - sind für die Anwendung von §§ 17, 21, 37, 57 StGB und § 191 StPO ohne Bedeutung.« (`geldstrafe37` nimmt den Rahmen ohne Erhöhung)
* § 37, OGH **RS0089879** (`ECLI:AT:OGH0002:1975:RS0089879`, 13Os64/75, zuletzt 2005-08-23): »Für die Einteilung der strafbaren Handlungen nach § 17 StGB sowie für die in den §§ 21, 37, 42 und 57 StGB angeführten Strafdrohungen ist § 39 StGB ohne Bedeutung.« (wie oben)
* § 37, OGH **RS0120194** (`ECLI:AT:OGH0002:2005:RS0120194`, 13Os74/05i, zuletzt 2021-04-21): »Eine Freiheitsstrafe stellt schon mit Blick auf § 37 StGB die strengere Sanktion als eine Geldstrafe dar« (Rangfolge der Sanktionen)
* § 37, OGH **RS0090783** (`ECLI:AT:OGH0002:1990:RS0090783`, 12Os137/90, zuletzt 2014-01-28): »Bei wahlweiser Androhung von Geldstrafe und Freiheitsstrafe hat sich die richterliche Ermessensentscheidung zwischen diesen beiden gesetzlichen Strafalternativen daran zu orientieren, dass die Freiheitsstrafe die Ausnahme sein soll.« (Ermessen, nicht modelliert)
* § 37, OGH **RS0090578** (`ECLI:AT:OGH0002:1980:RS0090578`, 12Os65/79, zuletzt 2023-02-28): eingeordnet in `StGB.NachtraeglicheVerurteilung`.
* Gelesen und gestrichen (Verfahrensrecht, Disziplinarrecht, anderes Gesetz, Einzelfall oder ohne Aussage): § 32 RS0054839,
  RS0100061, RS0099961, RS0090765; § 34 RS0108409, RS0122137; § 35 RS0105610; § 36 RS0119249, RS0125243, RS0116127, RS0124806,
  RS0120769, RS0120024; § 37 RS0091237, RS0087392, RS0091800, RS0118544, RS0091221.

## Spannungen

Keine dokumentierte Abweichung in diesen Paragraphen. Zur Frage, ob §§ 39 und 41 fakultativ sind (RS0119279), siehe
`StGB.Strafrahmenaenderung`.

**Fragen zum Wortlaut:**
* § 36: „zur Zeit der Tat“ bei einer Tat, die sich über die Altersgrenze erstreckt; RS0117077 wendet § 36 dann nicht an. Das
  Modell nimmt das Alter am Ende der Tatbegehung.

## Befunde

* **Doppelverwertungsverbot (`doppelverwertung_beispiel`):** Ein Umstand, der schon die Strafdrohung bestimmt, zählt nicht noch
  einmal als Erschwerungs- oder Milderungsgrund.
* **Alter (`junger_erwachsener_grenzen`):** Der Milderungsgrund der Z 1 erster Fall gilt von 18 bis unter 21 Jahren; § 36 ab
  Tatzeit unter 21 Jahren; neben § 36 zählt der Altersmilderungsgrund nicht (`alter_nicht_doppelt`).
* **Berauschung (`rausch_faelle`):** mildernd nur, wenn die Herabsetzung der Zurechnungsfähigkeit feststeht und der Täter nicht
  mit einer Tat rechnen musste; nie erschwerend.
* **Geldstrafe statt Freiheitsstrafe (`geldstrafe37_grenzen`):** Grenzen 60/61 und 120/121 Monate Strafdrohung und 12/13 Monate
  Strafe.

**Annahmen:**
* Ob ein Milderungsgrund vorliegt, ist eine Eingabe; die Liste des § 34 ist nicht abschließend („insbesondere“), daher
  `Milderungsgrund.sonstiger`.
* Die in § 19 JGG vorgesehenen Strafdrohungen sind eine Eingabe (`jgg19`); `JGG.Strafdrohung.abs1Drohung` rechnet § 19 Abs 1 JGG (Abs 4 siehe `JGG.Strafdrohung.drohung19`).

## Nicht modelliert

* @nicht-modelliert p32/abs1: Grundsatz (Schuld als Grundlage) ohne feste Rechenregel; die Schuld ist keine Zahl.
* @nicht-modelliert p32/abs2/satz1: zweite Hälfte (*auf die Auswirkungen der Strafe und anderer zu erwartender Folgen der Tat
  auf das künftige Leben des Täters in der Gesellschaft Bedacht zu nehmen*) und die Abwägung selbst: Wertung des Gerichts ohne
  Rechenregel; modelliert ist nur die erste Hälfte (welche Gründe in die Abwägung eingehen, `zuBeruecksichtigen`).
* @nicht-modelliert p32/abs2/satz2: Gesichtspunkte der Abwägung (Einstellung, äußere Umstände), Wertung des Gerichts.
* @nicht-modelliert p32/abs3: Gesichtspunkte für die Strenge der Strafe; Gewichtung ohne Rechenregel (RS0091126, RS0088028).
* Die Gewichtung der Erschwerungs- und Milderungsgründe gegeneinander und die Erschwerungsgründe des § 33 (nicht im Paket).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 34–37 StGB (Doppelverwertungsverbot, Milderungsgründe, Berauschung, unter 21, Geldstrafe statt Freiheitsstrafe), OGH RS0130193, RS0091277, RS0091054, RS0125293 | `doppelverwertung_beispiel`, `alter_nicht_doppelt`, `rausch_faelle`, `geldstrafe37_grenzen`

namespace AustrianLawLean.StGB.Strafbemessung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Bausteine

/-! ## Doppelverwertungsverbot (§ 32 Abs 2 Satz 1) -/

/-- Ein Strafzumessungsumstand. -/
structure Umstand where
  /-- Mildernd (`true`) oder erschwerend (`false`). -/
  mildernd : Bool
  /-- Bestimmt der Umstand schon die Strafdrohung (Tatbestand oder Qualifikation)? -/
  bestimmtStrafdrohung : Bool
  deriving DecidableEq, Repr

/-- § 32 Abs 2 Satz 1: Darf der Umstand in die Abwägung eingehen? Nur soweit er nicht schon die Strafdrohung bestimmt (RS0130193).
    @key p32/abs2/satz1 -/
def zuBeruecksichtigen (u : Umstand) : Bool := !u.bestimmtStrafdrohung

/-- Die in die Abwägung eingehenden Umstände. -/
def abwaegungsliste (us : List Umstand) : List Umstand := us.filter zuBeruecksichtigen

/-- **Beispiel (RS0090945):** Die schwere Körperverletzung, die schon die Qualifikation bewirkt, zählt nicht; eine darüber
    hinausgehende besondere Brutalität zählt. -/
theorem doppelverwertung_beispiel :
    abwaegungsliste [⟨false, true⟩, ⟨false, false⟩] = [⟨false, false⟩] := by
  decide

/-! ## Besondere Milderungsgründe (§ 34) -/

/-- Die Milderungsgründe des § 34 (Abs 1 Z 1 bis 19 und Abs 2). -/
inductive Milderungsgrund where
  /-- Z 1 erster Fall: Tat nach Vollendung des 18., vor Vollendung des 21. Lebensjahres. -/
  | z1Alter
  /-- Z 1 übrige Fälle: abnormer Geisteszustand, schwach an Verstand, Erziehung sehr vernachlässigt. -/
  | z1Sonst
  | z2OrdentlicherLebenswandel
  | z3AchtenswerteBeweggruende
  | z4Einwirkung
  | z5Unterlassung
  | z6Untergeordnet
  /-- Z 7: nur aus Unbesonnenheit. -/
  | z7Unbesonnenheit
  /-- Z 8: allgemein begreifliche heftige Gemütsbewegung. -/
  | z8Gemuetsbewegung
  | z9Gelegenheit
  | z10Notlage
  | z11Naehe
  | z12Rechtsirrtum
  /-- Z 13: kein Schaden trotz Vollendung oder Versuch (RS0108961). -/
  | z13KeinSchaden
  | z14Enthaltung
  | z15Bemuehen
  | z16Stellung
  /-- Z 17: reumütiges Geständnis oder wesentlicher Beitrag zur Wahrheitsfindung (RS0091460). -/
  | z17
  | z18Wohlverhalten
  | z19Betroffen
  /-- Abs 2: unverhältnismäßig lange Verfahrensdauer (RS0114926). -/
  | verfahrensdauer
  /-- Andere Milderungsgründe („insbesondere“). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 34 Abs 1 Z 1 erster Fall: Liegt das Alter zur Tatzeit im Bereich des Milderungsgrundes? -/
def jungerErwachsener (alterBeiTat : Nat) : Bool := decide (18 ≤ alterBeiTat) && decide (alterBeiTat < 21)

/-- § 34 Abs 1 und 2 mit § 32 Abs 2 Satz 1: Zählt ein vorliegender Milderungsgrund? Der Altersmilderungsgrund nur ohne § 36
    (RS0091277); Unbesonnenheit und Gemütsbewegung nicht, wenn sie Folge einer vorwerfbaren Berauschung sind (RS0090992).
    @key p34/abs1, p34/abs2 -/
def zaehlt (g : Milderungsgrund) (alterBeiTat : Nat) (paragraph36Angewendet vorwerfbarBerauscht : Bool) : Bool :=
  match g with
  | .z1Alter => jungerErwachsener alterBeiTat && !paragraph36Angewendet
  | .z7Unbesonnenheit | .z8Gemuetsbewegung => !vorwerfbarBerauscht
  | _ => true

/-- **Satz (§ 34 Abs 1 Z 1):** Grenzen 18 und 21 Jahre. -/
theorem junger_erwachsener_grenzen :
    zaehlt .z1Alter 17 false false = false ∧ zaehlt .z1Alter 18 false false = true ∧
    zaehlt .z1Alter 20 false false = true ∧ zaehlt .z1Alter 21 false false = false := by
  decide

/-- **Befund (RS0091277):** Neben § 36 zählt der Altersmilderungsgrund nicht. -/
theorem alter_nicht_doppelt : zaehlt .z1Alter 19 true false = false := by decide

/-- **Befund (RS0090992):** Unbesonnenheit nach vorwerfbarer Berauschung mildert nicht; andere Gründe bleiben. -/
theorem unbesonnenheit_nach_rausch :
    zaehlt .z7Unbesonnenheit 30 false true = false ∧ zaehlt .z17 30 false true = true := by
  decide

/-! ## Berauschung (§ 35) -/

/-- Die Lage zu § 35. -/
structure Rausch where
  /-- Hat der Täter in einem die Zurechnungsfähigkeit nicht ausschließenden Rauschzustand gehandelt, der sie herabsetzte? Bloße
      Berauschung genügt nicht (RS0110801). -/
  herabgesetzt : Wertung := .offen
  /-- Musste er beim Genuss auf Grund konkreter Anhaltspunkte mit einer Straftat rechnen (RS0091054, RS0091073, RS0091087)? -/
  mussteMitTatRechnen : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 35: Ist die Berauschung mildernd? Nur soweit die Herabsetzung nicht durch den Vorwurf aufgewogen wird. Das Gesetz stuft
    (*nur insoweit*); das Modell beantwortet nur, ob die Berauschung überhaupt mildernd ist, nicht wie stark.
    @key p35/t1 -/
def rauschMildernd (r : Rausch) : Wertung := Wertung.und r.herabgesetzt (Wertung.nicht r.mussteMitTatRechnen)

/-- **Satz (§ 35):** Die vier Fälle. -/
theorem rausch_faelle :
    rauschMildernd ⟨.ja, .nein⟩ = .ja ∧ rauschMildernd ⟨.ja, .ja⟩ = .nein ∧ rauschMildernd ⟨.nein, .nein⟩ = .nein ∧
    rauschMildernd ⟨.ja, .offen⟩ = .offen := by
  decide

/-- **Befund (RS0110801):** Ohne Feststellung zur Herabsetzung bleibt es offen oder verneint, nie mildernd. -/
theorem rausch_offen_ohne_feststellung (w : Wertung) : rauschMildernd ⟨.offen, w⟩ ≠ .ja := by
  cases w <;> decide

/-! ## Personen unter 21 Jahren (§ 36) -/

/-- § 36: Strafdrohung für eine Person, die zur Zeit der Tat (bei einer Tat über die Altersgrenze hinweg: am Ende, RS0117077) das
    21. Lebensjahr noch nicht vollendet hat; `jgg19` sind die Strafdrohungen des § 19 JGG (Eingabe). Die Änderung betrifft den
    Strafrahmen selbst (RS0119279).
    @key p36/t1 -/
def strafdrohung36 (jgg19 : Strafrahmen → Strafrahmen) (alterAmTatende : Nat) (rahmen : Strafrahmen) : Strafrahmen :=
  if alterAmTatende < 21 then jgg19 rahmen else rahmen

/-- **Satz (§ 36):** Grenze bei 21 Jahren, mit einer beliebigen Abbildung für § 19 JGG. -/
theorem p36_grenze (jgg19 : Strafrahmen → Strafrahmen) (r : Strafrahmen) :
    strafdrohung36 jgg19 20 r = jgg19 r ∧ strafdrohung36 jgg19 21 r = r := by
  simp [strafdrohung36]

/-! ## Geldstrafe statt Freiheitsstrafe (§ 37) -/

/-- Ergebnis zu § 37. -/
inductive Ergebnis37 where
  /-- Abs 1: Es ist auf Geldstrafe zu erkennen. -/
  | geldstrafePflicht
  /-- Abs 2: Geldstrafe ist zulässig. -/
  | geldstrafeZulaessig
  /-- Die Präventionsvoraussetzungen fehlen. -/
  | freiheitsstrafeNoetig
  /-- § 37 greift nicht (Strafdrohung oder Strafe zu hoch). -/
  | nichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- Höchstzahl der Tagessätze nach § 37. -/
def hoechstTagessaetze37 : Nat := 720

/-- § 37: `rahmen` ist die Strafdrohung ohne Erhöhung nach §§ 39 und 313 (RS0125293, RS0089879), `strafeMonate` die sonst
    verhängte Freiheitsstrafe; `spezialNoetig`: bedarf es der Freiheitsstrafe, um den Täter abzuhalten; `generalGenuegt`: genügt
    die Geldstrafe gegenüber anderen.
    @key p37/abs1, p37/abs2 -/
def geldstrafe37 (rahmen : Strafrahmen) (strafeMonate : Nat) (spezialNoetig generalGenuegt : Wertung) : Ergebnis37 :=
  if 12 < strafeMonate then .nichtAnwendbar
  else if rahmen.hoechstens 60 then
    match spezialNoetig with
    | .ja => .freiheitsstrafeNoetig
    | .nein => .geldstrafePflicht
    | .offen => .offen
  else if rahmen.hoechstens 120 then
    match Wertung.und (Wertung.nicht spezialNoetig) generalGenuegt with
    | .ja => .geldstrafeZulaessig
    | .nein => .freiheitsstrafeNoetig
    | .offen => .offen
  else .nichtAnwendbar

/-- **Satz (§ 37):** Grenzen an beiden Seiten. -/
theorem geldstrafe37_grenzen :
    geldstrafe37 (Strafrahmen.bis 60) 12 .nein .nein = .geldstrafePflicht ∧
    geldstrafe37 (Strafrahmen.bis 60) 13 .nein .nein = .nichtAnwendbar ∧
    geldstrafe37 (Strafrahmen.bis 60) 12 .ja .ja = .freiheitsstrafeNoetig ∧
    geldstrafe37 (Strafrahmen.bis 61) 12 .nein .nein = .freiheitsstrafeNoetig ∧
    geldstrafe37 (Strafrahmen.bis 61) 12 .nein .ja = .geldstrafeZulaessig ∧
    geldstrafe37 (Strafrahmen.bis 120) 12 .nein .ja = .geldstrafeZulaessig ∧
    geldstrafe37 (Strafrahmen.bis 121) 12 .nein .ja = .nichtAnwendbar ∧
    geldstrafe37 Strafrahmen.zehnBisZwanzigOderLebenslang 12 .nein .ja = .nichtAnwendbar ∧
    hoechstTagessaetze37 = 720 := by
  decide

/-- **Satz (§ 37 Abs 1):** Nach Abs 1 kommt es auf die Generalprävention nicht an. -/
theorem abs1_ohne_generalpraevention (w w' : Wertung) (m : Nat) :
    geldstrafe37 (Strafrahmen.bis 36) m .nein w = geldstrafe37 (Strafrahmen.bis 36) m .nein w' := by
  simp [geldstrafe37, Strafrahmen.hoechstens, Strafrahmen.mehrAls, Strafrahmen.bis]

end AustrianLawLean.StGB.Strafbemessung
