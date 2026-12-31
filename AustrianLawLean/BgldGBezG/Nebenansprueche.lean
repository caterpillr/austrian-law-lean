import AustrianLawLean.BgldGBezG.Bezuege
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Gemeindebezügegesetz: Anfall, Auszahlung, Ruhen, Hauptberuflichkeit, Bezugsfortzahlung und Obergrenzen

Quelle: RIS, Gesetzesnummer 10000510, Stand 30. Dezember 2026 (Gesamttext der geltenden Fassung, CC BY 4.0).

Fassung (Gesetzesnummer 10000510): § 3 (`LBG12006980`), § 5 (`LBG40002137`), § 9 (`LBG12006986`), § 12 (`LBG12006989`),
§ 13 (`LBG12006990`), § 14 (`LBG12006991`), § 15 (`LBG12006992`), § 16 (`LBG12006993`), § 18 (`LBG12006995`),
§ 19 (`LBG12006996`), § 20 (`LBG12006997`), § 21 (`LBG12006998`), § 24 (`LBG12007001`), § 25a (`LBG40003989`),
§ 25b (`LBG40018507`), § 25c (`LBG40018508`).

Wörtlich (§ 3 Abs 2): „Wird außer im Fall des Abs. 3 die Funktion nicht während des ganzen Monats ausgeübt, gebührt in diesem
Monat nur für jeden Tag der Funktionsausübung ein Dreißigstel des Bezuges.“

Wörtlich (§ 25b Abs 2): „Der Bürgermeisterin oder dem Bürgermeister, die oder der gemäß Abs. 1 erklärt hat, die Funktion
hauptberuflich auszuüben, gebührt ein um 25 % erhöhter Bezug nach § 6 für die hauptberufliche Ausübung der Funktion, wenn
Abs. 3 nicht anzuwenden ist.“

Wörtlich (§ 25c Abs 3): „für die Dauer von höchstens 6 Monaten“ und „für die Dauer von höchstens 3 Monaten“.

Die Versionen: § 25a gilt seit 1. Juli 2004, §§ 25b und 25c in der hier verwendeten Fassung seit 1. Jänner 2017, § 5 seit
1. Jänner 2002, die übrigen seit 1. Juli 1998. Für Tage vor diesem Beginn geben die datierten Funktionen keine Antwort.

Die Fristen dieses Moduls (§ 25b Abs 1, § 24) sind keine Fristen eines Verwaltungsverfahrens; die Hemmung des Frühjahrs 2020
(COVID-19-Gesetze für Verfahren) wird nicht angewandt.

## Annahmen und Lesarten

* **§ 3 Abs 1 und 2:** Der Tag der Angelobung (oder Bestellung) und der Tag des Ausscheidens zählen beide als Tage der
  Funktionsausübung. Der Text sagt „beginnt mit dem Tag“ und „endet mit dem Tag“. Gerechnet wird je Kalendermonat.
* **§ 3 Abs 3:** Endet die Funktion durch Tod, reicht der Bezug bis zum Monatsende; hat die Funktion erst im selben Monat
  begonnen, bleibt für den Anfang Abs 2 anwendbar (Lesart).
* **§ 5 Abs 2:** „Arbeitstag“ ist nicht definiert. Gerechnet wird von beiden Lesarten aus: Samstag ist Arbeitstag, oder
  Samstag, Karfreitag und 24. Dezember sind es nicht. Wo sie sich unterscheiden, ist der Auszahlungstag offen.
* **§ 24:** ‚Mehr als zweimonatig‘: Der Tag mit derselben Nummer zwei Monate nach dem Beginn bleibt offen (je nachdem, ob
  der Beginntag mitzählt).
* **§ 25b Abs 1:** Wem die Erklärung abzugeben ist und ob das Wochenende das Ende verschiebt, sagt der Text nicht. Zwischen
  dem rechnerischen Ende und dem nach § 33 Abs 2 AVG verschobenen ist die Rechtzeitigkeit offen.
* **§ 25b Abs 2 Satz 2:** Übersteigen die Einkünfte die Schranke, ist die hauptberufliche Ausübung unzulässig. Was dann gebührt,
  sagt der Text nicht: offen. Gegenlesart: Abs 3 nennt die Einkünfte nicht, also gebührte nach dem Wortlaut des Abs 2 Satz 1
  der Zuschlag trotzdem. Die Höhe der Schranke (Einkünfte geringfügig Beschäftigter) ist eine Eingabe.
* **§ 25c Abs 1:** ‚Bürgermeisterinnen oder Bürgermeister gemäß § 25b‘ wird als hauptberuflich Tätige gelesen
  (`FortzahlungLage.nach25b`); § 25b regelt auch Nebenberufliche.
