import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.VBG.Entgeltschemata
import AustrianLawLean.VBG.HochschulEntgelt

/-!
# Vertragsbedienstete des Bundes in Unteroffiziersfunktion und im militärluftfahrttechnischen Dienst (§§ 85 bis 87 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 85 (`NOR40031297`), § 86 (`NOR40160474`), § 87 (`NOR40274563`), § 87a (`NOR40047771`).

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG, Gesetzesnummer `10008163`), ergänzend gelesen, nur für die dort genannten Beträge:
§ 40b (`NOR40274365`), § 98 (`NOR40274413`), § 101 (`NOR40274414`), § 123 (`NOR40274428`), § 124 (`NOR40274429`), § 131 (`NOR40274431`), § 101a (`NOR40274415`).

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948, ergänzend gelesen:
§ 63 (`NOR40103771`).

Personenkreis: Vertragsbedienstete des Bundes; §§ 85 und 87 nur die nach § 61 Abs 15 WG 2001 zu einer Unteroffiziersfunktion herangezogenen, § 86 nur die
der Entlohnungsschemata I und II. Militärpersonen und Beamtinnen und Beamte sind nicht erfasst (für sie gilt das GehG selbst).

Zitate:
* **§ 85 Satz 1 VBG:** „Vertragsbediensteten, die nach § 61 Abs. 15 WG 2001 zur Ausübung einer Unteroffiziersfunktion herangezogen werden, gebührt für die Dauer dieser Verwendung eine Heeresdienstzulage und eine Truppendienstzulage in der im § 131 des Gehaltsgesetzes 1956 in der jeweils geltenden Fassung festgesetzten Höhe.“
* **§ 86 Abs 1 VBG:** „Vertragsbediensteten der Entlohnungsschemata I und II gebührt eine monatliche Vergütung, wenn sie“ zur Ausübung der Tätigkeiten berechtigt sind „und“ sie „auf einem Arbeitsplatz des militärluftfahrttechnischen Dienstes auch tatsächlich ausüben.“
* **§ 87 Abs 2 Satz 1 VBG:** „Für die Bemessung der Ergänzungszulage gilt das Erfordernis des § 59 Abs. 1 Z 1 auch dann als erfüllt, wenn der Vertragsbedienstete eine Sanitätsausbildung aufweist, die“ als gleichwertig anerkannt wird.
* **§ 87 Abs 7 VBG:** „vermindert sich die im Abs. 6 angeführte Vergütung um 116,7% des übersteigenden Betrages.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027: RIS Justiz, Rechtssätze zu §§ 85, 86 und 87 VBG, je 0 Treffer. VwGH und VfGH nicht abgefragt, keine Volltextsuche.

## Spannungen

* **§ 87 Abs 2 VBG, nur „für die Bemessung der Ergänzungszulage“.** Ob eine anerkannte Sanitätsausbildung auch für die Vergütung nach Abs 6 genügt, sagt der Text nicht ausdrücklich; die Vergütung bleibt dann offen.

## Annahmen

* Die Beträge sind die der am 1. Jänner 2027 geltenden Fassung; eine Gehaltsanpassung 2027 ist nicht kundgemacht.
* § 85 Satz 1: Zur Höhe nach § 131 GehG gehört die Erhöhung der Truppendienstzulage für Militärpiloten (§ 131 Abs 2 Z 2: Fünffaches des Betrags nach § 98 Abs 2 Z 1).
* § 85 Satz 2: § 131 Abs 3 GehG stellt auch die Sanitätsprüfung und die Sanitätsausbildung des Bundesheers einer Gruppe gleich; eine Berechtigung
  nach dem GuKG oder MTF-SHD-G ist dann für die Pflegedienstzulage nicht nötig. Ob die Prüfung auch die Berechtigung ersetzt, die § 124 Abs 1 GehG
  für die Chargenzulage verlangt, sagt der Text nicht; das bleibt offen.
* § 86 Abs 2 und 2a: Die Beträge des leitenden Dienstes sind in § 101 Abs 2 GehG an Militär-Verwendungsgruppen gebunden; für die Unteroffiziersfunktion bleiben sie offen.
* § 87 Abs 7: Der verminderte Betrag wird kaufmännisch auf ganze Cent gerundet (§ 18 Abs 3) und sinkt nicht unter null.
* § 87 Abs 6: Die Vergütung nach § 63 (Höhe nach § 112 GehG) ist Eingabe; § 63 Abs 2 und 3 (Ruhen, Teilzeit) gelten für sie.

