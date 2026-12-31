import AustrianLawLean.BgldGBezG.Nebenansprueche

/-!
# Burgenländisches Gemeindebezügegesetz: Pensionsversicherungsbeitrag, Anrechnungsbetrag und freiwillige Vorsorge (§§ 26, 27, 29)

Quelle: RIS, Gesetzesnummer 10000510, Stand 30. Dezember 2026 (Gesamttext der geltenden Fassung, CC BY 4.0).

Fassung (Gesetzesnummer 10000510): § 26 (`LBG40014154`, seit 1. Jänner 2013), § 27 (`LBG40014155`, seit 1. Jänner 2013),
§ 29 (`LBG12007006`, seit 1. Juli 1998), § 35 (`LBG40015014`).

Wörtlich (§ 26 Abs 1): „Der Bürgermeister hat für jeden Kalendermonat seiner Funktion im voraus einen monatlichen
Pensionsversicherungsbeitrag in der Höhe von 12,55 % des Bezuges (einschließlich der Sonderzahlung) an die Gemeinde zu leisten.“

Wörtlich (§ 27 Abs 3): „Für jene Kalendermonate, für die von dem Organ ein Pensionsversicherungsbeitrag in der Höhe von 11,75 %
des Bezuges oder der Bezugsfortzahlung an die Gemeinde geleistet wurde, beträgt der Anrechnungsbetrag 22,8 % der
Beitragsgrundlage gemäß § 26.“

Wörtlich (§ 29 Z 1): „verringern sich die ihm nach den §§ 3 und 6, 11 oder 17 gebührenden Bezüge auf zehn Elftel“.

## Annahmen und Lesarten

* **Beitragsgrundlage (§ 26 Abs 1 Satz 2):** Die §§ 45 und 54 ASVG begrenzen sie. Die monatliche Höchstbeitragsgrundlage ist eine
  Eingabe; die Sonderzahlung wird schon gekappt eingegeben (die Jahresgrenze des § 54 ASVG prüft das Modell nicht).
  § 31 Abs 1 Z 2 verweist auf das ASVG in der Fassung BGBl. I Nr. 187/2013 und der Kundmachung BGBl. II Nr. 434/2013.
* **§ 26 Abs 1a:** Vor 1955 Geborene haben 12,55 % (Abs 1), ab 1985 Geborene 10,35 %.
* **§ 26 Abs 2:** Die Zahlungsfristen des § 27 Abs 4 gelten nur, wo ein Anrechnungsbetrag zu leisten ist (nicht bei
  pensionsversicherungsfreiem Dienstverhältnis).
* **§ 27 Abs 4:** Ob ein Wochenende das Ende verschiebt, sagt der Text nicht. Zwischen dem rechnerischen Ende und dem nach § 33
  Abs 2 AVG verschobenen ist die Rechtzeitigkeit offen.
* Alle Beitragsfunktionen antworten nur für Kalendermonate ab Jänner 2013. Für frühere Monate ordnet § 35 Abs 1 für den
  Anrechnungsbetrag die frühere Fassung an; sie ist nicht modelliert.

## Rechtsprechung

Gesucht am 30. 12. 2026, keine Entscheidung zu diesen Bestimmungen gefunden:

* Volltext ‚Gemeindebezügegesetz Burgenland‘: VwGH, Justiz und VfGH je 0 Treffer.
* Norm: VwGH ‚GBezG Bgld 1998 §3‘ und ‚GBezG §24‘, VfGH ‚GBezG Bgld‘, je 0 Treffer.
* Volltext ‚Bezugsfortzahlung‘: VwGH 8, VfGH 12 Treffer; die gelesenen betreffen andere Gesetze, die übrigen sind nicht gelesen.
* Volltext ‚Gemeindebezügegesetz‘, Verwaltungsgerichte: 4 Treffer. Der eine zum Burgenland (LVwG Burgenland 24. 2. 2022,
  E HG1/02/2020.009/019, Fraktionsförderung) betrifft keine dieser Bestimmungen; die drei aus Niederösterreich sind nicht gelesen.

