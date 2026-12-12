import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Heimopferrentengesetz: Personenkreis (§ 1) und Entscheidungsträger (§ 3)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Heimopferrentengesetz (HOG), BGBl. I Nr. 69/2017,
Gesetzesnummer 20009898. § 1 (`NOR40250784`, ab 1. 1. 2023), § 3 (`NOR40204774`, ab 1. 7. 2017).

Zitate:
* **§ 1 Abs 1 HOG:** „Personen, die eine Entschädigungsleistung wegen nach dem 9. Mai 1945 bis zum 31. Dezember 1999
  erlittener Gewalt im Rahmen einer Unterbringung in Kinder- oder Jugendheimen, als Kinder oder Jugendliche in Kranken-,
  Psychiatrie- und Heilanstalten beziehungsweise in vergleichbaren Einrichtungen der Gebietskörperschaften oder
  Gemeindeverbände, […] in Pflegefamilien von einem Heim-, Jugendwohlfahrts-, Krankenhausträger oder Träger der
  vergleichbaren Einrichtung beziehungsweise den von diesen mit der Abwicklung der Entschädigung beauftragten Institutionen
  erhalten haben, haben ab dem Zeitpunkt und für die Dauer der Zuerkennung einer Eigenpension, spätestens aber mit Beginn
  des Monats, der auf die Erreichung des Regelpensionsalters (§§ 253 und 617 Abs. 11 ASVG) folgt, Anspruch auf eine
  monatliche Rentenleistung nach diesem Bundesgesetz.“
* **§ 1 Abs 2 HOG:** „Personen, die eine Eigenpension beziehen oder das Regelpensionsalter erreicht haben, aber kein
  Ansuchen auf eine Entschädigung beim Heim- oder Jugendwohlfahrtsträger oder bei den von diesen mit der Abwicklung der
  Entschädigung beauftragten Institutionen gestellt haben, oder deren Ansuchen nicht entsprochen wurde, erhalten die
  Rentenleistung unter den sonstigen Voraussetzungen des Abs. 1, wenn sie wahrscheinlich machen, dass sie nach dem 9. Mai
  1945 bis zum 31. Dezember 1999 in einem der genannten Heime oder in Pflegefamilien Opfer eines vorsätzlichen
  Gewaltdeliktes im Sinne des Strafgesetzbuches – StGB, BGBl. Nr. 60/1974, in der geltenden Fassung, wurden.“
* **§ 1 Abs 3 HOG:** „Personen, die laufende Geldleistungen nach den Mindestsicherungsgesetzen der Länder beziehen und
  wegen einer auf Dauer festgestellten Arbeitsunfähigkeit vom Einsatz der Arbeitskraft befreit sind, sind Beziehern einer
  Eigenpension ebenso gleichgestellt wie Bezieher eines Rehabilitationsgeldes, einer Waisenpension oder eines
  Waisenversorgungsgenusses wegen Erwerbsunfähigkeit nach sozialversicherungsrechtlichen Regelungen für die Dauer des
  Leistungsbezuges sowie Personen während der Dauer der in § 123 Abs. 4 Z 2 lit. a ASVG oder nach entsprechenden
  sozialversicherungsrechtlichen Regelungen normierten Angehörigeneigenschaft.“
* **§ 1 Abs 3a HOG:** „Personen mit auf Dauer festgestellter Arbeitsunfähigkeit nach Abs. 3, die ausschließlich aufgrund
  einer sozialhilferechtlichen Berücksichtigung des Einkommens anderer Personen keine laufende Geldleistung nach den
  Mindestsicherungsgesetzen der Länder beziehen, sind Bezieher:innen einer Eigenpension ebenfalls gleichgestellt.“
* **§ 1 Abs 4 HOG:** „Ebenso gleichgestellt sind Personen, die wahrscheinlich machen, dass sie als Kinder oder Jugendliche
  nach dem 9. Mai 1945 bis zum 31. Dezember 1999 bei Unterbringung in Kranken-, Psychiatrie- und Heilanstalten
  beziehungsweise in diesen vergleichbaren Einrichtungen der Gebietskörperschaften, Gemeindeverbände, Kirchen oder in
  privaten Einrichtungen, sofern diese funktional für einen Jugendwohlfahrtsträger tätig wurden, Opfer eines vorsätzlichen
  Gewaltdeliktes im Sinne des Strafgesetzbuches – StGB, BGBl. Nr. 60/1974, in der geltenden Fassung, wurden.“