## Nicht modelliert

* § 101a Abs 4, 6, 9, 10, 11a und 12 GehG (Verlängerung, Auszahlung, Bescheid, militärischer Bedarf, Vollziehung): Zahlung am Ende der Bereitschaft,
  Verhältnisteile bei Teilmonaten. Ob die Bereitschaft vorzeitig endet, ist Eingabe.
@nicht-modelliert 10008115/p87/abs2/satz2: Gebiete, die bei der Anerkennung der Gleichwertigkeit nicht zu berücksichtigen sind (Maßstab der Anerkennung, die selbst Eingabe ist)
* Die Militärluftfahrt-Personalverordnung 2012 (BGBl. II Nr. 401/2012) ist nicht gelesen; die Berechtigung ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85 bis 87 VBG (Zulagen und Vergütungen in Unteroffiziersfunktion und im militärluftfahrttechnischen Dienst), §§ 40b, 101, 123, 124, 131 GehG | `vbg_unteroffizier_keine_verwaltungsdienstzulage`, `vbg_ergaenzungszulage_hoechstens_unterschied`, `vbg_luftfahrt_unteroffizier_nicht_hoeher`

namespace AustrianLawLean.VBG.Unteroffiziere

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GehG.Bezuege (rundeKaufm)
open AustrianLawLean.VBG.Entgeltschemata (Zulagengruppe verwaltungsdienstzulage)

/-! ## Zulagen in Unteroffiziersfunktion (§ 85) -/

/-- § 85 Satz 1 mit § 131 Abs 1 und 2 GehG: Heeresdienstzulage und Truppendienstzulage je Monat in Cent. `pilot`: auf Grund der Ausbildung als
    Militärpilot befähigt und als Militärpilot verwendet. `none`: nicht zur Unteroffiziersfunktion herangezogen.
    @key 10008115/p85/t1/satz1 -/
def zulagen85 (unteroffiziersfunktion pilot : Bool) : Option (Nat × Nat) :=
  if unteroffiziersfunktion then some (33670, 7650 + (if pilot then 5 * 14910 else 0)) else none

example : zulagen85 true false = some (33670, 7650) ∧ zulagen85 true true = some (33670, 82200) ∧ zulagen85 false true = none := by decide

/-- Die Gruppen der Pflegedienstzulage (§ 123 Abs 2 GehG). -/
inductive Pflegekategorie where
  | sanitaetshilfsdienst
  | medizinischTechnisch
  | krankenpflegefachdienst
  deriving DecidableEq, Repr

/-- Worauf die Einreihung in eine Gruppe beruht (§§ 123 Abs 1, 131 Abs 3 GehG), jeweils mit einschlägiger Verwendung. -/
inductive Pflegegrundlage where
  /-- Berechtigung nach GuKG, MTD-, MTF-SHD- oder Hebammengesetz. -/
  | berufsrecht (kategorie : Pflegekategorie)
  /-- Abgelegte Prüfung für Unteroffiziere des Truppendienstes mit der Fachrichtung „Sanitätsdienst“ (§ 131 Abs 3 Z 1 lit b): wie Krankenpflegefachdienst. -/
  | sanitaetsunteroffizierPruefung
  /-- Abgeschlossene Sanitätsgrundausbildung oder weitere Sanitätsausbildung im Bundesheer (§ 131 Abs 3 Z 2 lit b): wie Sanitätshilfsdienst. -/
  | sanitaetsausbildungBundesheer
  | keine
  deriving DecidableEq, Repr

/-- Die Gruppe, der die Person entspricht (§ 131 Abs 3 GehG); `none`: keiner. -/
def pflegekategorie : Pflegegrundlage → Option Pflegekategorie
  | .berufsrecht k => some k
  | .sanitaetsunteroffizierPruefung => some .krankenpflegefachdienst
  | .sanitaetsausbildungBundesheer => some .sanitaetshilfsdienst
  | .keine => none

