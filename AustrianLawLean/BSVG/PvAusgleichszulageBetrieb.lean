import AustrianLawLean.BSVG.Beitragsgrundlage
import AustrianLawLean.GSVG.PvAusgleichszulage

/-!
# BSVG: Ausgleichszulage, Einkommen aus dem Betrieb und aus seiner Übergabe (§ 140 Abs 5 bis 12)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 140 (`NOR40270632`).
Hundertsätze des § 23 Abs 2 für 2026 (Verordnung BGBl. II Nr. 263/2025) und 2027 (BGBl. II Nr. 386/2026, § 5: 27,85813 bis
4,44958, das ist die Aufwertungszahl 1,046).

Personenkreis: Bezieher einer Pension nach dem BSVG, die einen Betrieb führen oder geführt haben; kein Geburtsjahrgang.

**Wortvergleich mit § 149 GSVG:** wörtlich gleich bis auf die Verweise. Die Regeln für Durchschnitt, Aufwertung und Stichtag
kommen aus den GSVG-Modellen. **Eigens gerechnet** und im GSVG- und ASVG-Modell nicht enthalten: die Teilung nach Anteilen
auch beim pauschalen Ausgedinge (Abs 7 letzter Satz: „Abs. 6 ist entsprechend anzuwenden“), die Bewirtschaftung durch mehrere,
die schon im Versicherungswert berücksichtigt ist (Abs 6), und die Vorgänge, die nach der Rechtsprechung keine Überlassung sind.

Zitate:
* **§ 140 Abs 5 BSVG:** „70 vH des Versicherungswertes (§ 23) dieses Betriebes zugrunde zu legen.“
* **§ 140 Abs 6 BSVG:** „sofern bei dessen Ermittlung die Bewirtschaftung durch mehrere Personen nicht bereits berücksichtigt
  wurde, nur im Verhältnis der Anteile“
* **§ 140 Abs 7 Satz 1 BSVG:** „ohne Rücksicht auf Art und Ausmaß der ausbedungenen Leistungen vom Einheitswert“
* **§ 140 Abs 7 Satz 3 BSVG:** „bei einem Einheitswert von 5 600 € und darüber sowie bei alleinstehenden Personen bei einem
  Einheitswert von 3 900 € und darüber ein Betrag von 7,5% des jeweiligen Richtsatzes“
* **§ 140 Abs 8 BSVG:** „aus Gründen, die der Einflußnahme des Ausgleichszulagenwerbers entzogen sind, am Stichtag zur Gänze
  ausgeschlossen oder später unmöglich geworden“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz): `BSVG §140`, 47 Treffer, die hier genannten am Rechtssatz gelesen, nicht an den
Entscheidungen. Mehrere sind zu früheren Fassungen ergangen.

