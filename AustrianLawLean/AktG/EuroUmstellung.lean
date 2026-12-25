import AustrianLawLean.UGB.UebergangSchillingKapital

/-!
# Aktiengesellschaft mit Grundkapital in Schilling (Art. 10 §§ 3, 4 und 8 AktG, 1. Euro-Justiz-Begleitgesetz)

Vor dem Euro lauteten Grundkapital und Aktien auf Schilling. Art. 10 §§ 3, 4 und 8 AktG (BGBl. I Nr. 125/1998) regeln, was für solche Aktiengesellschaften seit 1999 gilt. § 3 erfasst die vor dem 1. Jänner 1999 eingetragenen oder angemeldeten, § 4 die danach angemeldeten und spätestens am 31. Dezember 2001 eingetragenen mit Nennbetragsaktien (Aktien, die auf einen Geldbetrag lauten; Gegenstück: Stückaktien ohne Nennbetrag). Die §§ 3 und 4 stehen wortgleich im UGB und sind dort gerechnet (`UGB.UebergangSchillingKapital`: Zuordnung, Schilling, Beträge, Eintragungssperren, Anpassungsfrist, Aufsichtsrat). Dieses Modul zeigt das für die AG und rechnet dazu, was die alten Fassungen der §§ 7 und 8 verlangen (Mindestgrundkapital, zulässige Nennbeträge) und die Pflichten des § 8. Gilt ab dem 1. Jänner 1999.

Heute wirkt noch: Eine AG aus der Zeit davor darf weiter auf Schilling lauten; wer ihr Kapital erhöhen oder herabsetzen will, braucht seit 2002 eine angepasste Satzung (ihr Regelwerk). Bei einer nach 1998 angemeldeten, bis 31. Dezember 2001 eingetragenen AG mit Nennbetragsaktien gilt die Sperre seit 2003 für jede Eintragung auf Anmeldung.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): Art. 10 § 3 (`NOR40161190`), Art. 10 § 4 (`NOR40161193`), Art. 10 § 8 (`NOR40161204`).

Vorfassungen (RIS, in Kraft vom 1. Jänner 1966 bis 31. Dezember 1998): § 7 (`NOR12027253`), § 8 (`NOR12027254`).

Zitate:
* **Art. 10 § 3 AktG (BGBl. I Nr. 125/1998):**
  * Art 10 § 3 Satz 1: „Für vor dem 1. Jänner 1999 bereits eingetragene oder zur Eintragung in das Firmenbuch angemeldete Aktiengesellschaften gilt folgendes:“
  * Art 10 § 3 Z 1: „Grundkapital und Aktien dürfen weiterhin auf einen in Schilling bestimmten Nennbetrag lauten.“
  * Art 10 § 3 Z 2 Satz 1: „Die in den §§ 7, 8, 86, 211 und 225c AktG sowie in den §§ 242, 244, 245, 270 und 271 HGB angeführten Beträge sind in der bisher geltenden Fassung bis zur“
  * Art 10 § 3 Z 2 lit a: „Anpassung der Aktiennennbeträge an die mit Inkrafttreten dieses Bundesgesetzes geltenden Nennbeträge oder“
  * Art 10 § 3 Z 2 lit b: „Umstellung der Nennbetragsaktien auf Stückaktien weiter anzuwenden.“
  * Art 10 § 3 Z 3: „Beschlüsse über die Erhöhung oder Herabsetzung des Grundkapitals sind nach dem 31. Dezember 2001 vom Gericht nur dann in das Firmenbuch einzutragen, wenn die Satzung an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird.“
  * Art 10 § 3 Z 4: „Werden bis 31. Dezember 2000 die Aktiennennbeträge an die mit Inkrafttreten dieses Bundesgesetzes geltenden Nennbeträge angepaßt oder die Nennbetragsaktien auf Stückaktien umgestellt und ergibt sich daraus eine Veränderung der gesetzlich zulässigen Zahl der Aufsichtsratsmitglieder, so kann die Zahl der Aufsichtsratsmitglieder bis längstens 31. Dezember 2001 beibehalten werden.“
