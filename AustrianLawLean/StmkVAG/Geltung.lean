import AustrianLawLean.StmkVAG.Anzeige
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Veranstaltungsgesetz 2012: Geltung, Ausnahmen, Veranstalter, Verbote (§§ 1, 2, 3, 6, 13)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 25. Dezember 2026, Gesetzesnummer 20000296 (LGBl. Nr. 88/2012).
Dokumentnummern: § 1 `LST40035704` (ab 27. Februar 2026), § 2 `LST40013095` (ab 13. Dezember 2013), § 3 `LST40013083` und
§ 6 `LST40013084` (ab 1. Jänner 2014), § 13 `LST40004499` (ab 1. November 2012). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 2 Z 5 und Z 6: „öffentlich: allgemein zugänglich oder allgemein beworben“; „allgemein zugänglich : a) uneingeschränkt oder
unter den gleichen Bedingungen oder Voraussetzungen zugänglich, b) nicht überwiegend für Personen, die von der
Veranstalterin/vom Veranstalter persönlich geladen wurden, zugänglich“, c) und d).

§ 1 Abs 2 Z 16: „Kleinveranstaltungen, die nach ihrer Art im Volksbrauchtum begründet sind, wie z. B. Platzkonzerte,
Kurkonzerte, Ostereier-Suchen, Laternenfeste, Sonnwendfeiern, Erntedankfeste oder Maibaum-Aufstellen.“

§ 3 Abs 2: Wer alkoholische Getränke ausschenkt, hat „mindestens zwei Sorten kalter nichtalkoholischer Getränke zu einem nicht
höheren Preis auszuschenken als das am billigsten angebotene kalte alkoholische Getränk und diese besonders zu kennzeichnen“;
der Vergleich erfolgt „auf der Grundlage des hochgerechneten Preises für einen Liter“.

§ 6 Abs 3: „Als nicht zuverlässig gilt jedenfalls, wer wegen einer strafbaren Handlung von einem ordentlichen Gericht
rechtskräftig zu einer drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen
verurteilt wurde, solange die Verurteilung noch nicht getilgt ist.“

## Geltungsbeginn

§ 1 in dieser Fassung seit 27. Februar 2026 (LGBl. Nr. 19/2026). Davor (`LST40022621`) endete der Katalog bei Z 15:
`ausnahme` gibt für Z 16 vor dem 27. Februar 2026 `none`, für die übrigen Ziffern vor dem 6. Juni 2018 (Fassung LGBl.
Nr. 52/2018) ebenfalls `none`. § 2 seit 13. Dezember 2013, §§ 3 und 6 seit 1. Jänner 2014, § 13 seit 1. November 2012.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (`ris.py judikatur "VeranstaltungsG Stmk 2012"`, Vwgh und Lvwg). Zu §§ 1, 2, 3, 6 und 13 fand
sich nur **LVwG Stmk 20. 11. 2023, LVwG 30.19-3518/2023** (Abgrenzung zur Gewerbeordnung): Drift- und Track-Days sind keine
Tätigkeit der Gewerbeordnung, sondern unterliegen dem Veranstaltungsrecht der Länder; das betrifft die Kompetenz, keine Ziffer dieses
Gesetzes. LVwG 30.15-3633/2023 (5. 2. 2024) streift § 1 Abs 2 Z 11 (nicht entscheidungserheblich) und verneint eine Kleinveranstaltung
nach der Größe. VwGH 12. 9. 2017, Ra 2017/02/0173 betrifft § 3 Abs 3 (Auflagen des Bewilligungsinhabers).

## Befunde

* **Allgemeine Werbung macht öffentlich** (`beworben_oeffentlich`); ob lit a und lit b des § 2 Z 6 zusammen verlangt sind,
  bleibt offen (`zugaenglich_beispiele`).
* **Verbote sind absolut:** Kein Ausnahmetatbestand in § 13, jeder der vier Gründe genügt (`verboten_jeder_grund`).
* **Die Zuverlässigkeit zählt nur für §§ 9 und 10:** Außerhalb dieser Bewilligungen schadet eine schwere Vorstrafe nicht nach
  § 6 Abs 3 (`vorstrafe_nur_bewilligung`). Eine mobile Veranstaltung mit Bewilligung nach § 10 fällt darunter, auch wenn sie
  nur noch zu melden ist.