* **OGH RS0085990** (`ECLI:AT:OGH0002:1991:RS0085990`): Die Pauschalanrechnung gilt nur, wenn die Übergabe nicht länger als zehn Jahre vor dem Stichtag zurückliegt.
* **OGH RS0085419** (`ECLI:AT:OGH0002:1990:RS0085419`): Jeder Vorgang innerhalb der zehn Jahre, am oder nach dem Stichtag zählt, auch nach einem früheren.
* **OGH RS0085982** (`ECLI:AT:OGH0002:1990:RS0085982`): Auch wer nie selbst bewirtschaftet hat, wird pauschaliert; es zählt das Eigentum.
* **OGH RS0052959** (`ECLI:AT:OGH0002:1990:RS0052959`): Ohne festgestellten Einheitswert zur Zeit des Vorgangs keine Pauschalanrechnung.
* **OGH RS0085395** (`ECLI:AT:OGH0002:1988:RS0085395`, für eingetragene Partner **Analogie**): »Erfolgt die Übertragung eines landwirtschaftlichen Betriebes zwischen Ehegatten, die im gemeinsamen Haushalt leben, so hat eine Anrechnung des Pauschalbetrages gemäß § 140 Abs 5 und 7 BSVG bzw § 292 Abs 5 und 7 ASVG im Verhältnis zwischen den Ehegatten zu unterbleiben.«
* **OGH RS0085987** (`ECLI:AT:OGH0002:1994:RS0085987`): Die Ausschlagung der Erbschaft zugunsten des Sohnes ist keine Überlassung.
* **OGH RS0106163** (`ECLI:AT:OGH0002:1996:RS0106163`, zu § 292 Abs 8 ASVG, **Analogie**): Die Zwangsverwaltung führt nicht zur Pauschalanrechnung, der Verkauf eines zwangsverwalteten Betriebes schon.
* **OGH RS0085946** (`ECLI:AT:OGH0002:1995:RS0085946`) und **RS0109053** (`ECLI:AT:OGH0002:1997:RS0109053`): Miteigentümern wird nur der ihrem Anteil entsprechende Teil des (an den Höchstwerten gedeckelten) Pauschalbetrages angerechnet.
* **OGH RS0085998** (`ECLI:AT:OGH0002:1994:RS0085998`): Wer beim Verkauf ein mögliches Ausgedinge nicht vereinbart, kann sich auf § 140 Abs 8 nicht berufen.
* **OGH RS0085992** (`ECLI:AT:OGH0002:1994:RS0085992`), **RS0086003** (`ECLI:AT:OGH0002:1994:RS0086003`) und **RS0085995** (`ECLI:AT:OGH0002:1994:RS0085995`): Ein zwingend veranlasster Verkauf kann unter Abs 8 fallen; es kommt auf den Zeitpunkt der Verwertung an, nicht auf die Gründe der Verschuldung.
* **OGH RS0128673** (`ECLI:AT:OGH0002:2013:RS0128673`): Eine spätere Änderung des Einheitswertes ändert das zum Stichtag ermittelte pauschale Ausgedinge nicht.
* **OGH RS0117911** (`ECLI:AT:OGH0002:2003:RS0117911`, zu § 292 ASVG): Auch früher begonnene Teilverpachtungen gehen in den Durchschnitt ein; für weiterbewirtschaftete Flächen wird das Einkommen nach Abs 5 gerechnet.
* **OGH RS0109054** (`ECLI:AT:OGH0002:1997:RS0109054`) und **RS0053405** (`ECLI:AT:OGH0002:1992:RS0053405`, mit VfGH G 60/92): Verfassungsrechtliche Bedenken gegen Abs 5 und die Pauschalierung haben nicht durchgegriffen.

## Spannungen

### Reihenfolge von Deckel und Anteil beim pauschalen Ausgedinge

**Art:** Ergänzung

**Wortlaut:** Abs 7 Schlussteil ordnet an: „Abs. 6 ist entsprechend anzuwenden.“ Ob der Anteil auf den Betrag nach dem Deckel
oder auf den Einheitswert vor dem Deckel anzuwenden ist, sagt er nicht.

**Rechtsprechung:** RS0085946 und RS0109053 teilen den gedeckelten Betrag nach Anteil.

**Modell:** rechnet so: erst der Betrag aus dem vollen Einheitswert, dann der Anteil.

**Wortlautfragen ohne eigenen Rechtssatz**
* Abs 5 rundet den Betrag auf Cent, Abs 6 sagt für den Anteil nichts: Das Modell rundet Betrag und Anteil gemeinsam einmal (wie
  das ASVG-Modell); beim Ausgedinge rundet es den Anteil kaufmännisch.
* Abs 7 Z 1 nennt Witwen und Waisen beim Richtsatz, beim Schwellenwert nur „alleinstehende Personen“: Das Modell nimmt die
  Schwelle nach dem Haushalt und den Richtsatz nach der Pension.

## Befunde

* **Zehn Jahre (`bsvg_az_pauschale_zehn_jahre`):** Nur Übergaben der letzten zehn Jahre vor dem Stichtag oder danach werden
  pauschaliert; ältere zählen mit den tatsächlichen Leistungen.
* **Ausgedinge egal (`bsvg_az_pauschale_statt_leistung`):** Wird pauschaliert, zählt nicht, wie viel tatsächlich geleistet wird.
* **Anteile (`bsvg_az_pauschale_anteil`):** Miteigentümern wird nur ihr Anteil am Pauschalbetrag angerechnet.

## Annahmen und Lesarten

* `einheitswert` ist der zugrunde zu legende Einheitswert in Euro (nach § 23 Abs 3, für Abs 5; bei der Übergabe der auf die
  übergebenen Flächen entfallende oder der Durchschnitt nach Abs 9 und 10).
* Der Vorgang ‚überlassen‘ umfasst Aufgabe, Übergabe, Verpachtung, Verkauf und sonstige Überlassung zur Bewirtschaftung.
* Der Richtsatz der Pauschale ist der des Jahres der Feststellung, ohne Kinderzuschlag.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Die zwei Überlebenden von `pauschale` sind gleichwertig: das Und zweier
Wertungen ist vertauschbar, und im offenen Zweig werden nur gleiche Ergebnisse ausgegeben.