* **Art. 10 § 4 AktG (BGBl. I Nr. 125/1998):**
  * Art 10 § 4 Satz 1: „Für nach dem 31. Dezember 1998 zur Eintragung angemeldete und spätestens zum 31. Dezember 2001 in das Firmenbuch eingetragene Aktiengesellschaften, deren Grundkapital in Nennbetragsaktien zerlegt ist, gilt folgendes:“
  * Art 10 § 4 Z 1: „Grundkapital und Aktien dürfen weiterhin auf einen in Schilling bestimmten Nennbetrag lauten.“
  * Art 10 § 4 Z 2 Satz 1: „Die in den §§ 7, 8, 86, 211 und 225c AktG sowie in den §§ 242, 244, 245, 270 und 271 HGB angeführten Beträge sind in der bisher geltenden Fassung bis zur“
  * Art 10 § 4 Z 2 lit a: „Anpassung der Aktiennennbeträge an die mit Inkrafttreten dieses Bundesgesetzes geltenden Nennbeträge oder“
  * Art 10 § 4 Z 2 lit b: „Umstellung der Nennbetragsaktien auf Stückaktien weiter anzuwenden.“
  * Art 10 § 4 Z 3 Satz 1: „Die Satzung ist bis spätestens 31. Dezember 2002 an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen anzupassen.“
  * Art 10 § 4 Z 3 Satz 2: „Nach Ablauf dieser Frist sind Eintragungen auf Grund von Anmeldungen in das Firmenbuch nur dann vom Gericht vorzunehmen, wenn die Satzung an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird.“
  * Art 10 § 4 Z 3 Satz 3: „Beschlüsse über die Erhöhung oder Herabsetzung des Grundkapitals sind bereits nach dem 31. Dezember 2001 vom Gericht nur dann in das Firmenbuch einzutragen, wenn die Satzung an die mit Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen angepaßt ist oder gleichzeitig angepaßt wird.“
* **Art. 10 § 8 AktG (BGBl. I Nr. 125/1998):**
  * Art 10 § 8 Abs 1 Satz 1: „Der Vorstand hat bei bereits bestehenden Aktiengesellschaften die nach § 5 Z 2 FBG geforderten Angaben mit der nächsten Anmeldung zum Firmenbuch nachzuholen.“
  * Art 10 § 8 Abs 1 Satz 2: „Die Eintragung dieser Angaben ist von den Gerichtsgebühren befreit.“
  * Art 10 § 8 Abs 2: „Behalten Aktiengesellschaften die Zerlegung des Grundkapitals in Nennbetragsaktien bei, so ist eine Anpassung der Satzung an § 17 AktG in der Fassung dieses Bundesgesetzes nicht erforderlich.“
* **§ 7 AktG, Fassung bis 31. Dezember 1998 (`NOR12027253`):** „Der Mindestnennbetrag des Grundkapitals ist 1,000.000 S.“
* **§ 8 AktG, Fassung bis 31. Dezember 1998 (`NOR12027254`):**
  * § 8 Abs 1: „Der Nennbetrag der Aktien hat auf 100, 500, 1000 oder ein Vielfaches von 1000 S zu lauten.“
  * § 8 Abs 2 Satz 1: „Aktien über einen anderen Nennbetrag sind nichtig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026. Justiz, Rechtssätze und Entscheidungstexte: ‚Euro-Umstellung Aktiengesellschaft Satzung Anpassung‘ je 0 Treffer; ‚1. Euro-JuBeG UND Aktiengesellschaft‘ Rechtssätze 0, Entscheidungstexte 1 (6Ob167/00b, zu § 9 Abs 1 und §§ 12, 13 Euro-JuBeG, der Kapitalanpassung aus Gesellschaftsmitteln, nicht zu Art 10); Norm ‚1. Euro-JuBeG ArtX‘ 1 Rechtssatz (RS0114990, zur GmbH, nicht übernommen). VwGH und VfGH zu denselben Suchworten: VwGH 1 Volltexttreffer (2009/17/0205, zum BWG, nicht einschlägig), sonst 0. Die Rechtsprechung des UGB-Moduls zu denselben Regeln ist mitgeführt.