Eine Norm-Suche zu §§ 25a, 25c, 27 und 29 und beim OGH wurde nicht gemacht.

## Spannungen

Keine.

## Befunde

* Der Beitragssatz steigt mit dem Geburtsjahr nie an (`beitragssatz_nicht_steigend`): Wer jünger ist, zahlt höchstens so viel Prozent.
* Bei freiwilliger Vorsorge ergeben der verringerte Bezug und der Beitrag der Gemeinde zusammen genau den bisherigen Bezug
  (`vorsorge_summe`).

## Nicht modelliert

* § 27 Abs 1 Satz 2 und § 28: Versorgungseinrichtungen als Träger ist in `AustrianLawLean.BgldGBezG.Traeger` nicht unterschieden; die Zählung als Beitragsmonate rechnet nichts.
* § 35 Abs 2: Nachzahlung für Monate vor Juli 2012 bis 31. März 2014, abgelaufen.
* § 29: Erklärung an sich und Wahl der Pensionskasse.

## Geltungsbeginn

Die Zahlungsfristen des § 27 Abs 4 sind keine Fristen eines Verwaltungsverfahrens; die Hemmung des Frühjahrs 2020
(COVID-19-Gesetze für Verfahren) wird nicht angewandt.

§ 26 Abs 1a und 2 und § 27 Abs 3 in der hier verwendeten Fassung seit 1. Jänner 2013 (LGBl. Nr. 8/2013, § 33 Abs 3 Z 2);
§ 27 Abs 1, 2 und 4 nach § 33 Abs 3 Z 1 schon seit 1. Juli 2012. Die hier verwendeten Dokumente der §§ 26 und 27 gelten im RIS
seit 1. Jänner 2013; das zweite Halbjahr 2012 ist nicht modelliert (offen). § 29 seit 1. Juli 1998.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 27, 29, 35 Bgld. GBezG | `beitragssatz_nicht_steigend`, `vorsorge_summe`

namespace AustrianLawLean.BgldGBezG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## § 26: Beitragssatz und Beitrag -/

/-- Der Beitragssatz nach Geburtsjahr in Hundertstelprozent (§ 26 Abs 1 und 1a): vor 1955 12,55 %, die Jahrgänge 1955 bis 1984
nach der Tabelle, ab 1985 10,35 %.
@key 10000510/p26/abs1
@key 10000510/p26/abs1a -/
def beitragssatz : Nat → Nat
  | 1955 => 1182
  | 1956 => 1177
  | 1957 => 1172
  | 1958 => 1167
  | 1959 => 1162
  | 1960 => 1157
  | 1961 => 1152
  | 1962 => 1147
  | 1963 => 1142
  | 1964 => 1138
  | 1965 => 1133
  | 1966 => 1128
  | 1967 => 1123
  | 1968 => 1118
  | 1969 => 1113
  | 1970 => 1108
  | 1971 => 1103
  | 1972 => 1098
  | 1973 => 1094
  | 1974 => 1089
  | 1975 => 1084
  | 1976 => 1079
  | 1977 => 1074
  | 1978 => 1069
  | 1979 => 1064
  | 1980 => 1059
  | 1981 => 1054
  | 1982 => 1049
  | 1983 => 1045
  | 1984 => 1040
  | j => if j < 1955 then 1255 else 1035

/-- Die Grenzen der Tabelle: 1954 12,55 %, 1955 11,82 %, 1984 10,40 %, 1985 und später 10,35 %. -/
example : beitragssatz 1954 = 1255 ∧ beitragssatz 1955 = 1182 ∧ beitragssatz 1964 = 1138 ∧
    beitragssatz 1973 = 1094 ∧ beitragssatz 1984 = 1040 ∧ beitragssatz 1985 = 1035 ∧ beitragssatz 2000 = 1035 := by
  decide

