import AustrianLawLean.ASVG.WartezeitPension236
import AustrianLawLean.ASVG.Bemessungsgrundlage242

/-!
# GSVG: Bemessungsgrundlage, Beitragsgrundlagen und Erstattung in der Pensionsversicherung (§§ 122 bis 127c)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 122 (`NOR40043321`),
§ 123 (`NOR40043324`), § 125 (`NOR40021941`), § 126 (`NOR12098614`), § 127 (`NOR40060148`), § 127b (`NOR40210907`),
§ 127c (`NOR40021942`). § 124 ist aufgehoben. BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

**Personenkreis:** §§ 122 bis 126 rechnet das Modell nur für vor 1955 Geborene. Für Jahrgänge ab 1955 bestimmt sich die Höhe
nach dem Pensionskonto des APG (§ 1 Abs 3 APG, `APG.Pensionskonto`); die Funktionen geben dann `none`. Die Übergangszahl der
höchsten Monate steht in § 298 Abs 4 und 6 GSVG, wortgleich im Ergebnis mit § 607 Abs 4 und 6 ASVG.

Zitate:
* **§ 122 Abs 1 GSVG:** „ist die Summe der 480 höchsten monatlichen Gesamtbeitragsgrundlagen (§ 127)“, „geteilt durch 560“;
  „Die Bemessungsgrundlage ist auf Cent aufzurunden.“
* **§ 126 GSVG:** „gleich einem Vierzehntel der Bemessungsgrundlage, die für die Leistungen der Unfallversicherung gilt“.
* **§ 127b Abs 1 GSVG:** „so hat die versicherte Person Anspruch auf Beitragserstattung nach Abs. 2.“
* **§ 127b Abs 2 GSVG:** „45% der auf den Überschreitungsbetrag entfallenden Beiträge nach dem ASVG und“, „in voller Höhe,“.
* **§ 127c Abs 2 GSVG:** „darf jedoch 36,34 € nicht unterschreiten“.
* **§ 298 Abs 4 GSVG:** „im Jahr 2004 durch 192, im Jahr 2005 durch 204“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen: § 298 Abs 4 und 6 GSVG (`NOR40196050`), §§ 1 und 6 APG, § 12 Abs 1 APG (in `APG.Pensionskonto`).

## Rechtsprechung

Abgefragt am 31. 12. 2026 (Justiz): `GSVG §122` 4 Treffer, gelesen; `GSVG §127` und `GSVG §127b` je 0 Treffer in den
Rechtssätzen. VwGH: `GSVG §127b` 4 Treffer, gelesen (sie betreffen frühere Fassungen und die Differenzvorschreibung);
`GSVG §122` 2 und `GSVG §127` 1 Treffer, nicht gelesen.

* **OGH RS0111597** (`ECLI:AT:OGH0002:1999:RS0111597`): »Der Unterschied zwischen den beiden Fällen liegt nur in der Zahl der
  berücksichtigten Beitragsmonate und im Teiler.« Der Zeitraum ist in beiden Fällen derselbe.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Unter 36,34 Euro fällt keine Beitragsgrundlage (`mindestgrundlage_127c`).**
* **Die Erstattung bei ASVG und GSVG zugleich: 45 Prozent der ASVG-Beiträge und die ganzen GSVG-Beiträge auf den
  Überschreitungsbetrag (`erstattung_anteile`).**
* **Ohne GSVG- oder FSVG-Beiträge gibt es keine Erstattung nach dem GSVG (`erstattung_nur_asvg`).**

**Annahmen:** (1) Beträge in Cent. (2) Die Aufwertungsfaktoren, die Höchstbeitragsgrundlagen und die auf den
Überschreitungsbetrag entfallenden Beiträge sind Eingaben. (3) Der Faktor für BSVG-Grundlagen wird kaufmännisch auf drei
Stellen gerundet. (4) Die Zahl der Gesamtbeitragsgrundlagen der Übergangsjahre folgt § 298 Abs 4 GSVG.

## Nicht modelliert