* Art. 10 §§ 3 und 5, OGH **RS0112730** (OGH 6Ob240/99h, 6Ob250/00h, 6Ob17/06b; `ECLI:AT:OGH0002:1999:RS0112730`): »Für vor dem 1.1.1999 gegründete Kapitalgesellschaft besteht kein direkter Zwang zur Umstellung ihres Grundkapitals oder Stammkapitals auf den Euro. Es gelten die bisherigen Bestimmungen.« Einordnung: deckt sich mit Z 1 und Z 2 des § 3 (`ag_schilling_weiter_a10`); nach demselben Rechtssatz verlangen Kapitalmaßnahmen ab 2002 die Umstellung (`ag_kapitalbeschluss_nach_2001_a10`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚bis zur Anpassung oder Umstellung‘:** Der Text knüpft an Anpassung oder Umstellung und nennt nicht, wann sie wirkt; der Tag der zuerst wirksamen ist Eingabe.
* **Beträge der §§ 86, 211 und 225c AktG und der HGB-Bestimmungen:** Art. 10 ordnet an, dass sie in der bisherigen Fassung weiter gelten (`ag_schilling_weiter_a10`). Ihre Zahlen rechnet dieses Modul nicht; gerechnet sind nur die §§ 7 und 8.
* **§ 3 Z 4 und § 86 heute:** Die Befugnis, die Zahl der Aufsichtsratsmitglieder beizubehalten, endete spätestens mit 2001; sie ist erledigt.
* **Zwischen den Gruppen:** Eine AG, die 1999 oder später angemeldet wurde und Stückaktien hat oder erst 2002 oder später eingetragen wurde, erfasst weder § 3 noch § 4 (`ag_luecke_a10`); das Gesetz sagt für sie nichts, auch nicht zu Schilling.

## Befunde

* **Schilling bleibt erlaubt:** Eine AG, die vor 1999 eingetragen oder angemeldet war, darf weiter auf Schilling lauten, ohne Endtag (`ag_schilling_weiter_a10`); ihre Nennbeträge bleiben nach der alten Fassung des § 8 zu beurteilen, bis sie anpasst oder auf Stückaktien umstellt: 100 S, 500 S, 1 000 S oder ein Vielfaches von 1 000 S; 200 S wäre nichtig (`nennbetrag_schilling_grenzen`). Nach dem Schillingeröffnungsbilanzengesetz waren 200 S festgesetzt oder genehmigt möglich; solche Aktien waren nach § 263 Abs 2 AktG bis 31. Dezember 1997 anzupassen und andernfalls für kraftlos zu erklären. Am Ergebnis ab 1999 ändert das nichts.
* **Kapitalmaßnahmen brauchen seit 2002 eine angepasste Satzung** (`ag_kapitalbeschluss_nach_2001_a10`); bei einer nach 1998 angemeldeten, bis 31. Dezember 2001 eingetragenen AG mit Nennbetragsaktien sperrt das Gericht seit 2003 jede Eintragung auf Anmeldung, wenn die Satzung nicht angepasst ist (`ag_p4_sperre_a10`).
* **Aufsichtsrat in alter Größe:** Wer die Aktien bis Ende 2000 umstellte, durfte die bisherige Zahl der Aufsichtsratsmitglieder bis Ende 2001 behalten. Ob eine Umstellung am 1. oder 2. Jänner 2001 noch rechtzeitig war, ist offen, weil der 31. Dezember 2000 ein Sonntag war (`ag_aufsichtsrat_a10`).
* **Nebenpflichten:** Der Vorstand holt die Angaben nach § 5 Z 2 FBG mit der nächsten Anmeldung nach, ihre Eintragung ist gebührenfrei; wer bei Nennbetragsaktien bleibt, muss die Satzung dafür nicht an § 17 anpassen (`p8_pflichten_a10`).

**Annahmen:**

* Kodierung wie `UGB.UebergangSchillingKapital`: ‚dürfen‘ = `besteht`, fehlende notwendige Bedingung = `ausgeschlossen`, Schweigen = ‚nicht geregelt‘. Beträge in Groschen.
* ‚bereits bestehend‘ (§ 8 Abs 1) heißt: vor dem 1. Jänner 1999 eingetragen. ‚nächste Anmeldung‘ ist die erste seit dem 1. Jänner 1999.
* Die Vorfassungen der §§ 7 und 8 sind die bisher geltende Fassung im Sinn der Z 2 (in Kraft bis 31. Dezember 1998). Die Sonderlage nach § 263 Abs 2 AktG (200-S-Aktien bis 1997) rechnet das Modell nicht.
* § 3 Z 4: Der 31. Dezember 2000 war ein Sonntag, der 1. Jänner ein Feiertag. Die Umstellung ist kein Schritt in einem Behördenverfahren; ob sich die Frist nach § 903 ABGB bis 2. Jänner 2001 verschiebt, sagt der Text nicht: `offen` (`aufsichtsratBeibehalten10p3z4`).

## Nicht modelliert

Die Beträge der §§ 86, 211 und 225c AktG und der §§ 242, 244, 245, 270 und 271 HGB in der bisherigen Fassung; die Umrechnung je Aktie und die Verfahren der Kapitalmaßnahme (Art. I §§ 9 bis 13 1. Euro-JuBeG); § 5 Z 2 FBG selbst (welche Angaben gemeint sind).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 10 §§ 3, 4 und 8 AktG (Grundkapital in Schilling), OGH RS0112730 | `ag_schilling_weiter_a10`, `ag_kapitalbeschluss_nach_2001_a10`, `ag_p4_sperre_a10`, `nennbetrag_schilling_grenzen`, `p8_pflichten_a10`

namespace AustrianLawLean.AktG.EuroUmstellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Uebergang1980 (Schilling1980)
open AustrianLawLean.UGB.UebergangSchillingKapital (Fall fall schilling betraegeAG eintragung anpassungsfrist aufsichtsratBeibehalten)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## Die bisherigen Beträge der §§ 7 und 8 -/

/-- **§ 7 AktG, Fassung bis 31. Dezember 1998:** Mindestnennbetrag des Grundkapitals, 1 000 000 S, in Groschen. -/
def mindestGrundkapitalBisher7 : Schilling1980 := ⟨100000000⟩

/-- **Art 10 § 3 Z 2 und § 4 Z 2 mit § 7 alt:** Erreicht das Grundkapital den Mindestnennbetrag? Nur solange die bisherige Fassung gilt (`UGB.UebergangSchillingKapital.betraegeAG`); sonst `none` (Art. 10 sagt nichts, das geltende Recht ist nicht Gegenstand).
    * @key art10p3/z2/satz1
    * @key art10p4/z2/satz1 -/
def grundkapitalGenuegt7 (f : UGB.UebergangSchillingKapital.Fall) (anpassung : Option KalenderTag) (tag : KalenderTag)
    (kapital : Schilling1980) : Option Bool :=
  if betraegeAG f .aktg7 anpassung tag = .bisherigeFassung then
    some (decide (mindestGrundkapitalBisher7.groschen ≤ kapital.groschen))
  else none

/-- **Art 10 § 3 Z 2 und § 4 Z 2 mit § 8 Abs 1 und 2 alt:** Ist der Nennbetrag der Aktie zulässig (sonst nach § 8 Abs 2 nichtig)? Nur solange die bisherige Fassung gilt: 100 S, 500 S oder ein Vielfaches von 1 000 S (1 000 S eingeschlossen); sonst `none`.
    * @key art10p3/z2/satz1
    * @key art10p4/z2/satz1 -/
def nennbetragZulaessig8 (f : UGB.UebergangSchillingKapital.Fall) (anpassung : Option KalenderTag) (tag : KalenderTag)
    (nennbetrag : Schilling1980) : Option Bool :=
  if betraegeAG f .aktg8 anpassung tag = .bisherigeFassung then
    some (decide (nennbetrag.groschen = 10000 ∨ nennbetrag.groschen = 50000 ∨
      (0 < nennbetrag.groschen ∧ nennbetrag.groschen % 100000 = 0)))
  else none

/-! ## Pflichten nach § 8 -/

/-- ‚bereits bestehend‘: vor dem 1. Jänner 1999 eingetragen (Annahme). -/
def bestehend10p8 (eingetragen : KalenderTag) : Bool := Datum.lt eingetragen.val ⟨1999, 1, 1⟩

/-- **Art 10 § 8 Abs 1 Satz 1:** Müssen die Angaben nach § 5 Z 2 FBG mit der Anmeldung am Tag `anmeldung` nachgeholt werden? `besteht`, wenn die AG bereits bestand, die Anmeldung nicht vor dem 1. Jänner 1999 liegt und seither keine frühere war (‚nächste‘); sonst ‚nicht geregelt‘.
    * @key art10p8/abs1/satz1 -/
def angabenNachholen10p8 (eingetragen anmeldung : KalenderTag) (fruehereSeit1999 : Bool) : Ausgang :=
  if bestehend10p8 eingetragen && !Datum.lt anmeldung.val ⟨1999, 1, 1⟩ && !fruehereSeit1999 then .besteht
  else .nichtGeregelt

/-- **Art 10 § 8 Abs 1 Satz 2:** Ist die Eintragung von den Gerichtsgebühren befreit? Nur die Eintragung ‚dieser Angaben‘ (also derjenigen, die eine bereits bestehende AG nachholt); sonst ‚nicht geregelt‘.
    * @key art10p8/abs1/satz2 -/
def gebuehrenfrei10p8 (eingetragen : KalenderTag) (dieseAngaben : Bool) : Ausgang :=
  if bestehend10p8 eingetragen && dieseAngaben then .besteht else .nichtGeregelt

/-- **Art 10 § 8 Abs 2:** Bleibt die AG bei Nennbetragsaktien, ist die Anpassung der Satzung an § 17 AktG (Fassung 1998) ‚nicht erforderlich‘ (`ausgeschlossen` = keine Pflicht aus § 17); sonst sagt Abs 2 nichts.
    * @key art10p8/abs2 -/
def anpassung17Pflicht10p8 (nennbetragsaktienBeibehalten : Bool) : Ausgang :=
  if nennbetragsaktienBeibehalten then .ausgeschlossen else .nichtGeregelt

/-! ## Aufsichtsrat nach § 3 Z 4 mit dem Fristende -/

/-- **Art 10 § 3 Z 4:** wie `UGB.UebergangSchillingKapital.aufsichtsratBeibehalten`, aber für eine Umstellung an den Tagen nach dem 31. Dezember 2000 (Sonntag), auf die § 903 ABGB die Frist verschieben könnte (bis 2. Jänner 2001), ist das Ergebnis `offen`, soweit die übrigen Voraussetzungen erfüllt sind.
    * @key art10p3/z4 -/
def aufsichtsratBeibehalten10p3z4 (f : Fall) (umstellung : Option KalenderTag) (aendertZahl : Bool) (tag : KalenderTag) : Ausgang :=
  match umstellung with
  | some u =>
    if f = .p3 ∧ aendertZahl = true ∧ Datum.lt ⟨2000, 12, 31⟩ u.val = true ∧
        Datum.toTag u.val ≤ (Regel.abgb903.ende argKalender (Datum.toTag ⟨2000, 12, 31⟩)).spaet ∧ Datum.lt tag.val u.val = false then .offen
    else aufsichtsratBeibehalten f umstellung aendertZahl tag
  | none => aufsichtsratBeibehalten f umstellung aendertZahl tag

/-! ## Sätze -/

/-- **§ 3 Z 1 und Z 2, AG vor 1999:** Am Stichtag der Anmeldung 31. Dezember 1998 gehört die AG zu § 3, Schilling ist erlaubt, die alten Beträge gelten bis zur Anpassung oder Umstellung; ab dem Tag der Umstellung nicht mehr.
    * @key art10p3/t1/satz1
    * @key art10p3/z1
    * @key art10p3/z2/satz1
    * @key art10p3/z2/lita
    * @key art10p3/z2/litb -/
theorem ag_schilling_weiter_a10 :
    fall (.ag false) (kt 1998 12 31) none = some .p3 ∧ fall (.ag true) (kt 1998 12 31) none = some .p3 ∧
    schilling .p3 = .besteht ∧
    betraegeAG .p3 .aktg7 none (kt 2026 12 25) = .bisherigeFassung ∧
    betraegeAG .p3 .aktg86 (some (kt 2000 3 1)) (kt 2000 2 29) = .bisherigeFassung ∧
    betraegeAG .p3 .aktg86 (some (kt 2000 3 1)) (kt 2000 3 1) = .ohneRegelA10 := by
  decide

/-- **§ 3 Z 3:** Ein Kapitalbeschluss ohne angepasste Satzung wird am 31. Dezember 2001 noch nicht gesperrt, ab dem 1. Jänner 2002 schon; mit Anpassung sagt Z 3 nichts; eine andere Eintragung sperrt Z 3 nicht.
    * @key art10p3/z3 -/
theorem ag_kapitalbeschluss_nach_2001_a10 :
    eintragung .p3 .kapitalbeschluss (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragung .p3 .kapitalbeschluss (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragung .p3 .kapitalbeschluss (kt 2026 12 25) .ja = .nichtGeregelt ∧
    eintragung .p3 .kapitalbeschluss (kt 2026 12 25) .offen = .offen ∧
    eintragung .p3 .andereAnmeldung (kt 2026 12 25) .nein = .nichtGeregelt := by
  decide

/-- **§ 3 Z 4:** Bei Anpassung bis 31. Dezember 2000 darf die Zahl der Aufsichtsratsmitglieder bis 31. Dezember 2001 beibehalten werden, ab 2002 nicht mehr; am 1. und 2. Jänner 2001 ist die Rechtzeitigkeit offen, ab dem 3. Jänner sagt Z 4 nichts.
    * @key art10p3/z4 -/
theorem ag_aufsichtsrat_a10 :
    aufsichtsratBeibehalten10p3z4 .p3 (some (kt 2000 12 31)) true (kt 2001 12 31) = .besteht ∧
    aufsichtsratBeibehalten10p3z4 .p3 (some (kt 2000 12 31)) true (kt 2002 1 1) = .ausgeschlossen ∧
    aufsichtsratBeibehalten10p3z4 .p3 (some (kt 2001 1 1)) true (kt 2001 6 1) = .offen ∧
    aufsichtsratBeibehalten10p3z4 .p3 (some (kt 2001 1 2)) true (kt 2001 1 2) = .offen ∧
    aufsichtsratBeibehalten10p3z4 .p3 (some (kt 2001 1 3)) true (kt 2001 6 1) = .nichtGeregelt ∧
    aufsichtsratBeibehalten10p3z4 .p3 (some (kt 2001 1 2)) true (kt 2001 1 1) = .nichtGeregelt ∧
    aufsichtsratBeibehalten10p3z4 .p3 (some (kt 2001 1 1)) false (kt 2001 6 1) = .nichtGeregelt ∧
    aufsichtsratBeibehalten10p3z4 .p4 (some (kt 2001 1 1)) true (kt 2001 6 1) = .nichtGeregelt ∧
    aufsichtsratBeibehalten10p3z4 .p3 none true (kt 2001 6 1) = .nichtGeregelt := by
  decide +kernel

/-- **§ 4 Satz 1, Z 1 und Z 2:** Nennbetragsaktien, angemeldet am 1. Jänner 1999, eingetragen am 31. Dezember 2001: § 4; Schilling erlaubt; alte Beträge bis zur Anpassung.
    * @key art10p4/t1/satz1
    * @key art10p4/z1
    * @key art10p4/z2/satz1
    * @key art10p4/z2/lita
    * @key art10p4/z2/litb -/
theorem ag_p4_a10 :
    fall (.ag true) (kt 1999 1 1) (some (kt 2001 12 31)) = some .p4 ∧ schilling .p4 = .besteht ∧
    betraegeAG .p4 .hgb271 none (kt 2026 12 25) = .bisherigeFassung ∧
    betraegeAG .p4 .aktg7 (some (kt 2001 6 1)) (kt 2001 6 1) = .ohneRegelA10 := by
  decide

/-- **§ 4 Z 3:** Die Satzung ist bis 31. Dezember 2002 anzupassen; ein Kapitalbeschluss am 31. Dezember 2001 ist noch nicht gesperrt, ohne Anpassung schon ab 2002, jede Eintragung auf Anmeldung erst nach Ablauf der Frist.
    * @key art10p4/z3/satz1
    * @key art10p4/z3/satz2
    * @key art10p4/z3/satz3 -/
theorem ag_p4_sperre_a10 :
    anpassungsfrist .p4 (some (kt 2002 12 31)) (kt 2026 12 25) = .erfuellt ∧
    anpassungsfrist .p4 none (kt 2002 12 31) = .laeuft ∧ anpassungsfrist .p4 none (kt 2003 1 1) = .versaeumt ∧
    eintragung .p4 .kapitalbeschluss (kt 2001 12 31) .nein = .nichtGeregelt ∧
    eintragung .p4 .kapitalbeschluss (kt 2002 1 1) .nein = .ausgeschlossen ∧
    eintragung .p4 .andereAnmeldung (kt 2002 12 31) .nein = .nichtGeregelt ∧
    eintragung .p4 .andereAnmeldung (kt 2003 1 1) .nein = .ausgeschlossen := by
  decide

/-- **Lücke:** Angemeldet 1999 mit Stückaktien, oder mit Nennbetragsaktien erst 2002 eingetragen: keiner der §§ 3 und 4; Schilling und Sperren sind dann ‚nicht geregelt‘. -/
theorem ag_luecke_a10 :
    fall (.ag false) (kt 1999 1 1) (some (kt 2001 1 1)) = some .keiner ∧
    fall (.ag true) (kt 1999 1 1) (some (kt 2002 1 1)) = some .keiner ∧
    schilling .keiner = .nichtGeregelt ∧ betraegeAG .keiner .aktg8 none (kt 2001 1 1) = .ohneRegelA10 := by
  decide

/-- **Art 10 §§ 3 und 4 Z 2 mit §§ 7 und 8 alt:** 1 000 000 S genügen, ein Groschen weniger nicht; 100 S, 500 S, 1 000 S und 3 000 S sind zulässig, 200 S, 1 500 S, 0 S und 99,99 S nichtig; nach der Umstellung oder ohne Gruppe sagt Art. 10 nichts.
    * @key art10p3/z2/satz1 -/
theorem nennbetrag_schilling_grenzen :
    grundkapitalGenuegt7 .p3 none (kt 2000 1 1) ⟨100000000⟩ = some true ∧
    grundkapitalGenuegt7 .p3 none (kt 2000 1 1) ⟨99999999⟩ = some false ∧
    grundkapitalGenuegt7 .p4 none (kt 2000 1 1) ⟨100000001⟩ = some true ∧
    grundkapitalGenuegt7 .p5 none (kt 2000 1 1) ⟨100000000⟩ = none ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨10000⟩ = some true ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨50000⟩ = some true ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨100000⟩ = some true ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨300000⟩ = some true ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨20000⟩ = some false ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨150000⟩ = some false ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨0⟩ = some false ∧
    nennbetragZulaessig8 .p3 none (kt 2026 12 25) ⟨9999⟩ = some false ∧
    nennbetragZulaessig8 .p3 (some (kt 2000 1 1)) (kt 2000 1 1) ⟨10000⟩ = none ∧
    nennbetragZulaessig8 .keiner none (kt 2000 1 1) ⟨10000⟩ = none := by
  decide

/-- **§ 8:** Bestehende AG (eingetragen am 31. Dezember 1998): mit der ersten Anmeldung seit 1999 nachholen und gebührenfrei; am 1. Jänner 1999 eingetragen, mit einer zweiten Anmeldung oder einer vor 1999: nichts aus Abs 1. Wer bei Nennbetragsaktien bleibt, braucht keine Anpassung an § 17.
    * @key art10p8/abs1/satz1
    * @key art10p8/abs1/satz2
    * @key art10p8/abs2 -/
theorem p8_pflichten_a10 :
    angabenNachholen10p8 (kt 1998 12 31) (kt 1999 1 1) false = .besteht ∧
    angabenNachholen10p8 (kt 1998 12 31) (kt 1998 12 31) false = .nichtGeregelt ∧
    angabenNachholen10p8 (kt 1998 12 31) (kt 1999 2 1) true = .nichtGeregelt ∧
    angabenNachholen10p8 (kt 1999 1 1) (kt 1999 2 1) false = .nichtGeregelt ∧
    gebuehrenfrei10p8 (kt 1998 12 31) true = .besteht ∧ gebuehrenfrei10p8 (kt 1999 1 1) true = .nichtGeregelt ∧
    gebuehrenfrei10p8 (kt 1998 12 31) false = .nichtGeregelt ∧
    anpassung17Pflicht10p8 true = .ausgeschlossen ∧ anpassung17Pflicht10p8 false = .nichtGeregelt := by
  decide

end AustrianLawLean.AktG.EuroUmstellung