* **§ 25c Abs 1:** ‚Unter anteilsmäßiger Berücksichtigung der Sonderzahlungen‘ wird als Aufschlag von einem Sechstel gelesen
  (die Sonderzahlung ist nach § 4 ein Sechstel der Bezüge); die 75 % werden darauf gerechnet, die Einkünfte danach abgezogen,
  und der Betrag sinkt nie unter null (Lesart).
* **§ 25c Abs 5:** Die frühere Leistung wird auf den Gesamtanspruch angerechnet, nicht auf den einzelnen Monat (Lesart).
* **§ 25a Satz 2** (Bezugsbegrenzung nach dem Bundesverfassungsgesetz) ist nicht berechnet: Greift oder kann er greifen, ist das
  Ergebnis offen.
* **§§ 9, 14, 15, 16, 20, 21:** Die Prozentsätze sind Obergrenzen. Die Funktion sagt nur, ob ein Betrag darüber liegt; ob
  er zuerkannt wird, ist Ermessen des Gemeinderats. § 16 („eines Bürgermeisters“) wird als Bezug der Bürgermeisterin oder des
  Bürgermeisters von Eisenstadt gelesen.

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

* Zum Beispiel im Juli (31 Tage) gibt das Ausscheiden am 30. den vollen Bezug: 30 Tage sind 30 Dreißigstel
  (`dreissigTage_voll`).
* Zum Beispiel im Februar 2027 (28 Tage) verliert, wer am 27. ausscheidet, drei Dreißigstel, obwohl nur ein Tag fehlt
  (`februar_einTag_dreiDreissigstel`).

## Nicht modelliert

* § 5 Abs 1 Satz 1 und Abs 3 Satz 1: Fälligkeit am Monatsanfang (Tag nicht bestimmt) und unbare Überweisung.
  @nicht-modelliert 10000510/p5/abs1/satz1: Der Auszahlungstag am Monatsanfang ist nicht bestimmt.
  @nicht-modelliert 10000510/p5/abs3/satz1: Unbare Überweisung ist eine Pflicht ohne Rechnung.
* § 24: Die Reisepauschalien ruhen ebenso und gehen ebenso auf den Stellvertreter über; ihre Höhe setzt der Gemeinderat fest.
* §§ 9, 14 bis 16, 20, 21 Satz 2: Die Bemessungsumstände (Arbeitsbelastung, Verdienstentgang, Einwohnerzahl) sind Ermessen.
  @nicht-modelliert 10000510/p9/t1/satz2: Ermessenskriterien.
  @nicht-modelliert 10000510/p14/t1/satz2: Ermessenskriterien.
  @nicht-modelliert 10000510/p15/t1/satz2: Ermessenskriterien.
  @nicht-modelliert 10000510/p16/t1/satz2: Ermessenskriterien.
  @nicht-modelliert 10000510/p20/t1/satz2: Ermessenskriterien.
  @nicht-modelliert 10000510/p21/t1/satz2: Ermessenskriterien.
@nicht-modelliert 10000510/p25b/abs1/satz2: Die Geltung der Erklärung für die Funktionsperiode ist eine Dauerregel ohne Rechnung.
@nicht-modelliert 10000510/p25b/abs2/satz3: Befugnis der Aufsichtsbehörde, sich zu unterrichten.
@nicht-modelliert 10000510/p25c/abs6: Die sinngemäße Anwendung der Bezügeregeln (Anfall, Auszahlung) auf die Fortzahlung wird nicht nachgerechnet.
* § 25b Abs 1 Satz 2, Abs 2 Satz 3: Geltung für die Funktionsperiode und Vorlage von Unterlagen.
* § 25c Abs 6: entsprechende Anwendung der übrigen Bestimmungen.

## Geltungsbeginn

Siehe die Versionen oben. Frühere Fassungen sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 9, 12–16, 18–21, 24, 25a–25c Bgld. GBezG | `zuschlag_erhoeht_gdw`, `dreissigTage_voll`

namespace AustrianLawLean.BgldGBezG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## § 3: Anfall und Einstellung -/

/-- Beginn des Anspruchs (§ 3 Abs 1): der Tag der Angelobung; ist keine vorgesehen (`angelobung = none`, nicht: noch nicht erfolgt), der Tag der
Bestellung.
@key 10000510/p3/abs1 -/
def anspruchsbeginn (angelobung : Option Datum) (bestellung : Datum) : Datum :=
  angelobung.getD bestellung

