import AustrianLawLean.GSVG.PvBemessung

/-!
# BSVG: Bemessungsgrundlage und Beitragsgrundlagen in der Pensionsversicherung (§§ 113, 114, 116 bis 118, 118c)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 113 (`NOR40043381`), § 114 (`NOR40043382`), § 116 (`NOR40022082`), § 117 (`NOR40006156`),
§ 118 (`NOR40060115`), § 118c (`NOR40006160`). § 115 steht nicht im Gesetz. BGBl. I Nr. 146/2026 ändert diese Paragraphen
nicht (§ 424 betrifft nur § 24 Abs 6).

Ergänzend gelesen: § 287 Abs 4 und 6 BSVG (Übergangsbestimmung, keine eigene Fassung hier).

**Personenkreis:** §§ 113 bis 117 rechnet das Modell nur für vor 1955 Geborene. Für Jahrgänge ab 1955 bestimmt sich die Höhe
nach dem Pensionskonto des APG (§ 1 Abs 3 APG, `APG.Pensionskonto`); die Funktionen geben dann `none`. Die Übergangszahl der
höchsten Monate (2027: 468) steht in § 287 Abs 4, der Abzug beim Prozentsatz der Kindererziehung in § 287 Abs 6; beides wortgleich
im Ergebnis mit § 607 Abs 4 und 6 ASVG.

**Verhältnis zu GSVG §§ 122 bis 127c** (`GSVG.PvBemessung`): §§ 113, 114, 116, 117 und die Rechenschritte des § 118 stimmen in der
Sache überein und rechnen mit denselben Funktionen. Abweichungen des BSVG, am Text gelesen:
* § 113 Abs 3 Z 1 nennt die Grenzen 1. Jänner 1972 (BSVG), 1956 (ASVG) und 1958 (GSVG).
* § 118 Abs 2: Grundsumme sind die BSVG-Grundlagen, zu denen die ASVG-Jahresgrundlagen und die GSVG-Grundlagen kommen.
* § 118 Abs 6 Satz 2 nennt die Höchstbeitragsgrundlage nach § 23 Abs 9 lit a.
* § 118c ordnet die Beitragsgrundlagen nach Zeiten, vor 1978 nach Anlage 1 mit Versicherungsklassen.

Zitate:
* **§ 113 Abs 1 BSVG:** „ist die Summe der 480 höchsten monatlichen Gesamtbeitragsgrundlagen (§ 118)“, „geteilt durch 560“.
* **§ 117 BSVG:** „gleich einem Vierzehntel der Bemessungsgrundlage, die für die Leistungen der Unfallversicherung gilt“.
* **§ 118 Abs 6 BSVG:** „darf den Betrag der im jeweiligen Beitragsjahr geltenden bzw. in Geltung gestandenen
  Höchstbeitragsgrundlage (§ 23 Abs. 9 lit. a) in der Pensionsversicherung nicht übersteigen.“
* **§ 118c BSVG:** „nach dem 31. Dezember 1977 die Beitragsgrundlage gemäß § 12 des Bauern-Pensionsversicherungsgesetzes bzw.
  gemäß § 23 dieses Bundesgesetzes;“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, erste 10 Treffer je Paragraph): §§ 117, 118c je 0 Treffer; § 113 3, § 114 3, § 116 2,
§ 118 4 Treffer, alle gelesen. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0115941** (`ECLI:AT:OGH0002:2001:RS0115941`): »In § 113 Abs 1 Satz 1 BSVG werden nur Beitragsmonate angesprochen,
  nicht aber Ersatzzeiten.« Die Monatsliste enthält nur Beitragsmonate.
* **OGH RS0111597** (`ECLI:AT:OGH0002:1999:RS0111597`): »Der Unterschied zwischen den beiden Fällen liegt nur in der Zahl der
  berücksichtigten Beitragsmonate und im Teiler.« Der Zeitraum ist derselbe.
* **OGH RS0115943** (`ECLI:AT:OGH0002:2001:RS0115943`): »Die Gesamtbemessungsgrundlage ist ein (gewichteter) Durchschnitt der
  "Bemessungsgrundlage zum Stichtag" (§§ 113 beziehungsweise 117 BSVG) und der Bemessungsgrundlage für Kindererziehungszeiten«
  (gekürzt).
* **OGH RS0008973** (`ECLI:AT:OGH0002:1989:RS0008973`): Bei einem gerichtlichen Ausgleich ist »nur der der Ausgleichsquote
  entsprechende Teil der Beitragsgrundlagen« heranzuziehen (gekürzt). Die Grundlagen sind Eingaben, nach Abzug.