/-- § 85 Satz 2 mit §§ 123, 131 Abs 3 GehG: Pflegedienstzulage je Monat in Cent. `stufe`: Entlohnungsstufe. Im Krankenpflegefachdienst bis zur
    Stufe 10 die niedrigere, ab der Stufe 11 die höhere Zulage. `none`: nicht in Unteroffiziersfunktion oder Stufe unbekannt.
    @key 10008115/p85/t1/satz2 -/
def pflegedienstzulage85 (unteroffiziersfunktion : Bool) (grundlage : Pflegegrundlage) (stufe : Nat) : Option Nat :=
  if !unteroffiziersfunktion then none
  else match pflegekategorie grundlage with
    | none => some 0
    | some .sanitaetshilfsdienst => some 8070
    | some .medizinischTechnisch => some 21070
    | some .krankenpflegefachdienst => if stufe = 0 then none else if stufe ≤ 10 then some 21070 else some 25290

example : pflegedienstzulage85 true (.berufsrecht .krankenpflegefachdienst) 10 = some 21070 ∧
    pflegedienstzulage85 true (.berufsrecht .krankenpflegefachdienst) 11 = some 25290 ∧
    pflegedienstzulage85 true (.berufsrecht .krankenpflegefachdienst) 0 = none ∧
    pflegedienstzulage85 true (.berufsrecht .sanitaetshilfsdienst) 11 = some 8070 ∧
    pflegedienstzulage85 true (.berufsrecht .medizinischTechnisch) 1 = some 21070 ∧
    pflegedienstzulage85 true .sanitaetsunteroffizierPruefung 11 = some 25290 ∧
    pflegedienstzulage85 true .sanitaetsausbildungBundesheer 11 = some 8070 ∧
    pflegedienstzulage85 true .keine 1 = some 0 ∧
    pflegedienstzulage85 false (.berufsrecht .medizinischTechnisch) 1 = none := by decide

/-- Funktionen der Pflegedienst-Chargenzulage (§ 124 Abs 2 GehG). -/
inductive Charge where
  | station
  /-- Oberpfleger, Oberschwester oder Lehrkraft für Gesundheits- und Krankenpflege. -/
  | ober
  /-- Pflegevorsteher, Oberin oder Direktion einer Schule für Gesundheits- und Krankenpflege. -/
  | vorsteher
  deriving DecidableEq, Repr

/-- § 85 Satz 2 mit § 124 GehG: Pflegedienst-Chargenzulage je Monat in Cent; nur mit Berechtigung nach § 1 Z 1 GuKG und während der Funktion.
    `none`: nicht in Unteroffiziersfunktion, oder statt der Berechtigung nur die Sanitätsprüfung (`pruefung`, siehe „Annahmen“).
    @key 10008115/p85/t1/satz2 -/
def chargenzulage85 (unteroffiziersfunktion gukBerechtigt pruefung : Bool) (funktion : Option Charge) : Option Nat :=
  if !unteroffiziersfunktion then none
  else if !gukBerechtigt then (if pruefung && funktion.isSome then none else some 0)
  else match funktion with
    | none => some 0
    | some .station => some 31360
    | some .ober => some 40430
    | some .vorsteher => some 49270

example : chargenzulage85 true true false (some .station) = some 31360 ∧ chargenzulage85 true true false (some .ober) = some 40430 ∧
    chargenzulage85 true true true (some .vorsteher) = some 49270 ∧ chargenzulage85 true true false none = some 0 ∧
    chargenzulage85 true false false (some .station) = some 0 ∧ chargenzulage85 true false true (some .station) = none ∧
    chargenzulage85 true false true none = some 0 ∧ chargenzulage85 false true false (some .station) = none := by decide

/-- § 22 Abs 3 mit § 85: Wer die Heeresdienstzulage nach § 85 bezieht, hat keinen Anspruch auf die Verwaltungsdienstzulage. -/
theorem vbg_unteroffizier_keine_verwaltungsdienstzulage (g : Zulagengruppe) (s m : Nat) (pilot : Bool) :
    verwaltungsdienstzulage g s m (zulagen85 true pilot).isSome = 0 := by
  cases pilot <;> rfl

/-! ## Vergütung im militärluftfahrttechnischen Dienst (§ 86) -/

/-- Verwendungen nach § 40b Abs 2 GehG. -/
inductive Luftfahrt where
  | assistenzOhneBerufsausbildung
  | assistenzMitBerufsausbildung
  | wartGrundbefaehigung
  | wartErsteKlasse
  | pruefUndWerkmeister
  | leitend
  deriving DecidableEq, Repr