/-- Der Bezug eines Kalendermonats (§ 3 Abs 2 und 3). `von` und `bis` sind der erste und letzte Tag der Funktionsausübung im
Monat; `tod` sagt, ob die Funktion durch Tod endete. Ergebnis `none` bei unmöglichen Tagen und vor Juli 1998.
@key 10000510/p3/abs2
@key 10000510/p3/abs3 -/
def monatsBezug (bezug : Rat) (jahr monat von bis : Nat) (tod : Bool) : Option Rat :=
  if jahr < 1998 ∨ (jahr = 1998 ∧ monat < 7) ∨ monat < 1 ∨ 12 < monat ∨ von < 1 ∨ bis < von ∨
      Datum.tageImMonat jahr monat < bis then none
  else
    let ende := if tod then Datum.tageImMonat jahr monat else bis
    if von = 1 ∧ ende = Datum.tageImMonat jahr monat then some bezug
    else some (bezug * ((ende - von + 1 : Nat) : Rat) / 30)

/-- Beispiel (Rechenbezug 30 000 Cent): Juni 2026 ganz 30 000; vom 1. bis 10. Juni 10 000; wer am 10. Juni stirbt, bekommt den
ganzen Juni. -/
example : monatsBezug 30000 2026 6 1 30 false = some 30000 ∧ monatsBezug 30000 2026 6 1 10 false = some 10000 ∧
    monatsBezug 30000 2026 6 1 10 true = some 30000 ∧ monatsBezug 30000 2026 6 16 30 false = some 15000 := by
  decide +kernel

/-- Unmögliche Eingaben (Tag 31 im Juni, Beginn nach Ende) und Monate vor Juli 1998 haben keine Antwort. -/
example : monatsBezug 30000 2026 6 1 31 false = none ∧ monatsBezug 30000 2026 6 10 9 false = none ∧
    monatsBezug 30000 1998 6 1 30 false = none ∧ (monatsBezug 30000 1998 7 1 31 false).isSome = true := by
  decide +kernel

/-- Lesart § 3 Abs 2 und 3: Stirbt jemand im Monat des Amtsantritts, bleibt der Anfang gekürzt und nur das Ende reicht bis Monatsende
(Gegenlesart wegen ‚außer im Fall des Abs. 3‘: voller Monatsbezug). -/
example : monatsBezug 30000 2026 6 16 20 true = some 15000 := by decide +kernel

/-- § 3 Abs 2, am Juli 2026 gezeigt: Wer in einem 31-tägigen Monat vom 1. bis zum 30. oder vom 2. bis zum 31. im Amt ist, hat 30 Tage und bekommt
den vollen Bezug. -/
theorem dreissigTage_voll (bezug : Rat) :
    monatsBezug bezug 2026 7 1 30 false = some bezug ∧ monatsBezug bezug 2026 7 2 31 false = some bezug := by
  have h : bezug * 30 / 30 = bezug := by
    rw [Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel 30 (by decide), Rat.mul_one]
  have d : Datum.tageImMonat 2026 7 = 31 := by decide
  constructor <;> simp [monatsBezug, d] <;> exact h

/-- § 3 Abs 2 im Februar 2027: am 27. ausgeschieden sind 27 Dreißigstel, ein ganzer Februar ist der volle Bezug. -/
theorem februar_einTag_dreiDreissigstel :
    monatsBezug 30000 2027 2 1 27 false = some 27000 ∧ monatsBezug 30000 2027 2 1 28 false = some 30000 := by
  decide +kernel

/-- § 3 Abs 4: Hätte jemand Anspruch auf mehrere Bezüge nach diesem Gesetz, gebührt nur der höchste. `none`, wenn es keinen gibt.
@key 10000510/p3/abs4 -/
def hoechsterBezug : List Rat → Option Rat
  | [] => none
  | b :: rest => match hoechsterBezug rest with
    | none => some b
    | some m => some (if m ≤ b then b else m)

/-- Beispiel: Vizebürgermeister und Ortsvorsteher zugleich, es gebührt nur der höhere Bezug. -/
example : hoechsterBezug [11104, 3570] = some 11104 ∧ hoechsterBezug [3570, 11104] = some 11104 ∧
    hoechsterBezug [] = none := by decide +kernel

/-! ## § 5: Auszahlung -/

/-- § 5 Abs 3: Der Nettobetrag wird auf volle 10 Cent gerundet; Reste unter 5 Cent fallen weg, ab 5 Cent wird aufgerundet.
@key 10000510/p5/abs3/satz2 -/
def nettoGerundet (cent : Nat) : Nat := (cent + 5) / 10 * 10

/-- Beispiel: 1 234,54 Euro werden 1 234,50 Euro, 1 234,55 Euro werden 1 234,60 Euro. -/
example : nettoGerundet 123454 = 123450 ∧ nettoGerundet 123455 = 123460 := by decide

/-- § 5 Abs 3: Das Ergebnis ist ein Vielfaches von 10 Cent und weicht um höchstens 5 Cent ab. -/
theorem nettoGerundet_schranken (c : Nat) :
    nettoGerundet c % 10 = 0 ∧ c ≤ nettoGerundet c + 4 ∧ nettoGerundet c ≤ c + 5 := by
  unfold nettoGerundet; omega

