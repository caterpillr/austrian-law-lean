/-!
# Anrechnung von Einkommen und Vermögen (§§ 3, 7 Sozialhilfe-Grundsatzgesetz)

**Fassung bis 29. Dezember 2026:** Das Modul rechnet das Grundsatzgesetz vor BGBl. I Nr. 148/2026; darauf beruht das Landesrecht, das bis
zum Ausführungsgesetz des Landes weiter gilt. Die neue Fassung (ab 30. Dezember 2026, Frist für die Länder zwölf Monate) steht in
`SHGG.Pflichten2027`.

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Sozialhilfe-Grundsatzgesetz (Gesetzesnummer
20010649) § 3 (`NOR40214602`), § 7 (`NOR40269822`).

Zitate:
* **§ 3 Abs 3 SHG-G:** „Leistungen der Sozialhilfe sind subsidiär und nur insoweit zu gewähren, als der
  Bedarf nicht durch eigene Mittel des Bezugsberechtigten oder durch diesem zustehende und einbringliche
  Leistungen Dritter abgedeckt werden kann.“
* **§ 3 Abs 6 Satz 2 SHG-G:** „Die Landesgesetzgebung hat Leistungen der Sozialhilfe mit längstens zwölf
  Monaten zu befristen.“
* **§ 7 Abs 1 Satz 1 SHG-G:** „Die Landesgesetzgebung hat sicherzustellen, dass bei der Bemessung von
  Leistungen der Sozialhilfe alle zur Deckung der eigenen Bedarfe zur Verfügung stehenden Leistungen
  Dritter, sonstige Einkünfte und verwertbares Vermögen – auch im Ausland – angerechnet werden.“
* **§ 7 Abs 3 SHG-G:** „Leistungen, die aufgrund des AlVG erbracht werden, sind auf Leistungen der
  Sozialhilfe anzurechnen. Ansprüche, die dem Bezugsberechtigten aufgrund des AlVG grundsätzlich
  zustehen, aber aufgrund eines zurechenbaren Fehlverhaltens des Bezugsberechtigten verloren gehen,
  dürfen nur bis zum Höchstausmaß von 50 % des Differenzbetrages durch Leistungen der Sozialhilfe
  ausgeglichen werden.“
* **§ 7 Abs 4 Satz 1 SHG-G:** „Die Familienbeihilfe (§ 8 FLAG), der Kinderabsetzbetrag (§ 33 Abs. 3 EStG),
  die Absetzbeträge gemäß § 33 Abs. 4 EStG und der Kinderzuschlag gemäß § 104 EStG sind nicht
  anzurechnen.“
* **§ 7 Abs 6 SHG-G:** „Personen, die während des Bezuges von Leistungen der Sozialhilfe eine
  Erwerbstätigkeit aufnehmen, ist ein anrechnungsfreier Freibetrag von bis zu 35 % des hieraus
  erzielten monatlichen Nettoeinkommens und für eine Dauer von höchstens zwölf Monaten einzuräumen.“
* **§ 7 Abs 8 SHG-G:** „Die Landesgesetzgebung hat sicherzustellen, dass das Vermögen des
  Bezugsberechtigten keiner Anrechnung oder Verwertung unterliegt, 1. wenn dadurch eine Notlage erst
  ausgelöst, verlängert oder deren Überwindung gefährdet werden könnte; 2. wenn dieses der Deckung des
  unmittelbaren Wohnbedarfes der Person, die Leistungen der Sozialhilfe geltend macht oder ihrer
  unterhaltsberechtigten Angehörigen dient (Wohnvermögen); […] 3. soweit das verwertbare Vermögen einen
  Wert von 600 % des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende nicht übersteigt
  (Schonvermögen).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Sozialhilfe-GrundsatzG §5" --gericht Vfgh` (5 Rechtssätze; die früheren
Abfragen unter anderen Normbezeichnungen waren leer, siehe `Hoechstsaetze.lean`).
* **VfGH G 164/2019 u. a.** (`ECLI:AT:VFGH:2019:G164.2019`): Abgewiesen wurde der Antrag unter anderem gegen „§7 Abs1 und Abs6“ SH-GG. Zum Freibetrag bei Erwerbsaufnahme: »Der Landesgesetzgeber kann somit
  andere Konstellationen - im verfassungsgesetzlichen Rahmen - regeln, wie etwa Freibetragsgrenzen für
  (bereits) im Erwerbsleben stehende Sozialhilfebezieher („Aufstocker“).« Der Freibetrag des § 7 Abs 6
  gilt also nur für den (Wieder-)Einstieg; das Modell rechnet ebenso.