* **Nur Glühwein:** Schenkt man nur warme alkoholische Getränke aus, fehlt der Vergleichspreis; der Text beantwortet das
  nicht (`preisregel_nur_warm`).

## Annahmen und Lesarten

0. § 2 Z 6 lit a und b: ob beide verlangt sind oder jede genügt, bleibt offen (`zugaenglich_beispiele`). § 2 Z 9: die
   „oder“-Frage zu den beiden Zahlen bleibt offen.
1. § 1 Abs 2 Z 1 und Z 2 (ausschließliche Bundeszuständigkeit, andere Landesgesetze) sind als eine Tatsache „anderweitig
   geregelt“ zusammengefasst.
2. Z 16 ist nur erfüllt, wenn die Veranstaltung Kleinveranstaltung ist (§ 2 Z 9, mit beiden Zeitalternativen der lit b) und nach
   ihrer Art im Volksbrauchtum begründet ist (Wertung). Z 15 verlangt Kleinveranstaltung im Rahmen eines Betriebes nach Z 14.
3. Z 14 lit a und b sind Wertung bzw. Tatsache; „zwischen 8 und 22 Uhr“ gilt nur im Freien.
4. „Überwiegend“ (Z 3, Z 6) ist eine Wertung.

## Nicht modelliert

* § 3 Abs 1 und 3 (Pflichten), § 4 und § 5 (Schutzziele), § 6 Abs 4 (Aufgaben der Vertretungsorgane) außer den
  persönlichen Voraussetzungen.
* § 1 Abs 1 im Übrigen; der Begriff „Veranstaltung“ (§ 2 Z 1) ist vorausgesetzt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 6, 13 Stmk. Veranstaltungsgesetz 2012 | `oeffentlich`, `ausnahme`, `preisregel`, `zuverlaessig`, `verboten`

namespace AustrianLawLean.StmkVAG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkVAG.Anzeige (Veranstaltung kleinTatsachen kleinTatsachenEineZahl)

/-- Liegt `tag` am oder nach dem Inkrafttreten? -/
def gilt (inKraft tag : Datum) : Bool := Datum.le inKraft tag

/-- § 1 Abs 2 Z 1 bis 15 in der Fassung LGBl. Nr. 52/2018. -/
def inKraft1 : Datum := ⟨2018, 6, 6⟩
/-- § 1 Abs 2 Z 16. -/
def inKraft16 : Datum := ⟨2026, 2, 27⟩
/-- § 2 in der geltenden Fassung. -/
def inKraft2 : Datum := ⟨2013, 12, 13⟩
/-- §§ 3 und 6. -/
def inKraft36 : Datum := ⟨2014, 1, 1⟩
/-- § 13. -/
def inKraft13 : Datum := ⟨2012, 11, 1⟩

/-! ## § 2 Z 5 und Z 6: öffentlich -/

/-- Tatsachen zur Zugänglichkeit. -/
structure Zugang where
  /-- Z 6 lit a: uneingeschränkt oder unter gleichen Bedingungen zugänglich. -/
  gleicheBedingungen : Bool
  /-- Z 6 lit b: überwiegend für persönlich Geladene zugänglich. -/
  ueberwiegendGeladene : Bool
  /-- Z 6 lit c: Zusammenhang mit einer allgemein zugänglichen Gesamtveranstaltung. -/
  teilEinerOeffentlichen : Bool
  /-- Z 6 lit d: Verein für Mitglieder, Mitgliedschaft nur zur Teilnahme. -/
  mitgliedschaftNurZurTeilnahme : Bool
  /-- Z 5: allgemein beworben. -/
  allgemeinBeworben : Bool

/-- § 2 Z 6: allgemein zugänglich. Lit c und d genügen auch für Geladene bzw. Mitglieder. Ob lit a und lit b zusammen
verlangt sind oder jede allein genügt, sagt die Aufzählung nicht: Sind beide erfüllt, ja; ist keine erfüllt, nein; sonst
offen. -/
def allgemeinZugaenglich (z : Zugang) : Wertung :=
  Wertung.oder (Wertung.ofBool (z.teilEinerOeffentlichen || z.mitgliedschaftNurZurTeilnahme))
    (if z.gleicheBedingungen && !z.ueberwiegendGeladene then .ja
     else if !z.gleicheBedingungen && z.ueberwiegendGeladene then .nein
     else .offen)

