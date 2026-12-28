import AustrianLawLean.KtnGHG.Voranschlag

/-!
# Kärntner Gemeindehaushaltsgesetz: Liquidität, Darlehen aus Reserven und Gemeindekasse

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Gemeindehaushaltsgesetz (K-GHG), Gesetzesnummer 20000355, Fassung vom 27. Dezember 2026, CC BY 4.0:

* **§ 36 Abs 3 und 5** (`LKT40018401`): „Der Bargeldbestand darf den Betrag nicht überschreiten, auf den Versicherungen
  abgeschlossen worden sind.“ Vermengung mit Privatgeldern ist unzulässig.
* **§ 37** (`LKT40018402`, seit 18. November 2023; davor `LKT40013275`): „Das Gesamtausmaß der Inanspruchnahme der
  Kontokorrentrahmen darf 50 Prozent der Summe des Abschnittes 92“ (ebenda) „des zweitvorangegangen Finanzjahres nicht
  übersteigen.“ Davor „33 Prozent“. Abs 3: nur, „wenn der Bedarf nicht aus Mitteln der zur rechtzeitigen Leistung von
  Auszahlungen bestimmten Zahlungsmittelreserven – ausgenommen Zahlungsmittelreserven gemäß § 38 Abs. 2 – gedeckt werden kann“;
  Abs 4: „nur für das laufende Finanzjahr“.
* **§ 38 Abs 3** (`LKT40018403`): Der Gemeinderat darf die Zweckwidmung einer Reserve ändern, wenn sie nicht mehr benötigt wird;
  „Dies gilt nicht für Betriebe mit marktbestimmter Tätigkeit gemäß Abs. 2.“
* **§ 39 Abs 1** (`LKT40018404`): Innere Darlehen „zur Zwischenfinanzierung von Mittelverwendungen für investive Einzelvorhaben
  gemäß § 15 oder zur Aufrechterhaltung des finanziellen Gleichgewichtes“. Frühere Fassungen: `LKT40013277` (1. Jänner 2020)
  und `LKT40016677` (2022 bis 17. November 2023) nur investive Einzelvorhaben, `LKT40014856` (1. August 2020 bis
  31. Dezember 2021) auch das Gleichgewicht.
* **§ 41** (`LKT40013279`): Ein Fehlbetrag ist „von dem verantwortlichen Gemeindebediensteten nachweislich zu ersetzen“; Raten
  darf der Bürgermeister aus persönlichen Gründen „im Hinblick auf soziale Erwägungen“ bewilligen.
* **§ 52 Abs 6** (`LKT40013290`): Der Bürgermeister darf anordnen, dass der Tagesabschluss nach Bedarf erfolgt, „längstens aber
  für fünf Tage gleichzeitig“.
* **Anlage 1** (`LKT40018411`): Art. V Abs 4 in der Fassung der Novelle LGBl. Nr. 66/2020 (seit 1. August 2020; davor verwies er
  auf § 35 Abs 2 der alten Gemeindehaushaltsordnung): für 2020 und 2021 höchstens „45 Prozent der veranschlagten
  Einnahmen des Abschnittes 92“ des Finanzjahres 2019. Art. VII Abs 5 (LGBl. Nr. 78/2023): „Art. I Z 17a dieses Gesetzes tritt
  mit Ablauf des 31. Dezember 2026 außer Kraft. Gleichzeitig tritt § 37 Abs. 2 zweiter Satz K-GHG in der Fassung des Gesetzes
  LGBl. Nr. 80/2019 wieder in Kraft.“ Die Novelle LGBl. Nr. 72/2026 (`LGBLA_KA_20261119_72`, kundgemacht am 19. November 2026)
  hebt diese Übergangsbestimmung in ihrem Art. XIV Abs 1 auf; § 37 selbst ändert sie nicht. Die Anlage 1 im RIS zeigt Abs 5 am
  28. Dezember 2026 noch.