## Nicht modelliert

Nichts in den hier genannten Absätzen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 140 Abs 5 bis 12 BSVG (Betrieb, Versicherungswert, Übergabe, Ausgedinge), OGH RS0085395 | `bsvg_az_pauschale_zehn_jahre`, `bsvg_az_pauschale_statt_leistung`, `bsvg_az_pauschale_anteil`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvAusgleichszulageBetrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.Nettoeinkommen292 (Abs8)
open AustrianLawLean.BSVG.Beitragsgrundlage (Hundertsaetze)

/-! ## Abs 5 und 6: Betrieb, der geführt wird -/

/-- Die Hundertsätze des § 23 Abs 2 für 2026 und 2027 (Aufwertungszahl 1,046), sonst `none`. -/
def hundertsaetzeJahr : Nat → Option Hundertsaetze
  | 2026 => some BSVG.Beitragsgrundlage.hundertsaetze2026
  | 2027 => some (BSVG.Beitragsgrundlage.hundertsaetze2027 1046)
  | _ => none

/-- Die Werte 2027 sind die des BGBl. II Nr. 386/2026 (in Hunderttausendsteln Prozent). -/
theorem bsvg_az_hundertsaetze_2027 :
    hundertsaetzeJahr 2027 =
      some ⟨2785813, 3095351, 2514970, 1741139, 1412255, 1044685, 773840, 580381, 444958⟩ ∧
    hundertsaetzeJahr 2028 = none := by decide

/-- § 140 Abs 5 und 6: Monatliches Nettoeinkommen aus einem geführten Betrieb (Cent): 70 vH des Versicherungswerts (ohne die
    Mindestbeitragsgrundlage des § 23 Abs 10), bei mehreren Bewirtschaftern der Anteil, außer er steckt schon im Versicherungswert
    (`bereitsBeruecksichtigt`). `none`: Jahr ohne Hundertsätze oder unmöglicher Anteil.
    @key p140/abs5/satz1
    @key p140/abs5/satz2
    @key p140/abs5/satz3
    @key p140/abs6 -/
def betriebsEinkommen (jahr einheitswert anteil ganz : Nat) (bereitsBeruecksichtigt : Bool) : Option Nat :=
  (hundertsaetzeJahr jahr).bind (fun hs =>
    Nettoeinkommen292.landwirtschaftEinkommen (BSVG.Beitragsgrundlage.versicherungswert hs einheitswert)
      (if bereitsBeruecksichtigt then 1 else anteil) (if bereitsBeruecksichtigt then 1 else ganz))

theorem bsvg_az_betriebseinkommen :
    betriebsEinkommen 2027 5000 1 1 false = some 97504 ∧ betriebsEinkommen 2027 5000 1 2 false = some 48752 ∧
    betriebsEinkommen 2027 5000 1 2 true = some 97504 ∧ betriebsEinkommen 2026 5000 1 1 false = some 93216 ∧ betriebsEinkommen 2027 5000 3 2 false = none ∧
    betriebsEinkommen 2028 5000 1 1 false = none := by decide +kernel

/-! ## Abs 9 bis 12: Einheitswert -/

/-- § 140 Abs 7 Satz 2: Bei Übergabe vor dem Stichtag der durchschnittliche Einheitswert, sonst der im Zeitpunkt der Übergabe.
    @key p140/abs7/satz2 -/
def einheitswertAbs7 (vorStichtag : Bool) (durchschnitt beiUebergabe : Nat) : Nat :=
  GSVG.PvAusgleichszulage.einheitswertAbs7 vorStichtag durchschnitt beiUebergabe

/-- § 140 Abs 9 und 10: Durchschnittlicher Einheitswert der letzten 120 Monate vor dem Stichtag (Summe durch die Monate ohne
    ganze Übergabe).
    @key p140/abs9
    @key p140/abs10 -/
def durchschnittEinheitswert (summeMonatswerte monateNichtUebergeben : Nat) : Option Nat :=
  GSVG.PvAusgleichszulage.durchschnittEinheitswert summeMonatswerte monateNichtUebergeben

/-- § 140 Abs 10: Einheitswert eines Monats: eigener Wert mit den verpachteten, ohne die zugepachteten Flächen.
    @key p140/abs10 -/
def monatsEinheitswert (eigen verpachtet zugepachtet : Nat) : Option Nat :=
  GSVG.PvAusgleichszulage.monatsEinheitswert eigen verpachtet zugepachtet