/-- § 2 Z 5: öffentlich? `none` vor dem 13. Dezember 2013. -/
def oeffentlich (z : Zugang) (tag : Datum) : Option Wertung :=
  if gilt inKraft2 tag then some (Wertung.oder (allgemeinZugaenglich z) (Wertung.ofBool z.allgemeinBeworben)) else none

/-- § 2 Z 5: Wer allgemein wirbt, veranstaltet öffentlich, auch wenn nur Geladene eingelassen werden. -/
theorem beworben_oeffentlich (z : Zugang) (tag : Datum) (h : gilt inKraft2 tag = true) (hb : z.allgemeinBeworben = true) :
    oeffentlich z tag = some .ja := by
  cases hz : allgemeinZugaenglich z <;> simp [oeffentlich, h, hb, hz, Wertung.oder, Wertung.ofBool]

example : oeffentlich ⟨false, true, false, false, true⟩ ⟨2027, 1, 1⟩ = some .ja :=
  beworben_oeffentlich _ _ (by decide) rfl

/-- § 2 Z 6: weder gleiche Bedingungen noch überwiegend Nicht-Geladene: nein; nur eines von lit a und b: offen;
Gesamtveranstaltung und Scheinverein: ja. -/
theorem zugaenglich_beispiele :
    oeffentlich ⟨false, true, false, false, false⟩ ⟨2027, 1, 1⟩ = some .nein ∧
      oeffentlich ⟨true, true, false, false, false⟩ ⟨2027, 1, 1⟩ = some .offen ∧
      oeffentlich ⟨false, false, false, false, false⟩ ⟨2027, 1, 1⟩ = some .offen ∧
      oeffentlich ⟨true, true, true, false, false⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      oeffentlich ⟨false, true, false, true, false⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      oeffentlich ⟨true, false, false, false, false⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      oeffentlich ⟨false, false, false, false, false⟩ ⟨2013, 12, 12⟩ = none := by
  decide

/-! ## § 1 Abs 2: Ausnahmen -/

/-- § 2 Z 9 mit beiden Zeitalternativen der lit b: Kleinveranstaltung? In einem Gastgewerbebetrieb innerhalb der
gewerberechtlich zulässigen Betriebszeiten (`innerhalbGastgewerbeZeiten`) kommt es auf 8 bis 23 Uhr nicht an. Liegt nur eine der beiden Zahlen über 300, ist es nach der
Lesart zum „oder“ offen (`StmkVAG.Anzeige.kleinTatsachenEineZahl`). -/
def klein (v : Veranstaltung) (innerhalbGastgewerbeZeiten : Bool) : Wertung :=
  let zeitErsetzt := if innerhalbGastgewerbeZeiten then { v with beginnStunde := 8, endeStunde := 23 } else v
  if kleinTatsachen zeitErsetzt then Wertung.nicht v.gefaehrdung
  else if kleinTatsachenEineZahl zeitErsetzt then Wertung.und .offen (Wertung.nicht v.gefaehrdung)
  else .nein

/-- § 2 Z 9 lit b: In Gastgewerbezeiten ist eine Nachtveranstaltung klein, sonst nicht. -/
theorem klein_gastgewerbezeit :
    klein ⟨100, 100, 22, 26, 1, .nein⟩ true = .ja ∧ klein ⟨100, 100, 22, 26, 1, .nein⟩ false = .nein ∧
      klein ⟨400, 301, 10, 20, 1, .nein⟩ true = .nein ∧ klein ⟨250, 350, 10, 20, 1, .nein⟩ false = .offen ∧ klein ⟨100, 100, 10, 20, 1, .offen⟩ false = .offen := by
  decide