/-- § 86 Abs 1, 2 und 2a: Vergütung je Monat in Cent vor Ruhen und Teilzeit. `gruppe`: Entlohnungsgruppe im Schema I oder II (`none`: anderes
    Schema, dann gilt § 86 nicht); `berechtigt`: nach der Militärluftfahrt-Personalverordnung 2012; `aufArbeitsplatz`: Tätigkeit tatsächlich auf
    einem Arbeitsplatz dieses Dienstes ausgeübt; `unteroffizier`: nach § 61 Abs 15 WG 2001 herangezogen (dann Beträge nach § 101 Abs 2 GehG).
    @key 10008115/p86/abs1/satz1 @key 10008115/p86/abs1/z1 @key 10008115/p86/abs1/z2 @key 10008115/p86/abs2/satz1
    @key 10008115/p86/abs2/z1 @key 10008115/p86/abs2/z2 @key 10008115/p86/abs2/s1 @key 10008115/p86/abs2a -/
def verguetung86 (gruppe : Option Zulagengruppe) (berechtigt aufArbeitsplatz unteroffizier : Bool) (v : Luftfahrt) : Option Nat :=
  match gruppe with
  | none => none
  | some g =>
    if !(berechtigt && aufArbeitsplatz) then some 0
    else if unteroffizier then
      match v with
      | .assistenzOhneBerufsausbildung => some 1580
      | .assistenzMitBerufsausbildung => some 3040
      | .wartGrundbefaehigung => some 10560
      | .wartErsteKlasse => some 28600
      | .pruefUndWerkmeister => some 45220
      | .leitend => none
    else
      match v with
      | .assistenzOhneBerufsausbildung => some 1580
      | .assistenzMitBerufsausbildung => some 3040
      | .wartGrundbefaehigung => some 25710
      | .wartErsteKlasse => some 43620
      | .pruefUndWerkmeister => some 60240
      | .leitend =>
        match g with
        | .eins .a => some 47550
        | .eins .b => some 56470
        | _ => none

example : verguetung86 (some (.eins .c)) true true false .assistenzOhneBerufsausbildung = some 1580 ∧
    verguetung86 (some (.zwei .p1)) true true false .assistenzMitBerufsausbildung = some 3040 ∧
    verguetung86 (some (.eins .c)) true true false .wartGrundbefaehigung = some 25710 ∧
    verguetung86 (some (.eins .c)) true true false .wartErsteKlasse = some 43620 ∧
    verguetung86 (some (.eins .c)) true true false .pruefUndWerkmeister = some 60240 ∧
    verguetung86 (some (.eins .a)) true true false .leitend = some 47550 ∧
    verguetung86 (some (.eins .b)) true true false .leitend = some 56470 ∧
    verguetung86 (some (.eins .c)) true true false .leitend = none ∧
    verguetung86 (some (.eins .c)) true true true .assistenzOhneBerufsausbildung = some 1580 ∧
    verguetung86 (some (.eins .c)) true true true .assistenzMitBerufsausbildung = some 3040 ∧
    verguetung86 (some (.eins .c)) true true true .wartGrundbefaehigung = some 10560 ∧
    verguetung86 (some (.eins .c)) true true true .wartErsteKlasse = some 28600 ∧
    verguetung86 (some (.eins .c)) true true true .pruefUndWerkmeister = some 45220 ∧
    verguetung86 (some (.eins .a)) true true true .leitend = none ∧
    verguetung86 (some (.eins .c)) false true false .wartGrundbefaehigung = some 0 ∧
    verguetung86 (some (.eins .c)) true false false .wartGrundbefaehigung = some 0 ∧
    verguetung86 none true true false .wartGrundbefaehigung = none := by decide

/-- Befund: In Unteroffiziersfunktion ist die Vergütung, soweit berechnet, nie höher als ohne. -/
theorem vbg_luftfahrt_unteroffizier_nicht_hoeher (g : Zulagengruppe) (v : Luftfahrt) (a b : Nat)
    (hu : verguetung86 (some g) true true true v = some a) (ho : verguetung86 (some g) true true false v = some b) : a ≤ b := by
  cases v <;> simp [verguetung86] at hu ho <;> omega