/-- Das Beispiel zum Satz: Auf 1 234,55 Euro angewandt. -/
example : nettoGerundet 123455 % 10 = 0 := (nettoGerundet_schranken 123455).1

/-- Der erste Tag des Monats, an dem die Sonderzahlung eines Kalendervierteljahres auszuzahlen ist (§ 5 Abs 2): 1. März,
1. Juni, 1. September, 1. Dezember. `none` für andere Zahlen. -/
def sonderzahlungStichtag (jahr : Nat) : Nat → Option Datum
  | 1 => some ⟨jahr, 3, 1⟩
  | 2 => some ⟨jahr, 6, 1⟩
  | 3 => some ⟨jahr, 9, 1⟩
  | 4 => some ⟨jahr, 12, 1⟩
  | _ => none

/-- § 5 Abs 1 Satz 2 und Abs 2: der Tag der Sonderzahlung. Ist der Stichtag kein Arbeitstag, ist es der vorhergehende
Arbeitstag, nach beiden Lesarten des Arbeitstags. Vor 2002 (Beginn der Fassung) `none`.
@key 10000510/p5/abs2
@key 10000510/p5/abs1/satz2 -/
def sonderzahlungTag (k : Fristkalender) (jahr quartal : Nat) : Option Ende :=
  if jahr < 2002 then none else
  (sonderzahlungStichtag jahr quartal).map fun d =>
    Ende.aus (vorangehenderTagAvg k d.toTag) (vorangehenderWerktag k d.toTag)

/-- Der 1. März 2026 ist ein Sonntag: Freitag 27. Februar, oder (Samstag als Arbeitstag) 28. Februar. Der 1. Juni 2026 ist ein
Montag. -/
example : sonderzahlungTag kalender2026 2026 1 =
      some (.offen (Datum.toTag ⟨2026, 2, 27⟩) (Datum.toTag ⟨2026, 2, 28⟩)) ∧
    sonderzahlungTag kalender2026 2026 2 = some (.am (Datum.toTag ⟨2026, 6, 1⟩)) ∧
    sonderzahlungTag kalender2026 2026 5 = none ∧ sonderzahlungTag kalender2026 2001 1 = none := by decide +kernel

/-! ## § 24: Verhinderung -/

/-- § 24 Satz 1: Ruhen die Bezüge am Tag `tag`, wenn die Verhinderung am `beginn` anfing und ohne Unterbrechung dauert?
`tag` vor dem Tag zwei Monate später: nein; danach: ja; an diesem Tag offen. Verhinderungen, die vor Juli 1998 begannen, sind offen.
@key 10000510/p24/t1/satz1 -/
def bezuegeRuhen (beginn tag : Datum) : Wertung :=
  if Datum.lt beginn ⟨1998, 7, 1⟩ then .offen
  else if Datum.lt tag (beginn.plusMonate 2) then .nein
  else if Datum.lt (beginn.plusMonate 2) tag then .ja
  else .offen

/-- Beispiel: Verhinderung ab 10. März 2026. Am 9. Mai ruht nichts, am 10. Mai offen, ab 11. Mai ruhen die Bezüge. -/
example : bezuegeRuhen ⟨2026, 3, 10⟩ ⟨2026, 5, 9⟩ = .nein ∧ bezuegeRuhen ⟨2026, 3, 10⟩ ⟨2026, 5, 10⟩ = .offen ∧
    bezuegeRuhen ⟨2026, 3, 10⟩ ⟨2026, 5, 11⟩ = .ja ∧ bezuegeRuhen ⟨1998, 6, 1⟩ ⟨1998, 12, 1⟩ = .offen := by
  decide +kernel

/-- § 24 Satz 2: Während des Ruhens gebührt dem Stellvertreter des Bürgermeisters für die Dauer der Vertretung anstelle seiner
Bezüge jener des Bürgermeisters. Vertritt er nicht oder ruht nichts, bleibt es beim eigenen Bezug.
@key 10000510/p24/t1/satz2 -/
def stellvertreterBezug (ruht vertritt : Wertung) (eigener buergermeister : Rat) : Option Rat :=
  match Wertung.und ruht vertritt with
  | .ja => some buergermeister
  | .nein => some eigener
  | .offen => none

/-- Beispiel: Ruht der Bezug und wird vertreten, gilt der Bürgermeisterbezug, sonst der eigene. -/
example : stellvertreterBezug .ja .ja 11104 27760 = some 27760 ∧ stellvertreterBezug .nein .ja 11104 27760 = some 11104 ∧
    stellvertreterBezug .ja .nein 11104 27760 = some 11104 ∧ stellvertreterBezug .offen .ja 11104 27760 = none := by
  decide +kernel

