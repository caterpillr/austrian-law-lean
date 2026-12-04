import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.EO.Existenzminimum

/-!
# ORF-Beitrag: Befreiung im privaten Bereich (§§ 5, 6, 15 ORF-Beitrags-Gesetz 2024)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. ORFBeitrG § 5 (`NOR40271875`, gilt 1. 1. 2026 bis
31. 12. 2027; ab 1. 1. 2028 `NOR40271876`), § 15 (`NOR40271883`), § 6 (`NOR40255573`).

Zitate:
* **§ 5 Abs 1 ORFBeitrG:** „Auf Antrag sind von der Beitragspflicht nach § 3 zu befreien: 1. Bezieher von
  Pflegegeld nach dem Bundespflegegeldgesetz (BPGG), BGBl. Nr. 110/1993, oder einer vergleichbaren Leistung,
  2. Bezieher von Beihilfen nach dem Arbeitsmarktservicegesetz (AMSG), BGBl. Nr. 313/1994, 3. Bezieher von
  Leistungen nach pensionsrechtlichen Bestimmungen oder diesen Zuwendungen vergleichbare sonstige
  wiederkehrende Leistungen versorgungsrechtlicher Art der öffentlichen Hand, 4. Bezieher von Leistungen
  nach dem Arbeitslosenversicherungsgesetz 1977 (AlVG), BGBl. Nr. 609/1977, 5. Bezieher von Beihilfen nach
  dem Arbeitsmarktförderungsgesetz (AMFG), BGBl. Nr. 31/1969, 6. Bezieher von Beihilfen nach dem
  Studienförderungsgesetz (StudFG), BGBl. Nr. 305/1992, 7. Bezieher von Leistungen und Unterstützungen aus
  der Sozialhilfe oder der freien Wohlfahrtspflege oder aus sonstigen öffentlichen Mitteln wegen sozialer
  Hilfsbedürftigkeit, 8. Lehrlinge gemäß § 1 des Berufsausbildungsgesetzes (BAG), BGBl. Nr. 142/1969, sowie
  9. gehörlose und schwer hörbehinderte Personen.“
* **§ 5 Abs 2 ORFBeitrG:** „Die Zuerkennung einer Beitragsbefreiung nach Abs. 1 ist unzulässig, wenn das
  zuletzt aktuelle über die Transparenzdatenbank ermittelbare Haushaltsnettoeinkommen des Antragstellers
  gemäß § 5 Abs. 2 Z 1 des Transparenzdatenbankgesetzes 2012 (TDBG 2012), BGBl. I Nr. 99/2012, den für die
  Gewährung einer Ausgleichszulage festgesetzten Richtsatz um mehr als 12% übersteigt.“
* **§ 5 Abs 3 ORFBeitrG** (bis 31. 12. 2027): „Übersteigt das Haushaltsnettoeinkommen gemäß § 5 Abs. 2 Z 1
  des Transparenzdatenbankgesetzes 2012 (TDBG 2012), BGBl. I Nr. 99/2012, die für eine Befreiung maßgebliche
  Betragsgrenze nach Abs. 2, wird als abzugsfähige Ausgabe ein monatlicher Pauschalbetrag in der Höhe von 500
  Euro als Wohnaufwand berücksichtigt.“
* **§ 5 Abs 4 ORFBeitrG** (bis 31. 12. 2027): „Übersteigt der nachgewiesene tatsächliche Wohnaufwand
  (Hauptmietzins einschließlich der Betriebskosten im Sinne des Mietrechtsgesetzes, des
  Wohnungsgemeinnützigkeitsgesetzes und anderer vergleichbarer mieterschützender Gesetze, wobei eine
  gewährte Mietzinsbeihilfe anzurechnen ist) den Pauschalbetrag nach Abs. 3, tritt der höhere Wohnaufwand an
  die Stelle des Pauschalbetrages.“
* **§ 5 Abs 2a ORFBeitrG** (ab 1. 1. 2028, `NOR40271876`): „Übersteigt das Nettoeinkommen die für eine
  Befreiung maßgebliche Betragsgrenze nach § 5 Abs. 2, kann der Befreiungswerber den Hauptmietzins
  einschließlich der Betriebskosten im Sinne des Mietrechtsgesetzes, des Wohnungsgemeinnützigkeitsgesetzes
  und anderer vergleichbarer mieterschützender Gesetze, wobei eine gewährte Mietzinsbeihilfe anzurechnen
  ist, als abzugsfähige Ausgaben geltend machen. Besteht kein Rechtsverhältnis nach dem Mietrechtsgesetz,
  dem Wohnungsgemeinnützigkeitsgesetz oder anderen vergleichbaren mieterschützenden Gesetzen, so ist ein
  monatlicher Pauschalbetrag in der Höhe von 140 Euro als Wohnaufwand anzurechnen.“