/-- § 86 Abs 3: Ruhen bei mehr als einem Monat Abwesenheit: vom letzten Tag der Frist bis zum letzten Abwesenheitstag. `ausgenommeneTage`: Urlaub mit
    Monatsentgelt und Dienstverhinderung nach Dienstunfall samt anschließenden dienstfreien Tagen. `none`: kein Ruhen.
    @key 10008115/p86/abs3/satz1 @key 10008115/p86/abs3/satz2 @key 10008115/p86/abs3/z1 @key 10008115/p86/abs3/z2
    @key 10008115/p86/abs3/s1/satz1 @key 10008115/p86/abs3/s1/satz2 -/
def ruhen86 (beginn letzterTag : Datum) (ausgenommeneTage : Nat) : Option (Datum × Datum) :=
  VBG.HochschulEntgelt.ruhenszeitraum beginn letzterTag ausgenommeneTage

/-- § 86 Abs 3 Schlussteil Satz 3: Vergütung nur, wenn auch Anspruch auf Monatsentgelt besteht und sie nicht ruht.
    @key 10008115/p86/abs3/s1/satz3 -/
def verguetungBesteht86 (monatsentgeltAnspruch ruht : Bool) : Bool := monatsentgeltAnspruch && !ruht

/-- § 86 Abs 4: Bei Teilbeschäftigung der der Arbeitszeit entsprechende Teil (auf Cent gerundet).
    @key 10008115/p86/abs4 -/
def verguetungTeil86 (voll teil gesamt : Nat) : Option Nat :=
  if gesamt = 0 || gesamt < teil then none else some (GehG.Bezuege.teilbezug voll teil gesamt)

example : ruhen86 ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = none ∧ ruhen86 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = some (⟨2027, 3, 31⟩, ⟨2027, 4, 1⟩) ∧
    ruhen86 ⟨2027, 3, 1⟩ ⟨2027, 4, 5⟩ 5 = none ∧ verguetungBesteht86 true false = true ∧ verguetungBesteht86 false false = false ∧
    verguetungBesteht86 true true = false ∧ verguetungTeil86 25710 20 40 = some 12855 ∧ verguetungTeil86 25710 40 40 = some 25710 ∧ verguetungTeil86 25710 41 40 = none ∧
    verguetungTeil86 25710 0 0 = none := by decide +kernel

/-! ## Krankenpflegedienst in Unteroffiziersfunktion (§ 87) -/

/-- Die Tätigkeit nach § 87 Abs 3. -/
inductive Verwendung87 where
  /-- Z 1: gehobener medizinisch-technischer Dienst oder medizinisch-technischer Fachdienst. -/
  | medizinischTechnisch
  /-- Z 2 lit a: Gesundheits- und Krankenpflegeberuf nach dem GuKG in Heeresspital, Militärspital, Sanitätsanstalt, Feldambulanz oder Stellungskommission. -/
  | pflegeberufInEinrichtung
  /-- Z 2 lit b: Sanitäts-, Stations- oder Prosektursgehilfe in diesen Einrichtungen. -/
  | gehilfeInEinrichtung
  /-- Keine davon. -/
  | andere
  deriving DecidableEq, Repr

/-- § 87 Abs 1 bis 3: Anspruch auf die Ergänzungszulage. `berufsgesetz`: Erfordernis des § 59 Abs 1 Z 1; `anerkannt`: gleichwertige Sanitätsausbildung
    (Abs 2, nur für diese Zulage); `uebtAus`: § 59 Abs 1 Z 2.
    @key 10008115/p87/abs1/satz1 @key 10008115/p87/abs1/z1 @key 10008115/p87/abs1/z2 @key 10008115/p87/abs1/s1
    @key 10008115/p87/abs2/satz1 @key 10008115/p87/abs3/satz1 @key 10008115/p87/abs3/z1 @key 10008115/p87/abs3/z2/satz1
    @key 10008115/p87/abs3/z2/lita @key 10008115/p87/abs3/z2/litb -/
def ergaenzungBerechtigt87 (unteroffizier berufsgesetz anerkannt uebtAus : Bool) (v : Verwendung87) : Bool :=
  unteroffizier && (berufsgesetz || anerkannt) && uebtAus && v != .andere