theorem beitragssatz_alt {j : Nat} (h : j < 1955) : beitragssatz j = 1255 := by
  unfold beitragssatz; split <;> first | omega | (rw [ite_eq_left h])

theorem beitragssatz_jung {j : Nat} (h : 1985 ≤ j) : beitragssatz j = 1035 := by
  unfold beitragssatz; split <;> first | omega | (rw [ite_eq_right (by omega)])

theorem beitragssatz_schritt (j : Nat) : beitragssatz (j + 1) ≤ beitragssatz j := by
  by_cases h1 : j < 1954
  · rw [beitragssatz_alt (j := j) (by omega), beitragssatz_alt (j := j + 1) (by omega)]
    exact Nat.le_refl _
  by_cases h2 : 1985 ≤ j
  · rw [beitragssatz_jung h2, beitragssatz_jung (j := j + 1) (by omega)]
    exact Nat.le_refl _
  have htab : ∀ i : Fin 31, beitragssatz (1954 + i.val + 1) ≤ beitragssatz (1954 + i.val) := by decide
  have h := htab ⟨j - 1954, by omega⟩
  have e : 1954 + (j - 1954) = j := by omega
  simpa [e] using h

/-- § 26: Der Beitragssatz steigt mit dem Geburtsjahr nie: Wer jünger ist, zahlt höchstens denselben Prozentsatz. -/
theorem beitragssatz_nicht_steigend {a b : Nat} (h : a ≤ b) : beitragssatz b ≤ beitragssatz a := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans (beitragssatz_schritt _) ih

/-- Beispiel zum Satz: 1960 Geborene zahlen mindestens so viel Prozent wie 1980 Geborene. -/
example : beitragssatz 1980 ≤ beitragssatz 1960 := beitragssatz_nicht_steigend (by omega)

/-- Liegt der Kalendermonat, zu dem `stichtag` gehört, ab Jänner 2013 (die Fassung der §§ 26 und 27)? -/
def abJaenner2013 (stichtag : Datum) : Bool := stichtag.gueltig && !Datum.lt stichtag ⟨2013, 1, 1⟩

/-- Die Beitragsgrundlage eines Monats (§ 26 Abs 1 Satz 2): der Bezug bis zur Höchstbeitragsgrundlage, dazu die (bereits nach
§ 54 ASVG gekappte) Sonderzahlung dieses Monats. -/
def beitragsgrundlage (bezug hoechst sonderzahlung : Rat) : Rat :=
  (if bezug ≤ hoechst then bezug else hoechst) + sonderzahlung

/-- § 26 Abs 1, 1a und 2: der Beitrag eines Monats in Cent. Bei pensionsversicherungsfreiem Dienstverhältnis (Abs 2) 0; ist
das offen oder der Monat vor 2013, `none`.
@key 10000510/p26/abs1
@key 10000510/p26/abs2 -/
def beitragCent (stichtag : Datum) (geburtsjahr : Nat) (pvFrei : Wertung) (grundlage : Rat) : Option Rat :=
  if abJaenner2013 stichtag then
    match pvFrei with
    | .ja => some 0
    | .nein => some (grundlage * (beitragssatz geburtsjahr : Rat) / 10000)
    | .offen => none
  else none

/-- Beispiel: Bezug 34 700 Cent unter der Höchstbeitragsgrundlage 645 000 Cent, ohne Sonderzahlung, Jahrgang 1970: 11,08 %. -/
example : beitragCent ⟨2026, 1, 1⟩ 1970 .nein (beitragsgrundlage 34700 645000 0) = some (34700 * 1108 / 10000) ∧
    beitragCent ⟨2026, 1, 1⟩ 1970 .ja 34700 = some 0 ∧ beitragCent ⟨2026, 1, 1⟩ 1970 .offen 34700 = none ∧
    beitragCent ⟨2012, 12, 1⟩ 1970 .nein 34700 = none ∧ (beitragCent ⟨2013, 1, 1⟩ 1970 .nein 34700).isSome = true := by
  decide +kernel