/-- Die Ausnahmen des § 1 Abs 2. -/
inductive Ausnahme where
  /-- Z 1 und Z 2: ausschließlich Bund oder anderes Landesgesetz. -/
  | anderweitigGeregelt
  /-- Z 3: überwiegend Wissenschaft, Studium, Unterricht, Bildung. -/
  | bildung (ueberwiegend : Wertung)
  /-- Z 4: Schulen, Heime, Kindergärten: im Aufgabenbereich und auf dem Gelände, durchgeführt von der Leitung oder mit ihrem
  Einverständnis von Schülerinnen, Schülern, Kindern oder deren Erziehungsberechtigten. -/
  | schule (imAufgabenbereich aufDemGelaende leitungOderMitEinverstaendnisDerGenannten : Bool)
  /-- Z 5: Religionsausübung oder gewidmete Räume. -/
  | religion
  /-- Z 6: politische Versammlungen und Werbung; die Gesamtveranstaltung dient überwiegend der Werbung. -/
  | politisch (dientWerbungUeberwiegend : Wertung)
  /-- Z 7: Körperschaften zu nationalen Anlässen. -/
  | nationalerAnlass
  /-- Z 8 bis Z 10: Glücksspiel- und Spielapparate, Warenausspielungen, Spiele nach § 111 GewO. -/
  | spiele
  /-- Z 11: Erwerbsausübung (Werbung, Präsentation, Modeschau). -/
  | erwerb
  /-- Z 12: Gastgewerbe: von der Betriebsanlagengenehmigung umfasst, auf Rechnung und Gefahr, in der Anlage. -/
  | gastgewerbe (vonGenehmigungUmfasst aufEigeneRechnung inDerAnlage : Bool)
  /-- Z 13: Straßenkunst ohne typische Gefährdung. -/
  | strassenkunst (keineGefaehrdungTypisch : Wertung)
  /-- Z 14: ortsfeste Aktivitätsbetriebe (lit a bis c). Angebrochene Stunden: Beginn abgerundet, Ende aufgerundet. -/
  | aktivitaetsbetrieb (sicherDurchEigenesVerhalten : Wertung) (ohneBesondereBetriebsgefahr imFreien : Bool)
      (beginnStunde endeStunde : Nat)
  /-- Z 15: Kleinveranstaltung im Rahmen eines Betriebes nach Z 14 auf Rechnung der Verfügungsberechtigten. -/
  | betriebsKleinveranstaltung (betriebNachZ14 aufEigeneRechnung : Bool) (v : Veranstaltung) (gastgewerbezeit : Bool)
  /-- Z 16: Kleinveranstaltungen im Volksbrauchtum. -/
  | brauchtumKlein (imBrauchtumBegruendet : Wertung) (v : Veranstaltung) (gastgewerbezeit : Bool)

/-- § 1 Abs 2: greift die Ausnahme? `none` vor dem 6. Juni 2018 bzw. für Z 16 vor dem 27. Februar 2026. -/
def ausnahme (a : Ausnahme) (tag : Datum) : Option Wertung :=
  if gilt inKraft1 tag then
    match a with
    | .anderweitigGeregelt => some .ja
    | .bildung w => some w
    | .schule a g e => some (Wertung.ofBool (a && g && e))
    | .religion => some .ja
    | .politisch w => some w
    | .nationalerAnlass => some .ja
    | .spiele => some .ja
    | .erwerb => some .ja
    | .gastgewerbe u r i => some (Wertung.ofBool (u && r && i))
    | .strassenkunst w => some w
    | .aktivitaetsbetrieb s o f b e =>
        some (Wertung.und s (Wertung.ofBool (o && (!f || (decide (8 ≤ b) && decide (b ≤ e) && decide (e ≤ 22))))))
    | .betriebsKleinveranstaltung b r v z => some (Wertung.und (Wertung.ofBool (b && r)) (klein v z))
    | .brauchtumKlein w v z =>
        if gilt inKraft16 tag then some (Wertung.und w (klein v z)) else none
  else none

/-- § 1 Abs 2 Z 14 lit c: Im Freien nur zwischen 8 und 22 Uhr; in geschlossenen Stätten keine Uhrzeit. -/
theorem aktivitaet_zeit :
    ausnahme (.aktivitaetsbetrieb .ja true true 8 22) ⟨2027, 1, 1⟩ = some .ja ∧
      ausnahme (.aktivitaetsbetrieb .ja true true 8 23) ⟨2027, 1, 1⟩ = some .nein ∧
      ausnahme (.aktivitaetsbetrieb .ja true true 7 20) ⟨2027, 1, 1⟩ = some .nein ∧
      ausnahme (.aktivitaetsbetrieb .ja true false 0 24) ⟨2027, 1, 1⟩ = some .ja ∧
      ausnahme (.aktivitaetsbetrieb .ja false false 10 12) ⟨2027, 1, 1⟩ = some .nein := by
  decide

