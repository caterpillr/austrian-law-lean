import AustrianLawLean.Grundlagen.Datum

/-!
# Fristen im Verwaltungsverfahren (§§ 32, 33 AVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. AVG § 32 (`NOR12063019`), § 33
(`NOR40254631`).

Zitate:
* **§ 32 Abs 1 AVG:** „Bei der Berechnung von Fristen, die nach Tagen bestimmt sind, wird der Tag nicht
  mitgerechnet, in den der Zeitpunkt oder das Ereignis fällt, wonach sich der Anfang der Frist richten
  soll.“
* **§ 32 Abs 2 AVG:** „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablauf
  desjenigen Tages der letzten Woche oder des letzten Monats, der durch seine Benennung oder Zahl dem
  Tag entspricht, an dem die Frist begonnen hat. Fehlt dieser Tag im letzten Monat, so endet die Frist
  mit Ablauf des letzten Tages dieses Monats.“
* **§ 33 Abs 1 AVG:** „Beginn und Lauf einer Frist werden durch Samstage, Sonntage oder gesetzliche
  Feiertage nicht behindert.“
* **§ 33 Abs 2 AVG:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag,
  Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als
  letzter Tag der Frist anzusehen.“
* **§ 33 Abs 3 AVG:** „In die Frist werden nicht eingerechnet: 1. die Tage von der Übergabe an einen
  Zustelldienst im Sinne des § 2 Z 7 ZustG zur Übermittlung an die Behörde bis zum Einlangen bei dieser
  (Postlauf); 2. die Zeit von der Versendung eines Anbringens im elektronischen Verkehr an die Behörde
  bis zum Einlangen bei dieser.“