/-- Über der Höchstbeitragsgrundlage zählt nur diese. -/
example : beitragsgrundlage 700000 645000 0 = 645000 ∧ beitragsgrundlage 700000 645000 100000 = 745000 := by
  decide +kernel

/-! ## § 27: Anrechnungsbetrag -/

/-- § 27 Abs 3: der Satz des Anrechnungsbetrags in Hundertstelprozent: ab Jahrgang 1955 22,8 %, sonst 23,6 %, außer für Monate
mit einem Beitrag von 11,75 % (dann 22,8 %). `none` vor 2013 (§ 35 Abs 1) und wenn offen ist, ob der 11,75-%-Beitrag
geleistet wurde.
@key 10000510/p27/abs3
@key 10000510/p35/abs1
@nicht-modelliert 10000510/p35/abs2: Die Zahlungsfrist des Übergangs ist am 31. März 2014 abgelaufen. -/
def anrechnungssatz (stichtag : Datum) (geburtsjahr : Nat) (beitrag1175 : Wertung) : Option Nat :=
  if abJaenner2013 stichtag then
    if 1955 ≤ geburtsjahr then some 2280
    else match beitrag1175 with
      | .ja => some 2280
      | .nein => some 2360
      | .offen => none
  else none

/-- Die beiden Seiten: Jahrgang 1955 22,8 %, 1954 23,6 %, mit 11,75-%-Beitrag 22,8 %. -/
example : anrechnungssatz ⟨2026, 3, 1⟩ 1955 .nein = some 2280 ∧ anrechnungssatz ⟨2026, 3, 1⟩ 1954 .nein = some 2360 ∧
    anrechnungssatz ⟨2026, 3, 1⟩ 1954 .ja = some 2280 ∧ anrechnungssatz ⟨2026, 3, 1⟩ 1954 .offen = none ∧
    anrechnungssatz ⟨2012, 12, 1⟩ 1970 .nein = none := by decide

/-- § 27 Abs 3 und § 26 Abs 2: der Anrechnungsbetrag eines Monats. Organe in pensionsversicherungsfreiem Dienstverhältnis:
keiner (0).
@key 10000510/p27/abs3
@key 10000510/p26/abs2 -/
def anrechnungsbetrag (stichtag : Datum) (geburtsjahr : Nat) (beitrag1175 pvFrei : Wertung) (grundlage : Rat) : Option Rat :=
  if abJaenner2013 stichtag then
    match pvFrei with
    | .ja => some 0
    | .offen => none
    | .nein => (anrechnungssatz stichtag geburtsjahr beitrag1175).map fun s => grundlage * (s : Rat) / 10000
  else none

/-- Beispiel: Grundlage 100 000 Cent: 22 800 bzw. 23 600 Cent. -/
example : anrechnungsbetrag ⟨2026, 3, 1⟩ 1970 .nein .nein 100000 = some 22800 ∧
    anrechnungsbetrag ⟨2026, 3, 1⟩ 1950 .nein .nein 100000 = some 23600 ∧
    anrechnungsbetrag ⟨2026, 3, 1⟩ 1970 .nein .ja 100000 = some 0 ∧
    anrechnungsbetrag ⟨2026, 3, 1⟩ 1970 .nein .offen 100000 = none ∧
    anrechnungsbetrag ⟨2012, 12, 1⟩ 1970 .nein .ja 100000 = none := by decide +kernel