/-- § 1 Abs 2 Z 16: Ein Maibaumfest mit 200 Personen ist seit 27. Februar 2026 ausgenommen, davor sagt das Modell `none`;
mit 301 Personen insgesamt und gleichzeitig ist es keine Kleinveranstaltung mehr. -/
theorem maibaum_grenze :
    ausnahme (.brauchtumKlein .ja ⟨200, 200, 10, 22, 1, .nein⟩ false) ⟨2027, 5, 1⟩ = some .ja ∧
      ausnahme (.brauchtumKlein .ja ⟨301, 301, 10, 22, 1, .nein⟩ false) ⟨2027, 5, 1⟩ = some .nein ∧
      ausnahme (.brauchtumKlein .ja ⟨200, 200, 10, 22, 1, .offen⟩ false) ⟨2027, 5, 1⟩ = some .offen ∧
      ausnahme (.brauchtumKlein .ja ⟨200, 200, 10, 22, 1, .nein⟩ false) ⟨2026, 2, 26⟩ = none ∧
      ausnahme (.brauchtumKlein .ja ⟨200, 200, 10, 22, 1, .nein⟩ false) ⟨2026, 2, 27⟩ = some .ja := by
  decide

/-- § 1 Abs 2 Z 15: Die Kleinveranstaltung eines Aktivitätsbetriebs ist ausgenommen, auf fremde Rechnung nicht. -/
theorem betriebs_kleinveranstaltung :
    ausnahme (.betriebsKleinveranstaltung true true ⟨80, 80, 10, 18, 1, .nein⟩ false) ⟨2027, 1, 1⟩ = some .ja ∧
      ausnahme (.betriebsKleinveranstaltung true false ⟨80, 80, 10, 18, 1, .nein⟩ false) ⟨2027, 1, 1⟩ = some .nein ∧
      ausnahme (.betriebsKleinveranstaltung false true ⟨80, 80, 10, 18, 1, .nein⟩ false) ⟨2027, 1, 1⟩ = some .nein := by
  decide

/-- § 1 Abs 2 Z 4 und Z 12: alle Merkmale sind nötig. -/
theorem schule_gastgewerbe :
    ausnahme (.schule true true true) ⟨2027, 1, 1⟩ = some .ja ∧
      ausnahme (.schule true false true) ⟨2027, 1, 1⟩ = some .nein ∧
      ausnahme (.gastgewerbe true true true) ⟨2027, 1, 1⟩ = some .ja ∧
      ausnahme (.gastgewerbe true false true) ⟨2027, 1, 1⟩ = some .nein := by
  decide

example : ausnahme .anderweitigGeregelt ⟨2027, 1, 1⟩ = some .ja ∧ ausnahme (.bildung .offen) ⟨2027, 1, 1⟩ = some .offen ∧
    ausnahme .religion ⟨2027, 1, 1⟩ = some .ja ∧ ausnahme (.politisch .nein) ⟨2027, 1, 1⟩ = some .nein ∧
    ausnahme .nationalerAnlass ⟨2027, 1, 1⟩ = some .ja ∧ ausnahme .spiele ⟨2027, 1, 1⟩ = some .ja ∧
    ausnahme .erwerb ⟨2027, 1, 1⟩ = some .ja ∧ ausnahme (.strassenkunst .ja) ⟨2027, 1, 1⟩ = some .ja ∧
    ausnahme .religion ⟨2018, 6, 5⟩ = none := by
  decide

/-! ## § 3 Abs 2: alkoholfreie Getränke -/

/-- Ein Getränk auf der Karte. -/
structure Getraenk where
  alkoholisch : Bool
  kalt : Bool
  /-- Preis in Cent für die angegebene Menge. -/
  preisCent : Nat
  mengeMl : Nat
  /-- § 3 Abs 2 Satz 1: besonders gekennzeichnet. -/
  gekennzeichnet : Bool

/-- § 3 Abs 2 Satz 2: Ist `a` je Liter nicht teurer als `b`? (Kreuzmultiplikation der Preise je Menge.) -/
def nichtTeurer (a b : Getraenk) : Bool := decide (a.preisCent * b.mengeMl ≤ b.preisCent * a.mengeMl)

