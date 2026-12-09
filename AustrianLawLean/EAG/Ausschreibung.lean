import AustrianLawLean.Grundlagen.Datum

/-!
# Ausschreibung der Marktprämie: Sicherheit, Pönale, Inbetriebnahmefrist (§§ 22, 27, 28, 34 EAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021, zuletzt geändert
durch BGBl. I Nr. 47/2026, Gesetzesnummer 20011619): § 22 (`NOR40242320`), § 27 (`NOR40236679`), § 28 (`NOR40236680`), § 34
(`NOR40247593`, seit 1. November 2022). Für diese Bestimmungen ist im RIS keine spätere Fassung kundgemacht (Abfrage der Liste mit
`--datum 2027-01-01` und `--datum 2030-01-01`: dieselben Dokumentnummern).

Zitate:
* **§ 22 Abs 1 EAG:** „Überschreitet die Gebotsmenge eines Gebotes 100 kW, müssen Bieter bei der EAG-Förderabwicklungsstelle eine
  Sicherheitsleistung erlegen, durch die die Zahlung von Pönalen gemäß § 28 gesichert wird.“
* **§ 22 Abs 2 EAG:** „Die Sicherheitsleistung gemäß Abs. 1 unterteilt sich in 1. eine Erstsicherheit, die bei Gebotsabgabe zu
  entrichten ist, und 2. eine Zweitsicherheit, die im Fall eines Zuschlags spätestens am zehnten Werktag nach der öffentlichen
  Bekanntgabe des Zuschlags zusätzlich zu der Erstsicherheit zu entrichten ist.“
* **§ 27 Abs 1 EAG:** „Ein Zuschlag erlischt, wenn 1. die Zweitsicherheit gemäß § 22 Abs. 2 Z 2 nicht rechtzeitig oder vollständig
  entrichtet wurde; 2. die Anlage nicht innerhalb der jeweils geltenden Frist in Betrieb genommen wurde, wobei die Inbetriebnahme der
  EAG-Förderabwicklungsstelle durch eine Bestätigung des Netzbetreibers nachzuweisen ist; 3. sich nachträglich herausstellt, dass das
  Gebot gemäß § 24 Abs. 1 Z 8 vom Zuschlagsverfahren auszuschließen gewesen wäre oder 4. sich nachträglich herausstellt, dass der Bieter
  gemäß § 25 Abs. 1 vom Zuschlagsverfahren auszuschließen gewesen wäre.“
* **§ 27 Abs 2 EAG:** „Das mit dem Erlöschen freiwerdende Ausschreibungsvolumen ist dem jeweiligen Ausschreibungsvolumen des
  nächstfolgenden Kalenderjahres zuzuschlagen.“
* **§ 28 Abs 1 EAG:** „Überschreitet die Gebotsmenge eines Gebotes 100 kW, müssen Bieter an die EAG-Förderabwicklungsstelle eine Pönale
  zahlen 1. in der Höhe der zu erlegenden Erstsicherheit, wenn der Zuschlag gemäß § 27 Abs. 1 Z 1 erlischt; 2. in der vollen Höhe der zu
  erlegenden Sicherheit, wenn der Zuschlag gemäß § 27 Abs. 1 Z 2 bis 4 erlischt.“
* **§ 28 Abs 2 EAG:** „Überschreitet die Gebotsmenge eines Gebotes 100 kW nicht, müssen Bieter an die EAG-Förderabwicklungsstelle eine
  Pönale in der Höhe der Gebotsmenge multipliziert mit 50 Euro pro kW bzw. kW peak zahlen, wenn der Zuschlag gemäß § 27 Abs. 1 Z 2 bis 4
  erlischt.“
* **§ 34 Abs 1 EAG:** „Die Frist zur Inbetriebnahme beträgt 1. bei Photovoltaikanlagen mit einer Engpassleistung bis 100 kW peak und
  Erweiterungen von Photovoltaikanlagen um eine Engpassleistung von bis zu 100 kW peak sechs Monate, 2. bei Photovoltaikanlagen mit
  einer Engpassleistung von mehr als 100 kW peak und Erweiterungen von Photovoltaikanlagen um eine Engpassleistung von mehr als 100 kW
  peak zwölf Monate ab Veröffentlichung des Zuschlags auf der Internetseite der EAG-Förderabwicklungsstelle.“