/-- § 87 Abs 1 und 6: Anspruch auf die Vergütung nach § 63. Mit bloß anerkannter Ausbildung offen (siehe „Spannungen“).
    @key 10008115/p87/abs1/s1 @key 10008115/p87/abs6 -/
def verguetungBerechtigt87 (unteroffizier berufsgesetz anerkannt uebtAus : Bool) (v : Verwendung87) : Wertung :=
  if !(unteroffizier && uebtAus && v != .andere) then .nein
  else if berufsgesetz then .ja else if anerkannt then .offen else .nein

example : ergaenzungBerechtigt87 true true false true .medizinischTechnisch = true ∧
    ergaenzungBerechtigt87 true false true true .pflegeberufInEinrichtung = true ∧
    ergaenzungBerechtigt87 true false false true .gehilfeInEinrichtung = false ∧
    ergaenzungBerechtigt87 false true true true .medizinischTechnisch = false ∧
    ergaenzungBerechtigt87 true true true false .medizinischTechnisch = false ∧
    ergaenzungBerechtigt87 true true true true .andere = false ∧
    verguetungBerechtigt87 true true false true .gehilfeInEinrichtung = .ja ∧
    verguetungBerechtigt87 true false true true .gehilfeInEinrichtung = .offen ∧
    verguetungBerechtigt87 true false false true .gehilfeInEinrichtung = .nein ∧
    verguetungBerechtigt87 false true false true .gehilfeInEinrichtung = .nein ∧
    verguetungBerechtigt87 true true false false .gehilfeInEinrichtung = .nein ∧
    verguetungBerechtigt87 true true false true .andere = .nein := by decide

/-- Bezüge nach § 87 Abs 5 Z 1 (Cent je Monat). -/
structure Eigene where
  monatsentgelt : Nat
  pflegedienstzulage : Nat
  chargenzulage : Nat
  heeresdienstzulage : Nat
  truppendienstzulage : Nat
  teuerungszulagen : Nat

/-- Vergleichsbezug im Schema K mit gleich langer maßgebender Gesamtdienstzeit nach § 87 Abs 5 Z 2. -/
structure VergleichK where
  monatsentgelt : Nat
  chargenzulage : Nat
  teuerungszulagen : Nat

/-- § 87 Abs 5 Z 1: Summe der eigenen Bezüge. @key 10008115/p87/abs5/satz1 @key 10008115/p87/abs5/z1 -/
def eigeneSumme (e : Eigene) : Nat :=
  e.monatsentgelt + e.pflegedienstzulage + e.chargenzulage + e.heeresdienstzulage + e.truppendienstzulage + e.teuerungszulagen

/-- § 87 Abs 5 Z 2: Vergleichssumme im Schema K. @key 10008115/p87/abs5/z2 -/
def vergleichSumme (k : VergleichK) : Nat := k.monatsentgelt + k.chargenzulage + k.teuerungszulagen

/-- § 87 Abs 4: Ergänzungszulage auf den Vergleichsbezug (Cent); `none`: kein Anspruchsgrund.
    @key 10008115/p87/abs4 -/
def ergaenzungszulage87 (berechtigt : Bool) (e : Eigene) (k : VergleichK) : Option Nat :=
  if berechtigt then some (vergleichSumme k - eigeneSumme e) else none

/-- § 87 Abs 6 und 7: Vergütung in Cent: `voll` die Vergütung nach § 63 (Eingabe), vermindert um 116,7 % des Betrags, um den der eigene Bezug den
    Vergleichsbezug übersteigt.
    @key 10008115/p87/abs6 @key 10008115/p87/abs7 -/
def verguetung87 (voll : Nat) (e : Eigene) (k : VergleichK) : Nat :=
  rundeKaufm (voll * 1000 - (eigeneSumme e - vergleichSumme k) * 1167) 1000

def eigeneMuster : Eigene := ⟨250000, 21070, 31360, 33670, 7650, 0⟩
def vergleichMuster : VergleichK := ⟨320000, 40000, 0⟩

/-- Befund: Die Ergänzungszulage hebt den eigenen Bezug höchstens auf den Vergleichsbezug. -/
theorem vbg_ergaenzungszulage_hoechstens_unterschied (e : Eigene) (k : VergleichK) (z : Nat) (h : ergaenzungszulage87 true e k = some z)
    (hk : eigeneSumme e ≤ vergleichSumme k) : eigeneSumme e + z = vergleichSumme k := by
  simp [ergaenzungszulage87] at h
  omega