@nicht-modelliert p122/abs4/satz1: die Bemessungsgrundlage gilt für alle Versicherungsmonate, außer das Gesetz bestimmt anderes; die Zusammenfassung mit den Sonderfällen rechnet `gesamtbemessung`
@nicht-modelliert p122/abs4/satz2: Anmerkung des RIS zum aufgehobenen Abs 5, kein Normtext
@nicht-modelliert p125/t1/satz1: Zweck der Gesamtbemessungsgrundlage für den Steigerungsbetrag nach §§ 139 ff, die nicht Teil dieses Pakets sind
@nicht-modelliert p125/t1/satz3: Monate nach § 139 Abs 3 sind Versicherungsmonaten gleichzuhalten, § 139 ist nicht Teil dieses Pakets; sie erhöhen die Monatszahl der Eingabe
@nicht-modelliert p127/abs1: Verweis auf die Abs 2 bis 6 und 8, die einzeln gerechnet werden
@nicht-modelliert p127/abs4/satz3: Tage mit neutralen Zeiten oder ohne Krankengeldanspruch zählen als Versicherungstage, sie sind in der Tageszahl der Eingabe enthalten
@nicht-modelliert p127/abs9: Definition des Beitragsjahres, die Zuordnung der Beitragszeiträume zu den Jahren der Eingabe
@nicht-modelliert p123/abs3/satz2: Anmerkung des RIS zu aufgehobenen Teilen, kein Normtext

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`): Überlebende sind gleichwertig: in `zu238` schließt die ASVG-Rechnung die Ziffern 3 bis 6 alle
gleich aus; `jahressumme`, `jahresgrundlageUebrige` und `hoechstImJahr` rechnen mit Minimum oder Maximum, dort ändert das
Vertauschen nichts. Das Datum im Testwert `m` wirkt nicht.
-/

-- Modultabelle: §§ 122 bis 127c GSVG, OGH RS0111597 | `mindestgrundlage_127c`, `erstattung_anteile`, `erstattung_nur_asvg`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvBemessung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ASVG.Bemessungsgrundlage242 (Bruch)
open AustrianLawLean.ASVG.WartezeitPension236 (Gesetz238 Ziffer238 Beitragsmonat238 Deckung239)

/-! ## § 122: die Bemessungsgrundlage -/

/-- § 122 Abs 3 Z 2 bis 6: warum ein Beitragsmonat außer Betracht bleiben kann. -/
inductive Ziffer122 where
  /-- Z 2: freiwillig neben Krankengeld, Arbeitslosengeld, Notstandshilfe oder Karenzgeld, oder Pflichtmonate mit
  Rehabilitation; nur wenn günstiger. -/
  | z2
  /-- Z 3: Beihilfe zum Lebensunterhalt. -/
  | z3
  /-- Z 4: Zeiten nach § 225 Abs 1 Z 5 oder § 226 Abs 2 lit c ASVG. -/
  | z4
  /-- Z 5: Überweisungsbetrag nach besonderem Pensionsbeitrag. -/
  | z5
  /-- Z 6: Lehrlingsentschädigung. -/
  | z6
  deriving DecidableEq

/-- Ein Beitragsmonat mit seiner Gesamtbeitragsgrundlage. -/
structure Monat122 where
  grundlage : Nat
  gesetz : Gesetz238
  monat : Datum
  ziffer : Option Ziffer122

/-- Die Z 5 (nur nach dem GSVG) wirkt wie die Z 3: immer außer Betracht. -/
private def zu238 (m : Monat122) : Beitragsmonat238 :=
  { grundlage := m.grundlage, gesetz := m.gesetz, monat := m.monat
    ziffer := m.ziffer.map fun
      | .z2 => .z2
      | .z3 => .z3
      | .z4 => .z4
      | .z5 => .z3
      | .z6 => .z5 }

/-- § 122 Abs 1 bis 3: Bemessungsgrundlage in Cent aus den höchsten Gesamtbeitragsgrundlagen, geteilt durch die um ein
Sechstel erhöhte Zahl, auf Cent aufgerundet. Die Zahl der höchsten Monate steigt bis 2028 (§ 298 Abs 4). `none` für ab 1955
Geborene, vor August 2009 und ohne Monate.
    @key p122/abs1/satz1
    @key p122/abs1/satz3
    @key p122/abs2/satz1
    @key p122/abs2/z1
    @key p122/abs2/z2
    @key p122/abs3/satz1
    @key p122/abs3/z1/lita
    @key p122/abs3/z1/litb
    @key p122/abs3/z1/litc
    @key p122/abs3/z2
    @key p122/abs3/z3
    @key p122/abs3/z4
    @key p122/abs3/z5
    @key p122/abs3/z6 -/
def bemessungsgrundlage122 (stichtag geburt : Datum) (monate : List Monat122) (erziehungsMonateJeKind : List Nat)
    (hospizMonate : Nat) : Option Nat :=
  ASVG.WartezeitPension236.bemessungsgrundlage stichtag geburt (monate.map zu238) erziehungsMonateJeKind hospizMonate

/-- § 122 Abs 1 Satz 2: Am Stichtag noch nicht nachbemessene vorläufige Grundlagen gelten als endgültig.
    @key p122/abs1/satz2 -/
def grundlageAmStichtag (vorlaeufig : Nat) (nachbemessen : Option Nat) : Nat := nachbemessen.getD vorlaeufig

/-! ## § 123: Kindererziehung -/

/-- § 123 Abs 1: Richtsatz (Parameter, § 150 Abs 1 lit a sublit bb) um 50 % erhöht, bis 2027 je Jahr vor 2028 um zwei Punkte
weniger (§ 298 Abs 6). `none` vor 2004 und für ab 1955 Geborene.
    @key p123/abs1 -/
def bemessungKindererziehung (stichtagsjahr geburtsjahr richtsatzCent : Nat) : Option Rat :=
  ASVG.WartezeitPension236.bemessungKindererziehung stichtagsjahr geburtsjahr richtsatzCent

/-- § 123 Abs 2 und 3: die Bemessungsgrundlage eines Monats mit sich deckender Kindererziehung aus jener nach §§ 122, 126
(`bg122`) und jener nach Abs 1 (`bg123`).
    @key p123/abs2/satz1
    @key p123/abs2/satz2
    @key p123/abs3/satz1 -/
def bemessungImMonat (d : Deckung239) (bg122 bg123 : Rat) : Rat :=
  ASVG.WartezeitPension236.bemessungImMonat d bg122 bg123

/-! ## §§ 125 und 126 -/

/-- § 125 Satz 2 und 4: Gesamtbemessungsgrundlage aus Paaren (Bemessungsgrundlage, Versicherungsmonate) aller Gesetze, auf
Cent aufgerundet; ohne Monate und für ab 1955 Geborene `none`.
    @key p125/t1/satz2
    @key p125/t1/satz4 -/
def gesamtbemessung (geburtsjahr : Nat) (teile : List (Nat × Nat)) : Option Nat :=
  ASVG.WartezeitPension236.gesamtbemessung geburtsjahr teile

/-- § 126: Lässt sich die Grundlage nach § 122 Abs 1 nicht ermitteln, ein Vierzehntel der Bemessungsgrundlage der
Unfallversicherung.
    @key p126/t1 -/
def bemessungsgrundlage126 (bg122 : Option Nat) (unfallBemessungsgrundlage : Nat) : Bruch :=
  ASVG.Bemessungsgrundlage242.bemessungsgrundlage bg122 unfallBemessungsgrundlage

/-! ## § 127: Gesamtbeitragsgrundlagen -/

/-- § 127 Abs 2 Satz 1 und 2: Jahressumme: die GSVG-Grundlagen zusammen, dazu ASVG-Jahresgrundlage samt Sonderzahlungen bis
zum Höchstbetrag und BSVG-Grundlagen.
    @key p127/abs2/satz1
    @key p127/abs2/satz2 -/
def jahressumme (gsvg asvgJahresgrundlage sonderzahlungen hoechstbetragSonderzahlung bsvg : Nat) : Nat :=
  gsvg + ASVG.Bemessungsgrundlage242.mitSonderzahlungen asvgJahresgrundlage sonderzahlungen hoechstbetragSonderzahlung bsvg

/-- § 127 Abs 2 Satz 3 und 4: BSVG-Grundlagen vor 1971 mit dem Faktor aus dem Aufwertungsfaktor 1970 durch jenen des Jahres,
auf drei Stellen gerundet (Eingaben in Tausendsteln).
    @key p127/abs2/satz3
    @key p127/abs2/satz4 -/
def bsvgGrundlage (jahr grundlage aufwertung1970 aufwertungJahr : Nat) : Option Bruch :=
  if aufwertungJahr = 0 then none
  else if jahr < 1971 then
    some ⟨grundlage * ((1000 * aufwertung1970 + aufwertungJahr / 2) / aufwertungJahr), 1000⟩
  else some ⟨grundlage, 1⟩

/-- § 127 Abs 3: ASVG-Jahresbeitragsgrundlage für Pflichtbeitragsmonate: Tagesgrundlage mal Beitragstage; ein voller Monat
durchlaufender Versicherung zählt 30 Tage.
    @key p127/abs3/satz1
    @key p127/abs3/satz2 -/
def jahresgrundlageAsvg (tages : Bruch) (durchlaufendUndVoll : Bool) (kalendertage : Nat) : Bruch :=
  ASVG.Bemessungsgrundlage242.jahresgrundlage tages
    (ASVG.Bemessungsgrundlage242.beitragstageMonat durchlaufendUndVoll kalendertage)

/-- § 127 Abs 4 Satz 1 und 2: Jahresgrundlage für die übrigen Zeiten: die auf die Höchstbeitragsgrundlage begrenzte
Tagesgrundlage mal Versicherungstage.
    @key p127/abs4/satz1
    @key p127/abs4/satz2 -/
def jahresgrundlageUebrige (tagesCent hoechstJeTag versicherungstage : Nat) : Bruch :=
  ASVG.Bemessungsgrundlage242.jahresgrundlage ⟨ASVG.Bemessungsgrundlage242.begrenzt tagesCent hoechstJeTag, 1⟩
    versicherungstage

/-- § 127 Abs 5: Der Beitragsmonat unmittelbar vor dem Stichtag bleibt außer Betracht; die Grundlage wird im Verhältnis aller
Monate zu den berücksichtigten erhöht; gibt es nur diesen, Tagesgrundlage mal 30. `none` ohne Monate.
    @key p127/abs5/satz1
    @key p127/abs5/satz2
    @key p127/abs5/satz3 -/
def jahresgrundlageStichtagsjahr (tages : Bruch) (tageOhneVormonat monate : Nat) : Option Bruch :=
  ASVG.Bemessungsgrundlage242.jahresgrundlageStichtagsjahr tages tageOhneVormonat monate

/-- § 127 Abs 6 und 7: monatliche Gesamtbeitragsgrundlage (Pflicht oder freiwillig): Jahressumme durch die Zahl der
Beitragsmonate, höchstens die monatliche Höchstbeitragsgrundlage nach § 48. `none` ohne Monate.
    @key p127/abs6/satz1
    @key p127/abs6/satz2
    @key p127/abs7 -/
def monatsgrundlage (summe beitragsmonate hoechstMonat : Nat) : Option Bruch :=
  if beitragsmonate = 0 then none
  else if summe ≤ hoechstMonat * beitragsmonate then some ⟨summe, beitragsmonate⟩ else some ⟨hoechstMonat, 1⟩

/-- § 127 Abs 8: Aufwertung mit dem am Stichtag oder Bemessungszeitpunkt geltenden Aufwertungsfaktor (Tausendstel).
    @key p127/abs8 -/
def aufgewertet (monatlich : Bruch) (faktorTausendstel : Nat) : Bruch :=
  ASVG.Bemessungsgrundlage242.aufgewertet monatlich faktorTausendstel

/-- § 127 Abs 10: Bei einer Änderung der Höchstbeitragsgrundlage im Jahr gilt für das ganze Jahr die höhere.
    @key p127/abs10 -/
def hoechstImJahr (vorher nachher : Nat) : Nat := ASVG.Bemessungsgrundlage242.hoechstImJahr vorher nachher

/-! ## § 127b: Erstattung von Beiträgen -/

/-- Der Überschreitungsbetrag des Kalenderjahres nach § 127b Abs 1 und Abs 2 letzter Satz. `beschaeftigtUndSelbstaendig`:
ASVG-Beschäftigung und GSVG-Tätigkeit zugleich (auch Anrechnungsbeträge nach § 13 BBezG, Abs 4); `apg`: das APG ist
anzuwenden; `ganzjaehrig`: Pflichtversicherung aus Erwerbstätigkeit das ganze Jahr. `monatsHoechstSumme`: Summe der
monatlichen Höchstbeitragsgrundlagen der Beitragsmonate (sich deckende nur einmal), `jahresHoechstApg`: Jahreshöchstbetrag des
§ 12 Abs 1 Satz 2 APG. `none`, wenn nur ASVG-Beiträge entrichtet sind (dann § 70 ASVG) oder die Lage keine Mehrfachversicherung
ist.
    @key p127b/abs1/satz1
    @key p127b/abs1/satz2
    @key p127b/abs2/s1/satz2
    @key p127b/abs4 -/
def ueberschreitung (beschaeftigtUndSelbstaendig nurAsvgBeitraege apg ganzjaehrig : Bool)
    (summeGrundlagen monatsHoechstSumme jahresHoechstApg : Nat) : Option Nat :=
  if !beschaeftigtUndSelbstaendig || nurAsvgBeitraege then none
  else some (summeGrundlagen - (if apg && ganzjaehrig then jahresHoechstApg else monatsHoechstSumme))

/-- § 127b Abs 2 Z 1 und 2: Erstattung in Hundertstelcent: 45 % der auf den Überschreitungsbetrag entfallenden ASVG-Beiträge und
die ganzen Beiträge nach § 27 Abs 2 Z 1 GSVG oder § 8 FSVG. Die Beiträge sind schon mit dem Faktor nach § 47 aufgewertet
einzugeben (Schlussteil Satz 1).
    @key p127b/abs2/satz1
    @key p127b/abs2/z1
    @key p127b/abs2/z2 -/
def erstattungHundertstelCent (asvgBeitraegeCent gsvgBeitraegeCent : Nat) : Nat :=
  45 * asvgBeitraegeCent + 100 * gsvgBeitraegeCent

/-- § 127b Abs 2 Schlussteil Satz 1: letzter Tag der Erstattung: 30. Juni des Jahres nach der gänzlichen Entrichtung, erstmals
2020 für 2019. `none` für frühere Jahre.
    @key p127b/abs2/s1/satz1 -/
def erstattungBis (jahrVollEntrichtet : Nat) : Option Datum :=
  if jahrVollEntrichtet < 2019 then none else some ⟨jahrVollEntrichtet + 1, 6, 30⟩

/-! ## § 127c: Beitragsgrundlage -/

/-- § 127c Abs 1: Herkunft der Beitragsgrundlage. -/
inductive Quelle127c where
  /-- Z 1: nach 1957: § 25 GSVG oder § 17 GSPVG. -/
  | ab1958
  /-- Z 2: vor 1958: nach § 25 nachgerechnet. -/
  | vor1958
  /-- Z 3: Weiter- oder Selbstversicherung. -/
  | freiwillig
  /-- Z 4: nach § 115 Abs 5. -/
  | kuenstler
  /-- Z 5: nach § 115 Abs 1 Z 5 (Bezüge). -/
  | bezuege
  deriving DecidableEq

/-- § 127c Abs 1 und 2: die anzusetzende Beitragsgrundlage in Cent: mindestens 36,34 Euro, bei Z 2 und 4 höchstens 261,62 Euro.
    @key p127c/abs1/satz1
    @key p127c/abs1/z1
    @key p127c/abs1/z2
    @key p127c/abs1/z3
    @key p127c/abs1/z4
    @key p127c/abs1/z5
    @key p127c/abs2 -/
def beitragsgrundlage127c (q : Quelle127c) (cent : Nat) : Nat :=
  let gedeckelt := if q = .vor1958 ∨ q = .kuenstler then min cent 26162 else cent
  max 3634 gedeckelt

/-! ## Sätze -/

private def m (g : Nat) (z : Option Ziffer122) : Monat122 := ⟨g, .gsvg, ⟨2010, 1, 1⟩, z⟩

/-- Für 1954 Geborene: zwei Grundlagen durch 7/6 der Zahl; Z 5 und Z 6 bleiben außer Betracht. -/
theorem gsvg_bemessungsgrundlage_beispiele :
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 70000 none] [] 0 = some 60000 ∧
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 70000 none, m 900000 (some .z5)] [] 0 = some 60000 ∧
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 70000 none, m 900000 (some .z6)] [] 0 = some 60000 ∧
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 70000 none, m 900000 (some .z3)] [] 0 = some 60000 ∧
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 70000 none, m 900000 (some .z4)] [] 0 = some 60000 ∧
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 70000 (some .z2)] [] 0 = some 60000 ∧
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1954, 1, 1⟩ [m 70000 none, m 90000 (some .z2)] [] 0 = some 68572 ∧
    bemessungsgrundlage122 ⟨2028, 1, 1⟩ ⟨1955, 1, 1⟩ [m 70000 none] [] 0 = none ∧
    grundlageAmStichtag 100 none = 100 ∧ grundlageAmStichtag 100 (some 130) = 130 := by decide

theorem kinder_und_gesamt :
    bemessungKindererziehung 2027 1954 100000 = some 148000 ∧ bemessungKindererziehung 2028 1954 100000 = some 150000 ∧
    bemessungKindererziehung 2028 1955 100000 = none ∧ bemessungImMonat .andere 5 7 = 12 ∧ bemessungImMonat .keine 5 7 = 7 ∧
    bemessungImMonat .leistungsunwirksam 5 7 = 7 ∧ bemessungImMonat .pflege18aOderWochengeld 5 7 = 5 ∧
    gesamtbemessung 1954 [(100000, 10), (200000, 10)] = some 150000 ∧ gesamtbemessung 1955 [(100000, 10)] = none ∧
    bemessungsgrundlage126 none 1400 = ⟨1400, 14⟩ ∧ bemessungsgrundlage126 (some 500) 1400 = ⟨500, 1⟩ := by
  decide +kernel

theorem grundlagen_127 :
    jahressumme 1000 500 400 300 200 = 2000 ∧ bsvgGrundlage 1970 1000 2000 1000 = some ⟨2000000, 1000⟩ ∧
    bsvgGrundlage 1970 1000 1000 3000 = some ⟨333000, 1000⟩ ∧ bsvgGrundlage 1970 1000 2000 3000 = some ⟨667000, 1000⟩ ∧
    bsvgGrundlage 1971 1000 2000 1000 = some ⟨1000, 1⟩ ∧ bsvgGrundlage 1970 1000 2000 0 = none ∧
    bsvgGrundlage 1970 1000 1 16 = some ⟨63000, 1000⟩ ∧
    jahresgrundlageAsvg ⟨100, 1⟩ true 31 = ⟨3000, 1⟩ ∧ jahresgrundlageAsvg ⟨100, 1⟩ false 31 = ⟨3100, 1⟩ ∧
    jahresgrundlageUebrige 500 400 10 = ⟨4000, 1⟩ ∧ jahresgrundlageUebrige 300 400 10 = ⟨3000, 1⟩ ∧
    jahresgrundlageStichtagsjahr ⟨100, 1⟩ 0 1 = some ⟨3000, 1⟩ ∧ jahresgrundlageStichtagsjahr ⟨100, 1⟩ 60 3 = some ⟨18000, 2⟩ ∧
    monatsgrundlage 1200 12 100 = some ⟨1200, 12⟩ ∧ monatsgrundlage 1201 12 100 = some ⟨100, 1⟩ ∧
    monatsgrundlage 1200 0 100 = none ∧ aufgewertet ⟨100, 1⟩ 1046 = ⟨104600, 1000⟩ ∧ hoechstImJahr 5 7 = 7 ∧
    hoechstImJahr 7 5 = 7 := by decide

/-- Zwischen 45 Prozent der ASVG-Beiträge und den ganzen GSVG-Beiträgen liegt der Unterschied. -/
theorem erstattung_anteile :
    erstattungHundertstelCent 1000 0 = 45000 ∧ erstattungHundertstelCent 0 1000 = 100000 ∧
    erstattungHundertstelCent 1000 1000 = 145000 ∧ erstattungBis 2018 = none ∧ erstattungBis 2019 = some ⟨2020, 6, 30⟩ ∧
    erstattungBis 2026 = some ⟨2027, 6, 30⟩ := by decide

theorem erstattung_nur_asvg :
    ueberschreitung true true false true 900 800 700 = none ∧ ueberschreitung false false false true 900 800 700 = none ∧
    ueberschreitung true false false true 900 800 700 = some 100 ∧ ueberschreitung true false true true 900 800 700 = some 200 ∧
    ueberschreitung true false true false 900 800 700 = some 100 ∧ ueberschreitung true false false true 700 800 700 = some 0 := by
  decide

theorem mindestgrundlage_127c :
    beitragsgrundlage127c .ab1958 3633 = 3634 ∧ beitragsgrundlage127c .ab1958 3635 = 3635 ∧
    beitragsgrundlage127c .ab1958 30000 = 30000 ∧ beitragsgrundlage127c .vor1958 26163 = 26162 ∧
    beitragsgrundlage127c .vor1958 26162 = 26162 ∧ beitragsgrundlage127c .kuenstler 30000 = 26162 ∧
    beitragsgrundlage127c .freiwillig 30000 = 30000 ∧ beitragsgrundlage127c .bezuege 0 = 3634 ∧
    beitragsgrundlage127c .kuenstler 100 = 3634 := by decide

end AustrianLawLean.GSVG.PvBemessung