/-! ## § 25a: Bezugskürzung bei Ruhebezügen -/

/-- § 25a Satz 1: Neben Ruhebezügen (Summe `ruhe`) wird der Bezug nach §§ 6 bis 21 nur ausgezahlt, soweit er sie übersteigt.
Kürzt die Bezugsbegrenzung des Bundes (`begrenzt`), ist der Zuschlag des Satzes 2 nicht berechnet: `none`. Vor Juli 2004 `none`.
@key 10000510/p25a/t1/satz1
@nicht-modelliert 10000510/p25a/t1/satz2: Hängt an der Kürzung nach dem BVG über die Begrenzung von Bezügen; nur als Grenze im Docstring. -/
def auszahlungNeben25a (tag : Datum) (bezug ruhe : Rat) (begrenzt : Wertung) : Option Rat :=
  if Datum.lt tag ⟨2004, 7, 1⟩ then none
  else match begrenzt with
    | .nein => some (if ruhe ≤ bezug then bezug - ruhe else 0)
    | .ja => none
    | .offen => none

/-- Beispiel: Bezug 27 760 Cent, Ruhebezüge 10 000 Cent: 17 760 Cent; bei höheren Ruhebezügen nichts. -/
example : auszahlungNeben25a ⟨2026, 1, 1⟩ 27760 10000 .nein = some 17760 ∧
    auszahlungNeben25a ⟨2026, 1, 1⟩ 27760 30000 .nein = some 0 ∧
    auszahlungNeben25a ⟨2026, 1, 1⟩ 27760 10000 .ja = none ∧
    auszahlungNeben25a ⟨2004, 6, 30⟩ 27760 10000 .nein = none := by decide +kernel

/-! ## § 25b: Hauptberuflichkeit -/

/-- Was die Bürgermeisterin oder der Bürgermeister nach § 25b Abs 1 erklärt hat. `verspaetet`: als hauptberuflich erklärt, aber
erst nach Ablauf der vier Wochen. -/
inductive Erklaerung
  | hauptberuflich
  | nebenberuflich
  | keine
  | verspaetet
  deriving DecidableEq, Repr

/-- Welcher Bezug nach § 6 gebührt. -/
inductive Zuschlag
  | erhoeht
  | einfach
  | offen
  deriving DecidableEq, Repr

/-- § 25b Abs 2 und 3: erhöhter, einfacher oder offener Bezug. `mandat` ist der Anspruch auf eine Geldleistung als Mitglied einer
gesetzgebenden Körperschaft oder des Europäischen Parlaments (Abs 3 Z 3), `einkuenfteUeber` das Übersteigen der Schranke des
Abs 2 Satz 2.
@key 10000510/p25b/abs2/satz1
@key 10000510/p25b/abs2/satz2
@key 10000510/p25b/abs3 -/
def zuschlag (e : Erklaerung) (mandat einkuenfteUeber : Wertung) : Zuschlag :=
  match e with
  | .nebenberuflich => .einfach
  | .keine => .einfach
  | .verspaetet => if mandat = .ja then .einfach else .offen
  | .hauptberuflich => match mandat with
    | .ja => .einfach
    | .offen => .offen
    | .nein => match einkuenfteUeber with
      | .nein => .erhoeht
      | .ja => .offen
      | .offen => .offen

/-- § 25b Abs 2: Im Modell ist der erhöhte Bezug sicher genau dann, wenn hauptberuflich erklärt ist, kein Mandatsbezug besteht und die
Einkünfte die Schranke nicht übersteigen. -/
theorem zuschlag_erhoeht_gdw (e : Erklaerung) (m u : Wertung) :
    zuschlag e m u = .erhoeht ↔ e = .hauptberuflich ∧ m = .nein ∧ u = .nein := by
  cases e <;> cases m <;> cases u <;> simp [zuschlag]

/-- Beispiel zum Satz: hauptberuflich, ohne Mandat und unter der Schranke. -/
example : zuschlag .hauptberuflich .nein .nein = .erhoeht :=
  (zuschlag_erhoeht_gdw _ _ _).2 ⟨rfl, rfl, rfl⟩

/-- Die anderen Ausgänge: Mandatsbezug, keine Erklärung, Einkünfte über der Schranke, verspätete Erklärung. -/
example : zuschlag .hauptberuflich .ja .nein = .einfach ∧ zuschlag .keine .nein .nein = .einfach ∧
    zuschlag .hauptberuflich .nein .ja = .offen ∧ zuschlag .verspaetet .nein .nein = .offen ∧
    zuschlag .verspaetet .ja .nein = .einfach := by decide