* **§ 34 Abs 2 EAG:** „Die Frist gemäß Abs. 1 Z 1 kann von der EAG-Förderabwicklungsstelle zweimal um bis zu neun Monate, die Frist
  gemäß Abs. 1 Z 2 einmal um bis zu zwölf Monate verlängert werden, wenn der Bieter glaubhaft darlegt, dass die Ursachen für die
  nicht-fristgerechte Inbetriebnahme nicht in seinem Einflussbereich liegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAG §28"` und `"EAG §11"` (Justiz, Verwaltungsgerichtshof, Bundesverwaltungsgericht): kein Treffer. Keine
Rechtsprechung zur Ausschreibung nach dem EAG; alles folgt dem Wortlaut.

## Befunde

* **Eine kleine Gebotsmenge zahlt eine feste Pönale, eine große die Sicherheit (`klein_poenale_nur_gebotsmenge`,
  `gross_poenale_bei_zweitsicherheit_klein`):** Bis einschließlich 100 kW beträgt die Pönale 50 Euro je kW (5 Cent je Watt) der
  Gebotsmenge, und nur wenn der Zuschlag aus den Gründen der Z 2 bis 4 erlischt; erlischt er, weil die Zweitsicherheit fehlt, zahlt der
  kleine Bieter nichts (er braucht keine Sicherheit). Über 100 kW ist die Pönale die Erstsicherheit (Z 1) oder die volle Sicherheit
  (Erst- plus Zweitsicherheit, Z 2 bis 4).
* **Wer die Zweitsicherheit schuldig bleibt, zahlt nie mehr als wer die Anlage nicht baut (`poenale_zweitsicherheit_hoechstens_voll`):**
  Bei einem Gebot über 100 kW ist die Pönale für die fehlende Zweitsicherheit (Erstsicherheit) nie größer als die Pönale für Z 2 bis 4
  (Erstsicherheit plus Zweitsicherheit).
* **Gesamtdauer der Inbetriebnahmefrist höchstens 24 Monate, in beiden Größenklassen (`gesamtfrist_hoechstens_24_monate`):** Bei
  Photovoltaikanlagen bis 100 kW peak beträgt die Frist sechs Monate und kann zweimal um bis zu neun Monate verlängert werden (6 + 18 =
  24), bei größeren zwölf Monate und einmal um bis zu zwölf Monate (12 + 12 = 24).
* **Fünf Cent je Watt, 100 kW sind die Grenze (`gebot_100kw_klein`):** Ein Gebot mit genau 100 kW „überschreitet“ 100 kW nicht und gilt
  als kleines Gebot; mit 100,001 kW ist es ein großes Gebot mit Sicherheit.

**Annahmen:** (1) Gebotsmengen in Watt (kW sind Tausendstel; 50 Euro je kW gleich 5 Cent je Watt, ganzzahlig). (2) Die Höhe der Erst- und der
Zweitsicherheit steht nicht in den §§ 22, 28 (sie hängt von der Technologie und der Verordnung ab, für Photovoltaik § 32 EAG, nicht
gelesen) und ist Parameter. (3) „Werktag“ definiert der Gesetzestext nicht; die Funktion `werktagNach` nimmt vom Aufrufer die Angabe,
welche Tage Werktage sind (Samstage und Feiertage sind im Verwaltungsrecht üblicherweise keine, hier Parameter). Der zehnte Werktag „nach
der öffentlichen Bekanntgabe“ ist der zehnte Werktag, der nach dem Bekanntgabetag liegt (der Bekanntgabetag zählt nicht). (4) Das
Ende der Monatsfrist des § 34 Abs 1 (ab Veröffentlichung des Zuschlags) liegt am Tag desselben Datums im Zielmonat (Klemmregel am
Monatsende, `Grundlagen.Datum.plusMonate`; das folgt § 902 Abs 2 ABGB (NOR12018626) für eine nach Monaten bestimmte Frist, deren Lauf mit der
Veröffentlichung beginnt, falls das EAG nichts anderes festsetzt; das EAG selbst sagt es nicht; keine Verschiebung wegen eines Sonn- oder Feiertags).
Die Verlängerung „um bis zu“ ist ein Parameter: der Aufrufer gibt die gewährten Monate an.