* **§ 5 Abs 6 ORFBeitrG:** „Eine dem Antragsteller gewährte Befreiung von der Beitragspflicht erstreckt sich
  auf alle Personen, die mit dem Antragsteller in einem gemeinsamen Haushalt leben.“
* **§ 15 Abs 6 ORFBeitrG:** „Die Beitragsbefreiung ist mit höchstens fünf Jahren zu befristen.“
* **§ 15 Abs 8a ORFBeitrG:** „Die Befreiung erlischt durch Abmeldung des Hauptwohnsitzes.“
* **§ 6 ORFBeitrG** (betrieblicher Bereich): siehe `ORFBeitrG/Beitragspflicht`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine. Abfrage: `ris.py judikatur "ORF-Beitrags-Gesetz 2024 §5" --gericht Vwgh` (0 Treffer). Das Modell
setzt nur den Wortlaut um.

## Befunde

* **Mehr Einkommen nie besser (`mehr_einkommen_nie_besser`):** Steigt das Haushaltsnettoeinkommen, wird eine
  Befreiung nie eher zuerkannt (gleicher Grund, gleiche Miete).
* **Pauschale 2028 deutlich kleiner (`pauschale_2028_kleiner`):** Ohne Rechtsverhältnis nach MRG oder WGG
  zählen ab 1. 1. 2028 nur 140 Euro statt wie bis 2027 mindestens 500 Euro als Wohnaufwand.
* **Ohne Antrag und ohne Grund keine Befreiung (`ohne_antrag_keine_befreiung`, `ohne_grund_keine_befreiung`):**
  Die Befreiung gibt es nur auf Antrag und nur bei einem der neun Gründe.
* **Grenze 2026 (`grenze_2026`):** Mit dem Richtsatz 2026 für Alleinstehende (1 308,39 Euro) liegt die Grenze
  bei 1 465,39 Euro monatlich: 1 465,39 Euro sind noch ohne Abzug in Ordnung, 1 465,40 Euro nicht.
* **Befristung (`befristung_hoechstens_fuenf`):** Eine Befreiung wird höchstens für fünf Jahre gewährt.

**Annahmen:** (1) Das Haushaltsnettoeinkommen wird als monatlicher Betrag in Cent angesetzt (die Abzüge in
Abs 3 sind monatlich). (2) Welcher der für die Gewährung einer Ausgleichszulage festgesetzte
Richtsatz gemeint ist (alleinstehend, Ehepaar, mit Kindern), sagt § 5 nicht; er ist Parameter, die Beispiele nehmen
den Richtsatz für Alleinstehende 2026 (`EO.Existenzminimum.richtsatz2026`). (3) Der Abzug des Wohnaufwands
wird so gelesen: Ist das Einkommen höher als die Grenze, zählt das Einkommen abzüglich des Wohnaufwands.

## Nicht modelliert

* Wann jemand zu einem Befreiungsgrund „vergleichbare Leistung“ bezieht (Z 1, 3, 7); die Gründe sind ein
  Eingabewert.
* Die Ermittlung des Haushaltsnettoeinkommens nach § 5 TDBG 2012, Haushaltsmitglieder, die Absätze 5
  (unterjährige Minderung des Einkommens; das Modell nimmt das tatsächliche aktuelle Einkommen), das
  Verfahren (§ 15 Abs 1 bis 5, 7, 8, 9 ff), die Einmeldung in die Transparenzdatenbank (§ 16).
* Die Befreiung im betrieblichen Bereich (§ 6) wird in `Beitragspflicht` als Parameter geführt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ORFBeitrG.Befreiung