* **VfGH G 134/2025 u. a.** (5. März 2026, `ECLI:AT:VFGH:2026:G134.2025`): Im Leitsatz »verfassungskonforme
  Interpretation der Anrechnung von (nur) die Bemessungsgrundlage übersteigenden Einkommensteilen eines
  unterhaltspflichtigen Angehörigen auf die Sozialhilfeleistung« (§ 7 Abs 1 SH-GG). Das Modell dieses
  Moduls rechnet kein Einkommen von Angehörigen an; die Wiener Anrechnung des Partnereinkommens steht in
  `WMG/Anrechnung.lean` (dort ohne die vom VfGH verlangte Berücksichtigung weiterer Unterhaltspflichten).

## Befunde

* **Schonvermögen ist ein Freibetrag, keine Freigrenze (Modellannahme, `schonvermoegen_freibetrag`):**
  Das Modell rechnet nur den Teil des verwertbaren Vermögens an, der 600 % des Basiswerts übersteigt
  („soweit“ in Abs 8 Z 3). Bis zur Grenze bleibt alles frei (`unter_schonvermoegen_nichts_anrechnen`).
* **Mehr Einkommen, nie mehr Leistung (`leistung_antiton`):** Bei gleichem Höchstsatz sinkt die
  Leistung nie, wenn das anzurechnende Einkommen steigt, und sie wird nie negativ.
* **Zwölf Monate (`befristung_hoechstens_zwoelf`):** Befristungen über zwölf Monate sind nach § 3
  Abs 6 Satz 2 nicht zulässig; Erwerbsfreibetrag gibt es höchstens zwölf Monate lang
  (`erwerbsfreibetrag_nur_zwoelf_monate`).

**Annahmen:** (1) Der Basiswert (Netto-Ausgleichszulagenrichtsatz) ist Parameter in Cent. (2) Die
Lesart „Freibetrag“ statt „Freigrenze“ für das Schonvermögen ist eine Modellannahme; eine
Entscheidung dazu fand die Abfrage nicht. (3) Der Freibetrag bei Erwerbsaufnahme ist ein Höchstwert
(„bis zu 35 %“); die Länder dürfen weniger gewähren (Oberösterreich begrenzt ihn zusätzlich auf
20 % des Basiswerts, siehe `SOHAG/Anrechnung.lean`).

## Nicht modelliert

* Welche Leistungen Dritter und öffentlichen Mittel im Einzelnen anrechenbar sind (Abs 1 Satz 2, Abs 4
  bis 5a), Verfolgung von Ansprüchen gegen Dritte (Abs 2), Pflicht zum Einkommens- und
  Vermögensverzeichnis (Abs 7), Wohnvermögen und Sicherstellung der Ersatzforderung (Abs 8 Z 2), Vermögen
  im Ausland, die Voraussetzung nach Abs 8 Z 1 (Notlage).