## Nicht modelliert

* Die Zahl der Gebote, das Zuschlagsverfahren und der Ausschluss von Geboten und Bietern (§§ 20, 21, 23 bis 26 EAG, nicht gelesen), der
  Ausschluss nach § 24 Abs 1 Z 8 und § 25 Abs 1 als Wahrheitswert im Erlöschensgrund.
* Die Ausschreibungsvolumina und Gebotstermine (Verordnung nach § 31 EAG; für 2026 § 17a EAG), die Rückgabe der Sicherheit (§ 29), die
  Fristen der Biomasse und der Windkraft (§§ 39, 44, 44f EAG) und die Höhe der Sicherheit nach §§ 32, 37, 42, 44c EAG.
* Dass das freiwerdende Ausschreibungsvolumen dem nächsten Kalenderjahr zugeschlagen wird (§ 27 Abs 2: Rechengröße ohne Parameter).
* Die Verwahrung der Sicherheit, ihre Verzinsung (§ 22 Abs 4: keine) und der Abruf einer Bankgarantie (§ 28 Abs 3 und 4).
* Der Nachweis der Inbetriebnahme durch Bestätigung des Netzbetreibers (§ 27 Abs 1 Z 2) und der Begriff der Ursachen im Einflussbereich
  des Bieters (§ 34 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAG.Ausschreibung

open AustrianLawLean.Grundlagen

/-! ## Sicherheit und Pönale (§§ 22, 27, 28) -/

/-- § 22 Abs 1 und § 28 Abs 1: Die Gebotsmenge „überschreitet“ 100 kW (100 000 W), wenn sie größer als 100 kW ist. -/
def grossesGebot (gebotsmengeW : Nat) : Bool := decide (100000 < gebotsmengeW)

/-- Die Gründe, aus denen ein Zuschlag erlischt (§ 27 Abs 1 Z 1 bis 4). -/
inductive Erloeschen where
  /-- Z 1: Die Zweitsicherheit wurde nicht rechtzeitig oder nicht vollständig entrichtet. -/
  | zweitsicherheit
  /-- Z 2: Die Anlage wurde nicht innerhalb der geltenden Frist in Betrieb genommen. -/
  | inbetriebnahmefrist
  /-- Z 3: Das Gebot wäre nach § 24 Abs 1 Z 8 auszuschließen gewesen. -/
  | gebotAuszuschliessen
  /-- Z 4: Der Bieter wäre nach § 25 Abs 1 auszuschließen gewesen. -/
  | bieterAuszuschliessen
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2: Die Pönale in Cent. Bei einem Gebot über 100 kW (Abs 1) die Erstsicherheit, wenn die Zweitsicherheit fehlt (Z 1),
    die volle Sicherheit (Erst- plus Zweitsicherheit) in den übrigen Fällen (Z 2); bei einem Gebot bis 100 kW (Abs 2) 50 Euro je kW,
    das sind 5 Cent je Watt, wenn der Zuschlag aus Z 2 bis 4 des § 27 erlischt, und sonst keine. -/
def poenaleCent (gebotsmengeW : Nat) (grund : Erloeschen) (erstsicherheitCent zweitsicherheitCent : Nat) : Nat :=
  if grossesGebot gebotsmengeW then
    match grund with
    | .zweitsicherheit => erstsicherheitCent
    | _ => erstsicherheitCent + zweitsicherheitCent
  else
    match grund with
    | .zweitsicherheit => 0
    | _ => 5 * gebotsmengeW

/-- Bis einschließlich 100 kW hängt die Pönale nicht von der Höhe der Sicherheit ab: 5 Cent je Watt, außer bei fehlender
    Zweitsicherheit. -/
theorem klein_poenale_nur_gebotsmenge (w : Nat) (g : Erloeschen) (e z e' z' : Nat) (h : w ≤ 100000) :
    poenaleCent w g e z = poenaleCent w g e' z' := by
  have h1 : grossesGebot w = false := by simp [grossesGebot]; omega
  cases g <;> simp [poenaleCent, h1]

/-- Über 100 kW: Bei fehlender Zweitsicherheit ist die Pönale die Erstsicherheit. (ausgewiesen: entfaltet die Definition) -/
theorem gross_poenale_bei_zweitsicherheit_klein (w : Nat) (e z : Nat) (h : 100000 < w) :
    poenaleCent w .zweitsicherheit e z = e := by
  have h1 : grossesGebot w = true := by simp [grossesGebot, h]
  simp [poenaleCent, h1]

/-- Bei einem Gebot über 100 kW ist die Pönale für die fehlende Zweitsicherheit nie größer als die Pönale für die übrigen Gründe. -/
theorem poenale_zweitsicherheit_hoechstens_voll (w e z : Nat) (g : Erloeschen) (h : 100000 < w) :
    poenaleCent w .zweitsicherheit e z ≤ poenaleCent w g e z := by
  have h1 : grossesGebot w = true := by simp [grossesGebot, h]
  cases g <;> simp [poenaleCent, h1]

/-- Die Pönale eines kleinen Gebots wächst mit der Gebotsmenge. -/
theorem klein_poenale_monoton (w v : Nat) (g : Erloeschen) (e z : Nat) (hw : w ≤ v) (hv : v ≤ 100000) :
    poenaleCent w g e z ≤ poenaleCent v g e z := by
  have h1 : grossesGebot w = false := by simp [grossesGebot]; omega
  have h2 : grossesGebot v = false := by simp [grossesGebot]; omega
  cases g <;> simp [poenaleCent, h1, h2] <;> omega

/-- Genau 100 kW sind noch ein kleines Gebot (die Gebotsmenge „überschreitet“ 100 kW nicht). -/
theorem gebot_100kw_klein : grossesGebot 100000 = false ∧ grossesGebot 100001 = true := by decide

/-- Der Tag, der als Werktag zählt, nach `d`: Der `n`-te Werktag nach dem Tag `d` (der Tag `d` selbst zählt nicht). `istWerktag`
    sagt dem Modell, welche Tage Werktage sind; `fuel` begrenzt die Suche. -/
def naechsterWerktag (istWerktag : Datum → Bool) (d : Datum) : Nat → Datum
  | 0 => d
  | fuel + 1 => if istWerktag d then d else naechsterWerktag istWerktag d.folgetag fuel

/-- Der `n`-te Werktag nach `d`. -/
def werktagNach (istWerktag : Datum → Bool) (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => werktagNach istWerktag (naechsterWerktag istWerktag d.folgetag 14) n

/-- § 22 Abs 2 Z 2: Spätester Tag für die Zweitsicherheit, der zehnte Werktag nach der öffentlichen Bekanntgabe des Zuschlags. -/
def zweitsicherheitBis (istWerktag : Datum → Bool) (bekanntgabe : Datum) : Datum := werktagNach istWerktag bekanntgabe 10

/-! ## Frist zur Inbetriebnahme (§ 34) -/

/-- § 34 Abs 1: Die Frist beträgt sechs Monate bei einer Photovoltaikanlage bis 100 kW peak (oder einer Erweiterung um bis zu 100 kW peak)
    und zwölf Monate bei einer größeren, ab der Veröffentlichung des Zuschlags. Leistung in W peak. -/
def fristMonate (leistungW : Nat) : Nat := if leistungW ≤ 100000 then 6 else 12

/-- § 34 Abs 2: Höchstzahl der Verlängerungen mal Höchstdauer in Monaten: bei der kleinen Anlage zweimal um bis zu neun Monate, bei der
    großen einmal um bis zu zwölf Monate. -/
def hoechsteVerlaengerungMonate (leistungW : Nat) : Nat := if leistungW ≤ 100000 then 2 * 9 else 12

/-- Die höchste Gesamtdauer der Frist in Monaten. -/
def hoechsteGesamtfristMonate (leistungW : Nat) : Nat := fristMonate leistungW + hoechsteVerlaengerungMonate leistungW

/-- Beide Größenklassen haben dieselbe Höchstdauer von 24 Monaten. -/
theorem gesamtfrist_hoechstens_24_monate (w : Nat) : hoechsteGesamtfristMonate w = 24 := by
  unfold hoechsteGesamtfristMonate fristMonate hoechsteVerlaengerungMonate
  split <;> rfl

/-- Letzter Tag der Inbetriebnahme: Veröffentlichung des Zuschlags plus Frist plus gewährte Verlängerungsmonate (Monatsrechnung mit
    Klemmregel, Modellannahme siehe Dateikopf). Die Verlängerung ist auf die Höchstdauer begrenzt (`min`). -/
def fristende (leistungW : Nat) (veroeffentlicht : Datum) (verlaengerungMonate : Nat) : Datum :=
  veroeffentlicht.plusMonate (fristMonate leistungW + min verlaengerungMonate (hoechsteVerlaengerungMonate leistungW))

/-- Die Frist samt Verlängerung beträgt nie mehr als 24 Monate, auch wenn der Aufrufer mehr Verlängerungsmonate angibt. -/
theorem gesamtfrist_begrenzt (w v : Nat) : fristMonate w + min v (hoechsteVerlaengerungMonate w) ≤ 24 := by
  have := gesamtfrist_hoechstens_24_monate w
  unfold hoechsteGesamtfristMonate at this
  omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Pönalen: Gebot 50 kW (50 000 W) und fehlende Inbetriebnahme: 250 000 Cent (2 500 Euro); fehlende Zweitsicherheit: nichts (er braucht
    keine); Gebot 500 kW mit Erstsicherheit 10 000 und Zweitsicherheit 30 000 Cent: bei fehlender Zweitsicherheit 10 000, bei fehlender
    Inbetriebnahme 40 000 Cent. -/
theorem beispiel_poenale :
    poenaleCent 50000 .inbetriebnahmefrist 0 0 = 250000 ∧ poenaleCent 50000 .zweitsicherheit 0 0 = 0 ∧
    poenaleCent 500000 .zweitsicherheit 10000 30000 = 10000 ∧
    poenaleCent 500000 .inbetriebnahmefrist 10000 30000 = 40000 ∧
    poenaleCent 500000 .gebotAuszuschliessen 10000 30000 = 40000 ∧
    poenaleCent 100000 .bieterAuszuschliessen 10000 30000 = 500000 := by
  decide

/-- Ein Beispiel, das die Annahmen von `poenale_zweitsicherheit_hoechstens_voll` erfüllt: 500 kW. -/
example : 100000 < 500000 ∧ poenaleCent 500000 .zweitsicherheit 10000 30000 ≤ poenaleCent 500000 .inbetriebnahmefrist 10000 30000 := by
  decide

/-- Ein Werktagskalender für das Beispiel: Montag bis Freitag, außer der Mittwoch, 23. Dezember 2026, dem als Feiertag gedachten
    Beispielstag (kein gesetzlicher Feiertag; nur zur Vorführung der Parameter). Wochentag 0 bis 4 sind Montag bis Freitag. -/
def werktagBeispiel (d : Datum) : Bool := decide (d.wochentag < 5) && !(d == ⟨2026, 12, 23⟩)

set_option maxRecDepth 16384 in
/-- Zuschlag am Montag, dem 14. Dezember 2026: der zehnte Werktag danach ist der Dienstag, der 29. Dezember 2026 (ohne den 23. Dezember
    wäre es der Montag, der 28. Dezember). -/
example : zweitsicherheitBis werktagBeispiel ⟨2026, 12, 14⟩ = ⟨2026, 12, 29⟩ ∧
    zweitsicherheitBis (fun d => decide (d.wochentag < 5)) ⟨2026, 12, 14⟩ = ⟨2026, 12, 28⟩ := by
  decide

set_option maxRecDepth 16384 in
/-- Fristen: 90 kW peak (sechs Monate) und 150 kW peak (zwölf Monate) bei Veröffentlichung am 31. August 2026; die Verlängerung wird auf die
    Höchstdauer begrenzt. -/
example : fristMonate 90000 = 6 ∧ fristMonate 100000 = 6 ∧ fristMonate 100001 = 12 ∧
    fristende 90000 ⟨2026, 8, 31⟩ 0 = ⟨2027, 2, 28⟩ ∧
    fristende 90000 ⟨2026, 8, 31⟩ 18 = ⟨2028, 8, 31⟩ ∧
    fristende 90000 ⟨2026, 8, 31⟩ 30 = ⟨2028, 8, 31⟩ ∧
    fristende 150000 ⟨2026, 8, 31⟩ 12 = ⟨2028, 8, 31⟩ := by
  decide

end AustrianLawLean.EAG.Ausschreibung