* **OGH RS0114268** (`ECLI:AT:OGH0002:2000:RS0114268`): Auch bei überhöht vorgeschriebenen Beiträgen ist die Bemessung »aus
  den dem Gesetz entsprechenden (richtigen) Beitragsgrundlagen« zu ermitteln (gekürzt).
* **OGH RS0106553** und **RS0106554** (`ECLI:AT:OGH0002:1996:RS0106553`) betreffen die alte Fassung des § 114.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Annahmen:** (1) Beträge in Cent. (2) Aufwertungsfaktoren, Höchstbeitragsgrundlagen und Richtsatz sind Eingaben. (3) Der Faktor
vor 1971 wird kaufmännisch auf drei Stellen gerundet. (4) Die Tabelle der Anlage 1 ist nicht gerechnet.

## Nicht modelliert

@nicht-modelliert p113/abs4/satz1: die Bemessungsgrundlage gilt für alle Versicherungsmonate, außer das Gesetz bestimmt anderes; die Zusammenfassung mit den Sonderfällen rechnet `gesamtbemessung`
@nicht-modelliert p113/abs4/satz2: Anmerkung des RIS zum aufgehobenen Abs 5, kein Normtext
@nicht-modelliert p114/abs3/satz2: Anmerkung des RIS zum aufgehobenen Abs 4, kein Normtext
@nicht-modelliert p116/t1/satz1: Zweck der Gesamtbemessungsgrundlage für den Steigerungsbetrag nach §§ 130 ff, die nicht Teil dieses Pakets sind
@nicht-modelliert p116/t1/satz3: Monate nach § 130 Abs 3 sind Versicherungsmonaten gleichzuhalten, § 130 ist nicht Teil dieses Pakets; sie erhöhen die Monatszahl der Eingabe
@nicht-modelliert p118/abs1: Verweis auf die Abs 2 bis 6 und 8, die einzeln gerechnet werden
@nicht-modelliert p118/abs4/satz3: Tage mit neutralen Zeiten oder ohne Krankengeldanspruch zählen als Versicherungstage, sie sind in der Tageszahl der Eingabe enthalten
@nicht-modelliert p118/abs9: Definition des Beitragsjahres, die Zuordnung der Beitragszeiträume zu den Jahren der Eingabe

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`, ein Prozess). Verbliebene Überlebende sind gleichwertig: `hoechstImJahr` ist ein Maximum
(Vertauschen ändert nichts), die Daten im Testwert `m` wirken nicht. Die übrigen Funktionen ohne Mutanten reichen nur an die
GSVG-Funktion weiter.
-/

-- Modultabelle: §§ 113, 114, 116 bis 118, 118c BSVG, OGH RS0111597 | `bsvg_grundlage_klassen`, `bsvg_zwei_grundlagen`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvBemessung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ASVG.Bemessungsgrundlage242 (Bruch)
open AustrianLawLean.ASVG.WartezeitPension236 (Deckung239)
open AustrianLawLean.GSVG.PvBemessung (Monat122)

/-! ## § 113: die Bemessungsgrundlage -/

/-- § 113 Abs 1 bis 3: Bemessungsgrundlage in Cent aus den höchsten Gesamtbeitragsgrundlagen, geteilt durch die um ein
Sechstel erhöhte Zahl, auf Cent aufgerundet. Die Zahl der höchsten Monate steigt bis 2028 (§ 287 Abs 4). Die Monate tragen,
ob sie nach Abs 3 Z 2 bis 6 außer Betracht bleiben können. `none` für ab 1955 Geborene, vor August 2009 und ohne Monate.
    @key p113/abs1/satz1
    @key p113/abs1/satz3
    @key p113/abs2/satz1
    @key p113/abs2/z1
    @key p113/abs2/z2
    @key p113/abs3/satz1
    @key p113/abs3/z1/lita
    @key p113/abs3/z1/litb
    @key p113/abs3/z1/litc
    @key p113/abs3/z2
    @key p113/abs3/z3
    @key p113/abs3/z4
    @key p113/abs3/z5
    @key p113/abs3/z6 -/
def bemessungsgrundlage (stichtag geburt : Datum) (monate : List Monat122) (erziehungsMonateJeKind : List Nat)
    (hospizMonate : Nat) : Option Nat :=
  GSVG.PvBemessung.bemessungsgrundlage122 stichtag geburt monate erziehungsMonateJeKind hospizMonate

/-- § 113 Abs 1 Satz 2: Am Stichtag noch nicht nach § 25 Abs 6 GSVG nachbemessene vorläufige Grundlagen gelten als endgültig.
    @key p113/abs1/satz2 -/
def grundlageAmStichtag (vorlaeufig : Nat) (nachbemessen : Option Nat) : Nat :=
  GSVG.PvBemessung.grundlageAmStichtag vorlaeufig nachbemessen

/-! ## §§ 114, 116 und 117 -/

/-- § 114 Abs 1: Richtsatz (Parameter, § 141 Abs 1 lit a sublit bb) um 50 % erhöht, bis 2027 je Jahr vor 2028 um zwei Punkte
weniger (§ 287 Abs 6). `none` vor 2004 und für ab 1955 Geborene.
    @key p114/abs1 -/
def bemessungKindererziehung (stichtagsjahr geburtsjahr richtsatzCent : Nat) : Option Rat :=
  GSVG.PvBemessung.bemessungKindererziehung stichtagsjahr geburtsjahr richtsatzCent

/-- § 114 Abs 2 und 3: Bemessungsgrundlage eines Monats, in dem sich die Kindererziehung mit anderen Zeiten deckt, aus jener
nach §§ 113, 117 (`bg113`) und jener nach Abs 1 (`bg114`).
    @key p114/abs2/satz1
    @key p114/abs2/satz2
    @key p114/abs3/satz1 -/
def bemessungImMonat (d : Deckung239) (bg113 bg114 : Rat) : Rat := GSVG.PvBemessung.bemessungImMonat d bg113 bg114

/-- § 116 Satz 2 und 4: Gesamtbemessungsgrundlage aus Paaren (Bemessungsgrundlage, Versicherungsmonate) aller Gesetze, auf
Cent aufgerundet; ohne Monate und für ab 1955 Geborene `none`.
    @key p116/t1/satz2
    @key p116/t1/satz4 -/
def gesamtbemessung (geburtsjahr : Nat) (teile : List (Nat × Nat)) : Option Nat :=
  GSVG.PvBemessung.gesamtbemessung geburtsjahr teile

/-- § 117: Lässt sich die Grundlage nach § 113 Abs 1 nicht ermitteln, ein Vierzehntel der Bemessungsgrundlage der
Unfallversicherung.
    @key p117/t1 -/
def bemessungsgrundlage117 (bg113 : Option Nat) (unfallBemessungsgrundlage : Nat) : Bruch :=
  GSVG.PvBemessung.bemessungsgrundlage126 bg113 unfallBemessungsgrundlage

/-! ## § 118: Gesamtbeitragsgrundlagen -/

/-- § 118 Abs 2 Satz 1 und 4: Jahressumme: die BSVG-Grundlagen zusammen, dazu ASVG-Jahresgrundlage samt Sonderzahlungen bis zum
Höchstbetrag und GSVG-Grundlagen.
    @key p118/abs2/satz1
    @key p118/abs2/satz4 -/
def jahressumme (bsvg asvgJahresgrundlage sonderzahlungen hoechstbetragSonderzahlung gsvg : Nat) : Nat :=
  GSVG.PvBemessung.jahressumme gsvg asvgJahresgrundlage sonderzahlungen hoechstbetragSonderzahlung bsvg

/-- § 118 Abs 2 Satz 2 und 3: Grundlagen vor 1971 mit dem Faktor aus dem Aufwertungsfaktor 1970 durch jenen der Grundlage, auf
drei Stellen gerundet (Eingaben in Tausendsteln).
    @key p118/abs2/satz2
    @key p118/abs2/satz3 -/
def faktorisiert (jahr grundlage aufwertung1970 aufwertungJahr : Nat) : Option Bruch :=
  GSVG.PvBemessung.bsvgGrundlage jahr grundlage aufwertung1970 aufwertungJahr

/-- § 118 Abs 3: ASVG-Jahresgrundlage für Pflichtbeitragsmonate: Tagesgrundlage mal Beitragstage; ein voller Monat
durchlaufender Versicherung zählt 30 Tage.
    @key p118/abs3/satz1
    @key p118/abs3/satz2 -/
def jahresgrundlageAsvg (tages : Bruch) (durchlaufendUndVoll : Bool) (kalendertage : Nat) : Bruch :=
  GSVG.PvBemessung.jahresgrundlageAsvg tages durchlaufendUndVoll kalendertage

/-- § 118 Abs 4 Satz 1 und 2: Jahresgrundlage der übrigen Zeiten, die Tagesgrundlage auf die Höchstbeitragsgrundlage begrenzt.
    @key p118/abs4/satz1
    @key p118/abs4/satz2 -/
def jahresgrundlageUebrige (tagesCent hoechstJeTag versicherungstage : Nat) : Bruch :=
  GSVG.PvBemessung.jahresgrundlageUebrige tagesCent hoechstJeTag versicherungstage

/-- § 118 Abs 5: Der Beitragsmonat unmittelbar vor dem Stichtag bleibt außer Betracht; gibt es nur diesen, Tagesgrundlage mal
30. `none` ohne Monate.
    @key p118/abs5/satz1
    @key p118/abs5/satz2
    @key p118/abs5/satz3 -/
def jahresgrundlageStichtagsjahr (tages : Bruch) (tageOhneVormonat monate : Nat) : Option Bruch :=
  GSVG.PvBemessung.jahresgrundlageStichtagsjahr tages tageOhneVormonat monate

/-- § 118 Abs 6 und 7: monatliche Gesamtbeitragsgrundlage (Pflicht oder freiwillig): Jahressumme durch die Beitragsmonate,
höchstens die monatliche Höchstbeitragsgrundlage nach § 23 Abs 9 lit a (Parameter). `none` ohne Monate.
    @key p118/abs6/satz1
    @key p118/abs6/satz2
    @key p118/abs7 -/
def monatsgrundlage (summe beitragsmonate hoechstMonat : Nat) : Option Bruch :=
  GSVG.PvBemessung.monatsgrundlage summe beitragsmonate hoechstMonat

/-- § 118 Abs 8: Aufwertung mit dem am Stichtag oder Bemessungszeitpunkt (§ 134) geltenden Aufwertungsfaktor (Tausendstel).
    @key p118/abs8 -/
def aufgewertet (monatlich : Bruch) (faktorTausendstel : Nat) : Bruch :=
  GSVG.PvBemessung.aufgewertet monatlich faktorTausendstel

/-- § 118 Abs 10: Bei einer Änderung der Höchstbeitragsgrundlage im Jahr gilt für das ganze Jahr die höhere.
    @key p118/abs10 -/
def hoechstImJahr (vorher nachher : Nat) : Nat := GSVG.PvBemessung.hoechstImJahr vorher nachher

/-! ## § 118c: Beitragsgrundlage -/

/-- Art der Beitragszeit mit einem Tag darin. -/
inductive Art118c where
  /-- Pflichtversicherung (Z 1 bis 3). -/
  | pflicht (zeit : Datum)
  /-- Weiter- oder Selbstversicherung (Z 4 bis 6). -/
  | freiwillig (zeit : Datum)
  /-- Zeiten nach § 106 Abs 1 Z 6 mit geleistetem Überweisungsbetrag (Z 7). -/
  | bezuege

/-- Welche Versicherungsklasse der Anlage 1 gilt. -/
inductive Klasse118c where
  /-- in die die Person für die Beiträge eingereiht war. -/
  | eingereiht
  /-- in die sie einzureihen gewesen wäre. -/
  | waereEinzureihen
  /-- Versicherungsklasse I. -/
  | eins
  deriving DecidableEq

/-- Woraus die Beitragsgrundlage kommt. -/
inductive Grundlage118c where
  /-- § 12 BPVG oder § 23 BSVG. -/
  | pflichtNachGesetz
  /-- § 17 BPVG oder § 28 BSVG. -/
  | freiwilligNachGesetz
  /-- Anlage 1, Werte des Kalenderjahres `jahr`, Klasse `klasse`. -/
  | anlage1 (jahr : Nat) (klasse : Klasse118c)
  /-- § 12 Abs 1 BBezG oder die Bezüge nach dem Bezügegesetz. -/
  | bezuege
  deriving DecidableEq

/-- § 118c Z 1 bis 7: Quelle der Beitragsgrundlage.
    @key p118c/t1/satz1
    @key p118c/z1
    @key p118c/z2
    @key p118c/z3
    @key p118c/z4
    @key p118c/z5
    @key p118c/z6
    @key p118c/z7 -/
def grundlageQuelle : Art118c → Grundlage118c
  | .pflicht z =>
    if (⟨1978, 1, 1⟩ : Datum).le z then .pflichtNachGesetz
    else if (⟨1971, 1, 1⟩ : Datum).le z then .anlage1 z.jahr .eingereiht
    else .anlage1 1970 .waereEinzureihen
  | .freiwillig z =>
    if (⟨1978, 1, 1⟩ : Datum).le z then .freiwilligNachGesetz
    else if (⟨1971, 1, 1⟩ : Datum).le z then .anlage1 z.jahr .eingereiht
    else .anlage1 1970 .eins
  | .bezuege => .bezuege

/-! ## Sätze -/

private def m (g : Nat) (z : Option GSVG.PvBemessung.Ziffer122) : Monat122 := ⟨g, .bsvg, ⟨2010, 1, 1⟩, z⟩

/-- Für 1954 Geborene: zwei Grundlagen durch 7/6 der Zahl. Vor 1972 zählen BSVG-Monate nur, wenn es keine späteren gibt. -/
theorem bsvg_zwei_grundlagen :
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 70000 none] [] 0 = some 60000 ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, ⟨900000, .bsvg, ⟨1971, 12, 1⟩, none⟩] [] 0 = some 60000 ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1954, 1, 1⟩ [⟨70000, .bsvg, ⟨1971, 12, 1⟩, none⟩] [] 0 = some 60000 ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1955, 1, 1⟩ [m 70000 none] [] 0 = none ∧
    grundlageAmStichtag 100 none = 100 ∧ grundlageAmStichtag 100 (some 130) = 130 := by decide

theorem kinder_und_gesamt_bsvg :
    bemessungKindererziehung 2027 1954 100000 = some 148000 ∧ bemessungKindererziehung 2028 1954 100000 = some 150000 ∧
    bemessungKindererziehung 2003 1954 100000 = none ∧ bemessungKindererziehung 2027 1955 100000 = none ∧
    bemessungImMonat .andere 100 150 = 250 ∧ bemessungImMonat .keine 100 150 = 150 ∧
    bemessungImMonat .pflege18aOderWochengeld 100 150 = 100 ∧ bemessungImMonat .leistungsunwirksam 100 150 = 150 ∧
    gesamtbemessung 1954 [(1000, 3), (2000, 1)] = some 1250 ∧ gesamtbemessung 1955 [(1000, 3)] = none ∧
    (bemessungsgrundlage117 none 1400).zaehler = 1400 ∧ (bemessungsgrundlage117 none 1400).nenner = 14 ∧
    (bemessungsgrundlage117 (some 5) 1400).zaehler = 5 ∧ (bemessungsgrundlage117 (some 5) 1400).nenner = 1 := by
  decide +kernel

theorem monatsrechnung_beispiele :
    jahressumme 100 200 50 40 7 = 347 ∧
    (faktorisiert 1970 1000 1500 1000).map (·.zaehler) = some 1500000 ∧
    (faktorisiert 1971 1000 1500 1000).map (·.zaehler) = some 1000 ∧ (faktorisiert 1970 1 1 0) = none ∧
    (jahresgrundlageAsvg ⟨100, 1⟩ true 31).zaehler = 3000 ∧ (jahresgrundlageAsvg ⟨100, 1⟩ false 31).zaehler = 3100 ∧
    (jahresgrundlageUebrige 500 400 10).zaehler = 4000 ∧ (jahresgrundlageStichtagsjahr ⟨100, 1⟩ 0 1).map (·.zaehler) = some 3000 ∧
    (jahresgrundlageUebrige 300 400 10).zaehler = 3000 ∧ (monatsgrundlage 300 2 100).map (·.zaehler) = some 100 ∧ monatsgrundlage 300 0 100 = none ∧
    (aufgewertet ⟨1000, 1⟩ 1500).zaehler = 1500000 ∧ hoechstImJahr 5 7 = 7 := by decide

/-- Vor 1978 kommt die Grundlage aus den Klassen der Anlage 1, vor 1971 mit den Werten von 1970. -/
theorem bsvg_grundlage_klassen :
    grundlageQuelle (.pflicht ⟨1978, 1, 1⟩) = .pflichtNachGesetz ∧
    grundlageQuelle (.pflicht ⟨1977, 12, 31⟩) = .anlage1 1977 .eingereiht ∧
    grundlageQuelle (.pflicht ⟨1971, 1, 1⟩) = .anlage1 1971 .eingereiht ∧
    grundlageQuelle (.pflicht ⟨1970, 12, 31⟩) = .anlage1 1970 .waereEinzureihen ∧
    grundlageQuelle (.freiwillig ⟨1978, 1, 1⟩) = .freiwilligNachGesetz ∧
    grundlageQuelle (.freiwillig ⟨1977, 12, 31⟩) = .anlage1 1977 .eingereiht ∧
    grundlageQuelle (.freiwillig ⟨1971, 1, 1⟩) = .anlage1 1971 .eingereiht ∧
    grundlageQuelle (.freiwillig ⟨1970, 12, 31⟩) = .anlage1 1970 .eins ∧ grundlageQuelle .bezuege = .bezuege := by
  decide

end AustrianLawLean.BSVG.PvBemessung
