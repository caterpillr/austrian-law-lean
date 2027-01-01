import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVRAG.Weiterbildung

/-!
# Landarbeitsgesetz 2021: Wiedereingliederungsteilzeit, Bildungskarenz und Bildungsteilzeit, Solidaritätsmodell, Altersteilzeit (§§ 57, 58, 60, 61 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 57 (`NOR40232676`), § 58 (`NOR40272316`), § 60 (`NOR40232679`), § 61 (`NOR40255865`). § 59 ist mit Ablauf des 31. März 2025 außer Kraft getreten (§ 430 Abs 16) und gilt nur für früher vereinbarte, geförderte Freistellungen weiter.

Zitate:
* **§ 57 Abs 1 Satz 1 LAG:** „kann nach einer mindestens sechswöchigen ununterbrochenen Arbeitsunfähigkeit infolge Krankheit oder Unglücksfall (Anlassfall) mit der Arbeitgeberin bzw. dem Arbeitgeber schriftlich eine Herabsetzung der wöchentlichen Normalarbeitszeit um mindestens ein Viertel und höchstens die Hälfte (Wiedereingliederungsteilzeit) für die Dauer von mindestens einem Monat bis zu sechs Monaten vereinbaren, sofern das Arbeitsverhältnis ununterbrochen drei Monate gedauert hat.“
* **§ 58 Abs 6 LAG:** „ist bei der Berechnung der Abfertigung gemäß § 111 das für das letzte Jahr vor Antritt der Bildungskarenz gebührende Jahresentgelt, bei Berechnung der Ersatzleistung gemäß § 105 das für den letzten Monat vor Antritt der Bildungskarenz gebührende Entgelt zugrunde zu legen.“
* **§ 61 Abs 3 Satz 2 LAG:** „Hat die Herabsetzung der Normalarbeitszeit nach Abs. 1 zum Zeitpunkt der Beendigung des Arbeitsverhältnisses länger als zwei Jahre gedauert, so ist - sofern keine andere Vereinbarung abgeschlossen wird - bei der Berechnung der Abfertigung vom Durchschnitt der während der für die Abfertigung maßgeblichen Dienstjahre geleisteten Arbeitszeit auszugehen.“
* **§ 430 Abs 21 LAG** (sinngemäß): § 58 Abs 1, 2, 7 und 8 in der Fassung BGBl. I Nr. 76/2025 gilt seit dem 1. Jänner 2026.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde „LAG §57“, „LAG §58“, „LAG §60“, „LAG §61“ (Justiz, erste 10 Treffer); keine eingeflossenen Treffer.

## Vergleich mit dem AVRAG

Bildungskarenz und Bildungsteilzeit (§ 58 Abs 1, 2, 5, 7, 9) entsprechen §§ 11 und 11a AVRAG und sind über `AVRAG.Weiterbildung` gerechnet. Abweichend: Die Abfertigung bemisst sich nach dem Jahresentgelt vor Antritt, nicht nach dem letzten Monat (§ 58 Abs 6, `lag_abfertigungsBasisBildung`). Die Wiedereingliederungsteilzeit (§ 13a AVRAG) hat im Bestand kein Modul.

## Annahmen und Lesarten

1. **Alte Vereinbarungen:** § 58 Abs 1, 2, 7 und 8 in dieser Fassung für Vereinbarungen ab dem 1. 1. 2026; früher `offen` (`none`).
2. **Genau zwei Jahre** Herabsetzung (§§ 60 Abs 2, 61 Abs 3) sind weder „kürzer“ noch „länger“: nicht geregelt.
3. Wochenstunden in Zehntelstunden.

## Nicht modelliert