/-- Die Befreiungsgründe des § 5 Abs 1 Z 1 bis 9. -/
inductive Grund where
  /-- Z 1: Pflegegeld nach dem BPGG oder vergleichbare Leistung. -/
  | pflegegeld
  /-- Z 2: Beihilfen nach dem AMSG. -/
  | amsBeihilfe
  /-- Z 3: Leistungen nach pensionsrechtlichen Bestimmungen oder vergleichbare Versorgungsleistungen. -/
  | pension
  /-- Z 4: Leistungen nach dem AlVG. -/
  | arbeitslosenversicherung
  /-- Z 5: Beihilfen nach dem AMFG. -/
  | arbeitsmarktfoerderung
  /-- Z 6: Beihilfen nach dem StudFG. -/
  | studienbeihilfe
  /-- Z 7: Leistungen aus der Sozialhilfe, freien Wohlfahrtspflege oder sonstigen öffentlichen Mitteln
      wegen sozialer Hilfsbedürftigkeit. -/
  | sozialhilfe
  /-- Z 8: Lehrlinge nach § 1 BAG. -/
  | lehrling
  /-- Z 9: gehörlose und schwer hörbehinderte Personen. -/
  | hoerbehindert
  deriving DecidableEq, Repr

/-- Fassung der Wohnaufwand-Regeln: § 5 Abs 3 und 4 (bis 31. 12. 2027) oder § 5 Abs 2a (ab 1. 1. 2028). -/
inductive Fassung where
  | bis2027
  | ab2028
  deriving DecidableEq, Repr

/-- Der Abzug des Wohnaufwands in Cent je Monat. `mietzins` ist der nachgewiesene Hauptmietzins samt
    Betriebskosten (nach Anrechnung einer Mietzinsbeihilfe) bei einem Rechtsverhältnis nach MRG, WGG oder
    vergleichbarem Gesetz; `none` heißt: kein solches Rechtsverhältnis.
    Bis 2027: Pauschale 500 Euro, oder der höhere Wohnaufwand (Abs 3 und 4). Ab 2028: der Hauptmietzins,
    sonst 140 Euro (Abs 2a). -/
def abzug (f : Fassung) (mietzins : Option Nat) : Nat :=
  match f with
  | .bis2027 => max 50000 (mietzins.getD 0)
  | .ab2028 => match mietzins with
      | some m => m
      | none => 14000

/-- § 5 Abs 2: Das Haushaltsnettoeinkommen `e` (Cent je Monat) übersteigt den Richtsatz `r` (Cent) um
    höchstens 12 %, in Kreuzmultiplikation: `e * 100 ≤ r * 112`. -/
def innerhalbGrenze (r e : Nat) : Bool := decide (e * 100 ≤ r * 112)

/-- § 5 Abs 2 mit Abs 3 und 4 (bzw. Abs 2a): Die Einkommensgrenze ist eingehalten, wenn das Einkommen
    innerhalb der Grenze liegt oder nach Abzug des Wohnaufwands. -/
def einkommenOk (f : Fassung) (r e : Nat) (mietzins : Option Nat) : Bool :=
  innerhalbGrenze r e || innerhalbGrenze r (e - abzug f mietzins)

/-- Ergebnis der Prüfung eines Befreiungsantrags. -/
inductive Ergebnis where
  /-- Befreit (§ 5 Abs 1 und 2). -/
  | befreit
  /-- Es wurde kein Antrag gestellt („auf Antrag“). -/
  | keinAntrag
  /-- Keiner der Gründe des § 5 Abs 1 liegt vor. -/
  | keinGrund
  /-- Das Haushaltsnettoeinkommen liegt über der Grenze des § 5 Abs 2 (auch nach dem Abzug). -/
  | einkommenZuHoch
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 2: Befreiung auf Antrag bei einem Grund und eingehaltener Einkommensgrenze. -/
def pruefen (f : Fassung) (r e : Nat) (mietzins : Option Nat) (antrag : Bool) (grund : Option Grund) :
    Ergebnis :=
  if !antrag then .keinAntrag
  else if grund.isNone then .keinGrund
  else if einkommenOk f r e mietzins then .befreit
  else .einkommenZuHoch

/-- § 5 Abs 6: Die Befreiung des Antragstellers erstreckt sich auf alle im gemeinsamen Haushalt lebenden
    Personen. -/
def erstrecktSich (befreit imGemeinsamenHaushalt : Bool) : Bool := befreit && imGemeinsamenHaushalt

/-- § 15 Abs 6: Die Befristung der Befreiung in Jahren; höchstens fünf. -/
def befristung (gewuenscht : Nat) : Nat := min gewuenscht 5

/-- § 15 Abs 8a: Die Befreiung besteht, solange der Hauptwohnsitz nicht abgemeldet ist. -/
def befreiungBesteht (befreit hauptwohnsitzAbgemeldet : Bool) : Bool := befreit && !hauptwohnsitzAbgemeldet