* Die Wiederholung der Befristung nach Ablauf (§ 3 Abs 6 Satz 4) und Ausnahmen für dauerhaft
  Erwerbsunfähige (Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 7 SH-GG (Anrechnung, Schonvermögen 600 %, Erwerbsfreibetrag) | `schonvermoegen_freibetrag`, `leistung_antiton`, `befristung_hoechstens_zwoelf`

namespace AustrianLawLean.SHGG.Anrechnung

/-- § 7 Abs 8 Z 3 SHG-G: Schonvermögen, 600 % des Basiswerts (Netto-Ausgleichszulagenrichtsatz für
    Alleinstehende), in Cent. -/
def schonvermoegen (basis : Nat) : Nat := basis * 6

/-- § 7 Abs 1 Satz 1 mit Abs 8 Z 3: anzurechnendes Vermögen in Cent. Modellannahme: nur der Teil des
    verwertbaren Vermögens über dem Schonvermögen wird angerechnet (Freibetrag). -/
def anrechenbaresVermoegen (basis verwertbar : Nat) : Nat := verwertbar - schonvermoegen basis

/-- § 7 Abs 6 SHG-G: Höchstwert des anrechnungsfreien Freibetrags bei Erwerbsaufnahme: 35 % des
    monatlichen Nettoeinkommens (abgerundet), nur im Monat `monat` (1 bis 12) nach der Aufnahme. -/
def erwerbsfreibetrag (nettoeinkommen monat : Nat) : Nat :=
  if 1 ≤ monat ∧ monat ≤ 12 then nettoeinkommen * 35 / 100 else 0

/-- § 7 Abs 3 Satz 2 SHG-G: Höchstens 50 % des Differenzbetrags dürfen bei einem durch zurechenbares
    Fehlverhalten verlorenen AlVG-Anspruch durch Sozialhilfe ausgeglichen werden (abgerundet). -/
def alvgAusgleichMax (differenz : Nat) : Nat := differenz * 50 / 100

/-- § 3 Abs 6 Satz 2 SHG-G: Eine Befristung von `monate` Monaten ist zulässig, wenn sie höchstens zwölf
    Monate beträgt. -/
def befristungZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

/-- § 3 Abs 3 mit § 7 Abs 1 SHG-G: Subsidiäre Leistung in Cent je Monat: Höchstsatz abzüglich des
    anzurechnenden Einkommens (nie negativ). -/
def leistung (hoechstsatz anzurechnendesEinkommen : Nat) : Nat := hoechstsatz - anzurechnendesEinkommen

/-- Beispiele (Basiswert 1 000 Euro): Das Schonvermögen beträgt 6 000 Euro; 7 500 Euro Ersparnisse
    belasten mit 1 500 Euro, 5 000 Euro mit nichts; der Freibetrag bei 800 Euro netto beträgt 280 Euro
    und entfällt im 13. Monat; 12 Monate Befristung sind zulässig, 13 nicht. -/
example :
    schonvermoegen 100000 = 600000 ∧
    anrechenbaresVermoegen 100000 750000 = 150000 ∧
    anrechenbaresVermoegen 100000 500000 = 0 ∧
    erwerbsfreibetrag 80000 1 = 28000 ∧
    erwerbsfreibetrag 80000 13 = 0 ∧
    alvgAusgleichMax 40000 = 20000 ∧
    befristungZulaessig 12 = true ∧ befristungZulaessig 13 = false ∧
    leistung 100000 30000 = 70000 := by
  decide

/-- Befund: Bis zum Schonvermögen wird nichts angerechnet. -/
theorem unter_schonvermoegen_nichts_anrechnen (basis v : Nat) (h : v ≤ schonvermoegen basis) :
    anrechenbaresVermoegen basis v = 0 := by
  unfold anrechenbaresVermoegen; omega

/-- Befund: Über dem Schonvermögen wird nur der Überschuss angerechnet (Freibetrag, nicht
    Freigrenze). -/
theorem schonvermoegen_freibetrag (basis v : Nat) (h : schonvermoegen basis ≤ v) :
    anrechenbaresVermoegen basis v + schonvermoegen basis = v := by
  unfold anrechenbaresVermoegen; omega

/-- Befund: Mehr Vermögen wird nie weniger angerechnet. -/
theorem vermoegen_mono (basis v w : Nat) (h : v ≤ w) :
    anrechenbaresVermoegen basis v ≤ anrechenbaresVermoegen basis w := by
  unfold anrechenbaresVermoegen; omega

/-- Befund: Steigt das anzurechnende Einkommen, sinkt die Leistung nie (und sie wird nie größer als der
    Höchstsatz). -/
theorem leistung_antiton (h e e' : Nat) (he : e ≤ e') : leistung h e' ≤ leistung h e ∧ leistung h e ≤ h := by
  unfold leistung; omega

/-- Befund: Der Erwerbsfreibetrag gibt es nur in den zwölf Monaten nach der Aufnahme. -/
theorem erwerbsfreibetrag_nur_zwoelf_monate (netto monat : Nat) (h : 12 < monat) :
    erwerbsfreibetrag netto monat = 0 := by
  unfold erwerbsfreibetrag; split <;> omega

/-- Befund: Eine Befristung über zwölf Monate ist unzulässig, eine bis zwölf Monate zulässig. -/
theorem befristung_hoechstens_zwoelf (m : Nat) : befristungZulaessig m = true ↔ m ≤ 12 := by
  unfold befristungZulaessig; simp

end AustrianLawLean.SHGG.Anrechnung