* **§ 33 Abs 4 AVG:** „Durch Gesetz oder Verordnung festgesetzte Fristen können, wenn nicht
  ausdrücklich anderes bestimmt ist, nicht geändert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "AVG §33" --gericht Vwgh` (522 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2024/04/0322:** »Gemäß § 33 Abs. 3 AVG werden die Tage von der Übergabe an einen
  Zustelldienst zur Übermittlung an die Behörde bis zum Einlangen bei dieser (Postlauf) in die Frist
  nicht eingerechnet. Diese Bestimmung findet allerdings nur auf Fristen Anwendung, die
  verfahrensrechtlicher Natur sind […]« (ECLI:AT:VWGH:2025:RA2024040322.L01). Das Modell wendet den
  Postlauf deshalb nur auf verfahrensrechtliche Fristen an (der Aufrufer wählt).
* **VwGH Ra 2025/09/0091:** »Eine einmal abgelaufene Frist kann rechtens nicht verlängert
  werden« (ECLI:AT:VWGH:2026:RA2025090091.L02, zu § 33 Abs 4). Eine Fristverlängerung kennt das
  Modell nicht.
* **VwGH Fr 2025/20/0024:** Im Anwendungsbereich des VwGVG ist wegen § 17 VwGVG, sofern
  gesetzlich nicht anderes bestimmt ist, auf §§ 32 und 33 AVG abzustellen
  (ECLI:AT:VWGH:2026:FR2025200024.F03, dort zur Entscheidungsfrist des Verwaltungsgerichts). Dass das
  auch für die Beschwerdefrist gilt, ist die Anwendung dieses Satzes auf § 7 Abs 4 VwGVG, nicht sein
  Wortlaut.
* **VwGH Ra 2025/01/0014** (5. November 2026, ECLI:AT:VWGH:2026:RA2025010014.L19, Stammrechtssatz 98/01/0485, § 33 Abs 4 AVG, § 20 Abs 1 StbG 1985), im Wortlaut: »Der Nachweis muß binnen zwei Jahren erbracht werden.« »Es handelt sich um eine materiell-rechtliche Frist, diese kann daher nicht erstreckt werden.« Das ist ein
  Beispiel für die Einordnung, die im Modell der Aufrufer trifft (verfahrensrechtlich oder
  materiell-rechtlich); Fristverlängerung und Staatsbürgerschaftsfrist sind nicht modelliert.

## Befunde

* **Vier Wochen enden am gleichen Wochentag (`vier_wochen_gleicher_wochentag`).** Wer an einem
  Freitag zugestellt wird, hat bis zum Ablauf des Freitags vier Wochen später Zeit. Fällt dieser Tag auf
  einen freien Tag, rückt das Fristende auf den nächsten Tag, der keiner der in § 33 Abs 2 genannten
  Tage ist (`neujahr_verschiebt_fristende`, `samstag_wird_montag`).
* **Verschieben macht die Frist nie kürzer (`verschiebe_nie_frueher`).** Ein Werktag bleibt, wie er ist
  (`werktag_bleibt`).
* **Postlauf nie nachteilig (`postlauf_nie_nachteilig`):** Gilt als rechtzeitig, was binnen der Frist
  eingelangt ist, so auch das, was binnen der Frist dem Zustelldienst übergeben wurde.
* **Monatsende (`plusMonate`):** Fristbeginn am 31. Jänner plus ein Monat endet am 28. Februar
  (`monatsfrist_ende_klemmt`).

**Datum:** Der Datumstyp, die Tageszählung (`toTag`) und die Monatsrechnung (`plusMonate`, `plusJahre`) liegen
im Kalendermodul `Grundlagen/Datum.lean`; dieses Modul leitet sie weiter und hält die Rechtsfolgen aus
§§ 32, 33 AVG (Wochentag, Kalender mit Feiertagen, Verschiebung).

**Annahmen:** Zeiten sind ganze Tage (Tag 0 ist der 1. Jänner 2000); Fristen laufen bis zum Ablauf des
Endtags. Welche Tage gesetzliche Feiertage sind, einschließlich Karfreitag und 24. Dezember, liefert
der Aufrufer als Liste (`Kalender.freieTage`); die Beispiele verwenden die Feiertage der Jahre 2026
und 2027 (Ostern: 5. April 2026 und 28. März 2027).

## Nicht modelliert

* Das Feiertagsruhegesetz selbst und der Karfreitag als bewegliches Datum (Ostern wird nicht
  berechnet), Stunden und Uhrzeiten, Fristverlängerung durch die Behörde (§ 33 Abs 4), Fristen, die nach
  Stunden bestimmt sind, die elektronische Einbringung (§ 33 Abs 3 Z 2).
* Ob eine Frist verfahrensrechtlich oder materiell-rechtlich ist, entscheidet der Aufrufer (VwGH
  Ra 2022/04/0026, Rechtssätze L11 und L12: im Zweifel verfahrensrechtlich).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 33 AVG (Fristberechnung, Wochenende/Feiertag, Postlauf), VwGH Ra 2024/04/0322 | `vier_wochen_gleicher_wochentag`, `samstag_wird_montag`, `verschiebe_nie_frueher`, `neujahr_verschiebt_fristende`, `postlauf_nie_nachteilig`

namespace AustrianLawLean.AVG.Fristen

/-- Ein Kalendertag als Zählung ab dem 1. Jänner 1600 (Tag 0, ein Samstag). -/
abbrev Tag := Nat

/-- Ein Kalenderdatum: der gemeinsame Datumstyp `Grundlagen.Datum` (Jahr ab 1600 für die Tageszählung). -/
abbrev Datum := Grundlagen.Datum

/-- Gregorianisches Schaltjahr (Weiterleitung an `Grundlagen.Datum.schaltjahr`). -/
abbrev istSchaltjahr (j : Nat) : Bool := Grundlagen.Datum.schaltjahr j

/-- Länge des Monats `m` im Jahr `j` in Tagen (Weiterleitung an `Grundlagen.Datum.tageImMonat`). -/
abbrev tageImMonat (j m : Nat) : Nat := Grundlagen.Datum.tageImMonat j m

/-- Länge des Jahres `j` in Tagen. -/
def tageImJahr (j : Nat) : Nat := if istSchaltjahr j then 366 else 365

/-- Tageszahl ab dem 1. Jänner 1600 (Weiterleitung an `Grundlagen.Datum.toTag`, geschlossene Formel). -/
abbrev Datum.toTag (d : Datum) : Tag := Grundlagen.Datum.toTag d

/-- Das Datum zur Tageszahl `t` (Umkehrung von `toTag`, Weiterleitung an `Grundlagen.Datum.ofTag`). -/
abbrev Datum.ofTag (t : Tag) : Datum := Grundlagen.Datum.ofTag t

/-- Kurzform: Tageszahl des Datums `tt.mm.jjjj`. -/
def tagNr (j m t : Nat) : Tag := Datum.toTag ⟨j, m, t⟩

/-- § 32 Abs 2 AVG für Monate: Ende der nach `n` Monaten bestimmten Frist, die an `d` begonnen hat.
    Fehlt der Tag im letzten Monat, endet die Frist am letzten Tag dieses Monats
    (`Grundlagen.Datum.plusMonate`). -/
abbrev plusMonate (d : Datum) (n : Nat) : Datum := Grundlagen.Datum.plusMonate d n

/-- § 32 Abs 2 AVG für Jahre (`Grundlagen.Datum.plusJahre`). -/
abbrev plusJahre (d : Datum) (n : Nat) : Datum := Grundlagen.Datum.plusJahre d n

/-- Wochentag als Zahl: 0 Montag bis 6 Sonntag (Tag 0, der 1. Jänner 2000, war ein Samstag). -/
def wtNr (t : Tag) : Nat := (t + 5) % 7

/-- Der Kalender: die Tage, die zusätzlich zu Samstag und Sonntag nach § 33 Abs 2 AVG frei sind
    (gesetzliche Feiertage, Karfreitag, 24. Dezember). Parameter des Aufrufers. -/
structure Kalender where
  /-- Gesetzliche Feiertage, Karfreitage und 24. Dezember als Tageszahlen. -/
  freieTage : List Tag := []
  /-- Davon die Tage, die keine gesetzlichen Feiertage sind (Karfreitag, 24. Dezember): sie sind nach
      § 33 Abs 2 AVG frei, aber sonst Werktage (siehe `werktagMoSa`). -/
  keineFeiertage : List Tag := []
  deriving Repr

/-- § 33 Abs 2 AVG: Samstag, Sonntag oder ein freier Tag der Liste. -/
def frei (k : Kalender) (t : Tag) : Bool := decide (5 ≤ wtNr t) || k.freieTage.contains t

/-- Kein freier Tag im Sinn des § 33 Abs 2 AVG (Montag bis Freitag, nicht in der Liste). -/
def werktagMoFr (k : Kalender) (t : Tag) : Bool := !frei k t

/-- Werktag im Sinn des § 26 Abs 2 ZustG nach der Lesart, dass der Samstag ein Werktag ist: jeder Tag außer
    Sonntag und gesetzlichen Feiertagen (Karfreitag und 24. Dezember sind, wenn sie keine Sonntage sind,
    Werktage). Die Lesart folgt dem Review vom 4. Dezember 2026 (stRsp); eine Rechtsprechungsstelle dazu
    wurde im RIS nicht gefunden (Anwendung, nicht geprüft). -/
def werktagMoSa (k : Kalender) (t : Tag) : Bool :=
  decide (wtNr t ≠ 6) && (!k.freieTage.contains t || k.keineFeiertage.contains t)

/-- § 33 Abs 2 AVG: Ende einer Frist, wenn der rechnerische Endtag `t` frei ist: der nächste Tag, der
    keiner der genannten Tage ist. Die Zahl `n` ist nur eine obere Grenze für die Zahl der
    aufeinanderfolgenden freien Tage (aus Gründen der Termination). -/
def verschiebe (k : Kalender) : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if frei k t then verschiebe k n (t + 1) else t

/-- Obergrenze der Verschiebung in Tagen: mehr als eine Woche aufeinanderfolgender freier Tage gibt es
    nicht. -/
def maxVerschiebung : Nat := 14

/-- § 32 Abs 1 AVG: Eine nach `n` Tagen bestimmte Frist, deren Ereignis am Tag `t` liegt, endet rechnerisch
    am Tag `t + n` (der Tag des Ereignisses wird nicht mitgerechnet). Danach gilt § 33 Abs 2 AVG. -/
def fristEndeTage (k : Kalender) (ereignis : Tag) (n : Nat) : Tag :=
  verschiebe k maxVerschiebung (ereignis + n)

/-- § 32 Abs 2 AVG für Wochen: endet am gleichen Wochentag, `n` Wochen später; danach § 33 Abs 2. -/
def fristEndeWochen (k : Kalender) (beginn : Tag) (n : Nat) : Tag :=
  verschiebe k maxVerschiebung (beginn + 7 * n)

/-- § 32 Abs 2 AVG für Monate, danach § 33 Abs 2. -/
def fristEndeMonate (k : Kalender) (beginn : Datum) (n : Nat) : Tag :=
  verschiebe k maxVerschiebung (plusMonate beginn n).toTag

/-- § 33 Abs 3 Z 1 AVG: Eine verfahrensrechtliche Frist ist gewahrt, wenn das Anbringen spätestens am
    Endtag dem Zustelldienst übergeben wurde (der Postlauf zählt nicht). -/
def rechtzeitigMitPostlauf (ende uebergabe : Tag) : Bool := decide (uebergabe ≤ ende)

/-- Ohne Postlaufregel (etwa bei einer materiell-rechtlichen Frist oder bei Übergabe an einen Dritten, der
    kein Zustelldienst ist) zählt das Einlangen. -/
def rechtzeitigOhnePostlauf (ende einlangen : Tag) : Bool := decide (einlangen ≤ ende)

/-- Die Feiertage der Jahre 2026 und 2027 als Beispielkalender (Neujahr, Heilige Drei Könige,
    Karfreitag, Ostermontag, Staatsfeiertag, Christi Himmelfahrt, Pfingstmontag, Fronleichnam,
    Mariä Himmelfahrt, Nationalfeiertag, Allerheiligen, Mariä Empfängnis, 24., 25. und 26. Dezember;
    2026 fiel Ostern auf den 5. April, 2027 auf den 28. März; Karfreitag 3. April 2026 und 26. März
    2027). Berechnet aus dem Osterdatum, nicht aus dem Feiertagsruhegesetz geprüft. -/
def kalender2026 : Kalender where
  keineFeiertage := [tagNr 2026 4 3, tagNr 2026 12 24, tagNr 2027 3 26, tagNr 2027 12 24]
  freieTage :=
    [ tagNr 2026 1 1, tagNr 2026 1 6, tagNr 2026 4 3, tagNr 2026 4 6, tagNr 2026 5 1,
      tagNr 2026 5 14, tagNr 2026 5 25, tagNr 2026 6 4, tagNr 2026 8 15, tagNr 2026 10 26,
      tagNr 2026 11 1, tagNr 2026 12 8, tagNr 2026 12 24, tagNr 2026 12 25, tagNr 2026 12 26,
      tagNr 2027 1 1, tagNr 2027 1 6, tagNr 2027 3 26, tagNr 2027 3 29, tagNr 2027 5 1,
      tagNr 2027 5 6, tagNr 2027 5 17, tagNr 2027 5 27, tagNr 2027 8 15, tagNr 2027 10 26,
      tagNr 2027 11 1, tagNr 2027 12 8, tagNr 2027 12 24, tagNr 2027 12 25, tagNr 2027 12 26 ]

/-- Beispiele: Der 4. Dezember 2026 war ein Freitag (Wochentag 4), der 1. Jänner 2027 ebenfalls; der
    8. Dezember 2026 (Dienstag) ist ein Feiertag. -/
example :
    wtNr (tagNr 2026 12 4) = 4 ∧ wtNr (tagNr 2027 1 1) = 4 ∧
    frei kalender2026 (tagNr 2026 12 8) = true ∧ frei kalender2026 (tagNr 2026 12 7) = false ∧
    frei kalender2026 (tagNr 2026 12 5) = true := by
  decide

/-- Befund: Vier Wochen enden am gleichen Wochentag, an dem die Frist begonnen hat. -/
theorem vier_wochen_gleicher_wochentag (t : Tag) : wtNr (t + 7 * 4) = wtNr t := by
  unfold wtNr
  omega

/-- Ein Werktag als rechnerischer Endtag bleibt Endtag. -/
theorem werktag_bleibt (k : Kalender) (n : Nat) (t : Tag) (h : frei k t = false) :
    verschiebe k (n + 1) t = t := by
  simp [verschiebe, h]

/-- Befund: Das Verschieben nach § 33 Abs 2 AVG macht die Frist nie kürzer. -/
theorem verschiebe_nie_frueher (k : Kalender) : ∀ (n t : Nat), t ≤ verschiebe k n t := by
  intro n
  induction n with
  | zero => intro t; simp [verschiebe]
  | succ n ih =>
    intro t
    by_cases h : frei k t = true
    · have := ih (t + 1)
      simp only [verschiebe, h, ite_true]
      omega
    · simp [verschiebe, h]

/-- Befund: Fällt das rechnerische Fristende auf einen Samstag und ist der Montag nicht frei, so ist
    der Montag der letzte Tag der Frist. -/
theorem samstag_wird_montag (k : Kalender) (n t : Nat) (hSa : wtNr t = 5)
    (hMo : frei k (t + 2) = false) : verschiebe k (n + 3) t = t + 2 := by
  have h0 : frei k t = true := by simp [frei, hSa]
  have h1 : wtNr (t + 1) = 6 := by unfold wtNr at *; omega
  have h1' : frei k (t + 1) = true := by simp [frei, h1]
  simp [verschiebe, h0, h1', hMo]

/-- Befund: Beschwerdefrist über den Jahreswechsel: Zustellung am Freitag 4. Dezember 2026, vier Wochen
    später der Freitag 1. Jänner 2027 (Neujahr, Samstag, Sonntag): das Fristende ist Montag der
    4. Jänner 2027. Fällt das rechnerische Ende auf einen Werktag, bleibt es. -/
theorem neujahr_verschiebt_fristende :
    fristEndeWochen kalender2026 (tagNr 2026 12 4) 4 = tagNr 2027 1 4 ∧
    fristEndeWochen kalender2026 (tagNr 2026 12 11) 4 = tagNr 2027 1 8 ∧
    fristEndeWochen kalender2026 (tagNr 2026 12 18) 2 = tagNr 2027 1 4 := by
  decide

/-- Befund: Die Frist am 31. Jänner plus ein Monat endet am 28. Februar (Nicht-Schaltjahr) bzw. am
    29. Februar (Schaltjahr 2028), und ein Jahr nach dem 29. Februar 2028 endet am 28. Februar 2029. -/
theorem monatsfrist_ende_klemmt :
    plusMonate ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 28⟩ ∧
    plusMonate ⟨2028, 1, 31⟩ 1 = ⟨2028, 2, 29⟩ ∧
    plusJahre ⟨2028, 2, 29⟩ 1 = ⟨2029, 2, 28⟩ ∧
    plusMonate ⟨2026, 12, 4⟩ 6 = ⟨2027, 6, 4⟩ := by
  decide

/-- Eine nach Tagen bestimmte Frist: Ereignis Freitag 4. Dezember 2026, zehn Tage: rechnerisch
    Montag 14. Dezember. -/
example : fristEndeTage kalender2026 (tagNr 2026 12 4) 10 = tagNr 2026 12 14 := by decide

/-- Befund: Der Postlauf ist nie nachteilig: Was binnen der Frist eingelangt ist, ist auch binnen der
    Frist übergeben worden (die Übergabe liegt nie nach dem Einlangen). -/
theorem postlauf_nie_nachteilig (ende uebergabe einlangen : Tag) (h : uebergabe ≤ einlangen)
    (h2 : rechtzeitigOhnePostlauf ende einlangen = true) :
    rechtzeitigMitPostlauf ende uebergabe = true := by
  have h3 : einlangen ≤ ende := of_decide_eq_true h2
  exact decide_eq_true (Nat.le_trans h h3)

/-- Nicht-Leerheit und Gegenrichtung: Am Fristende (4. Jänner 2027) zur Post gegeben, am 6. Jänner
    eingelangt: mit Postlaufregel rechtzeitig, ohne sie verspätet. -/
example :
    rechtzeitigMitPostlauf (tagNr 2027 1 4) (tagNr 2027 1 4) = true ∧
    rechtzeitigOhnePostlauf (tagNr 2027 1 4) (tagNr 2027 1 6) = false := by
  decide

end AustrianLawLean.AVG.Fristen
