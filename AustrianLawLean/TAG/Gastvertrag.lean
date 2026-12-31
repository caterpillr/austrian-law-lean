import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Theaterarbeitsgesetz: Gastverträge (§ 41, § 46 Abs 3 und 8)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Theaterarbeitsgesetz (Gesetzesnummer `20007012`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 41 (`NOR40263207`), seit 1. 9. 2025, davor `NOR40123192` (1. 1. 2011 bis 31. 8. 2025); § 46 (`NOR40263210`),
seit 19. 7. 2024.

Zitate (Wortlaut der Fassung):

* **§ 41 Abs 1 Z 1:** „zur Mitwirkung bei nicht mehr als fünf Aufführungen in einem Spieljahr verpflichtet ist“
* **§ 41 Abs 1 Z 2:** „zur Mitwirkung bei mehr als fünf, aber nicht mehr als 60 Aufführungen im Spieljahr gegen ein Entgelt
  verpflichtet ist, das die festen Bezüge, die den am jeweiligen Theaterunternehmen im selben Kunstfach tätigen übrigen
  Mitglieder (Ensemblemitglieder) im Durchschnitt gebühren (Durchschnittsbezug), übersteigt.“
* **§ 41 Abs 1 Z 2 lit b (Umrechnung):** „ist 1 / 26 dieses monatlichen Durchschnittsbezugs heranzuziehen. Die errechneten
  Geldbeträge sind auf Cent kaufmännisch auf- oder abzurunden.“
* **§ 41 Abs 2 (Auszug):** „wenn sich aus dem dem Gast gebührenden Bruttoentgelt für die Anwesenheitszeiten gemäß Abs. 1 Z 2
  lit. b fiktiv zumindest ein Monatsbruttogehalt in Höhe des 15-fachen der Höchstbeitragsgrundlage nach § 45 ASVG ergibt.“
* **§ 41 Abs 2 (Umrechnung):** „ist das für den einzelnen Anwesenheitstag des Gastes im Durchschnitt gebührende Bruttoentgelt
  zu errechnen und mit 26 zu multiplizieren.“
* **§ 41 Abs 3:** „dass der Gast nicht mit Monatsbruttogehalt entlohnt wird.“
* **§ 41 Abs 4:** „Auf Gastverträge finden die Bestimmungen der §§ 5, 8 Abs. 2 und 3, die §§ 9, 18, 20, 24 Abs. 4, die §§ 25
  bis 27, § 29, § 34 und § 35 Abs. 3 keine Anwendung.“
* **§ 41 Abs 5 (Auszug):** „höchstens ein Monatsbruttogehalt ergibt, welches das 15-fache der Höchstbeitragsgrundlage nach
  § 45 ASVG nicht übersteigt“
* **§ 41 Abs 5 Z 2:** „§ 35 Abs. 3 mit der Maßgabe, dass die Fortzahlung der Bezüge spätestens mit dem Ablauf der Zeit des
  befristeten Vertrages endet.“
* **§ 46 Abs 8 (Auszug):** „§ 41 in der Fassung des Bundesgesetzes BGBl. I Nr. 94/2024 tritt mit 1. September 2025 in Kraft
  und gilt für Gastverträge, deren vertraglich vereinbarter Beginn nach dem 31. August 2025 liegt.“

Die frühere Fassung (`NOR40123192`) lautet in Abs 1 Z 2 „für nicht mehr als 60 Aufführungen im Spieljahr gegen ein Entgelt
verpflichtet, das die festen Bezüge“ (es folgt der Durchschnittsbezug), und Abs 2: „Auf Gastverträge finden die Bestimmungen
der §§ 5, 8 Abs. 2 und 3, 9, 11, 18, 20, 24 Abs. 4, 25 bis 27, 29, 34 Abs. 1 und 35 Abs. 3 keine Anwendung.“

## Eingaben

Geld in Cent. Das Fünfzehnfache der Höchstbeitragsgrundlage (`grenze`) ist eine Eingabe in Cent: § 45 ASVG ist nicht gelesen,
und ob dort ein Tages- oder ein Monatsbetrag zu vervielfachen ist, entscheidet dieses Modul nicht. Der monatliche
Durchschnittsbezug (`schnitt`) ist eine Eingabe (seine Bildung aus den Bezügen des Vorjahres, lit b Satz 1, ist nicht
gerechnet).

**Rundung (Lesart).** Das Gesetz sagt nur, die „errechneten Geldbeträge“ seien kaufmännisch auf Cent zu runden. Offen ist, ob
der Tagessatz oder erst das Ergebnis gerundet wird. `uebersteigtDurchschnitt` und `fiktivMindestens`/`fiktivHoechstens`
rechnen beide Wege und geben `offen`, wenn sie auseinandergehen.

## Rechtsprechung

Abfrage im RIS (29. 12. 2026): OGH-Wortsuche „Theaterarbeitsgesetz“, 15 Treffer, ein Rechtssatz (RS0008979, 1990); zu § 41 führt das
RIS keinen Rechtssatz. 9 ObA 77/22x (zur früheren Fassung, Ausnahme für Gastverträge) ist im Volltext gespeichert, seine
Aussagen sind hier nicht als Satz übernommen.

## Geltungsbeginn

Die neue Fassung gilt für Gastverträge mit vertraglich vereinbartem Beginn nach dem 31. 8. 2025 (§ 46 Abs 8), die frühere für
Beginn von 1. 1. 2011 bis 31. 8. 2025. Für einen früheren Beginn gilt bei Gast(spiel)verträgen § 52 SchauspG (§ 46 Abs 3
letzter Satz): Die Funktionen geben `none`.

## Nicht modelliert

* § 41 Abs 1 Z 2 lit a (Bekanntgabe des Durchschnittsbezugs, Einsicht des Betriebsrats): Verfahrensrecht ohne Zahl.
* § 41 Abs 1 Z 2 lit b Satz 1 (Bildung des Durchschnittsbezugs aus den Bezügen des vorhergehenden Spieljahrs): Eingabe.
* § 41 Abs 1 Z 2 lit c (noch nicht fixierte Anwesenheitszeiten, gesonderte Beurteilung weiterer Zeiten bis 60): Die Zahl der
  Tage und der Aufführungen ist eine Eingabe.
* § 41 Abs 5 Z 1 und 2: welche Rechte daraus folgen (§ 9, § 35 Abs 3), sind in `TAG.Entgelt` nur für Mitglieder ohne
  Gastvertrag gerechnet.

## Befunde

* **Ohne Ensemble im selben Kunstfach greift die Ausnahme des Abs 5 nur an der Grenze (`ohne_ensemble_nur_an_der_grenze`):**
  Abs 2 verlangt für den Gastvertrag „zumindest“ das Fünfzehnfache, Abs 5 erlaubt „höchstens“ das Fünfzehnfache. Für einen
  Gast mit mehr als fünf Aufführungen ohne Vergleichspersonen gelten §§ 9 und 35 Abs 3 deshalb nur, wenn das fiktive
  Monatsgehalt genau die Grenze erreicht (bei einheitlicher Rundung). Das folgt aus dem Wortlaut der beiden Sätze.
* **Der Tagessatz von 1/26 kann am Cent entscheiden (`uebersteigtDurchschnitt_rundung`):** Bei einem Durchschnitt von
  10,00 Euro und drei Tagen ergibt das Runden des Tagessatzes 1,14 Euro, das Runden der Summe 1,15 Euro; für ein Entgelt von
  1,15 Euro ist die Antwort `offen`.
-/

-- Modultabelle: § 41 TAG, § 46 Abs 3 und 8 (Gastverträge) | `gastvertrag`, `ohne_ensemble_nur_an_der_grenze`, `gilt`

namespace AustrianLawLean.TAG.Gastvertrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung des § 41 nach dem vertraglich vereinbarten Beginn. -/
inductive Fassung where
  /-- 1. 1. 2011 bis 31. 8. 2025 (`NOR40123192`). -/
  | alt
  /-- Seit 1. 9. 2025 (`NOR40263207`). -/
  | neu
  deriving DecidableEq, Repr

/-- Welche Fassung gilt (§ 46 Abs 3 und 8); `stichtag` ist der vertraglich vereinbarte Beginn. `none` für einen Beginn vor dem 1. 1. 2011 (§ 52 SchauspG).
    * @key 20007012/p46/abs8/satz1
    * @key 20007012/p46/abs3/satz2 -/
def fassung (stichtag : Datum) : Option Fassung :=
  if Datum.lt stichtag ⟨2011, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2025, 9, 1⟩ then some .alt
  else some .neu

/-- Kaufmännisches Runden des Bruchs `z/n` (`n > 0`) auf eine ganze Zahl; nicht negative Beträge. -/
def runde (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- Zwei Rundungswege zu einer Antwort: stimmen sie überein, steht sie fest. -/
def beide (a b : Bool) : Wertung :=
  if a = b then (if a then .ja else .nein) else .offen

/-- **§ 41 Abs 1 Z 2 lit b:** übersteigt das Entgelt des Gastes für `tage` Anwesenheitstage den Durchschnittsbezug
    für dieselbe Zeit? Der Durchschnittsbezug je Tag ist 1/26 von `schnitt`. `none` bei null Tagen.
    * @key 20007012/p41/abs1/z2 Der Rechenweg (1/26, Cent-Rundung) gehört nur zur neuen Fassung (§ 41 Abs 1 Z 2 lit b); für die frühere ist `ueber` eine Eingabe. -/
def uebersteigtDurchschnitt (entgelt schnitt tage : Nat) : Option Wertung :=
  if tage = 0 then none
  else some (beide (decide (runde schnitt 26 * tage < entgelt)) (decide (runde (schnitt * tage) 26 < entgelt)))

/-- Fiktives Monatsgehalt (§ 41 Abs 2 letzter Satz), Weg 1: Tagesentgelt runden, mal 26. -/
def fiktivTag (entgelt tage : Nat) : Nat := runde entgelt tage * 26

/-- Fiktives Monatsgehalt, Weg 2: erst mal 26, dann durch die Tage, dann runden. -/
def fiktivSumme (entgelt tage : Nat) : Nat := runde (entgelt * 26) tage

/-- **§ 41 Abs 2:** ergibt sich „zumindest“ die Grenze? `none` bei null Tagen.
    * @key 20007012/p41/abs2/satz1 -/
def fiktivMindestens (entgelt tage grenze : Nat) : Option Wertung :=
  if tage = 0 then none
  else some (beide (decide (grenze ≤ fiktivTag entgelt tage)) (decide (grenze ≤ fiktivSumme entgelt tage)))

/-- **§ 41 Abs 5:** ergibt sich „höchstens“ ein Gehalt, das die Grenze nicht übersteigt? `none` bei null Tagen.
    * @key 20007012/p41/abs5 -/
def fiktivHoechstens (entgelt tage grenze : Nat) : Option Wertung :=
  if tage = 0 then none
  else some (beide (decide (fiktivTag entgelt tage ≤ grenze)) (decide (fiktivSumme entgelt tage ≤ grenze)))

/-- **§ 41 Abs 1 bis 3:** liegt ein Gastvertrag vor? `auffuehrungen`: Zahl der Aufführungen im Spieljahr, zu denen der Gast
    verpflichtet ist. `monatsgehalt`: er wird mit Monatsbruttogehalt entlohnt (nur neue Fassung, Abs 3). `ensemble`: es gibt
    Mitglieder im selben Kunstfach am Unternehmen. `ueber`: das Entgelt übersteigt deren Durchschnittsbezug
    (`uebersteigtDurchschnitt`). `fiktivGenug`: Abs 2 (`fiktivMindestens`, nur neue Fassung ohne Ensemble). Die frühere Fassung
    ohne Vergleichspersonen ist `offen` (sie hat keine Ersatzregel). `none` für Beginn vor 2011.
    * @key 20007012/p41/abs1
    * @key 20007012/p41/abs2
    * @key 20007012/p41/abs3 -/
def gastvertrag (stichtag : Datum) (auffuehrungen : Nat) (monatsgehalt ensemble : Bool) (ueber fiktivGenug : Wertung) :
    Option Wertung :=
  (fassung stichtag).map fun f =>
    if f = .neu && monatsgehalt then .nein
    else if auffuehrungen ≤ 5 then .ja
    else if 60 < auffuehrungen then .nein
    else if ensemble then ueber
    else match f with
      | .neu => fiktivGenug
      | .alt => .offen

/-- Die Bestimmungen, die § 41 Abs 4 und 5 (früher Abs 2) bei Gastverträgen nennt. -/
inductive Bestimmung where
  | p5 | p8abs2und3 | p9abs1bis4und6bis8 | p9abs5 | p11 | p18 | p20 | p24abs4 | p25bis27 | p29 | p34abs1 | p34abs2 | p35abs3
  deriving DecidableEq, Repr

/-- **§ 41 Abs 4 und 5:** gilt die Bestimmung für den Gastvertrag? `hoechstens` ist das Ergebnis von `fiktivHoechstens`
    (nur neue Fassung). In der neuen Fassung nennt Abs 4 § 11 nicht mehr, § 34 ganz; Abs 5 nennt § 9 Abs 1 bis 4 und 6 bis 8
    und § 35 Abs 3 zurück, nicht § 9 Abs 5. § 34 Abs 2 (früher) ist seit 19. 7. 2024 außer Kraft (§ 46 Abs 8 letzter Satz): bei Beginn
    ab diesem Tag `nein`, davor `offen` (maßgeblich wäre der Tag des Ereignisses). `none` für Beginn vor 2011. Alle anderen Paragraphen des Gesetzes nennt § 41 nicht.
    * @key 20007012/p41/abs4
    * @key 20007012/p41/abs5/z1
    * @key 20007012/p46/abs8/satz4 -/
def gilt (stichtag : Datum) (b : Bestimmung) (hoechstens : Wertung) : Option Wertung :=
  (fassung stichtag).map fun f =>
    match f with
    | .neu =>
      match b with
      | .p9abs1bis4und6bis8 | .p35abs3 => hoechstens
      | .p11 => .ja
      | _ => .nein
    | .alt =>
      match b with
      | .p34abs2 => if Datum.lt stichtag ⟨2024, 7, 19⟩ then .offen else .nein
      | _ => .nein

/-- **§ 41 Abs 5 Z 2:** Die Fortzahlung nach § 35 Abs 3 endet bei einem Gast spätestens mit dem Ablauf des befristeten
    Vertrags: der frühere der beiden Tage.
    * @key 20007012/p41/abs5/z2 -/
def fortzahlungEndeGast (fortzahlungBis vertragsende : Datum) : Datum :=
  if Datum.lt vertragsende fortzahlungBis then vertragsende else fortzahlungBis

/-! ## Sätze -/

/-- Mit mehr als 60 Aufführungen ist es nach beiden Fassungen nie ein Gastvertrag. -/
theorem ueber_60_kein_gast (b : Datum) (n : Nat) (m e : Bool) (u g : Wertung) (f : Fassung) (hf : fassung b = some f)
    (hn : 60 < n) : gastvertrag b n m e u g = some .nein := by
  have h5 : ¬ n ≤ 5 := by omega
  cases f <;> cases m <;> simp [gastvertrag, hf, hn, h5]

/-- **Abs 3:** In der neuen Fassung ist ein Gast mit Monatsbruttogehalt nie ein Gast, auch nicht bei einer einzigen Aufführung. -/
theorem monatsgehalt_kein_gast (b : Datum) (n : Nat) (e : Bool) (u g : Wertung) (hf : fassung b = some .neu) :
    gastvertrag b n true e u g = some .nein := by
  simp [gastvertrag, hf]

/-- **Ohne Ensemble nur an der Grenze:** Ist nach Abs 2 „zumindest“ und nach Abs 5 „höchstens“ die Grenze sicher erfüllt, so ist
    das fiktive Gehalt (Weg 2) genau die Grenze. Ein Gast ohne Vergleichspersonen (`gastvertrag` … `fiktivGenug`), für den
    §§ 9 und 35 Abs 3 gelten (`gilt` … `fiktivHoechstens`), verdient also genau das Fünfzehnfache. -/
theorem ohne_ensemble_nur_an_der_grenze (e t g : Nat) (h1 : fiktivMindestens e t g = some .ja)
    (h2 : fiktivHoechstens e t g = some .ja) : fiktivSumme e t = g ∧ fiktivTag e t = g := by
  unfold fiktivMindestens fiktivHoechstens beide at *
  by_cases ht : t = 0
  · simp [ht] at h1
  · simp only [ht, ite_false, Option.some.injEq] at h1 h2
    by_cases a : g ≤ fiktivTag e t <;> by_cases b : g ≤ fiktivSumme e t <;>
      by_cases c : fiktivTag e t ≤ g <;> by_cases d : fiktivSumme e t ≤ g <;> simp [a, b, c, d] at h1 h2
    omega

/-- In der früheren Fassung gelten die in Abs 2 genannten Bestimmungen nie, unabhängig vom Gehalt. -/
theorem alt_entgeltunabhaengig (b : Datum) (x : Bestimmung) (w w' : Wertung) (hf : fassung b = some .alt) :
    gilt b x w = gilt b x w' := by
  simp [gilt, hf]

/-! ## Beispiele an den Grenzen -/

example : fassung ⟨2010, 12, 31⟩ = none := by decide
example : fassung ⟨2011, 1, 1⟩ = some .alt := by decide
example : fassung ⟨2025, 8, 31⟩ = some .alt := by decide
example : fassung ⟨2025, 9, 1⟩ = some .neu := by decide

example : gastvertrag ⟨2026, 9, 1⟩ 5 false true .nein .offen = some .ja := by decide
example : gastvertrag ⟨2026, 9, 1⟩ 6 false true .nein .offen = some .nein := by decide
example : gastvertrag ⟨2026, 9, 1⟩ 6 false true .ja .offen = some .ja := by decide
example : gastvertrag ⟨2026, 9, 1⟩ 60 false true .ja .offen = some .ja := by decide
example : gastvertrag ⟨2026, 9, 1⟩ 61 false true .ja .ja = some .nein := by decide
example : gastvertrag ⟨2026, 9, 1⟩ 5 true true .ja .ja = some .nein := by decide
example : gastvertrag ⟨2024, 9, 1⟩ 5 true true .nein .offen = some .ja := by decide
example : gastvertrag ⟨2026, 9, 1⟩ 30 false false .offen .ja = some .ja := by decide
example : gastvertrag ⟨2024, 9, 1⟩ 30 false false .offen .ja = some .offen := by decide
example : gastvertrag ⟨2010, 9, 1⟩ 3 false true .ja .ja = none := by decide
example : gastvertrag ⟨2026, 9, 1⟩ 61 true true .ja .ja = some .nein := by decide

/-- Rundung entscheidet: 10,00 Euro Durchschnitt, drei Tage, Entgelt 1,15 Euro. -/
theorem uebersteigtDurchschnitt_rundung : uebersteigtDurchschnitt 115 1000 3 = some .offen := by decide
example : uebersteigtDurchschnitt 116 1000 3 = some .ja := by decide
example : uebersteigtDurchschnitt 114 1000 3 = some .nein := by decide
example : uebersteigtDurchschnitt 114 1000 0 = none := by decide

/-- Beispiel zu `ohne_ensemble_nur_an_der_grenze`: 3000 Euro an 1 Tag ergeben fiktiv 78 000 Euro, genau die Grenze. -/
example : fiktivMindestens 300000 1 7800000 = some .ja ∧ fiktivHoechstens 300000 1 7800000 = some .ja := by decide
example : fiktivSumme 300000 1 = 7800000 ∧ fiktivTag 300000 1 = 7800000 :=
  ohne_ensemble_nur_an_der_grenze 300000 1 7800000 (by decide) (by decide)
example : fiktivMindestens 300000 1 7800001 = some .nein := by decide
example : fiktivHoechstens 300000 1 7799999 = some .nein := by decide
/-- Beide Rundungswege: 100 Cent an 3 Tagen sind 858 oder 867 Cent. -/
example : fiktivTag 100 3 = 858 ∧ fiktivSumme 100 3 = 867 ∧ fiktivMindestens 100 3 860 = some .offen ∧
    fiktivHoechstens 100 3 860 = some .offen ∧ fiktivMindestens 100 0 860 = none ∧ fiktivHoechstens 100 0 860 = none := by
  decide

example : gilt ⟨2026, 9, 1⟩ .p9abs1bis4und6bis8 .ja = some .ja := by decide
example : gilt ⟨2026, 9, 1⟩ .p35abs3 .nein = some .nein := by decide
example : gilt ⟨2026, 9, 1⟩ .p9abs5 .ja = some .nein := by decide
example : gilt ⟨2026, 9, 1⟩ .p11 .nein = some .ja := by decide
example : gilt ⟨2024, 9, 1⟩ .p11 .ja = some .nein := by decide
example : gilt ⟨2024, 9, 1⟩ .p34abs2 .nein = some .nein := by decide
example : gilt ⟨2024, 1, 1⟩ .p34abs2 .nein = some .offen := by decide
example : gilt ⟨2026, 9, 1⟩ .p34abs2 .ja = some .nein := by decide
example : gilt ⟨2024, 9, 1⟩ .p9abs1bis4und6bis8 .ja = some .nein := by decide
example : gilt ⟨2010, 9, 1⟩ .p5 .ja = none := by decide
example : gilt ⟨2024, 1, 1⟩ .p34abs2 .nein = some .offen :=
  (alt_entgeltunabhaengig ⟨2024, 1, 1⟩ .p34abs2 .nein .ja (by decide)).trans (by decide)
example : gastvertrag ⟨2026, 9, 1⟩ 61 false true .ja .ja = some .nein :=
  ueber_60_kein_gast ⟨2026, 9, 1⟩ 61 false true .ja .ja .neu (by decide) (by decide)
example : gastvertrag ⟨2026, 9, 1⟩ 1 true true .ja .ja = some .nein :=
  monatsgehalt_kein_gast ⟨2026, 9, 1⟩ 1 true .ja .ja (by decide)

example : fortzahlungEndeGast ⟨2026, 3, 1⟩ ⟨2026, 2, 15⟩ = ⟨2026, 2, 15⟩ := by decide
example : fortzahlungEndeGast ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ = ⟨2026, 3, 1⟩ := by decide

end AustrianLawLean.TAG.Gastvertrag