* `@nicht-modelliert p57/abs7: Ersatzanspruch nach § 110 vom ungeschmälerten Entgelt`
* `@nicht-modelliert p58/abs4: Unwirksamkeit der Vereinbarung während Beschäftigungsverbot, Karenz oder Präsenz-, Zivil- oder Ausbildungsdienst`
* `@nicht-modelliert p57/abs1/satz5: Einleitung der Voraussetzungen Z 1 und 2, mit ihnen gerechnet`
* `@nicht-modelliert p57/abs1/z2/satz2: Inhalt der Beratung (Wiedereingliederungsplan)`
* `@nicht-modelliert p57/abs1/s1/satz1: der Plan ist bei der Gestaltung zu berücksichtigen, ohne Rechengröße`
* `@nicht-modelliert p57/abs1/s1/satz2: Beiziehung der Arbeitsmedizin ist eine Sollvorschrift`
* `@nicht-modelliert p57/abs2/satz1: Inhalt der Vereinbarung und Interessenabwägung`
* `@nicht-modelliert p57/abs2/satz2: Beiziehung des Betriebsrats`
* `@nicht-modelliert p57/abs2/satz6: keine Auswirkung auf die geschuldete Leistung außer der Arbeitszeit`
* `@nicht-modelliert p57/abs6/satz2: Berechnung des anteiligen Entgelts nach § 14, `LAG.Entgelt``
* `@nicht-modelliert p57/abs8/satz1: sinngemäße Anwendung der §§ 58 Abs 4 und 6 und 62 Abs 4; in `lag_abfertigungsBasisBildung` und `LAG.Pflege``
* `@nicht-modelliert p58/abs1/satz4: Angaben zu Bildungsstand, Maßnahme und Ziel und Interessenabwägung`
* `@nicht-modelliert p58/abs1/satz5: Beiziehung des Betriebsrats auf Verlangen`
* `@nicht-modelliert p58/abs1/satz7: Mitteilung des Arbeitsmarktservice zur Kenntnis bringen, Handlungspflicht`
* `@nicht-modelliert p58/abs3: Verweis auf § 43 Abs 1 und 2 (`LAG.Elternkarenz`), mit „Bildungskarenz“ statt „Karenz“`
* `@nicht-modelliert p58/abs7/satz5: sinngemäße Anwendung des Abs 1 vorletzter und letzter Satz`
* `@nicht-modelliert p58/abs8/satz1: Inhalt der Vereinbarung`
* `@nicht-modelliert p58/abs8/satz2: Beiziehung des Betriebsrats auf Verlangen`
* `@nicht-modelliert p58/abs11: sinngemäße Anwendung von Abs 2, 4 und 6 auf die Bildungsteilzeit`
* `@nicht-modelliert p60/abs1/satz1: Bedingungen des Solidaritätsprämienmodells regeln Kollektivvertrag oder Betriebsvereinbarung`
* `@nicht-modelliert p60/abs3: § 30 bleibt unberührt`
* `@nicht-modelliert p61/abs1/s1/satz2: Beiziehung des Betriebsrats auf Verlangen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57, 58, 60, 61 LAG (Wiedereingliederung, Bildungskarenz und -teilzeit, Solidaritätsmodell, Altersteilzeit) | `lag_wiedereingliederung_grenzen`, `lag_herabsetzung_abfertigung`

namespace AustrianLawLean.LAG.Herabsetzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVRAG.Weiterbildung (Ergebnis Vereinbarung Zeit)

/-! ### § 57: Wiedereingliederungsteilzeit -/

/-- Die Voraussetzungen des § 57 Abs 1. Zeiten in Wochen bzw. Monaten, Wochenstunden in Zehntelstunden, Entgelt in Cent. -/
structure Wiedereingliederung where
  arbeitsunfaehigWochen : Nat
  dienstMonate : Nat
  schriftlich : Bool
  vorherZehntel : Nat
  nachherZehntel : Nat
  monate : Nat
  monatsentgeltCent : Nat
  /-- Betrag nach § 5 Abs 2 ASVG (Geringfügigkeitsgrenze) im Jahr. -/
  geringfuegigkeitsgrenzeCent : Nat
  bestaetigungArbeitsfaehig : Bool
  /-- Beratung im Case Management erfolgt. -/
  beraten : Bool
  /-- Arbeitnehmer, Arbeitgeber und Arbeitsmedizin haben nachweislich zugestimmt. -/
  alleZugestimmt : Bool
  altersteilzeitOderTeilpension : Bool
  deriving DecidableEq, Repr

/-- § 57 Abs 1 und 8 Satz 2: Kann die Wiedereingliederungsteilzeit vereinbart werden? Sechs Wochen Arbeitsunfähigkeit, drei Monate Dienst, Herabsetzung um ein Viertel bis zur Hälfte, ein bis sechs Monate, zwölf Stunden, Entgelt über der Grenze, Bestätigung, Beratung oder Zustimmung aller, keine Altersteilzeit oder Teilpension.
    @key p57/abs1/satz1, p57/abs1/satz4, p57/abs1/z1, p57/abs1/z2/satz1, p57/abs1/z2/satz3, p57/abs8/satz2 -/
def lag_wiedereingliederung (w : Wiedereingliederung) : Bool :=
  decide (6 ≤ w.arbeitsunfaehigWochen) && decide (3 ≤ w.dienstMonate) && w.schriftlich &&
  decide (w.vorherZehntel ≤ 4 * (w.vorherZehntel - w.nachherZehntel) ∧ 2 * (w.vorherZehntel - w.nachherZehntel) ≤ w.vorherZehntel) &&
  decide (1 ≤ w.monate ∧ w.monate ≤ 6) && decide (120 ≤ w.nachherZehntel) && decide (w.geringfuegigkeitsgrenzeCent < w.monatsentgeltCent) &&
  w.bestaetigungArbeitsfaehig && (w.beraten || w.alleZugestimmt) && !w.altersteilzeitOderTeilpension

/-- Ein Beispiel, das alle Voraussetzungen erfüllt. -/
def muster : Wiedereingliederung := ⟨6, 3, true, 400, 200, 6, 55111, 55110, true, true, false, false⟩

/-- Befund (§ 57 Abs 1): jede Grenze auf den kleinsten Schritt. -/
theorem lag_wiedereingliederung_grenzen :
    lag_wiedereingliederung muster = true ∧ lag_wiedereingliederung { muster with arbeitsunfaehigWochen := 5 } = false ∧
    lag_wiedereingliederung { muster with dienstMonate := 2 } = false ∧ lag_wiedereingliederung { muster with schriftlich := false } = false ∧
    lag_wiedereingliederung { muster with nachherZehntel := 199 } = false ∧ lag_wiedereingliederung { muster with nachherZehntel := 300 } = true ∧
    lag_wiedereingliederung { muster with nachherZehntel := 301 } = false ∧ lag_wiedereingliederung { muster with monate := 7 } = false ∧
    lag_wiedereingliederung { muster with monate := 0 } = false ∧ lag_wiedereingliederung { muster with monate := 1 } = true ∧
    lag_wiedereingliederung { muster with vorherZehntel := 200, nachherZehntel := 120 } = true ∧
    lag_wiedereingliederung { muster with vorherZehntel := 200, nachherZehntel := 119 } = false ∧
    lag_wiedereingliederung { muster with monatsentgeltCent := 55110 } = false ∧
    lag_wiedereingliederung { muster with bestaetigungArbeitsfaehig := false } = false ∧
    lag_wiedereingliederung { muster with beraten := false } = false ∧
    lag_wiedereingliederung { muster with beraten := false, alleZugestimmt := true } = true ∧
    lag_wiedereingliederung { muster with altersteilzeitOderTeilpension := true } = false := by decide

/-- § 57 Abs 1 Satz 2: Antritt spätestens einen Monat nach Ende der Arbeitsunfähigkeit (`letzterTag` der Arbeitsunfähigkeit).
    @key p57/abs1/satz2 -/
def lag_antrittRechtzeitig (endeArbeitsunfaehigkeit antritt : Datum) : Bool := Datum.le antritt (endeArbeitsunfaehigkeit.plusMonate 1)

/-- § 57 Abs 1 Satz 3 und Abs 4: Einmalige Verlängerung um ein bis drei Monate bei fortbestehender arbeitsmedizinischer Zweckmäßigkeit; Änderungen nach Antritt höchstens zweimal.
    @key p57/abs1/satz3, p57/abs4 -/
def lag_verlaengerung (monate schonVerlaengert : Nat) (zweckmaessig : Bool) : Bool :=
  decide (schonVerlaengert = 0 ∧ 1 ≤ monate ∧ monate ≤ 3) && zweckmaessig

/-- § 57 Abs 4: höchstens zwei Änderungen. -/
def lag_aenderungErlaubt (bisherigeAenderungen : Nat) (einvernehmen : Bool) : Bool := decide (bisherigeAenderungen < 2) && einvernehmen

/-- § 57 Abs 1 Schlussteil Satz 3: Wirksam frühestens am Tag nach Zustellung der Bewilligung des Wiedereingliederungsgeldes.
    @key p57/abs1/s1/satz3 -/
def lag_wirksamFruehestens (zustellung : Datum) : Datum := zustellung.plusTage 1

/-- § 57 Abs 1 Schlussteil Satz 4 und 5: Vorzeitige Rückkehr, wenn die Zweckmäßigkeit wegfällt: schriftlich, frühestens drei Wochen nach der Bekanntgabe. `none`: nicht schriftlich oder noch zweckmäßig.
    @key p57/abs1/s1/satz4, p57/abs1/s1/satz5 -/
def lag_rueckkehrFruehestens (bekanntgabe : Datum) (schriftlich zweckmaessig : Bool) : Option Datum :=
  if schriftlich && !zweckmaessig then some (bekanntgabe.plusTage 21) else none

/-- § 57 Abs 5: Entfällt das Wiedereingliederungsgeld, endet die Teilzeit am Tag nach der Entziehung.
    @key p57/abs5 -/
def lag_endeOhneGeld (entziehung : Datum) : Datum := entziehung.plusTage 1

/-- § 57 Abs 2 Satz 3 bis 5: Abweichende Verteilung: kein Monat unter 30 % der ursprünglichen Wochenstunden; innerhalb eines Monats nur, wenn der Durchschnitt gehalten und keine Woche um mehr als 10 % vom vereinbarten Maß abweicht.
    @key p57/abs2/satz3, p57/abs2/satz4, p57/abs2/satz5 -/
def lag_verteilungZulaessig (urspruenglich vereinbart monatMinimum wochenAbweichung : Nat) (durchschnittGehalten : Bool) : Bool :=
  decide (3 * urspruenglich ≤ 10 * monatMinimum ∧ 10 * wochenAbweichung ≤ vereinbart) && durchschnittGehalten

/-- § 57 Abs 3: Keine Anordnung von Mehrarbeit und keine Änderung der Lage der Arbeitszeit.
    @key p57/abs3 -/
def lag_anordnungWiedereingliederung (mehrarbeit lageAendern : Bool) : Bool := !mehrarbeit && !lageAendern

/-- § 57 Abs 6 Satz 1, 3, 4: Anteiliges Entgelt nach dem (bei abweichender Verteilung durchschnittlichen) Arbeitszeitausmaß, in Cent; `none` ohne ursprüngliche Arbeitszeit. Rückforderung wegen vorzeitigen Endes ist nicht zulässig.
    @key p57/abs6/satz1, p57/abs6/satz3, p57/abs6/satz4 -/
def lag_entgeltAnteilig (vollCent ursprung vereinbart : Nat) : Option (Nat × Nat) :=
  if ursprung = 0 ∨ ursprung < vereinbart then none else some (vollCent * vereinbart, ursprung)

theorem lag_wiedereingliederung_raender :
    lag_antrittRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = true ∧ lag_antrittRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = false ∧
    lag_verlaengerung 3 0 true = true ∧ lag_verlaengerung 4 0 true = false ∧ lag_verlaengerung 0 0 true = false ∧
    lag_verlaengerung 1 1 true = false ∧ lag_verlaengerung 1 0 false = false ∧
    lag_aenderungErlaubt 1 true = true ∧ lag_aenderungErlaubt 2 true = false ∧ lag_aenderungErlaubt 0 false = false ∧
    lag_wirksamFruehestens ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩ ∧ lag_endeOhneGeld ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ ∧
    lag_rueckkehrFruehestens ⟨2027, 3, 1⟩ true false = some ⟨2027, 3, 22⟩ ∧ lag_rueckkehrFruehestens ⟨2027, 3, 1⟩ false false = none ∧
    lag_rueckkehrFruehestens ⟨2027, 3, 1⟩ true true = none ∧ lag_verteilungZulaessig 400 200 120 20 true = true ∧
    lag_verteilungZulaessig 400 200 119 20 true = false ∧ lag_verteilungZulaessig 400 200 120 21 true = false ∧
    lag_verteilungZulaessig 400 200 120 20 false = false ∧ lag_anordnungWiedereingliederung false false = true ∧
    lag_anordnungWiedereingliederung true false = false ∧ lag_anordnungWiedereingliederung false true = false ∧
    lag_entgeltAnteilig 300000 400 200 = some (60000000, 400) ∧ lag_entgeltAnteilig 300000 0 0 = none ∧
    lag_entgeltAnteilig 300000 200 201 = none := by decide +kernel

/-! ### § 58: Bildungskarenz und Bildungsteilzeit -/

/-- § 58 Abs 1, 2, 5 und 7: Vereinbarung ab dem 1. 1. 2026; `none`: früher (ältere Fassung).
    @key p58/abs1/satz1, p58/abs1/satz2, p58/abs1/satz3, p58/abs2/satz1, p58/abs2/satz2 -/
def lag_bildungskarenz (vereinbartAm : Datum) (v : Vereinbarung) : Option Ergebnis :=
  if Datum.le ⟨2026, 1, 1⟩ vereinbartAm then some (AustrianLawLean.AVRAG.Weiterbildung.karenz v) else none

/-- § 58 Abs 7 Satz 1 bis 4: Bildungsteilzeit (ein Viertel bis Hälfte, vier Monate bis zwei Jahre, zehn Stunden, zwölf Monate Dienst, schriftlich).
    @key p58/abs7/satz1, p58/abs7/satz2, p58/abs7/satz3, p58/abs7/satz4 -/
def lag_bildungsteilzeit (vereinbartAm : Datum) (v : Vereinbarung) (z : Zeit) (schriftlich : Bool) : Option Ergebnis :=
  if Datum.le ⟨2026, 1, 1⟩ vereinbartAm then some (AustrianLawLean.AVRAG.Weiterbildung.teilzeit v z schriftlich) else none

/-- § 58 Abs 1 Satz 6, Abs 7 Satz 5: Wirksam frühestens am Tag nach Zustellung der Zuerkennung der Weiterbildungsbeihilfe.
    @key p58/abs1/satz6 -/
def lag_bildungWirksamFruehestens (zustellung : Datum) : Datum := zustellung.plusTage 1

/-- § 58 Abs 5 Satz 2 bis 4: Wechsel von Bildungskarenz zu Bildungsteilzeit.
    @key p58/abs5/satz1, p58/abs5/satz2, p58/abs5/satz3, p58/abs5/satz4 -/
def lag_wechselZuTeilzeit (verbrauchtKarenz dauerTeilzeit : Nat) : Bool :=
  AustrianLawLean.AVRAG.Weiterbildung.wechselKarenzZuTeilzeit verbrauchtKarenz dauerTeilzeit

/-- § 58 Abs 9: Wechsel von Bildungsteilzeit zu Bildungskarenz.
    @key p58/abs9/satz1, p58/abs9/satz2, p58/abs9/satz3 -/
def lag_wechselZuKarenz (verbrauchtTeilzeit dauerKarenz : Nat) : Bool :=
  AustrianLawLean.AVRAG.Weiterbildung.wechselTeilzeitZuKarenz verbrauchtTeilzeit dauerKarenz

/-- § 58 Abs 6 (auch über § 57 Abs 8, § 62 Abs 6): Basis bei Beendigung während der Bildungskarenz: Abfertigung nach dem Jahresentgelt des letzten Jahres vor Antritt, Ersatzleistung nach dem Entgelt des letzten Monats davor.
    @key p58/abs6 -/
def lag_abfertigungsBasisBildung (jahresentgeltVorAntritt monatsentgeltVorAntritt : Nat) (abfertigung : Bool) : Nat :=
  if abfertigung then jahresentgeltVorAntritt else monatsentgeltVorAntritt

/-- § 58 Abs 10: Sonderzahlungen bei Bildungsteilzeit im Kalenderjahr (wie § 46 Abs 7), Cent.
    @key p58/abs10 -/
def lag_bildungSonderzahlung (voll monateVoll monateTeil teilzeitPromille : Nat) : Nat :=
  AustrianLawLean.AVRAG.Weiterbildung.sonderzahlung voll monateVoll monateTeil teilzeitPromille

/-- § 58 Abs 12 mit § 430 Abs 16: Rücktritt von einer bis 31. 3. 2025 vereinbarten Bildungskarenz oder Bildungsteilzeit, soweit Weiterbildungsgeld nicht mehr zuerkannt werden kann.
    @key p58/abs12 -/
def lag_ruecktritt (vereinbartAm : Datum) (geldNichtMehrZuerkennbar : Bool) : Bool :=
  Datum.le vereinbartAm ⟨2025, 3, 31⟩ && geldNichtMehrZuerkennbar

theorem lag_bildung_beispiele :
    lag_bildungskarenz ⟨2026, 1, 1⟩ ⟨12, 12, 0, false, none, false, false⟩ = some .zulaessig ∧
    lag_bildungskarenz ⟨2025, 12, 31⟩ ⟨12, 12, 0, false, none, false, false⟩ = none ∧
    lag_bildungskarenz ⟨2026, 1, 1⟩ ⟨13, 12, 0, false, none, false, false⟩ = some .dauerZuLang ∧
    lag_bildungskarenz ⟨2026, 1, 1⟩ ⟨12, 11, 0, false, none, false, false⟩ = some .vorbeschaeftigungZuKurz ∧
    lag_bildungskarenz ⟨2026, 1, 1⟩ ⟨3, 3, 12, true, none, false, false⟩ = some .zulaessig ∧
    lag_bildungsteilzeit ⟨2026, 1, 1⟩ ⟨24, 12, 0, false, none, false, false⟩ ⟨400, 300⟩ true = some .zulaessig ∧
    lag_bildungsteilzeit ⟨2025, 12, 31⟩ ⟨24, 12, 0, false, none, false, false⟩ ⟨400, 300⟩ true = none ∧
    lag_bildungWirksamFruehestens ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩ ∧
    lag_wechselZuTeilzeit 6 12 = true ∧ lag_wechselZuTeilzeit 6 13 = false ∧ lag_wechselZuTeilzeit 6 3 = false ∧
    lag_wechselZuKarenz 12 6 = true ∧ lag_wechselZuKarenz 12 7 = false ∧ lag_wechselZuKarenz 12 1 = false ∧
    lag_abfertigungsBasisBildung 3600000 300000 true = 3600000 ∧ lag_abfertigungsBasisBildung 3600000 300000 false = 300000 ∧
    lag_bildungSonderzahlung 1200 6 6 500 = 900 ∧ lag_ruecktritt ⟨2025, 3, 31⟩ true = true ∧
    lag_ruecktritt ⟨2025, 4, 1⟩ true = false ∧ lag_ruecktritt ⟨2025, 3, 31⟩ false = false := by decide +kernel

/-! ### §§ 60, 61: Solidaritätsmodell und Altersteilzeit; Abfertigung -/

/-- § 60 Abs 1 Satz 2: Herabsetzung nur aufgrund Vereinbarung innerhalb des vom Kollektivvertrag oder der Betriebsvereinbarung vorgegebenen Rahmens.
    @key p60/abs1/satz2 -/
def lag_solidaritaetVereinbarung (vereinbarung imRahmen : Bool) : Bool := vereinbarung && imRahmen

/-- § 61 Abs 1: Vereinbarung einer Herabsetzung für Personen ab 50 oder mit nicht nur vorübergehenden Betreuungspflichten; es ist eine Möglichkeit, kein Anspruch.
    @key p61/abs1/satz1, p61/abs1/z1, p61/abs1/z2, p61/abs1/s1/satz1 -/
def lag_herabsetzungAlter (alter : Nat) (betreuungspflicht : Bool) : Wertung :=
  if 50 ≤ alter ∨ betreuungspflicht = true then .ja else .nein

/-- § 61 Abs 1 Schlussteil Satz 3: Wird bei Betreuungspflicht (Z 2) abgelehnt oder aufgeschoben, ist das sachlich und schriftlich zu begründen.
    @key p61/abs1/s1/satz3 -/
def lag_begruendungspflicht (betreuungspflicht abgelehntOderAufgeschoben : Bool) : Bool := betreuungspflicht && abgelehntOderAufgeschoben

/-- § 61 Abs 2: Rückkehr zur ursprünglichen Arbeitszeit: das Verlangen ist frühestens zwei, längstens vier Monate nach Wegfall der Betreuungspflicht zulässig.
    @key p61/abs2 -/
def lag_rueckkehrVerlangbar (wegfall verlangen : Datum) : Bool :=
  Datum.le (wegfall.plusMonate 2) verlangen && Datum.le verlangen (wegfall.plusMonate 4)

/-- Abfertigungsbasis bei Herabsetzung (§ 60 Abs 2, § 61 Abs 3). -/
inductive Basis where
  /-- Die Arbeitszeit vor der Vereinbarung. -/
  | fruehere
  /-- Der Durchschnitt der für die Abfertigung maßgeblichen Dienstjahre. -/
  | durchschnitt
  /-- Die Berechnung nach Kollektivvertrag, Betriebsvereinbarung oder anderer Vereinbarung. -/
  | vereinbart
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 60 Abs 2: Beim Solidaritätsmodell unter zwei Jahren die frühere Zeit; darüber kann Kollektivvertrag oder Betriebsvereinbarung anderes vorsehen (`regelung`), sonst sagt Abs 2 nichts.
    @key p60/abs2/satz1, p60/abs2/satz2 -/
def lag_basisSolidaritaet (monate : Nat) (regelung : Bool) : Basis :=
  if monate < 24 then .fruehere else if 24 < monate && regelung then .vereinbart else .nichtGeregelt

/-- § 61 Abs 3: Unter zwei Jahren die frühere Zeit; über zwei Jahre der Durchschnitt, wenn nichts anderes vereinbart ist; genau zwei Jahre nennt der Text nicht.
    @key p61/abs3/satz1, p61/abs3/satz2 -/
def lag_basisAlter (monate : Nat) (andereVereinbarung : Bool) : Basis :=
  if monate < 24 then .fruehere
  else if 24 < monate then (if andereVereinbarung then .vereinbart else .durchschnitt)
  else .nichtGeregelt

/-- Befund (§§ 60 Abs 2, 61 Abs 3): Gleich lange Herabsetzung, verschiedene Basis: beim Altersmodell über zwei Jahre der Durchschnitt, beim Solidaritätsmodell ohne Regelung nichts geregelt. -/
theorem lag_herabsetzung_abfertigung :
    lag_basisSolidaritaet 23 true = .fruehere ∧ lag_basisSolidaritaet 24 true = .nichtGeregelt ∧ lag_basisSolidaritaet 25 true = .vereinbart ∧
    lag_basisSolidaritaet 25 false = .nichtGeregelt ∧ lag_basisAlter 23 true = .fruehere ∧ lag_basisAlter 24 false = .nichtGeregelt ∧
    lag_basisAlter 25 false = .durchschnitt ∧ lag_basisAlter 25 true = .vereinbart ∧
    lag_herabsetzungAlter 50 false = .ja ∧ lag_herabsetzungAlter 49 false = .nein ∧ lag_herabsetzungAlter 30 true = .ja ∧
    lag_solidaritaetVereinbarung true true = true ∧ lag_solidaritaetVereinbarung true false = false ∧
    lag_begruendungspflicht true true = true ∧ lag_begruendungspflicht false true = false ∧
    lag_rueckkehrVerlangbar ⟨2027, 1, 15⟩ ⟨2027, 3, 14⟩ = false ∧ lag_rueckkehrVerlangbar ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = true ∧
    lag_rueckkehrVerlangbar ⟨2027, 1, 15⟩ ⟨2027, 5, 15⟩ = true ∧ lag_rueckkehrVerlangbar ⟨2027, 1, 15⟩ ⟨2027, 5, 16⟩ = false := by decide +kernel

/-- Verlängerung um genau einen Monat, Anteil bei voller Arbeitszeit, Sonderzahlung mit verschiedenen Monaten. -/
theorem lag_herabsetzung_weitere_raender :
    lag_verlaengerung 1 0 true = true ∧ lag_entgeltAnteilig 300000 200 200 = some (60000000, 200) ∧
    lag_bildungSonderzahlung 120000 6 6 500 = 90000 := by
  decide +kernel

end AustrianLawLean.LAG.Herabsetzung