/-- Der Richtsatz 2026 für Alleinstehende in Cent (1 308,39 Euro), aus `EO.Existenzminimum`. -/
def richtsatz2026 : Nat := EO.Existenzminimum.richtsatz2026

/-! ## Sätze -/

/-- Befund: Mehr Einkommen führt nie eher zur Befreiung (gleicher Grund, gleiche Miete). -/
theorem mehr_einkommen_nie_besser (f : Fassung) (r : Nat) (mz : Option Nat) (antrag : Bool)
    (g : Option Grund) {e e' : Nat} (h : e ≤ e')
    (hb : pruefen f r e' mz antrag g = .befreit) : pruefen f r e mz antrag g = .befreit := by
  unfold pruefen at hb ⊢
  unfold einkommenOk innerhalbGrenze at hb ⊢
  revert hb
  cases antrag <;> cases g <;> simp <;> omega

/-- Befund: Ohne Antrag keine Befreiung. -/
theorem ohne_antrag_keine_befreiung (f : Fassung) (r e : Nat) (mz : Option Nat) (g : Option Grund) :
    pruefen f r e mz false g = .keinAntrag := by
  simp [pruefen]

/-- Befund: Ohne einen Grund des § 5 Abs 1 keine Befreiung, auch bei niedrigem Einkommen. -/
theorem ohne_grund_keine_befreiung (f : Fassung) (r e : Nat) (mz : Option Nat) :
    pruefen f r e mz true none = .keinGrund := by
  simp [pruefen]

/-- Befund: Ab 1. 1. 2028 zählt ohne Rechtsverhältnis nach MRG oder WGG nur eine Pauschale von 140 Euro,
    weniger als der Abzug bis 2027 (mindestens 500 Euro), gleich welche Miete. -/
theorem pauschale_2028_kleiner (mz : Option Nat) : abzug .ab2028 none < abzug .bis2027 mz := by
  simp [abzug]
  omega

/-- Befund: Die Befristung beträgt höchstens fünf Jahre (§ 15 Abs 6). -/
theorem befristung_hoechstens_fuenf (n : Nat) : befristung n ≤ 5 := by
  exact Nat.min_le_right _ _

/-- Befund: Mit dem Richtsatz 2026 liegt die Grenze bei 1 465,39 Euro: 146 539 Cent sind noch innerhalb der
    Grenze, 146 540 Cent nicht (1 308,39 Euro mal 1,12 sind 1 465,3968 Euro). -/
theorem grenze_2026 :
    innerhalbGrenze richtsatz2026 146539 = true ∧ innerhalbGrenze richtsatz2026 146540 = false := by
  decide

/-- Befund: Die Befreiung des Antragstellers gilt für alle im Haushalt, aber nicht für andere Personen. -/
theorem befreiung_haushalt :
    erstrecktSich true true = true ∧ erstrecktSich true false = false ∧ erstrecktSich false true = false := by
  decide

/-! ## Beispiele für die Nicht-Leerheit -/

/-- Jeder Ausgang von `pruefen`: befreit (Einkommen 1 400 Euro), kein Antrag, kein Grund, Einkommen zu hoch
    (2 500 Euro, auch nach dem Abzug der Pauschale von 500 Euro über der Grenze). -/
theorem beispiel_ausgaenge :
    pruefen .bis2027 richtsatz2026 140000 none true (some .studienbeihilfe) = .befreit ∧
    pruefen .bis2027 richtsatz2026 140000 none false (some .studienbeihilfe) = .keinAntrag ∧
    pruefen .bis2027 richtsatz2026 140000 none true none = .keinGrund ∧
    pruefen .bis2027 richtsatz2026 250000 none true (some .studienbeihilfe) = .einkommenZuHoch := by
  decide

/-- Beispiel für den Wohnaufwand: Einkommen 1 700 Euro liegt über der Grenze; bis 2027 hilft die Pauschale
    (1 200 Euro), ab 2028 ohne Mietverhältnis nicht (1 560 Euro), mit Miete von 520 Euro wieder (1 180 Euro). -/
theorem beispiel_wohnaufwand :
    pruefen .bis2027 richtsatz2026 170000 none true (some .sozialhilfe) = .befreit ∧
    pruefen .ab2028 richtsatz2026 170000 none true (some .sozialhilfe) = .einkommenZuHoch ∧
    pruefen .ab2028 richtsatz2026 170000 (some 52000) true (some .sozialhilfe) = .befreit := by
  decide

end AustrianLawLean.ORFBeitrG.Befreiung