/-- Ein kaltes alkoholfreies, gekennzeichnetes Getränk, das nicht teurer als jedes kalte alkoholische ist. -/
def zaehlt (karte : List Getraenk) (a : Getraenk) : Bool :=
  !a.alkoholisch && a.kalt && a.gekennzeichnet && (karte.all fun b => !(b.alkoholisch && b.kalt) || nichtTeurer a b)

/-- § 3 Abs 2: Ist die Preisregel erfüllt? Die Karte nennt jede Sorte einmal. Ohne alkoholische Getränke gilt die Pflicht
nicht (`ja`). Gibt es Alkohol, aber kein kaltes alkoholisches Getränk, fehlt der Vergleichspreis: Fehlen zwei gekennzeichnete
kalte alkoholfreie Sorten, ist sie verletzt, sonst offen. `none` vor dem 1. Jänner 2014 oder bei einer Menge von 0. -/
def preisregel (karte : List Getraenk) (tag : Datum) : Option Wertung :=
  if gilt inKraft36 tag && karte.all (fun a => decide (0 < a.mengeMl)) then
    some (if !karte.any (·.alkoholisch) then .ja
      else if (karte.filter (zaehlt karte)).length < 2 then .nein
      else if karte.any (fun b => b.alkoholisch && b.kalt) then .ja
      else .offen)
  else none

/-- § 3 Abs 2: Bier 0,5 l um 4,00 € (8,00 € je Liter): Limonade 0,25 l um 2,00 € (8,00 € je Liter) zählt, um 2,01 € nicht. -/
theorem preisregel_grenze :
    preisregel [⟨true, true, 400, 500, false⟩, ⟨false, true, 200, 250, true⟩, ⟨false, true, 300, 500, true⟩] ⟨2027, 1, 1⟩ =
        some .ja ∧
      preisregel [⟨true, true, 400, 500, false⟩, ⟨false, true, 201, 250, true⟩, ⟨false, true, 300, 500, true⟩] ⟨2027, 1, 1⟩ =
        some .nein ∧
      preisregel [⟨true, true, 400, 500, false⟩, ⟨false, true, 200, 250, false⟩, ⟨false, true, 300, 500, true⟩] ⟨2027, 1, 1⟩ =
        some .nein := by
  decide

/-- § 3 Abs 2: nur warmer Alkohol: zwei alkoholfreie Sorten genügen nicht für ein Ja, weil der Vergleichspreis fehlt; ganz ohne
alkoholfreie ist es verletzt; ohne Alkohol gilt die Pflicht nicht. -/
theorem preisregel_nur_warm :
    preisregel [⟨true, false, 400, 200, false⟩, ⟨false, true, 200, 250, true⟩, ⟨false, true, 300, 500, true⟩] ⟨2027, 1, 1⟩ =
        some .offen ∧
      preisregel [⟨true, false, 400, 200, false⟩] ⟨2027, 1, 1⟩ = some .nein ∧
      preisregel [⟨false, true, 200, 250, false⟩] ⟨2027, 1, 1⟩ = some .ja ∧
      preisregel [] ⟨2013, 12, 31⟩ = none := by
  decide

/-! ## § 6: persönliche Voraussetzungen -/

/-- Veranstalterin oder Veranstalter als natürliche Person (bei juristischen Personen jede vertretungsbefugte Person). -/
structure Person where
  eigenberechtigt : Bool
  volljaehrig : Bool
  /-- Höchste nicht getilgte gerichtliche Freiheitsstrafe in Monaten (0, wenn keine); angebrochene Monate aufgerundet. -/
  freiheitsstrafeMonate : Nat
  /-- Höchste nicht getilgte gerichtliche Geldstrafe in Tagessätzen (0, wenn keine). -/
  geldstrafeTagessaetze : Nat
  /-- § 6 Abs 2: Verlässlichkeit nach dem bisherigen Verhalten. -/
  verlaesslich : Wertung

/-- § 6 Abs 2 und 3: zuverlässig? -/
def zuverlaessig (p : Person) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (p.freiheitsstrafeMonate ≤ 3) && decide (p.geldstrafeTagessaetze ≤ 180))) p.verlaesslich