/-- § 140 Abs 11: Einheitswerte vor 1983 mal 1,1575; sonst der für die Sozialversicherung maßgebliche Wert (in Cent).
    @key p140/abs11/satz1
    @key p140/abs11/satz2 -/
def einheitswertAufgewertet (cent : Nat) (vor1983 : Bool) : Nat := GSVG.PvAusgleichszulage.einheitswertAufgewertet cent vor1983

/-- § 140 Abs 12: Der Stichtag der erloschenen Pension bleibt maßgebend (Fall des § 64 Abs 2, oder Hinterbliebene, die
    (Mit-)Eigentümer des übergebenen Betriebes waren).
    @key p140/abs12/satz1
    @key p140/abs12/satz2 -/
def massgebenderStichtag (neuer erloschener : Nat) (fallNach64Abs2 hinterbliebenenpension warEigentuemer : Bool) : Nat :=
  GSVG.PvAusgleichszulage.massgebenderStichtag neuer erloschener fallNach64Abs2 hinterbliebenenpension warEigentuemer

theorem bsvg_az_einheitswert :
    einheitswertAbs7 true 1 2 = 1 ∧ einheitswertAbs7 false 1 2 = 2 ∧ durchschnittEinheitswert 60000000 120 = some 500000 ∧
    monatsEinheitswert 500000 20000 30000 = some 490000 ∧ einheitswertAufgewertet 400000 true = 463000 ∧
    massgebenderStichtag 2 1 true false false = 1 ∧ massgebenderStichtag 2 1 false true true = 1 ∧
    massgebenderStichtag 2 1 false true false = 2 := by decide

/-! ## Abs 7 und 8: pauschales Ausgedinge -/

/-- Was mit dem Betrieb geschah. -/
inductive Betriebsvorgang where
  /-- Aufgegeben, übergeben, verpachtet, verkauft oder sonst zur Bewirtschaftung überlassen. -/
  | ueberlassen
  /-- Zwangsverwaltung: keine Überlassung (RS0106163). -/
  | zwangsverwaltung
  /-- Ausschlagung der Erbschaft: keine Überlassung (RS0085987). -/
  | erbschaftsausschlagung
  /-- Der Betrieb wird weitergeführt. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 140 Abs 7 und 8 mit Abs 6: das pauschale Ausgedinge (Cent je Monat). `nicht`: die Pauschale gilt nicht (kein Überlassen, nicht
    Eigentümer oder Verpächter, kein Einheitswert, Übergabe an den Partner im Haushalt, oder mehr als zehn Jahre vor dem Stichtag); `unterbleibt`: Abs 8, keine
    Ermittlung; `pauschal`: 7,5 vH des Richtsatzes, unter 5 600 Euro (mit Partner im Haushalt) oder 3 900 Euro Einheitswert
    anteilig, dann nach dem Anteil; `offenBleibt`: ob das Ausgedinge ausgeschlossen ist, macht das Ergebnis aus.
    `none`: Jahr ohne Richtsatz oder unmöglicher Anteil.
    @key p140/abs7/satz1
    @key p140/abs7/satz3
    @key p140/abs7/z1
    @key p140/abs7/z2
    @key p140/abs7/s1
    @key p140/abs8 -/
def pauschale (vorgang : Betriebsvorgang) (eigentuemerOderVerpaechter einheitswertFestgestellt anPartnerImHaushalt : Bool) (uebergabe stichtag : Datum)
    (jahr einheitswert : Nat) (paarImHaushalt hinterbliebenenpension : Bool) (anteil ganz : Nat)
    (ausgeschlossenOhneEinfluss ausgedingeMoeglichNichtVereinbart zugerechnet : Wertung) : Option Abs8 :=
  if vorgang ≠ .ueberlassen ∨ eigentuemerOderVerpaechter = false ∨ einheitswertFestgestellt = false ∨ anPartnerImHaushalt = true then some .nicht
  else if ganz = 0 ∨ ganz < anteil then none
  else
    (Richtsatz293.grundrichtsatz jahr (.eigene (paarImHaushalt && !hinterbliebenenpension))).map (fun r =>
      let rechne (aus : Bool) : Abs8 :=
        GSVG.PvAusgleichszulage.uebergabeEinkommen uebergabe stichtag einheitswert (!paarImHaushalt) r aus zugerechnet
      let ergebnis : Abs8 :=
        match Wertung.und ausgeschlossenOhneEinfluss (Wertung.nicht ausgedingeMoeglichNichtVereinbart) with
        | ja => rechne true
        | nein => rechne false
        | offen => if rechne true = rechne false then rechne false else .offenBleibt
      match ergebnis with
      | .pauschal c => .pauschal ((c * anteil + ganz / 2) / ganz)
      | e => e)