* **Art 35 Abs 3 K-LVG** (`LKT40016061`): „Soweit nicht ausdrücklich anderes bestimmt ist, treten Landesgesetze mit Ablauf des Tages ihrer
  Kundmachung im Landesgesetzblatt in Kraft und gelten für das gesamte Landesgebiet.“

## Geltungsbeginn

§§ 23 bis 55 gelten seit dem 1. Jänner 2020. `kontokorrentZulaessig` gibt vor dem 1. August 2020 `none` (die Grenze nach der alten
Gemeindehaushaltsordnung ist nicht modelliert), dann 45 Prozent (bis Ende 2021, auf die Einnahmen 2019), 33
Prozent (2022 bis 17. November 2023) und seither 50 Prozent. Die in Art. VII Abs 5 angeordnete Rückkehr zu 33 Prozent ab 1. Jänner
2027 ist durch LGBl. Nr. 72/2026 vorher weggefallen (kundgemacht am 19. November 2026 ohne eigenen Tag des Inkrafttretens, also nach
Art 35 Abs 3 K-LVG seit 20. November 2026); auch die RIS-Gesamtfassung zum 2. Jänner 2027 zeigt in § 37 50 Prozent. Die Fassungen vor 2020 sind nicht modelliert. Funktionen ohne
Angabe von Träger und Tag (etwa `kontokorrentProzent`, `kontokorrentAnlass`, `zweckwidmungAenderbar`, `tagesabschlussGemeinsam`)
prüfen Beginn und Träger nicht.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen: Norm `GHG Krnt 2019` § 37 (VwGH, VfGH, LVwG) und § 39 (VwGH, LVwG) ohne Treffer. Die Volltextsuche nach ‚Kärntner Gemeindehaushaltsgesetz‘ in den
Entscheidungstexten des VwGH, VfGH und OGH blieb ohne Treffer, beim LVwG ergab sie eine Entscheidung zu Kanalgebühren ohne
Aussage zu den hier umgesetzten Bestimmungen. Übrige Paragraphen: nicht abgefragt.

## Lesarten

* **45 Prozent:** Art. V Abs 4 ersetzt für 2020 und 2021 die 33 Prozent; die Basis sind die Einnahmen 2019, nicht die
  zweitvorangegangenen Jahre.

## Befunde

* **Die Grenze bleibt ab 2027 bei 50 Prozent (`kontokorrent_ab_2024`).** Die Befristung bis Ende 2026 wurde wenige Wochen
  vor ihrem Ablauf aufgehoben; wer nur die Übergangsbestimmung von 2023 liest, rechnet ab 2027 zu Unrecht mit 33 Prozent.
* **Die Darlehen aus Reserven waren nicht durchgehend gleich weit offen (`gleichgewicht_luecke_2022`):** 2022 bis November 2023
  nur für investive Vorhaben.

## Nicht modelliert

§§ 29, 31 bis 34, 40, 42 bis 46 (Kassenführung im Einzelnen, Zeichnungsbefugnis), § 30 (Finanzverwalter), § 35 (Zahlungsmittel),
§ 38 Abs 1 und 2 (Ansammlung nach der Finanzlage), § 39 Abs 1 Satz 2 bis 4 und Abs 2, 3 (Verzinsung, Nachweis),
§ 41 Abs 1 letzter Satz (Ratenbewilligung durch den Bürgermeister).
-/

-- Modultabelle: §§ 36 bis 39, 41, 52 Abs 6 K-GHG samt Art. V Abs 4 und VII Abs 5 der Anlage | `kontokorrent_ab_2024`, `gleichgewicht_luecke_2022`, `fehlbetrag_ersatz`

namespace AustrianLawLean.KtnGHG.Kasse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnGHG.Voranschlag (Traeger)
open AustrianLawLean.GemeindeOrdnung.Haushalt (imAnteil)

/-- Antwort nur ab dem 1. Jänner 2020 und nicht für Klagenfurt und Villach. -/
def seit2020 {α : Type} (t : Traeger) (tag : Datum) (x : α) : Option α :=
  if t = .klagenfurtOderVillach ∨ Datum.lt tag ⟨2020, 1, 1⟩ then none else some x