/-- § 25b Abs 2: der Bezug nach § 6 mit 25 % Erhöhung, seit 1. Jänner 2017; vorher und bei offenem Ausgang `none`.
@key 10000510/p25b/abs2/satz1 -/
def bezugMitZuschlag (tag : Datum) (bezug : Rat) (z : Zuschlag) : Option Rat :=
  if Datum.lt tag ⟨2017, 1, 1⟩ then none
  else match z with
    | .erhoeht => some (bezug * 5 / 4)
    | .einfach => some bezug
    | .offen => none

/-- Beispiel: Gemeinde mit 500 Einwohnern, Ausgangsbetrag 100 000 Cent: 27 760 Cent, hauptberuflich 34 700 Cent. -/
example : bezugMitZuschlag ⟨2026, 1, 1⟩ (bezugCent 100000 (buergermeisterProzentBgo 500)) .erhoeht = some 34700 ∧
    bezugMitZuschlag ⟨2026, 1, 1⟩ 27760 .einfach = some 27760 ∧
    bezugMitZuschlag ⟨2026, 1, 1⟩ 27760 .offen = none ∧ bezugMitZuschlag ⟨2016, 12, 31⟩ 27760 .erhoeht = none := by
  decide +kernel

/-- § 25b Abs 1: Ist die Erklärung rechtzeitig? Die vier Wochen laufen ab `beginn` (Angelobung oder Eintritt einer Änderung).
Bis zum rechnerischen Ende ja, nach dem nach § 33 Abs 2 AVG verschobenen Ende nein, dazwischen offen. Für Fristen,
die vor 2017 begannen (frühere Rechtslage), offen.
@key 10000510/p25b/abs1/satz1
@key 10000510/p25b/abs1/satz3 -/
def erklaerungRechtzeitig (k : Fristkalender) (beginn abgabe : Datum) : Wertung :=
  if Datum.lt beginn ⟨2017, 1, 1⟩ then .offen
  else
    let t := beginn.toTag + 28
    (Ende.aus t (Regel.avg33.ende k t).spaet).rechtzeitig abgabe.toTag

/-- Angelobung am Samstag 28. März 2026: die vier Wochen enden rechnerisch am Samstag 25. April 2026. Am 25. ja, am Wochenende
danach und am Montag 27. offen, am 28. nein. -/
example : erklaerungRechtzeitig kalender2026 ⟨2026, 3, 28⟩ ⟨2026, 4, 25⟩ = .ja ∧
    erklaerungRechtzeitig kalender2026 ⟨2026, 3, 28⟩ ⟨2026, 4, 27⟩ = .offen ∧
    erklaerungRechtzeitig kalender2026 ⟨2026, 3, 28⟩ ⟨2026, 4, 28⟩ = .nein ∧
    erklaerungRechtzeitig kalender2026 ⟨2016, 12, 31⟩ ⟨2017, 1, 1⟩ = .offen := by decide +kernel

/-! ## § 25c: Bezugsfortzahlung -/

/-- Die Voraussetzungen der Bezugsfortzahlung (§ 25c Abs 1, 2 und 4). -/
structure FortzahlungLage where
  /-- Bürgermeisterin oder Bürgermeister nach § 25b (hauptberuflich). -/
  nach25b : Wertung
  /-- Kein Anspruch auf Fortsetzung einer Erwerbstätigkeit (Abs 1). -/
  keineFortsetzung : Wertung
  /-- Antrag bei Beendigung der Funktionsausübung (Abs 1). -/
  antrag : Wertung
  /-- Anspruch auf eine Geldleistung aus neuer Funktion, sonstiger Erwerbstätigkeit oder Pension (Abs 2). -/
  andereGeldleistung : Wertung
  /-- Ein solcher Anspruch fehlt nur wegen Verzichts oder eines nicht gestellten Antrags (Abs 4). -/
  verzichtOderKeinAntrag : Wertung

/-- § 25c Abs 1, 2 und 4: Besteht der Anspruch auf Bezugsfortzahlung?
@key 10000510/p25c/abs1
@key 10000510/p25c/abs2
@key 10000510/p25c/abs4 -/
def fortzahlungAnspruch (l : FortzahlungLage) : Wertung :=
  Wertung.und l.nach25b (Wertung.und l.keineFortsetzung (Wertung.und l.antrag
    (Wertung.und (Wertung.nicht l.andereGeldleistung) (Wertung.nicht l.verzichtOderKeinAntrag))))

/-- Muster: alle Voraussetzungen erfüllt. -/
def musterFortzahlung : FortzahlungLage := ⟨.ja, .ja, .ja, .nein, .nein⟩