/-- Was aus einem übergebenen Betrieb als Einkommen zählt (Cent je Monat): ohne Pauschale die tatsächlichen Leistungen, sonst
    (§ 140 Abs 4 lit l) nur die Pauschale oder nichts; `none`: offen.
    @key p140/abs4/litl -/
def einkommenAusUebergabe (jahr : Nat) (p : Abs8) (tatsaechlich : Nat) : Option Nat :=
  match p with
  | .nicht => Nettoeinkommen292.angerechnet jahr (.ausgedinge false) tatsaechlich
  | .unterbleibt => some 0
  | .pauschal c => some c
  | .offenBleibt => none

theorem bsvg_az_pauschale_zehn_jahre :
    pauschale .ueberlassen true true false ⟨2017, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 3900 false false 1 1 nein nein nein
      = some (.pauschal 10137) ∧
    pauschale .ueberlassen true true false ⟨2016, 12, 31⟩ ⟨2027, 1, 1⟩ 2027 3900 false false 1 1 nein nein nein = some .nicht ∧
    pauschale .ueberlassen true true false ⟨2028, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 3900 false false 1 1 nein nein nein
      = some (.pauschal 10137) ∧
    einkommenAusUebergabe 2027 .nicht 30000 = some 30000 := by decide

theorem bsvg_az_pauschale_statt_leistung :
    (∀ c x, einkommenAusUebergabe 2027 (.pauschal c) x = some c) ∧ (∀ x, einkommenAusUebergabe 2027 .unterbleibt x = some 0) ∧
    einkommenAusUebergabe 2027 .offenBleibt 0 = none :=
  ⟨fun _ _ => rfl, fun _ => rfl, rfl⟩

theorem bsvg_az_pauschale_anteil :
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 10000 false false 1 2 nein nein nein
      = some (.pauschal 5069) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 10000 false false 1 1 nein nein nein
      = some (.pauschal 10137) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 10000 false false 2 3 nein nein nein
      = some (.pauschal 6758) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 10000 false false 3 2 nein nein nein = none ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 10000 false false 0 0 nein nein nein = none := by decide

/-- Mit Partner im Haushalt: Richtsatz für Paare und Schwelle 5 600 Euro; Witwen und Waisen mit dem Einzelrichtsatz. -/
theorem bsvg_az_pauschale_haushalt :
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5600 true false 1 1 nein nein nein
      = some (.pauschal 15992) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 2800 true false 1 1 nein nein nein
      = some (.pauschal 7996) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5600 true true 1 1 nein nein nein
      = some (.pauschal 10137) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 2800 false false 1 1 nein nein nein
      = some (.pauschal 7278) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2028 2800 false false 1 1 nein nein nein = none := by decide

/-- Wann es keine Pauschale gibt. -/
theorem bsvg_az_keine_pauschale :
    pauschale .ueberlassen false true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 nein nein nein = some .nicht ∧
    pauschale .zwangsverwaltung true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 nein nein nein = some .nicht ∧
    pauschale .erbschaftsausschlagung true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 nein nein nein
      = some .nicht ∧
    pauschale .keiner true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 nein nein nein = some .nicht ∧
    pauschale .ueberlassen true false false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 nein nein nein = some .nicht ∧
    pauschale .ueberlassen true true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 true false 1 1 nein nein nein = some .nicht := by
  decide

/-- Abs 8: ausgeschlossenes Ausgedinge, mit der Gegenausnahme aus der Rechtsprechung und der Zurechnung. -/
theorem bsvg_az_ausgedinge_ausgeschlossen :
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 ja nein nein = some .unterbleibt ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 ja ja nein
      = some (.pauschal 10137) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 ja nein ja
      = some (.pauschal 10137) ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 offen nein nein
      = some .offenBleibt ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 offen nein ja
      = some (.pauschal 10137) ∧
    pauschale .ueberlassen true true false ⟨2016, 12, 31⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 offen nein nein = some .nicht ∧
    pauschale .ueberlassen true true false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 2027 5000 false false 1 1 ja nein offen
      = some .offenBleibt := by decide

end AustrianLawLean.BSVG.PvAusgleichszulageBetrieb
