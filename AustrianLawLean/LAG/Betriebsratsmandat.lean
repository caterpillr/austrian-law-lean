import AustrianLawLean.ArbVG.Wahlrecht
import AustrianLawLean.ArbVG.Wahlanfechtung59
import AustrianLawLean.ArbVG.Wahlvorbereitung55
import AustrianLawLean.ArbVG.Fortdauer62b
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Tätigkeitsdauer des Betriebsrates und Mitgliedschaft (§§ 303 bis 310 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 303 (`NOR40232922`), § 304 (`NOR40232923`), § 305 (`NOR40232924`), § 306 (`NOR40232925`), § 307 (`NOR40232926`), § 308 (`NOR40232927`), § 309 (`NOR40232928`), § 310 (`NOR40232929`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Verselbständigungen und Zusammenschlüsse davor sind nicht modelliert; bestehende Betriebsräte bleiben bis zum Ende ihrer Tätigkeitsdauer (§ 428 Abs 13).

Zitate:
* **§ 303 Abs 1 Satz 1:** „Die Tätigkeitsdauer des Betriebsrates beträgt fünf Jahre.“
* **§ 309 Abs 1 Z 4:** Die Gruppe enthebt das Mitglied „wegen Verlustes der Zugehörigkeit zu dieser Gruppe binnen vier Wochen“.

## Rechtsprechung

Die Partei- und Prozessfähigkeit nach einem Rücktritt rechnet das Modell wie `ArbVG.Wahlanfechtung59` nach RS0124268 zum gleichlautenden § 62a ArbVG. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 303 bis 310; VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 309 Abs 3 knüpft an die „im § 311 Abs. 1 gesetzten Frist“ an, doch § 311 Abs 1 nennt zwei Fristen: zwei Wochen für die Einberufung und sechs Wochen für die Sitzung. **Modell:** Beide Lesarten; stimmen sie nicht überein, `offen`.
* **Art:** Wortlaut. **Wortlaut:** § 303 Abs 1 nennt ‚fünf Jahre‘, ohne den Endtag zu bestimmen. **Modell:** Am fünften Jahrestag des Beginns `offen`.

## Vergleich mit dem ArbVG

Gleich (Wortlaut, übernommen): Dauer, Weiterführen nach Ungültigerklärung und Fortsetzung bis zur Rechtskraft (§ 61 ArbVG), vorzeitiges Ende (§ 62), Partei- und Prozessfähigkeit (§ 62a), Beibehaltung des Zuständigkeitsbereichs (§ 62b), Fortsetzung nach Wiederaufnahme (§ 63), Mitgliedschaft und Ersatzmitglieder (§§ 64, 65).
Abweichend: Der Zusammenschluss kennt keine Regel, wer die konstituierende Sitzung des einheitlichen Betriebsrats einberuft und für ihn gelten sinngemäß nur §§ 310 und 311 (§ 62c ArbVG regelt Einberufung und Geschäftsführung); keine Übergangsregel für 2020 und keine Vierjahresdauer aus früherer Zeit (§ 170 ArbVG); Fristen nach dem Europäischen Fristenübereinkommen statt nach § 169 ArbVG.

## Annahmen

Fällt das Ende der ersten Frist in § 309 Abs 3 auf einen freien Tag, verschiebt das Modell erst das Gesamtende.

## Nicht modelliert

* `@nicht-modelliert 20011524/p303/abs3/satz2: Verweis auf § 287 Abs 2, gerechnet in `Versammlung.lag_darfEinberufen``
* `@nicht-modelliert 20011524/p305/t1/satz2: erfasst außerordentliche Rechtsmittel, in der Eingabe „abgeschlossen“ enthalten`
* `@nicht-modelliert 20011524/p310/abs1/satz2: in `lag_nachrueckenFindetStatt` enthalten`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 303 bis 310 LAG (Tätigkeitsdauer, Erlöschen, Ersatzmitglieder) | `lag_taetigkeitsdauer_fuenf_jahre`, `lag_enthebung_vier_wochen`

namespace AustrianLawLean.LAG.Betriebsratsmandat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG

/-- § 303 Abs 1 Satz 2: Beginn: die Konstituierung; liegt sie vor dem Ablauf der früheren Dauer, dieser Ablauf.
    @key 20011524/p303/abs1/satz2 -/
def lag_taetigkeitsBeginn (konstituierung : Datum) (ablaufFrueherer : Option Datum) : Datum :=
  Wahlvorbereitung55.taetigkeitsBeginn konstituierung ablaufFrueherer

/-- § 303 Abs 1 Satz 1: Läuft die fünfjährige Tätigkeitsdauer am Tag `tag`? Vor dem Beginn `offen`.
    @key 20011524/p303/abs1/satz1 -/
def lag_taetigkeitLaeuft (beginn tag : Datum) : Wertung :=
  if Datum.lt tag beginn then .offen
  else if Datum.lt tag (beginn.plusJahre 5) then .ja
  else if Datum.le tag (beginn.plusJahre 5) then .offen else .nein

/-- § 303 Abs 2: Führt der frühere Betriebsrat die Geschäfte weiter? Höchstens drei Monate ab der Ungültigerklärung, nicht nach vorzeitigem Ende.
    @key 20011524/p303/abs2/satz1
    @key 20011524/p303/abs2/satz2 -/
def lag_fruehererFuehrtWeiter (vorzeitigGeendet : Bool) (erklaert : Datum) (neuKonstituiert : Option Datum) (tag : Datum) : Wertung :=
  Wahlvorbereitung55.fruehererFuehrtWeiter vorzeitigGeendet erklaert neuKonstituiert tag

/-- § 303 Abs 3: Bleibt der Betriebsrat, dessen Wahl ein erstes Urteil aufgehoben hat, im Amt? Abs 3 nennt nur die Anfechtung nach § 301 Abs 1
    (`nachP301Abs1`); nach § 301 Abs 2 (die Wahl war nicht durchzuführen) sagt er nichts (`offen`).
    @key 20011524/p303/abs3/satz1
    @key 20011524/p303/abs3/satz3 -/
def lag_angefochtenerImAmt (nachP301Abs1 : Bool) (dauerBis : Datum) (ausgang : Wahlvorbereitung55.Anfechtungsausgang) (neuKonstituiert : Option Datum)
    (tag : Datum) : Wertung :=
  if nachP301Abs1 then Wahlvorbereitung55.angefochtenerImAmt dauerBis ausgang neuKonstituiert tag else .offen

/-- § 303 Abs 4: Rechtshandlungen nach Beginn der Dauer bleiben gültig, wenn die Wahl später aufgehoben wird.
    @key 20011524/p303/abs4 -/
def lag_handlungGueltig (nachBeginnGesetzt : Bool) (sonstGueltig : Wertung) : Wertung :=
  Wahlvorbereitung55.handlungGueltig nachBeginnGesetzt sonstGueltig

/-- § 304: Endet die Dauer vorzeitig?
    @key 20011524/p304/t1/satz1
    @key 20011524/p304/z1-7 -/
def lag_endetVorzeitig (g : Wahlrecht.Beendigungsgruende) : Wertung := Wahlrecht.endetVorzeitig g

/-- § 304 Z 2: Indiz für dauernde Funktionsunfähigkeit: weniger als die Hälfte der Sollzahl. -/
def lag_funktionsunfaehigkeitsIndiz (soll verbleibend : Nat) : Wertung := Wahlrecht.funktionsunfaehigkeitsIndiz soll verbleibend

/-- § 305: Bleibt die Partei- und Prozessfähigkeit nach dem Ende bestehen? `none`: nicht geregelt.
    @key 20011524/p305/t1/satz1
    @key 20011524/p305/t1/satz3 -/
def lag_parteifaehig (g : Wahlanfechtung59.Endgrund) (verfahrenIstDasAnfechtungsverfahren betriebsratIstPartei abgeschlossen
    ausserordentlichOffen neuerKonstituiert : Bool) : Option Bool :=
  Wahlanfechtung59.arbvgParteifaehig g verfahrenIstDasAnfechtungsverfahren betriebsratIstPartei abgeschlossen ausserordentlichOffen
    neuerKonstituiert

/-- § 306 Abs 1 und 2: Längstes Ende der beibehaltenen Zuständigkeit; `none` bei Verselbständigung vor dem 1. Juli 2021.
    @key 20011524/p306/abs2/satz1
    @key 20011524/p306/abs2/satz2 -/
def lag_beibehaltungsEnde (verselbstaendigung : Datum) (bvBeginn bvEnde : Option Datum) (taetigkeitsEnde : Datum) : Option Datum :=
  if Datum.lt verselbstaendigung ⟨2021, 7, 1⟩ then none
  else Fortdauer62b.arbvgBeibehaltungsEnde verselbstaendigung bvBeginn bvEnde taetigkeitsEnde

/-- § 306 Abs 1: Ist der Betriebsrat am Tag `tag` noch zuständig?
    @key 20011524/p306/abs1/satz1
    @key 20011524/p306/abs1/satz2 -/
def lag_zustaendig (einheitBesteht betriebsratZuErrichten : Bool) (neuwahl : Option Datum) (ende tag : Datum) : Wertung :=
  Fortdauer62b.arbvgZustaendig einheitBesteht betriebsratZuErrichten neuwahl ende tag

/-- § 306 Abs 3: Der Umbau beendet Dauer und Mitgliedschaft in der Übergangszeit nicht; sonst sagt die Bestimmung nichts (`none`).
    @key 20011524/p306/abs3
    @key 20011524/p307/abs2 -/
def lag_endeTrittEin (durchUmbau imUebergangszeitraum : Bool) : Option Bool :=
  Fortdauer62b.arbvgEndeTrittEin durchUmbau imUebergangszeitraum

/-- § 307 Abs 1: Spätestes Ende des einheitlichen Betriebsrats: ein Jahr; `none` bei Zusammenschluss vor dem 1. Juli 2021.
    @key 20011524/p307/abs1 -/
def lag_einheitlichEnde (zusammenschluss : Datum) (bvBeginn : Option Datum) : Option Datum :=
  if Datum.lt zusammenschluss ⟨2021, 7, 1⟩ then none else Fortdauer62b.arbvgEinheitlichEnde zusammenschluss bvBeginn

/-- § 308: Kann der frühere Betriebsrat fortgesetzt werden?
    @key 20011524/p308/t1/satz1
    @key 20011524/p308/z1-2 -/
def lag_fortsetzung (wiederaufgenommen beschlossen dauerOffen : Bool) (mitglieder mandate arbeitnehmerBeschluss arbeitnehmerAusschreibung : Nat) : Bool :=
  Fortdauer62b.arbvgFortsetzung wiederaufgenommen beschlossen dauerOffen mitglieder mandate arbeitnehmerBeschluss arbeitnehmerAusschreibung

/-- § 309 Abs 1 und 2: Erlischt die Mitgliedschaft? Die Enthebung nach Z 4 braucht vier Wochen ab dem Verlust.
    @key 20011524/p309/abs1
    @key 20011524/p309/abs1/z1-4
    @key 20011524/p309/abs2 -/
def lag_erlischt (g : Fortdauer62b.Erloschen) : Wertung :=
  match g with
  | .dauerEndet | .ruecktritt | .ausscheidenAusBetrieb => .ja
  | .enthebung verlust enthoben => Betriebsuebergang.abBis verlust (verlust.plusTage 28) enthoben
  | .berufsvereinigungEndet abs4 => .ofBool abs4

/-- § 309 Abs 3: Erlöschen alle Mitgliedschaften, weil nicht rechtzeitig konstituiert wurde? Nach der Wahl laufen sechs (oder zwei) Wochen und weitere sechs.
    @key 20011524/p309/abs3 -/
def lag_alleErloschen (wahl : Datum) (konstituiert : Option Datum) (heute : Datum) : Wertung :=
  let tag := konstituiert.getD heute
  let sechs := (Elternkarenz.bisZum (wahl.plusTage 84) tag).nicht
  let zwei := (Elternkarenz.bisZum (wahl.plusTage 56) tag).nicht
  if Datum.lt tag wahl then .offen else if sechs = zwei then sechs else .offen

/-- § 309 Abs 4: Aberkennt das Gericht die Mitgliedschaft? Auf Klage, wenn die Wählbarkeit fehlt.
    @key 20011524/p309/abs4/satz1
    @key 20011524/p309/abs4/satz2 -/
def lag_aberkennung (waehlbar : Wertung) (klaeger : Fortdauer62b.Klaeger) : Wertung := Fortdauer62b.arbvgAberkennung waehlbar klaeger

/-- § 310 Abs 1: Rückt jemand nach?
    @key 20011524/p310/abs1/satz1 -/
def lag_nachrueckenFindetStatt (erloschen verhindert alleErloschen : Bool) : Bool :=
  Fortdauer62b.arbvgNachrueckenFindetStatt erloschen verhindert alleErloschen

/-- § 310 Abs 2: Wer ist der Nächste auf der Liste?
    @key 20011524/p310/abs2/satz1
    @key 20011524/p310/abs2/satz2
    @key 20011524/p310/abs2/satz3 -/
def lag_naechstesErsatzmitglied (liste : List Nat) (gewaehlte : Nat) (verzichtet : List Nat) : Option Nat :=
  Fortdauer62b.arbvgNaechstes liste gewaehlte verzichtet

/-- § 310 Abs 3: Ohne Wahlvorschläge rückt die höchste Stimmenzahl nach; gleiche Zahl: Los.
    @key 20011524/p310/abs3/satz1
    @key 20011524/p310/abs3/satz2 -/
def lag_ohneVorschlaege (stimmen : List Nat) : List Nat := Fortdauer62b.arbvgOhneVorschlaege stimmen

/-! ## Sätze -/

/-- Fünf Jahre ab dem Beginn; am Jahrestag offen. -/
theorem lag_taetigkeitsdauer_fuenf_jahre :
    lag_taetigkeitLaeuft ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = .ja ∧ lag_taetigkeitLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = .offen ∧
    lag_taetigkeitLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = .nein ∧ lag_taetigkeitLaeuft ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    lag_taetigkeitsBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩) = ⟨2027, 4, 1⟩ ∧ lag_taetigkeitsBeginn ⟨2027, 3, 1⟩ none = ⟨2027, 3, 1⟩ := by
  decide +kernel

/-- Weiterführen, Anfechtung und Handlungen. -/
theorem lag_nach_ungueltigerklaerung :
    lag_fruehererFuehrtWeiter false ⟨2027, 3, 1⟩ none ⟨2027, 6, 1⟩ = .ja ∧ lag_fruehererFuehrtWeiter false ⟨2027, 3, 1⟩ none ⟨2027, 6, 2⟩ = .nein ∧
    lag_fruehererFuehrtWeiter true ⟨2027, 3, 1⟩ none ⟨2027, 4, 1⟩ = .nein ∧
    lag_angefochtenerImAmt true ⟨2032, 1, 1⟩ .nochOffen none ⟨2028, 1, 1⟩ = .ja ∧
    lag_angefochtenerImAmt false ⟨2032, 1, 1⟩ .nochOffen none ⟨2028, 1, 1⟩ = .offen ∧
    lag_angefochtenerImAmt true ⟨2032, 1, 1⟩ (.stattgegeben ⟨2028, 1, 1⟩) none ⟨2028, 1, 2⟩ = .nein ∧
    lag_handlungGueltig true .ja = .ja ∧ lag_handlungGueltig false .ja = .offen := by decide +kernel

/-- Vorzeitiges Ende und Parteifähigkeit. -/
theorem lag_vorzeitiges_ende :
    lag_endetVorzeitig ⟨.nein, .nein, .ja, .nein, .nein, .nein, .nein⟩ = .ja ∧
    lag_endetVorzeitig ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧ lag_funktionsunfaehigkeitsIndiz 4 1 = .ja ∧
    lag_funktionsunfaehigkeitsIndiz 4 2 = .offen ∧
    lag_parteifaehig .ablaufEinstellungFunktionsunfaehig false true false false false = some true ∧
    lag_parteifaehig .ablaufEinstellungFunktionsunfaehig false true false false true = some false ∧
    lag_parteifaehig .ruecktritt false true false false false = some false ∧
    lag_parteifaehig .andererGrund false true false false false = none := by decide

/-- Verselbständigung und Zusammenschluss. -/
theorem lag_verselbstaendigung :
    lag_beibehaltungsEnde ⟨2027, 3, 1⟩ none none ⟨2030, 1, 1⟩ = some ⟨2027, 7, 1⟩ ∧
    lag_beibehaltungsEnde ⟨2027, 3, 1⟩ none (some ⟨2028, 1, 1⟩) ⟨2030, 1, 1⟩ = some ⟨2028, 1, 1⟩ ∧
    lag_beibehaltungsEnde ⟨2021, 6, 30⟩ none none ⟨2030, 1, 1⟩ = none ∧
    (lag_beibehaltungsEnde ⟨2021, 7, 1⟩ none none ⟨2030, 1, 1⟩).isSome = true ∧
    lag_zustaendig false true none ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ lag_zustaendig false true none ⟨2027, 7, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧
    lag_zustaendig false false none ⟨2027, 7, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧ lag_endeTrittEin true true = some false ∧
    lag_endeTrittEin false true = none ∧ lag_einheitlichEnde ⟨2027, 3, 1⟩ none = some ⟨2028, 3, 1⟩ ∧
    lag_einheitlichEnde ⟨2021, 6, 30⟩ none = none ∧ (lag_einheitlichEnde ⟨2021, 7, 1⟩ none).isSome = true := by decide +kernel

/-- Enthebung binnen vier Wochen ab Verlust der Gruppenzugehörigkeit. -/
theorem lag_enthebung_vier_wochen :
    lag_erlischt (.enthebung ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩) = .ja ∧ lag_erlischt (.enthebung ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩) = .nein ∧
    lag_erlischt (.enthebung ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩) = .offen ∧ lag_erlischt .ruecktritt = .ja ∧
    lag_erlischt (.berufsvereinigungEndet false) = .nein ∧ lag_erlischt (.berufsvereinigungEndet true) = .ja := by decide +kernel

/-- Konstituierung, Aberkennung und Nachrücken. -/
theorem lag_konstituierung_und_nachruecken :
    lag_alleErloschen ⟨2027, 6, 1⟩ (some ⟨2027, 7, 27⟩) ⟨2027, 9, 1⟩ = .nein ∧
    lag_alleErloschen ⟨2027, 6, 1⟩ (some ⟨2027, 7, 28⟩) ⟨2027, 9, 1⟩ = .offen ∧
    lag_alleErloschen ⟨2027, 6, 1⟩ (some ⟨2027, 8, 24⟩) ⟨2027, 9, 1⟩ = .offen ∧
    lag_alleErloschen ⟨2027, 6, 1⟩ (some ⟨2027, 8, 25⟩) ⟨2027, 9, 1⟩ = .ja ∧
    lag_alleErloschen ⟨2027, 6, 1⟩ none ⟨2027, 8, 25⟩ = .ja ∧ lag_alleErloschen ⟨2027, 6, 1⟩ none ⟨2027, 5, 31⟩ = .offen ∧
    lag_aberkennung .nein .betriebsinhaber = .ja ∧ lag_aberkennung .nein .arbeitnehmer = .nein ∧ lag_aberkennung .ja .mitglied = .nein ∧
    lag_nachrueckenFindetStatt true false false = true ∧ lag_nachrueckenFindetStatt true false true = false ∧
    lag_naechstesErsatzmitglied [1, 2, 3, 4] 2 [3] = some 4 ∧ lag_ohneVorschlaege [2, 5, 5] = [1, 2] ∧
    lag_fortsetzung true true true 2 4 10 20 = true ∧ lag_fortsetzung true true true 1 4 10 20 = false := by decide +kernel

/-- Erster Tag der Dauer, Parteifähigkeit, Fortsetzung, Nachrücken und Konstituierung am Wahltag. -/
theorem lag_grenzen_mandat :
    lag_taetigkeitLaeuft ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    lag_parteifaehig .ungueltigErklaert true true false false false = some true ∧
    lag_parteifaehig .ungueltigErklaert false true false false false = none ∧
    lag_parteifaehig .ungueltigErklaert true false false false false = some false ∧
    lag_parteifaehig .ablaufEinstellungFunktionsunfaehig false true false false false = some true ∧
    lag_parteifaehig .ablaufEinstellungFunktionsunfaehig false true true false false = some false ∧
    lag_parteifaehig .ablaufEinstellungFunktionsunfaehig false true true true false = some true ∧
    lag_parteifaehig .ablaufEinstellungFunktionsunfaehig false true false false true = some false ∧
    lag_fortsetzung true true true 3 5 4 8 = true ∧
    lag_fortsetzung true true true 2 5 4 8 = false ∧
    lag_fortsetzung true true true 3 5 2 8 = false ∧
    lag_alleErloschen ⟨2027, 6, 1⟩ (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩ = .nein ∧
    lag_nachrueckenFindetStatt false true false = true := by decide +kernel

end AustrianLawLean.LAG.Betriebsratsmandat