/-! ## § 37: Kontokorrentrahmen -/

/-- § 37 Abs 2 Satz 2 mit Art. V Abs 4: der Prozentsatz an dem Tag. Die Befristung der 50 Prozent (Art. VII Abs 5) ist durch LGBl.
Nr. 72/2026 aufgehoben. -/
def kontokorrentProzent (tag : Datum) : Nat :=
  if Datum.lt tag ⟨2022, 1, 1⟩ then 45
  else if Datum.lt tag ⟨2023, 11, 18⟩ then 33
  else 50

/-- Die beiden Basen: die Abgaben (Abschnitt 92) des zweitvorangegangenen Jahres und die veranschlagten Einnahmen 2019 (für 2020
und 2021). Beträge in Cent. -/
structure Basis where
  zweitvorangegangen : Nat
  einnahmen2019 : Nat

/-- Die maßgebliche Basis an dem Tag. -/
def kontokorrentBasis (b : Basis) (tag : Datum) : Nat :=
  if Datum.lt tag ⟨2022, 1, 1⟩ then b.einnahmen2019 else b.zweitvorangegangen

/-- Bleibt die Gesamtinanspruchnahme aller Kontokorrentrahmen (Cent) an dem Tag in der Grenze? -/
def kontokorrentZulaessig (t : Traeger) (b : Basis) (gesamt : Nat) (tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2020, 8, 1⟩ then none
  else seit2020 t tag (imAnteil gesamt (kontokorrentBasis b tag) (kontokorrentProzent tag) 100)

/-- Ab dem Jahr 2024 beträgt die Grenze an jedem Tag 50 Prozent, auch ab 2027. -/
theorem kontokorrent_ab_2024 (tag : Datum) (h : 2024 ≤ tag.jahr) : kontokorrentProzent tag = 50 := by
  have h1 : Datum.lt tag ⟨2022, 1, 1⟩ = false := by simp [Datum.lt]; omega
  have h2 : Datum.lt tag ⟨2023, 11, 18⟩ = false := by simp [Datum.lt]; omega
  simp [kontokorrentProzent, h1, h2]

/-- Mit der Basis 1 000 000 Euro sind 400 000 Euro am 31. Dezember 2026 und am 1. Jänner 2027 zulässig. Am Jahreswechsel ändert sich
in der Wirklichkeit auch die Basis (das zweitvorangegangene Jahr); hier ist sie in beiden Jahren gleich angenommen. -/
example : kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 40000000 ⟨2026, 12, 31⟩ = some true ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 40000000 ⟨2027, 1, 1⟩ = some true := by decide +kernel

example : kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 50000000 ⟨2026, 6, 1⟩ = some true ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 50000001 ⟨2026, 6, 1⟩ = some false ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 50000000 ⟨2027, 6, 1⟩ = some true ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 50000001 ⟨2027, 6, 1⟩ = some false ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 33000001 ⟨2023, 11, 17⟩ = some false ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 0⟩ 33000001 ⟨2023, 11, 18⟩ = some true ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 100000000⟩ 45000000 ⟨2021, 12, 31⟩ = some true ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 100000000⟩ 45000000 ⟨2022, 1, 1⟩ = some false ∧
    kontokorrentZulaessig .klagenfurtOderVillach ⟨100000000, 0⟩ 1 ⟨2027, 6, 1⟩ = none ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 100000000⟩ 1 ⟨2020, 7, 31⟩ = none ∧
    kontokorrentZulaessig .gemeinde ⟨100000000, 100000000⟩ 45000000 ⟨2020, 8, 1⟩ = some true := by decide +kernel

/-- § 37 Abs 3 und 4: Darf der Rahmen in Anspruch genommen werden, was die Voraussetzungen angeht? Nur wenn die Reserven für
rechtzeitige Auszahlungen den Bedarf nicht decken (seit 18. November 2023 ohne die Reserven der Betriebe nach § 38 Abs 2) und
nur für das laufende Finanzjahr. Fehlt eines, `nein`; sonst `offen` (notwendige Bedingungen, die Höhe steht in
`kontokorrentZulaessig`). `reservenDecken` meint die Reserven, die der Tag zählt. -/
def kontokorrentAnlass (reservenDecken laufendesFinanzjahr : Wertung) : Wertung :=
  match reservenDecken, laufendesFinanzjahr with
  | .ja, _ => .nein
  | _, .nein => .nein
  | _, _ => .offen

example : kontokorrentAnlass .ja .ja = .nein ∧ kontokorrentAnlass .nein .nein = .nein ∧
    kontokorrentAnlass .nein .ja = .offen ∧ kontokorrentAnlass .offen .ja = .offen := by decide

/-! ## §§ 38 und 39: Reserven und innere Darlehen -/

/-- § 38 Abs 3: Darf die Zweckwidmung geändert werden? Bei Reserven der Betriebe mit marktbestimmter Tätigkeit nie; sonst nur,
wenn sie für den Zweck oder in der Höhe nicht mehr benötigt wird, dann `ja` (die Änderung bleibt Ermessen: „darf“). -/
def zweckwidmungAenderbar (betriebMarktbestimmt : Bool) (nichtMehrBenoetigt : Wertung) : Wertung :=
  if betriebMarktbestimmt then .nein else nichtMehrBenoetigt

/-- Die Reserven eines Betriebs mit marktbestimmter Tätigkeit bleiben gewidmet, auch wenn sie nicht mehr gebraucht werden
(ausgewiesen: folgt aus der Definition). -/
theorem betrieb_bleibt_gewidmet (w : Wertung) : zweckwidmungAenderbar true w = .nein := rfl

example : zweckwidmungAenderbar false .ja = .ja ∧ zweckwidmungAenderbar false .nein = .nein ∧
    zweckwidmungAenderbar false .offen = .offen := by decide

/-- Wozu das innere Darlehen dienen soll. -/
inductive Zweck where
  | investivesEinzelvorhaben
  | finanziellesGleichgewicht
  | sonstiges
  deriving DecidableEq, Repr

/-- § 39 Abs 1 in den Fassungen seit 2020: War der Zweck an dem Tag zulässig? Ohne Beschluss des Gemeinderates nie. -/
def innereDarlehenZweck (t : Traeger) (z : Zweck) (beschlossen : Bool) (tag : Datum) : Option Bool :=
  seit2020 t tag (beschlossen && match z with
    | .investivesEinzelvorhaben => true
    | .finanziellesGleichgewicht =>
      (Datum.le ⟨2020, 8, 1⟩ tag && Datum.le tag ⟨2021, 12, 31⟩) || Datum.le ⟨2023, 11, 18⟩ tag
    | .sonstiges => false)

/-- Zwischen Jänner 2022 und dem 17. November 2023 trug das Gleichgewicht kein inneres Darlehen. -/
theorem gleichgewicht_luecke_2022 :
    innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2021, 12, 31⟩ = some true ∧
    innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2022, 1, 1⟩ = some false ∧
    innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2023, 11, 17⟩ = some false ∧
    innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2023, 11, 18⟩ = some true := by decide +kernel

example : innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2020, 7, 31⟩ = some false ∧
    innereDarlehenZweck .gemeinde .finanziellesGleichgewicht true ⟨2020, 8, 1⟩ = some true ∧
    innereDarlehenZweck .gemeinde .investivesEinzelvorhaben true ⟨2022, 5, 1⟩ = some true ∧
    innereDarlehenZweck .gemeinde .investivesEinzelvorhaben false ⟨2022, 5, 1⟩ = some false ∧
    innereDarlehenZweck .gemeinde .sonstiges true ⟨2027, 1, 1⟩ = some false ∧
    innereDarlehenZweck .gemeinde .investivesEinzelvorhaben true ⟨2019, 12, 31⟩ = none := by decide +kernel

/-! ## §§ 36, 41 und 52: Kassenbestand, Fehlbetrag, Tagesabschluss -/

/-- § 36 Abs 3 letzter Satz: Ist der Bargeldbestand (Cent) durch die Versicherungssumme gedeckt? -/
def bargeldZulaessig (t : Traeger) (bestand versichert : Nat) (tag : Datum) : Option Bool :=
  seit2020 t tag (decide (bestand ≤ versichert))

example : bargeldZulaessig .gemeinde 500000 500000 ⟨2027, 1, 4⟩ = some true ∧
    bargeldZulaessig .gemeinde 500001 500000 ⟨2027, 1, 4⟩ = some false := by decide +kernel

/-- Wie mit einem Kassenunterschied zu verfahren ist. -/
inductive Unterschied where
  | keiner
  /-- Zu ersetzen durch den verantwortlichen Bediensteten; bis zum Ersatz nicht voranschlagswirksam verbucht (§ 41 Abs 1). -/
  | ersetzen (betrag : Nat)
  /-- Als nicht aufgeklärter Betrag nicht voranschlagswirksam verbucht (§ 41 Abs 2). -/
  | ueberschuss (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 41: Fehlbetrag oder Überschuss aus buchmäßigem und tatsächlichem Bestand (Cent). -/
def kassenunterschied (buch tatsaechlich : Nat) : Unterschied :=
  if tatsaechlich < buch then .ersetzen (buch - tatsaechlich)
  else if buch < tatsaechlich then .ueberschuss (tatsaechlich - buch) else .keiner

/-- Fehlt Geld, ist genau der fehlende Betrag zu ersetzen. -/
theorem fehlbetrag_ersatz (b d : Nat) (h : 0 < d) : kassenunterschied (b + d) b = .ersetzen d := by
  have h1 : b < b + d := by omega
  simp [kassenunterschied, h1]

example : kassenunterschied 1000 1000 = .keiner ∧ kassenunterschied 1000 999 = .ersetzen 1 ∧
    kassenunterschied 1000 1001 = .ueberschuss 1 := by decide

/-- § 41 Abs 2 letzter Satz: Ein bis zum Ablauf des Finanzjahres nicht aufgeklärter Überschuss ist als Einzahlung zu
vereinnahmen. `jahr` ist das Finanzjahr, `bisJahresendeAufgeklaert` sagt, ob er bis zu dessen Ablauf aufgeklärt war, `heute` der
Tag. -/
def ueberschussVereinnahmen (jahr : Nat) (bisJahresendeAufgeklaert : Bool) (heute : Datum) : Bool :=
  !bisJahresendeAufgeklaert && Datum.lt ⟨jahr, 12, 31⟩ heute

example : ueberschussVereinnahmen 2027 false ⟨2027, 12, 31⟩ = false ∧ ueberschussVereinnahmen 2027 false ⟨2028, 1, 1⟩ = true ∧
    ueberschussVereinnahmen 2027 true ⟨2028, 1, 1⟩ = false := by decide +kernel

/-- § 52 Abs 6: Darf der Tagesabschluss für `tage` Tage gemeinsam erfolgen? Ohne Anordnung des Bürgermeisters nur für einen Tag,
mit ihr höchstens für fünf. -/
def tagesabschlussGemeinsam (angeordnet : Bool) (tage : Nat) : Bool :=
  if angeordnet then decide (1 ≤ tage ∧ tage ≤ 5) else decide (tage = 1)

/-- Auch mit Anordnung nie mehr als fünf Tage. -/
theorem nie_mehr_als_fuenf_tage (a : Bool) (n : Nat) (h : 5 < n) : tagesabschlussGemeinsam a n = false := by
  cases a <;> simp [tagesabschlussGemeinsam] <;> omega

example : tagesabschlussGemeinsam true 5 = true ∧ tagesabschlussGemeinsam true 6 = false ∧
    tagesabschlussGemeinsam false 1 = true ∧ tagesabschlussGemeinsam false 2 = false ∧ tagesabschlussGemeinsam true 0 = false := by
  decide

end AustrianLawLean.KtnGHG.Kasse