/-- Beispiel: erfüllt, mit neuer Pension ausgeschlossen, mit Verzicht ausgeschlossen, ohne Antrag nein, unklare Lage offen. -/
example : fortzahlungAnspruch musterFortzahlung = .ja ∧
    fortzahlungAnspruch { musterFortzahlung with andereGeldleistung := .ja } = .nein ∧
    fortzahlungAnspruch { musterFortzahlung with verzichtOderKeinAntrag := .ja } = .nein ∧
    fortzahlungAnspruch { musterFortzahlung with antrag := .nein } = .nein ∧
    fortzahlungAnspruch { musterFortzahlung with keineFortsetzung := .nein } = .nein ∧
    fortzahlungAnspruch { musterFortzahlung with nach25b := .nein } = .nein ∧
    fortzahlungAnspruch { musterFortzahlung with keineFortsetzung := .offen } = .offen := by decide

/-- § 25c Abs 1 und 1a: monatliche Fortzahlung in Cent: 75 % des Bezugs samt anteiliger Sonderzahlung, abzüglich ein Zwölftel der
Einkünfte nach § 2 Abs 3 Z 5 bis 7 EStG, mindestens null. Ein Verlust (negative Einkünfte) erhöht den Betrag nicht: Abs 1a ordnet nur einen Abzug an.
@key 10000510/p25c/abs1
@key 10000510/p25c/abs1a -/
def fortzahlungCent (monatsbezug jahresEinkuenfte : Rat) : Rat :=
  let brutto := monatsbezug * 7 / 6 * 3 / 4
  let abzug := if jahresEinkuenfte ≤ 0 then 0 else jahresEinkuenfte / 12
  if abzug ≤ brutto then brutto - abzug else 0

/-- Beispiel: Bezug 34 700 Cent ergibt 30 362,5 Cent; ohne die Sonderzahlung wären es 26 025. Mit 120 000 Cent Jahreseinkünften
bleiben 20 362,5 Cent, bei sehr hohen Einkünften nichts. -/
example : fortzahlungCent 34700 0 = 242900 / 8 ∧ fortzahlungCent 34700 120000 = 162900 / 8 ∧
    fortzahlungCent 34700 1000000 = 0 ∧
    fortzahlungCent 34700 (-12000) = 242900 / 8 ∧ (34700 : Rat) * 3 / 4 = 26025 := by decide +kernel

/-- § 25c Abs 3: höchstens 6 Monate, wenn nach § 2 Unvereinbarkeits- und Transparenz-Gesetz kein anderer Beruf ausgeübt werden
durfte, sonst höchstens 3. `none`, wenn das offen ist.
@key 10000510/p25c/abs3 -/
def hoechstdauerMonate (keinAndererBeruf : Wertung) : Option Nat :=
  match keinAndererBeruf with
  | .ja => some 6
  | .nein => some 3
  | .offen => none

/-- § 25c Abs 3: Liegt der `nummer`-te Monat der Fortzahlung (ab 1) innerhalb der Höchstdauer? Die Dauer ist eine Grenze, kein
Anspruch auf die volle Länge. -/
def monatInHoechstdauer (keinAndererBeruf : Wertung) (nummer : Nat) : Option Bool :=
  (hoechstdauerMonate keinAndererBeruf).map fun m => decide (1 ≤ nummer ∧ nummer ≤ m)

/-- Beispiel: der 6. Monat liegt nur bei Berufsverbot darin, der 7. nie, der 3. in beiden Fällen. -/
example : monatInHoechstdauer .ja 6 = some true ∧ monatInHoechstdauer .ja 7 = some false ∧
    monatInHoechstdauer .nein 3 = some true ∧ monatInHoechstdauer .nein 4 = some false ∧
    monatInHoechstdauer .offen 1 = none ∧ monatInHoechstdauer .ja 0 = some false := by decide

/-- § 25c Abs 5: Eine frühere vergleichbare Leistung wird auf den jetzt gebührenden Anspruch angerechnet.
@key 10000510/p25c/abs5 -/
def nachAnrechnung (anspruch erhalten : Rat) : Rat :=
  if erhalten ≤ anspruch then anspruch - erhalten else 0

/-- Beispiel: 90 000 Cent Anspruch, 30 000 schon erhalten: 60 000; mehr erhalten: null. -/
example : nachAnrechnung 90000 30000 = 60000 ∧ nachAnrechnung 90000 100000 = 0 := by decide +kernel

/-! ## Feste Prozentsätze in Eisenstadt und Rust (§§ 12, 13, 18, 19) -/

/-- § 12: Vizebürgermeister in Eisenstadt, 35 % des Bürgermeisterbezugs (in Hundertstelprozent).
@key 10000510/p12 -/
def vizeEisenstadtProzent : Nat := 3500

/-- § 13: übrige Mitglieder des Stadtsenates in Eisenstadt, 20 %.
@key 10000510/p13 -/
def senatEisenstadtProzent : Nat := 2000

/-- § 18: Vizebürgermeister in Rust, 35 %.
@key 10000510/p18 -/
def vizeRustProzent : Nat := 3500