/-- § 27 Abs 1 und 2: an welchen Pensionsversicherungsträger der Betrag geht. -/
inductive Traeger
  /-- Der Träger der ausgeübten oder zuletzt ausgeübten Erwerbstätigkeit (Abs 1). -/
  | derErwerbstaetigkeit
  /-- „an die Pensionsversicherungsanstalt der Angestellten“ (Abs 2). -/
  | pensionsversicherungsanstaltDerAngestellten
  /-- Kein Betrag: pensionsversicherungsfreies Dienstverhältnis (§ 26 Abs 2). -/
  | keiner
  deriving DecidableEq, Repr

/-- § 27 Abs 2: War das Organ nach keinem anderen Bundesgesetz pensionspflichtversichert, geht der Betrag an die
Pensionsversicherungsanstalt der Angestellten, sonst nach Abs 1. `none`, wenn offen.
@key 10000510/p27/abs1
@key 10000510/p27/abs2 -/
def traeger (pvFrei bisherNieVersichert : Wertung) : Option Traeger :=
  match pvFrei with
  | .ja => some .keiner
  | .offen => none
  | .nein => match bisherNieVersichert with
    | .ja => some .pensionsversicherungsanstaltDerAngestellten
    | .nein => some .derErwerbstaetigkeit
    | .offen => none

/-- Beispiel: beide Träger und der offene Fall. -/
example : traeger .nein .ja = some .pensionsversicherungsanstaltDerAngestellten ∧
    traeger .nein .nein = some .derErwerbstaetigkeit ∧ traeger .nein .offen = none ∧ traeger .ja .nein = some .keiner ∧
    traeger .offen .ja = none := by decide

/-- Der Zeitraum, für den der Anrechnungsbetrag geleistet wird (§ 27 Abs 4). -/
inductive Zahlweise
  | monatlich
  | halbjaehrlich
  | jaehrlich
  deriving DecidableEq, Repr

/-- Der letzte Tag des Kalendermonats, -halbjahres oder -jahres, in dem `monat` liegt. -/
def zeitraumEnde (z : Zahlweise) (jahr monat : Nat) : Datum :=
  let m := match z with
    | .monatlich => monat
    | .halbjaehrlich => if monat ≤ 6 then 6 else 12
    | .jaehrlich => 12
  ⟨jahr, m, Datum.tageImMonat jahr m⟩

/-- Ein Fristende, für das der Text keine Verschiebung anordnet: bis zum rechnerischen Tag rechtzeitig, nach dem nach § 33 Abs 2
AVG verschobenen nicht, dazwischen offen. -/
def fristBis (k : Fristkalender) (tag : Datum) : Ende :=
  Ende.aus tag.toTag (Regel.avg33.ende k tag.toTag).spaet

/-- § 27 Abs 4 Satz 1: Die laufende Leistung ist spätestens am letzten Tag des Zeitraums zu erbringen. `jahr` und `monat`
benennen den Zeitraum; für Zeiträume vor 2013 offen.
@key 10000510/p27/abs4/satz1 -/
def laufendRechtzeitig (k : Fristkalender) (z : Zahlweise) (jahr monat : Nat) (zahlung : Datum) : Wertung :=
  if jahr < 2013 ∨ monat < 1 ∨ 12 < monat then .offen else (fristBis k (zeitraumEnde z jahr monat)).rechtzeitig zahlung.toTag

/-- Beispiel: Mai 2026 monatlich endet am 31. Mai (Sonntag): Zahlung am 31. ja, Montag 1. Juni offen, 2. Juni nein.
Halbjahr und Jahr enden am 30. Juni und 31. Dezember. -/
example : laufendRechtzeitig kalender2026 .monatlich 2026 5 ⟨2026, 5, 31⟩ = .ja ∧
    laufendRechtzeitig kalender2026 .monatlich 2026 5 ⟨2026, 6, 1⟩ = .offen ∧
    laufendRechtzeitig kalender2026 .monatlich 2026 5 ⟨2026, 6, 2⟩ = .nein ∧
    zeitraumEnde .halbjaehrlich 2026 5 = ⟨2026, 6, 30⟩ ∧ zeitraumEnde .halbjaehrlich 2026 7 = ⟨2026, 12, 31⟩ ∧
    zeitraumEnde .jaehrlich 2026 5 = ⟨2026, 12, 31⟩ ∧
    laufendRechtzeitig kalender2026 .monatlich 2026 13 ⟨2026, 1, 1⟩ = .offen := by decide +kernel