/-- § 6 Abs 1, 2 und 4: Die Person erfüllt die Voraussetzungen; `bewilligungspflichtig` heißt, die Veranstaltung fällt unter § 9
oder § 10 (auch wenn sie nur noch zu melden ist). `none` vor dem 1. Jänner 2014. -/
def erfuellt (p : Person) (bewilligungspflichtig : Bool) (tag : Datum) : Option Wertung :=
  if gilt inKraft36 tag then
    some (Wertung.und (Wertung.ofBool (p.eigenberechtigt && p.volljaehrig))
      (if bewilligungspflichtig then zuverlaessig p else .ja))
  else none

/-- § 6 Abs 3: drei Monate und 180 Tagessätze sind nicht „übersteigend“. -/
theorem zuverlaessig_grenze :
    zuverlaessig ⟨true, true, 3, 180, .ja⟩ = .ja ∧ zuverlaessig ⟨true, true, 4, 0, .ja⟩ = .nein ∧
      zuverlaessig ⟨true, true, 0, 181, .ja⟩ = .nein ∧ zuverlaessig ⟨true, true, 0, 0, .offen⟩ = .offen := by
  decide

/-- § 6 Abs 2: Die Vorstrafe zählt nur, wenn die Veranstaltung nach § 9 oder § 10 bewilligungspflichtig ist. -/
theorem vorstrafe_nur_bewilligung :
    erfuellt ⟨true, true, 24, 0, .nein⟩ false ⟨2027, 1, 1⟩ = some .ja ∧
      erfuellt ⟨true, true, 24, 0, .ja⟩ true ⟨2027, 1, 1⟩ = some .nein := by
  decide

/-- § 6 Abs 1: Ohne Volljährigkeit oder Eigenberechtigung nie. -/
theorem abs1_unbedingt (p : Person) (b : Bool) (tag : Datum) (h : gilt inKraft36 tag = true)
    (hp : p.volljaehrig = false ∨ p.eigenberechtigt = false) : erfuellt p b tag = some .nein := by
  rcases hp with hp | hp <;> simp [erfuellt, h, hp, Wertung.ofBool, Wertung.und]

example : erfuellt ⟨true, false, 0, 0, .ja⟩ false ⟨2027, 1, 1⟩ = some .nein :=
  abs1_unbedingt _ _ _ (by decide) (Or.inl rfl)

/-! ## § 13: verbotene Veranstaltungen -/

/-- Die vier Verbotsgründe des § 13. -/
structure Verbotsgruende where
  /-- Z 1: verwirklicht strafrechtlich relevante Tatbestände. -/
  strafbar : Wertung
  /-- Z 2: gefährdet Ruhe, Ordnung, Ansehen oder ist verrohend oder sittenwidrig. -/
  gefaehrdetOderSittenwidrig : Wertung
  /-- Z 3: Experimente, durch welche Teilnehmende gefährdet werden können (Hypnose, Suggestion). -/
  experiment : Wertung
  /-- Z 4: Spiele oder Wettbewerbe, die zum Rausch anregen. -/
  trinkspiel : Wertung

/-- § 13: verboten? `none` vor dem 1. November 2012. -/
def verboten (g : Verbotsgruende) (tag : Datum) : Option Wertung :=
  if gilt inKraft13 tag then
    some (Wertung.oder g.strafbar (Wertung.oder g.gefaehrdetOderSittenwidrig (Wertung.oder g.experiment g.trinkspiel)))
  else none

/-- § 13: Jeder der vier Gründe genügt allein; ohne Grund nicht verboten. -/
theorem verboten_jeder_grund :
    verboten ⟨.ja, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      verboten ⟨.nein, .ja, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      verboten ⟨.nein, .nein, .ja, .nein⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      verboten ⟨.nein, .nein, .nein, .ja⟩ ⟨2027, 1, 1⟩ = some .ja ∧
      verboten ⟨.nein, .nein, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .nein ∧
      verboten ⟨.nein, .offen, .nein, .nein⟩ ⟨2027, 1, 1⟩ = some .offen ∧
      verboten ⟨.ja, .ja, .ja, .ja⟩ ⟨2012, 10, 31⟩ = none := by
  decide

end AustrianLawLean.StmkVAG.Geltung