/-- § 19: übrige Mitglieder des Stadtsenates in Rust, 20 %.
@key 10000510/p19 -/
def senatRustProzent : Nat := 2000

/-- Ein Bezug als Anteil (Hundertstelprozent) am Bezug der Bürgermeisterin oder des Bürgermeisters. -/
def anteilAmBuergermeister (bgm : Rat) (prozent : Nat) : Rat := bgm * (prozent : Rat) / 10000

/-- Beispiel: Ausgangsbetrag 1 000 000 Cent. Eisenstadt: Bürgermeister 801 500, Vize 280 525, Senat 160 300 Cent. Rust:
396 300, Vize 138 705, Senat 79 260 Cent. -/
example : anteilAmBuergermeister (bezugCent 1000000 bgmEisenstadtProzent) vizeEisenstadtProzent = 280525 ∧
    anteilAmBuergermeister (bezugCent 1000000 bgmEisenstadtProzent) senatEisenstadtProzent = 160300 ∧
    anteilAmBuergermeister (bezugCent 1000000 bgmRustProzent) vizeRustProzent = 138705 ∧
    anteilAmBuergermeister (bezugCent 1000000 bgmRustProzent) senatRustProzent = 79260 := by decide +kernel

/-! ## Obergrenzen mit Ermessen (§§ 9, 14, 15, 16, 20, 21) -/

/-- Die Funktionen, deren Bezug der Gemeinderat „bis zur Höhe von“ eines Anteils zuerkennen kann. -/
inductive Ermessensbezug
  | besondereBgo
  | besondereEisenstadt
  | sonstigeEisenstadt
  | stadtbezirksvorsteher
  | besondereRust
  | sonstigeRust
  deriving DecidableEq, Repr

/-- Die Obergrenze in Hundertstelprozent des Bürgermeisterbezugs: § 9 10 %, § 14 17 %, § 15 4 %, § 16 20 %, § 20 13 %, § 21 2 %.
@key 10000510/p9/t1/satz1
@key 10000510/p14/t1/satz1
@key 10000510/p15/t1/satz1
@key 10000510/p16/t1/satz1
@key 10000510/p20/t1/satz1
@key 10000510/p21/t1/satz1 -/
def obergrenzeProzent : Ermessensbezug → Nat
  | .besondereBgo => 1000
  | .besondereEisenstadt => 1700
  | .sonstigeEisenstadt => 400
  | .stadtbezirksvorsteher => 2000
  | .besondereRust => 1300
  | .sonstigeRust => 200

/-- Was die Obergrenze zu einem zuerkannten Betrag sagt. -/
inductive Grenzurteil
  | ueberschreitet
  | grenzeEingehalten
  deriving DecidableEq, Repr

/-- Liegt ein zuerkannter Bezug über der Obergrenze? „Grenze eingehalten“ heißt nicht, dass er gebührt: Die Zuerkennung ist
Ermessen. -/
def grenzurteil (art : Ermessensbezug) (bgm betrag : Rat) : Grenzurteil :=
  if anteilAmBuergermeister bgm (obergrenzeProzent art) < betrag then .ueberschreitet else .grenzeEingehalten

/-- Beispiele an der Grenze (Bürgermeisterbezug 100 000 Cent): genau die Grenze ist eingehalten, ein Cent mehr nicht. -/
example : grenzurteil .besondereBgo 100000 10000 = .grenzeEingehalten ∧
    grenzurteil .besondereBgo 100000 10001 = .ueberschreitet ∧
    grenzurteil .besondereEisenstadt 100000 17000 = .grenzeEingehalten ∧
    grenzurteil .besondereEisenstadt 100000 17001 = .ueberschreitet ∧
    grenzurteil .sonstigeEisenstadt 100000 4001 = .ueberschreitet ∧
    grenzurteil .stadtbezirksvorsteher 100000 20000 = .grenzeEingehalten ∧
    grenzurteil .besondereRust 100000 13001 = .ueberschreitet ∧
    grenzurteil .sonstigeRust 100000 2000 = .grenzeEingehalten ∧
    grenzurteil .sonstigeRust 100000 2001 = .ueberschreitet := by decide +kernel

/-- §§ 15 und 21: Der Bezug der sonstigen Gemeinderatsmitglieder ist ein ‚einheitlicher‘: Alle bekommen denselben Betrag.
@key 10000510/p15/t1/satz1
@key 10000510/p21/t1/satz1 -/
def einheitlich (betraege : List Rat) : Bool :=
  match betraege with
  | [] => true
  | b :: rest => rest.all (fun c => decide (c = b))

/-- Beispiel: gleiche Beträge einheitlich, verschiedene nicht. -/
example : einheitlich [2000, 2000] = true ∧ einheitlich [2000, 1999] = false := by decide +kernel

end AustrianLawLean.BgldGBezG