/-- § 27 Abs 4 Satz 2: Endet der Anspruch auf Bezüge, ist innerhalb eines Monats (bei monatlicher Leistung) bzw. innerhalb von
drei Monaten nach der Beendigung zu leisten. Für Beendigungen vor 2013 offen.
@key 10000510/p27/abs4/satz2 -/
def schlussRechtzeitig (k : Fristkalender) (z : Zahlweise) (beendigung zahlung : Datum) : Wertung :=
  let monate := match z with
    | .monatlich => 1
    | .halbjaehrlich => 3
    | .jaehrlich => 3
  if Datum.lt beendigung ⟨2013, 1, 1⟩ then .offen else (fristBis k (beendigung.plusMonate monate)).rechtzeitig zahlung.toTag

/-- Beispiel: Beendigung am 15. Juni 2026. Monatlich bis 15. Juli (Mittwoch), sonst bis 15. September. -/
example : schlussRechtzeitig kalender2026 .monatlich ⟨2026, 6, 15⟩ ⟨2026, 7, 15⟩ = .ja ∧
    schlussRechtzeitig kalender2026 .monatlich ⟨2026, 6, 15⟩ ⟨2026, 7, 16⟩ = .nein ∧
    schlussRechtzeitig kalender2026 .jaehrlich ⟨2026, 6, 15⟩ ⟨2026, 9, 15⟩ = .ja ∧
    schlussRechtzeitig kalender2026 .halbjaehrlich ⟨2026, 6, 15⟩ ⟨2026, 9, 16⟩ = .nein := by decide +kernel

/-! ## § 29: freiwillige Pensionsvorsorge -/

/-- § 29 Z 1: Mit der Erklärung verringern sich die Bezüge der Bürgermeisterin oder des Bürgermeisters auf zehn Elftel.
@key 10000510/p29 -/
def vorsorgeBezug (bezug : Rat) : Rat := bezug * 10 / 11

/-- § 29 Z 2: Die Gemeinde leistet 10 % der verringerten Bezüge (und Sonderzahlungen) an die Pensionskasse.
@key 10000510/p29 -/
def vorsorgeBeitrag (bezug : Rat) : Rat := vorsorgeBezug bezug / 10

/-- § 29: Verringerter Bezug und Beitrag ergeben zusammen den bisherigen Bezug: Die Gemeinde zahlt nicht mehr als vorher. -/
theorem vorsorge_summe (bezug : Rat) : vorsorgeBezug bezug + vorsorgeBeitrag bezug = bezug := by
  unfold vorsorgeBeitrag vorsorgeBezug
  rw [Rat.div_def, Rat.div_def, Rat.mul_assoc bezug 10, Rat.mul_assoc bezug (10 * (11 : Rat)⁻¹),
    ← Rat.mul_add]
  have h : (10 : Rat) * (11 : Rat)⁻¹ + 10 * (11 : Rat)⁻¹ * (10 : Rat)⁻¹ = 1 := by decide +kernel
  rw [h, Rat.mul_one]

/-- Beispiel zum Satz: 34 700 Cent werden 31 545 5/11 Cent und 3 154 6/11 Cent. -/
example : vorsorgeBezug 34700 + vorsorgeBeitrag 34700 = 34700 := vorsorge_summe 34700

/-- Beispiel: 110 000 Cent: 100 000 Bezug, 10 000 Beitrag. -/
example : vorsorgeBezug 110000 = 100000 ∧ vorsorgeBeitrag 110000 = 10000 := by decide +kernel

end AustrianLawLean.BgldGBezG