/-- Eigene Bezüge 3 437,50 €, Vergleich 3 600 €: Ergänzung 162,50 €, Vergütung ungekürzt. Liegt der eigene Bezug 100 € darüber, sinkt eine
    Vergütung von 300 € um 116,70 € auf 183,30 €, bei 1 € darüber um 1,17 €, und nie unter null. -/
example :
    eigeneSumme eigeneMuster = 343750 ∧ vergleichSumme vergleichMuster = 360000 ∧
    ergaenzungszulage87 true eigeneMuster vergleichMuster = some 16250 ∧ ergaenzungszulage87 false eigeneMuster vergleichMuster = none ∧
    ergaenzungszulage87 true eigeneMuster ⟨300000, 0, 0⟩ = some 0 ∧
    vergleichSumme ⟨1, 2, 4⟩ = 7 ∧ eigeneSumme ⟨1, 2, 4, 8, 16, 32⟩ = 63 ∧
    verguetung87 30000 eigeneMuster vergleichMuster = 30000 ∧
    verguetung87 30000 { eigeneMuster with monatsentgelt := 276250 } vergleichMuster = 18330 ∧
    verguetung87 30000 { eigeneMuster with monatsentgelt := 266350 } vergleichMuster = 29883 ∧
    verguetung87 30000 { eigeneMuster with monatsentgelt := 566350 } vergleichMuster = 0 := by decide

/-! ## Kräfte für internationale Operationen (§ 87a) -/

/-- Die Angaben zur Vergütung nach § 101a GehG (über § 87a VBG). `meldungAngenommen`: freiwillige schriftliche Meldung zur Auslandseinsatzbereitschaft
    (drei Jahre, mindestens sechs Monate Einsatz) angenommen; `organisationseinheit`: Verwendung in einer festgelegten Einheit; `auslandszulage`,
    `krankUeberEinenMonatOhneDienstunfall`, `bezuegeEntfallen`: Einstellungsgründe des Abs 7; `vorzeitigBeendetOhneAnspruch`: die Bereitschaft ist nach
    Abs 8 vorzeitig zu Ende, oder Abs 11 schließt den Anspruch aus. -/
structure Kio where
  meldungAngenommen : Bool
  organisationseinheit : Bool
  auslandszulage : Bool
  krankUeberEinenMonatOhneDienstunfall : Bool
  bezuegeEntfallen : Bool
  vorzeitigBeendetOhneAnspruch : Bool

def kioMuster : Kio := ⟨true, true, false, false, false, false⟩

/-- § 87a VBG mit § 101a Abs 2, 3, 5 Z 1, 7, 8 und 11 GehG: Monatliche Vergütung in Cent für zur Unteroffiziersfunktion herangezogene Vertragsbedienstete:
    183,60 Euro (Abs 5 Z 1). `none`: nicht zur Unteroffiziersfunktion herangezogen, § 87a regelt nichts; `some 0`: derzeit kein Anspruch.
    @key 10008115/p87a/t1 -/
def verguetung87a (unteroffiziersfunktion : Bool) (k : Kio) : Option Nat :=
  if !unteroffiziersfunktion then none
  else if k.meldungAngenommen && k.organisationseinheit && !k.auslandszulage && !k.krankUeberEinenMonatOhneDienstunfall && !k.bezuegeEntfallen
      && !k.vorzeitigBeendetOhneAnspruch then some 18360
  else some 0

example : verguetung87a true kioMuster = some 18360 ∧ verguetung87a false kioMuster = none ∧
    verguetung87a true { kioMuster with meldungAngenommen := false } = some 0 ∧
    verguetung87a true { kioMuster with organisationseinheit := false } = some 0 ∧
    verguetung87a true { kioMuster with auslandszulage := true } = some 0 ∧
    verguetung87a true { kioMuster with krankUeberEinenMonatOhneDienstunfall := true } = some 0 ∧
    verguetung87a true { kioMuster with bezuegeEntfallen := true } = some 0 ∧
    verguetung87a true { kioMuster with vorzeitigBeendetOhneAnspruch := true } = some 0 := by decide

end AustrianLawLean.VBG.Unteroffiziere