* **§ 3 Abs 1 HOG:** „Zur Entscheidung in Angelegenheiten nach diesem Bundesgesetz sind zuständig: 1. für Bezieher einer
  Pension, eines Ruhegenusses oder eines Rehabilitationsgeldes nach dem a) Allgemeinen Sozialversicherungsgesetz (ASVG),
  […] b) Gewerblichen Sozialversicherungsgesetz (GSVG), […] c) Freiberuflichen Sozialversicherungsgesetz (FSVG), […]
  d) Bauern-Sozialversicherungsgesetz (BSVG), […] e) Pensionsgesetz 1965 (PG 1965), BGBl. Nr. 340, der für die Gewährung
  der Pension, des Ruhegenusses oder die Feststellung des Anspruches auf Rehabilitationsgeld zuständige
  Sozialversicherungsträger. 2. für alle sonstigen Antragsteller das Bundesamt für Soziales und Behindertenwesen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "HOG §1" --gericht Justiz` (das Gesetz heißt im RIS „HOG“; die Abfragen „Heimopferrentengesetz“ und
„HOPFRG“ ergeben keinen Treffer, für „HOG §2“, „HOG §3“, „HOG §5“ und „HOG §15“ gibt es keine Rechtssätze); `ris.py judikatur
"Heimopferrentengesetz" --gericht Vwgh`, `--gericht Vfgh` und `--gericht Lvwg`: je 0 Treffer. Von den fünf Rechtssätzen zu
„HOG §1“ gehören vier zum Gesetz (der fünfte, RS0008274, betrifft ein Testament). Gelesen sind die Rechtssätze, nicht die
vollen Entscheidungstexte.

* **RS0143764 (OGH 10 ObS 41/26s, 19. 5. 2026, ECLI:AT:OGH0002:2026:RS0143764):** „Der Anspruch auf eine Rentenleistung nach
  dem Heimopferrentengesetz hängt auch für die in § 1 Abs 4 HOG genannten Personen davon ab, dass sie nicht im Erwerbsleben
  stehen, also das Regelpensionsalter erreicht haben, eine Eigenpension beziehen oder Beziehern einer Eigenpension gemäß § 1
  Abs 3 oder 3a HOG gleichgestellt sind.“ Das Modell folgt dem: Die Rentenvoraussetzung (`rentenvoraussetzung`) gilt für jeden
  Weg zum Opferstatus (`Weg`), auch für Abs 4 (`rentenvoraussetzung_fuer_jeden_weg`). Das geht über den Wortlaut des Abs 4
  hinaus, der selbst keine Pensionsvoraussetzung nennt (Begründung nicht gelesen: nur der Rechtssatz liegt vor).
* **RS0133504 (OGH 10 ObS 148/20t u. a., ECLI:AT:OGH0002:2021:RS0133504):** „Das für den Anspruch auf eine Heimopferrente
  erforderliche Tatbestandsmerkmal ‚im Rahmen einer Unterbringung‘ nach § 1 Abs 1 HOG ist im Falle einer Klägerin, die als
  ‚Lehrling‘ in einem Kloster beschäftigt war und während ihrer Beschäftigung dort in einem Knabeninternat untergebracht
  war, nicht erfüllt.“ Das Modell hat dafür die Wertung `Fall.unterbringung`; diese Entscheidung ist ein Beispiel für `nein`
  (`unterbringung_nein_beispiel`), kein Satz über andere Lehrlings- oder Internatsfälle.
* **RS0133503 (OGH 10 ObS 148/20t, 10 ObS 103/21a, ECLI:AT:OGH0002:2021:RS0133503):** Die Entschädigungsleistung einer
  kirchlichen Stiftung „hat (nur) zur Folge, dass sein Opferstatus (die erlittene Gewalt), nicht mehr gesondert zu prüfen
  ist“; die weiteren Anspruchsvoraussetzungen sind weiter zu prüfen. Im Modell: Beim Weg `entschaedigung` fällt die
  Wahrscheinlichmachung weg (`Fall.glaubhaft` zählt nicht), die Unterbringung und die Rentenvoraussetzung nicht
  (`entschaedigung_glaubhaft_gleichgueltig`, `entschaedigung_unterbringung_zaehlt`).
* **RS0133915 (OGH 10 ObS 103/21a, 25. 1. 2022, ECLI:AT:OGH0002:2022:RS0133915):** Ein Schadenersatzanspruch gegen den
  Schädiger steht dem Anspruch auf Heimopferrente nicht entgegen, „[d]abei kommt es nicht darauf an, ob die Person den
  Schadenersatzanspruch gegen den Schädiger geltend gemacht hat“. Das Modell kennt keinen Schadenersatz; es gibt dafür kein
  Feld (der Satz verlangt nichts, was fehlen könnte; `Nicht modelliert`).

## Befunde

* **Feststehende Mängel gehen vor offenen Wertungen (`pruefen_zeitraum_vor_wertung`, `pruefen_rente_vor_wertung`):** Liegt die
  Gewalt außerhalb des Zeitraums oder fehlt die Rentenvoraussetzung, ist das Ergebnis der Mangel, auch wenn alle Wertungen
  offen sind. Die Grenzen des Zeitraums (10. 5. 1945, 31. 12. 1999) sind beidseitig geprüft (`zeitraum_grenzen`).
* **Die Rentenvoraussetzung gilt für jeden Weg (`rentenvoraussetzung_fuer_jeden_weg`):** Das Modell setzt sie nach RS0143764 für
  alle drei Wege (Entschädigung, Abs 2, Abs 4) voraus. Wer die Wertungen bejaht, aber keine Pension, kein Regelpensionsalter
  und keine Gleichstellung hat, bekommt `keineRentenvoraussetzung` (`beispiel_keine_rente`), nicht `anspruch`; § 5 Abs 7 HOG
  sieht für diesen Fall einen Feststellungsbescheid über die übrigen Voraussetzungen vor (`Verfahren.lean`, nicht modelliert).
* **Offen bleibt offen, wo die Wertungen entscheiden (`pruefen_monoton`):** Mit den Wertungen `unterbringung` und `glaubhaft`
  ist `pruefen` in beiden monoton: Wird eine offene Wertung entschieden, ändert sich ein entschiedenes Ergebnis nie.
* **Die Zuständigkeit folgt der Pension (`traeger_pension`, `traeger_sonst`):** Wer eine Pension nach ASVG, GSVG, FSVG, BSVG oder
  PG 1965 bezieht, wendet sich an deren Träger; alle anderen an das Bundesamt für Soziales und Behindertenwesen.

## Nicht modelliert

* **Alter beim Weg `entschaedigung`:** Abs 1 nennt „als Kinder oder Jugendliche“ nur bei Kranken-, Psychiatrie- und Heilanstalten; das
  Modell fragt das Alter nur beim Weg `glaubhaftAnstalt` ab (`alterErforderlich`), nicht danach, welche Einrichtung hinter einer
  erhaltenen Entschädigung steht.
* **Regelpensionsalter** (§§ 253 und 617 Abs 11 ASVG): ist Tatsache (`regelpensionsalterErreicht`); das Modell rechnet es nicht aus.
* **Zusammentreffen mehrerer Ansprüche und Zuständigkeitszweifel** (§ 4); **Mitwirkung und Datenverarbeitung** (§§ 11, 12);
  **Rentenkommission** (§ 15) und ihre Befassung; **Projektförderung** (§ 16); Kostenersatz (§ 14).
* Ob eine Einrichtung „vergleichbar“ ist, ob eine Person „im Rahmen einer Unterbringung“ Gewalt erlitt und ob sie die Gewalt
  „wahrscheinlich gemacht“ hat, sind Wertungen (`Wertung`), keine Rechnungen; der Schadenersatz (RS0133915) kommt nicht vor.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HOPFRG.Anspruch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Zeitraum der Gewalt -/

/-- § 1 Abs 1, 2 und 4 HOG: Die Gewalt liegt „nach dem 9. Mai 1945 bis zum 31. Dezember 1999“, also vom 10. Mai 1945 bis
    einschließlich 31. Dezember 1999. -/
def imZeitraum (d : Datum) : Bool :=
  Datum.le ⟨1945, 5, 10⟩ d && Datum.le d ⟨1999, 12, 31⟩

/-- **Grenzen beidseitig (§ 1 Abs 1 HOG):** Der 9. Mai 1945 und der 1. Jänner 2000 liegen außerhalb, der 10. Mai 1945 und der
    31. Dezember 1999 innerhalb. -/
theorem zeitraum_grenzen :
    imZeitraum ⟨1945, 5, 9⟩ = false ∧ imZeitraum ⟨1945, 5, 10⟩ = true ∧
    imZeitraum ⟨1999, 12, 31⟩ = true ∧ imZeitraum ⟨2000, 1, 1⟩ = false := by decide

/-! ## Wege zum Opferstatus -/

/-- Die drei Wege zum Opferstatus: § 1 Abs 1 (erhaltene Entschädigungsleistung), Abs 2 (Pension oder Regelpensionsalter, aber
    keine Entschädigung; Gewalt in Heim oder Pflegefamilie wahrscheinlich gemacht) und Abs 4 (Gleichstellung bei Gewalt in
    Kranken-, Psychiatrie- und Heilanstalten oder vergleichbaren Einrichtungen, wahrscheinlich gemacht). -/
inductive Weg where
  /-- § 1 Abs 1: Entschädigungsleistung eines Heim-, Jugendwohlfahrts- oder Krankenhausträgers erhalten. -/
  | entschaedigung
  /-- § 1 Abs 2: kein Ansuchen oder abgelehnt; Opfer eines vorsätzlichen Gewaltdelikts in Heim oder Pflegefamilie
      wahrscheinlich gemacht. -/
  | glaubhaftHeim
  /-- § 1 Abs 4: als Kind oder Jugendlicher in Kranken-, Psychiatrie- oder Heilanstalt oder vergleichbarer Einrichtung
      wahrscheinlich Opfer eines vorsätzlichen Gewaltdelikts. -/
  | glaubhaftAnstalt
  deriving DecidableEq, Repr

/-- Die Tatsachen zur Rentenvoraussetzung nach § 1 Abs 1 (Eigenpension, Regelpensionsalter) und den Gleichstellungen des
    Abs 3 und 3a. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Pensionslage where
  /-- Eigenpension zuerkannt (§ 1 Abs 1). -/
  eigenpension : Bool
  /-- Regelpensionsalter (§§ 253, 617 Abs 11 ASVG) erreicht (§ 1 Abs 1, Abs 2). -/
  regelpensionsalterErreicht : Bool
  /-- Laufende Geldleistung nach den Mindestsicherungsgesetzen der Länder bei auf Dauer festgestellter Arbeitsunfähigkeit
      (§ 1 Abs 3 erster Teil). -/
  mindestsicherungArbeitsunfaehig : Bool
  /-- Rehabilitationsgeld, Waisenpension oder Waisenversorgungsgenuss wegen Erwerbsunfähigkeit, für die Dauer des Bezugs
      (§ 1 Abs 3). -/
  rehaOderWaisenpensionErwerbsunfaehig : Bool
  /-- Angehörigeneigenschaft nach § 123 Abs 4 Z 2 lit a ASVG oder entsprechenden Regelungen, für deren Dauer (§ 1 Abs 3). -/
  angehoerigeneigenschaft : Bool
  /-- Auf Dauer festgestellte Arbeitsunfähigkeit, aber keine laufende Geldleistung ausschließlich wegen der Berücksichtigung
      des Einkommens anderer Personen (§ 1 Abs 3a). -/
  keineLeistungNurWegenFremdeinkommen : Bool
  deriving DecidableEq, Repr

/-- Gleichstellung mit einem Bezieher einer Eigenpension nach § 1 Abs 3 und Abs 3a HOG. -/
def gleichgestellt (p : Pensionslage) : Bool :=
  p.mindestsicherungArbeitsunfaehig || p.rehaOderWaisenpensionErwerbsunfaehig || p.angehoerigeneigenschaft ||
    p.keineLeistungNurWegenFremdeinkommen

/-- Die Rentenvoraussetzung: Eigenpension, Erreichen des Regelpensionsalters oder Gleichstellung (§ 1 Abs 1 und 3, 3a; für
    alle Wege nach RS0143764). -/
def rentenvoraussetzung (p : Pensionslage) : Bool :=
  p.eigenpension || p.regelpensionsalterErreicht || gleichgestellt p

/-- Der Fall: Tatsachen (Zeitpunkt der Gewalt, Weg, Pensionslage, Alter bei Anstaltsunterbringung) und die Wertungen
    (Unterbringung, Wahrscheinlichmachen). Die Wertungen haben die Voreinstellung `offen`. -/
structure Fall where
  /-- Der Tag, an dem die Gewalt erlitten wurde (bei mehreren Taten: eine Tat, die den Zeitraum erfüllt). -/
  gewaltAm : Datum
  /-- Der Weg zum Opferstatus (Abs 1, 2 oder 4). -/
  weg : Weg
  /-- Bei Abs 4 und bei Anstaltsunterbringung nach Abs 1: Die Person war damals Kind oder Jugendlicher
      („als Kinder oder Jugendliche“). Für Heime und Pflegefamilien ist es nicht erforderlich. -/
  alsKindOderJugendlicher : Bool
  /-- Die Tatsachen zur Rentenvoraussetzung. -/
  pension : Pensionslage
  /-- Wertung: Die Gewalt erfolgte „im Rahmen einer Unterbringung“ in einer genannten Einrichtung oder Pflegefamilie
      (RS0133504). -/
  unterbringung : Wertung := .offen
  /-- Wertung: Die Person hat ein vorsätzliches Gewaltdelikt „wahrscheinlich gemacht“ (Abs 2 und 4; beim Weg
      `entschaedigung` nicht geprüft, RS0133503). -/
  glaubhaft : Wertung := .offen

/-- Das Ergebnis der Prüfung des Personenkreises. Feststehende Mängel sind eigene Ausgänge, `offen` heißt: das Modell
    entscheidet die Wertungen nicht. -/
inductive Ergebnis where
  /-- Alle Voraussetzungen des § 1 sind nach den Eingaben erfüllt. -/
  | anspruch
  /-- Die Gewalt liegt nicht zwischen 10. 5. 1945 und 31. 12. 1999. -/
  | gewaltAusserhalbZeitraum
  /-- Anstaltsunterbringung, aber nicht als Kind oder Jugendlicher (§ 1 Abs 1 und 4 „als Kinder oder Jugendliche“). -/
  | nichtKindOderJugendlicher
  /-- Weder Eigenpension noch Regelpensionsalter noch Gleichstellung (§ 1 Abs 1, 3, 3a; RS0143764). -/
  | keineRentenvoraussetzung
  /-- Die Wertungen fallen verneinend aus: keine Unterbringung oder Gewalt nicht wahrscheinlich gemacht. -/
  | keinOpferstatus
  /-- Die Wertungen sind nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Flache Verfeinerung: nur `offen` ist offen. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Die Wertung, die für den Weg zählt: bei `entschaedigung` nur die Unterbringung (RS0133503: der Opferstatus wird nicht mehr
    gesondert geprüft), bei den anderen beiden Wegen Unterbringung und Wahrscheinlichmachen (Kleene-„und“). -/
def opferWertung (f : Fall) : Wertung :=
  match f.weg with
  | .entschaedigung => f.unterbringung
  | .glaubhaftHeim | .glaubhaftAnstalt => Wertung.und f.unterbringung f.glaubhaft

/-- Ob für den Weg das Alter eine Tatsachenvoraussetzung ist: bei Anstaltsunterbringung („als Kinder oder Jugendliche“).
    Beim Weg `entschaedigung` ist nicht zu unterscheiden, ob Heim oder Anstalt: das Modell fragt das Alter dort nicht ab
    (`Nicht modelliert`; Lesart: Abs 1 nennt „als Kinder oder Jugendliche“ nur bei den Anstalten). -/
def alterErforderlich (w : Weg) : Bool :=
  match w with
  | .glaubhaftAnstalt => true
  | _ => false

/-- Das Alter ist unproblematisch: kein Anstaltsweg oder die Person war Kind oder Jugendlicher. -/
def alterOk (f : Fall) : Bool := !alterErforderlich f.weg || f.alsKindOderJugendlicher

/-- Die Wertungen ändern das Alter nicht (nur Tatsachen gehen ein). -/
@[simp] theorem alterOk_mit (f : Fall) (u g : Wertung) :
    alterOk { f with unterbringung := u, glaubhaft := g } = alterOk f := rfl

/-- Die Wertung `glaubhaft` ändert das Alter nicht. -/
@[simp] theorem alterOk_glaubhaft (f : Fall) (g : Wertung) : alterOk { f with glaubhaft := g } = alterOk f := rfl

/-- Die Wertung `unterbringung` ändert das Alter nicht. -/
@[simp] theorem alterOk_unterbringung (f : Fall) (u : Wertung) : alterOk { f with unterbringung := u } = alterOk f := rfl

/-- Von den Wertungen abhängiger Ausgang: `ja` → `anspruch`, `nein` → `keinOpferstatus`, `offen` → `offen`. -/
def ausgang : Wertung → Ergebnis
  | .ja => .anspruch
  | .nein => .keinOpferstatus
  | .offen => .offen

/-- **Die Prüfung des § 1 HOG.** Reihenfolge: zuerst feststehende Mängel (Zeitraum, Alter, Rentenvoraussetzung), dann die
    Wertungen (`opferWertung`, `ausgang`). -/
def pruefen (f : Fall) : Ergebnis :=
  if !imZeitraum f.gewaltAm then .gewaltAusserhalbZeitraum
  else if !alterOk f then .nichtKindOderJugendlicher
  else if !rentenvoraussetzung f.pension then .keineRentenvoraussetzung
  else ausgang (opferWertung f)

/-! ## Sätze -/

/-- Eine Pensionslage ohne jede Voraussetzung (Beispiel). -/
def ohnePension : Pensionslage :=
  { eigenpension := false, regelpensionsalterErreicht := false, mindestsicherungArbeitsunfaehig := false,
    rehaOderWaisenpensionErwerbsunfaehig := false, angehoerigeneigenschaft := false,
    keineLeistungNurWegenFremdeinkommen := false }

/-- Eine Pensionslage mit Eigenpension (Beispiel). -/
def mitEigenpension : Pensionslage := { ohnePension with eigenpension := true }

/-- **Satz (feststehende Mängel vor offenen Wertungen, Zeitraum):** Liegt die Gewalt außerhalb des Zeitraums, ist das
    Ergebnis `gewaltAusserhalbZeitraum`, was auch immer die Wertungen sind. -/
theorem pruefen_zeitraum_vor_wertung (f : Fall) (h : imZeitraum f.gewaltAm = false) :
    pruefen f = .gewaltAusserhalbZeitraum := by
  simp [pruefen, h]

/-- **Satz (feststehende Mängel vor offenen Wertungen, Rente):** Liegt die Gewalt im Zeitraum, das Alter passt und fehlt die
    Rentenvoraussetzung, ist das Ergebnis `keineRentenvoraussetzung`, was auch immer die Wertungen sind. -/
theorem pruefen_rente_vor_wertung (f : Fall) (h1 : imZeitraum f.gewaltAm = true)
    (h2 : alterOk f = true) (h3 : rentenvoraussetzung f.pension = false) :
    pruefen f = .keineRentenvoraussetzung := by
  simp [pruefen, h1, h2, h3]

/-- **Satz (Rentenvoraussetzung für jeden Weg, RS0143764):** Ergibt `pruefen` bei irgendeinem Weg `anspruch`, ist die
    Rentenvoraussetzung erfüllt: Kein Weg führt ohne Pension, Regelpensionsalter oder Gleichstellung zum Anspruch. -/
theorem rentenvoraussetzung_fuer_jeden_weg (f : Fall) (h : pruefen f = .anspruch) :
    rentenvoraussetzung f.pension = true := by
  by_cases h3 : rentenvoraussetzung f.pension = true
  · exact h3
  · have h3' : rentenvoraussetzung f.pension = false := by simpa using h3
    unfold pruefen at h
    by_cases a : imZeitraum f.gewaltAm = false <;> by_cases b : alterOk f = false <;> simp_all
/-- **Satz (Entschädigung: Wahrscheinlichmachen gleichgültig, RS0133503):** Beim Weg `entschaedigung` ändert die Wertung
    `glaubhaft` das Ergebnis nicht. -/
theorem entschaedigung_glaubhaft_gleichgueltig (f : Fall) (g : Wertung) (h : f.weg = .entschaedigung) :
    pruefen { f with glaubhaft := g } = pruefen f := by
  unfold pruefen
  rw [alterOk_glaubhaft]
  simp only [opferWertung, h]

/-- **Satz (Entschädigung: Unterbringung zählt, RS0133503 und RS0133504):** Beim Weg `entschaedigung` mit Wertung
    `unterbringung = nein` kommt bei sonst erfüllten Voraussetzungen `keinOpferstatus` heraus, nicht `anspruch`. -/
theorem entschaedigung_unterbringung_zaehlt (f : Fall) (h : f.weg = .entschaedigung) (h1 : imZeitraum f.gewaltAm = true)
    (h3 : rentenvoraussetzung f.pension = true) (hu : f.unterbringung = .nein) :
    pruefen f = .keinOpferstatus := by
  have hk : alterOk f = true := by simp [alterOk, alterErforderlich, h]
  simp [pruefen, opferWertung, ausgang, h1, h3, hu, hk, h]

/-- **Satz (Monotonie in den Wertungen, `Monoton` aus `Grundlagen.WertungSchnittstelle`):** Für feste Tatsachen ist `pruefen`
    in den beiden Wertungen monoton: Wird eine offene Wertung entschieden, ändert sich ein entschiedenes Ergebnis nicht. -/
theorem pruefen_monoton (f : Fall) :
    Monoton (fun p : Wertung × Wertung => pruefen { f with unterbringung := p.1, glaubhaft := p.2 }) := by
  intro ⟨u, g⟩ ⟨u', g'⟩ h
  obtain ⟨h1, h2⟩ := h
  have h1' : u = .offen ∨ u = u' := h1
  have h2' : g = .offen ∨ g = g' := h2
  show _ = Ergebnis.offen ∨ _ = _
  by_cases hz : imZeitraum f.gewaltAm = true
  · by_cases hk : alterOk f = true
    · by_cases hr : rentenvoraussetzung f.pension = true
      · simp only [pruefen, hz, hk, hr, opferWertung, alterOk_mit]
        simp only [Bool.not_true, ite_false, Bool.false_eq_true]
        cases hw : f.weg <;> simp only [] <;>
          rcases h1' with rfl | rfl <;> rcases h2' with rfl | rfl <;>
          (try cases u) <;> (try cases u') <;> (try cases g) <;> (try cases g') <;> simp [ausgang, Wertung.und]
      · right; simp [pruefen, hz, hk, hr]
    · right; simp [pruefen, hz, hk]
  · right; simp [pruefen, hz]

/-! ## Entscheidungsträger (§ 3 Abs 1) -/

/-- Die Pensionssysteme des § 3 Abs 1 Z 1 HOG. -/
inductive Pensionssystem where
  | asvg | gsvg | fsvg | bsvg | pg1965
  deriving DecidableEq, Repr

/-- Der Entscheidungsträger nach § 3 Abs 1 HOG. -/
inductive Traeger where
  /-- Z 1: der für Pension, Ruhegenuss oder Rehabilitationsgeld zuständige Träger des genannten Systems. -/
  | pensionstraeger (s : Pensionssystem)
  /-- Z 2: das Bundesamt für Soziales und Behindertenwesen, für alle sonstigen Antragsteller. -/
  | bundesamtSozialesBehindertenwesen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 HOG: `some s` bei Bezug einer Pension, eines Ruhegenusses oder von Rehabilitationsgeld nach dem System `s`;
    `none` für alle sonstigen Antragsteller. -/
def traeger : Option Pensionssystem → Traeger
  | some s => .pensionstraeger s
  | none => .bundesamtSozialesBehindertenwesen

/-- Ausgewiesen (Definitionsentfaltung, `rfl`) **(§ 3 Abs 1 Z 1):** Wer Pension, Ruhegenuss oder Rehabilitationsgeld aus einem der fünf Systeme bezieht, wendet sich an dessen Träger. -/
theorem traeger_pension (s : Pensionssystem) : traeger (some s) = .pensionstraeger s := rfl

/-- Ausgewiesen (Definitionsentfaltung, `rfl`) **(§ 3 Abs 1 Z 2):** Alle sonstigen Antragsteller wenden sich an das Bundesamt für Soziales und Behindertenwesen. -/
theorem traeger_sonst : traeger none = .bundesamtSozialesBehindertenwesen := rfl

/-! ## Nicht-Leerheit und Beispiele -/

/-- Ein Beispielfall: Gewalt 1975, Weg Entschädigung, Eigenpension, alle Wertungen bejaht (Annahme in den Beispielen: die
    Wertungen sind entschieden, nicht von der Voreinstellung). -/
def muster : Fall :=
  { gewaltAm := ⟨1975, 6, 1⟩, weg := .entschaedigung, alsKindOderJugendlicher := true, pension := mitEigenpension,
    unterbringung := .ja, glaubhaft := .ja }

/-- **Alle Ausgänge von `pruefen` sind erreichbar:** `anspruch`, `gewaltAusserhalbZeitraum`, `nichtKindOderJugendlicher`,
    `keineRentenvoraussetzung`, `keinOpferstatus` und `offen`. -/
theorem alle_ausgaenge :
    pruefen muster = .anspruch ∧
    pruefen { muster with gewaltAm := ⟨2000, 1, 1⟩ } = .gewaltAusserhalbZeitraum ∧
    pruefen { muster with weg := .glaubhaftAnstalt, alsKindOderJugendlicher := false } = .nichtKindOderJugendlicher ∧
    pruefen { muster with pension := ohnePension } = .keineRentenvoraussetzung ∧
    pruefen { muster with unterbringung := .nein } = .keinOpferstatus ∧
    pruefen { muster with unterbringung := .offen } = .offen := by decide

/-- **Beispiel (keine Pension trotz bejahter Wertungen, § 1 Abs 1 und RS0143764):** Wer als Kind in einer Anstalt Gewalt
    erlitt (Abs 4, bejaht), aber weder Eigenpension noch Regelpensionsalter noch Gleichstellung hat, hat noch keinen
    Anspruch. -/
theorem beispiel_keine_rente :
    pruefen { muster with weg := .glaubhaftAnstalt, pension := ohnePension } = .keineRentenvoraussetzung := by decide

/-- **Beispiel (Gleichstellung, § 1 Abs 3):** Dauerhafte Arbeitsunfähigkeit mit Mindestsicherung ersetzt die Eigenpension. -/
theorem beispiel_gleichstellung :
    pruefen { muster with pension := { ohnePension with mindestsicherungArbeitsunfaehig := true } } = .anspruch := by decide

/-- **Beispiel (§ 1 Abs 3a):** Auch wer die Mindestsicherung nur wegen des Einkommens anderer Personen nicht bezieht, ist
    gleichgestellt. -/
theorem beispiel_abs3a :
    pruefen { muster with pension := { ohnePension with keineLeistungNurWegenFremdeinkommen := true } } = .anspruch := by decide

/-- **Beispiel (RS0133504):** Wird die Unterbringung verneint (die Lehrlingsentscheidung), ist auch bei erhaltener
    Entschädigung kein Opferstatus gegeben. -/
theorem unterbringung_nein_beispiel :
    pruefen { muster with unterbringung := .nein } = .keinOpferstatus := by decide

/-- **Beispiel (Abs 2, Wahrscheinlichmachen offen):** Ohne Entschädigung hängt der Anspruch an beiden Wertungen: Ist die
    Gewalt nicht wahrscheinlich gemacht, kommt `keinOpferstatus`, ist sie offen, kommt `offen`. -/
theorem beispiel_abs2 :
    pruefen { muster with weg := .glaubhaftHeim, glaubhaft := .nein } = .keinOpferstatus ∧
    pruefen { muster with weg := .glaubhaftHeim, glaubhaft := .offen } = .offen := by decide

/-- **Beispiel (feststehend vor offen):** Mit offenen Wertungen und ohne Rentenvoraussetzung ist das Ergebnis der Mangel. -/
theorem beispiel_mangel_vor_offen :
    pruefen { muster with pension := ohnePension, unterbringung := .offen } = .keineRentenvoraussetzung := by decide

end AustrianLawLean.HOPFRG.Anspruch
