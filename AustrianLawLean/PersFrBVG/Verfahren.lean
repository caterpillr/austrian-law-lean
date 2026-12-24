import AustrianLawLean.PersFrBVG.Katalog
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BFAVG.Schubhaftkontrolle

/-!
# Strafen der Verwaltung, Freilassung, Überprüfung binnen einer Woche (Art 3, 5 und 6 PersFrBVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. PersFrBVG (BGBl. Nr. 684/1988, Gesetzesnummer 10000950): Art 3 (`NOR12012286`),
Art 5 (`NOR12012289`), Art 6 (`NOR12012291`). Keine kundgemachte künftige Fassung. **Rang:** Verfassungsrang.

Zitate:
* **Art 3 Abs 1:** „Auf Grund einer mit Strafe bedrohten Handlung darf nur ein Gericht auf Freiheitsentzug erkennen.“
* **Art 3 Abs 2:** „Die Verhängung einer Freiheitsstrafe und die Festsetzung von Ersatzfreiheitsstrafen durch Verwaltungsbehörden dürfen jedoch vorgesehen werden, wenn das Ausmaß des
  angedrohten Freiheitsentzuges je sechs Wochen, soweit die Entscheidung einer unabhängigen Behörde obliegt, je drei Monate nicht übersteigt.“
* **Art 3 Abs 3:** „Wird eine Freiheitsstrafe nicht von einer unabhängigen Behörde verhängt oder eine Ersatzfreiheitsstrafe nicht von ihr festgesetzt, so muß die Anfechtung der Entscheidung bei
  einer solchen Behörde in vollem Umfang und mit aufschiebender Wirkung gewährleistet sein.“
* **Art 5 Abs 1:** „Wer auf Grund des Verdachtes einer mit gerichtlicher oder finanzbehördlicher Strafe bedrohten Handlung angehalten wird, hat das Recht auf Beendigung des Verfahrens, das wegen der
  gegen ihn erhobenen Anschuldigung eingeleitet worden ist, innerhalb angemessener Frist oder auf Freilassung während des Verfahrens.“
* **Art 5 Abs 2:** „Wenn gelindere Mittel ausreichen, ist vom Freiheitsentzug abzusehen. Wer wegen einer nicht mit schwerer Strafe bedrohten Handlung angehalten wird, um ihn daran zu hindern, sich
  dem Verfahren zu entziehen, ist jedenfalls freizulassen, wenn er eine vom Gericht oder von den gesetzlich zur Ausübung richterlicher Funktionen ermächtigten Beamten unter Bedachtnahme auf das Gewicht
  der ihm zur Last gelegten strafbaren Handlung, seine persönlichen Verhältnisse und das Vermögen des die Sicherheit Leistenden festgesetzte Sicherheit beistellt; zusätzliche gelindere Mittel zur
  Sicherung des Verfahrens sind zulässig.“
* **Art 6 Abs 1:** „Jedermann, der festgenommen oder angehalten wird, hat das Recht auf ein Verfahren, in dem durch ein Gericht oder durch eine andere unabhängige Behörde über die Rechtmäßigkeit des
  Freiheitsentzuges entschieden und im Falle der Rechtswidrigkeit seine Freilassung angeordnet wird. Die Entscheidung hat binnen einer Woche zu ergehen, es sei denn, die Anhaltung hätte vorher geendet.“
* **Art 6 Abs 2:** „Im Fall einer Anhaltung von unbestimmter Dauer ist deren Notwendigkeit in angemessenen Abständen durch ein Gericht oder durch eine andere unabhängige Behörde zu überprüfen.“

## Rechtsprechung

* **VfGH E4272/2019** (ECLI:AT:VFGH:2020:E4272.2019, 26. 6. 2020, Volltext im RIS gelesen): »Die gemäß Art6 Abs1 letzter Satz PersFrSchG gebotene Frist von einer Woche ist grundsätzlich ab dem Einlangen einer Beschwerde bei der zuständigen Behörde zu berechnen«; der Verfassungsgesetzgeber habe »unabhängig von behördeninternen Vorgängen eine einwöchige Frist als Obergrenze festgelegt«. Im Anlassfall langte die Schubhaftbeschwerde am 15. 10. 2019
  um 18:04 Uhr beim Bundesverwaltungsgericht ein, die Frist endete am 22. 10. 2019, die Entscheidung am 23. 10. 2019 war verspätet und verletzte das Recht auf persönliche Freiheit (Praxisfall 20,
  `Praxisfaelle.SchubhaftWochenfrist`). `art6_obergrenze` und `pruefeArt6` rechnen so.
* **OGH RS0112353** (ECLI:AT:OGH0002:1999:RS0112353): »Die im [...] Art 6 Abs 1 PersFrschG verfassungsrechtlich verankerte Frist von einer Woche gilt nur für die erstmalige Überprüfung der Rechtmäßigkeit des
  Freiheitsentzuges durch ein Gericht oder durch eine unabhängige Behörde. Für die weitere Anhaltung von unbestimmter Dauer verlangt Art 6 Abs 2 PersFrschG hingegen nur deren Überprüfung in angemessenen Abständen«
  (`Ueberpruefung.erstmalig`, `PruefungErgebnis.folgepruefung`).
* **VfGH G164/2020 ua** (ECLI:AT:VFGH:2020:G164.2020, 7. 10. 2020): Der Freiheitsentzug könne unverhältnismäßig werden, wenn er eine Höchstdauer überschreitet (`PersFrBVG.Katalog`); Art 5 Abs 2 verlangt
  gelindere Mittel, wenn sie ausreichen (`Freilassung.gelindereMittelReichen`).

## Rechenregeln

* **Art 6 Abs 1 (Obergrenze):** Die Frist beginnt mit dem Einlangen der Beschwerde bei der zuständigen Behörde und endet nach sieben Tagen, `einlangen + 7`, **ohne** Verschiebung auf den nächsten Werktag. Die Rechtsprechung nennt die Woche eine
  „Obergrenze“ „unabhängig von behördeninternen Vorgängen“; die Verschiebung nach §§ 32, 33 AVG verlängert die Haft und verträgt sich damit nicht mit dem Wortlaut „binnen einer Woche“ (Spannung unten). Im Anschluss
  `BFAVG.Schubhaftkontrolle.entscheidungSpaetestens` hat die Wochenfrist des § 22a BFA-VG beide Enden, ohne und mit Verschiebung; `art6_hoechstens_bfavg` zeigt, dass die Grenze des Art 6 dort das frühere Ende ist, `art6_bfavg_beispiel`, dass das spätere Ende danach liegen kann.
* **Zugang, nicht Erlassung allein:** Nach dem VfGH hat das Verwaltungsgericht Vorkehrungen zu treffen, dass seine Entscheidung „dem Beschwerdeführer (gegebenenfalls seinem Rechtsvertreter) und der vor dem Verwaltungsgericht belangten Behörde zugeht“, spätestens innerhalb einer Woche (E4272/2019, Begründung III. 3.). `Ueberpruefung.entscheidung` ist daher der Tag des Zugehens (im Anlassfall fielen Erlassung und Zustellung am 23. 10. 2019 zusammen).
* **Zählung in Tagen:** Das Einlangen ist ein Kalendertag (`AVG.Fristen.Tag`). Die Stunde des Einlangens ändert die Frist nicht: Eine um 18:04 Uhr eingelangte Beschwerde hat dieselbe Frist wie eine um 8:00 Uhr eingelangte (so im
  Anlassfall VfGH E4272/2019: Einlangen 15. 10., Ende 22. 10.). Ob die Entscheidung am Tag des Fristendes noch rechtzeitig ist, folgt daraus: ja, bis zum Ende dieses Tages (Lesart, `art6_grenze_beidseitig`).
* **Anhaltung vorher beendet:** Endet die Anhaltung **vor** dem Fristende (`anhaltungEnde < einlangen + 7`), entfällt die Pflicht zur Entscheidung („es sei denn, die Anhaltung hätte vorher geendet“). Endet sie genau am letzten Tag, bleibt die Pflicht
  bestehen (Lesart zugunsten des Betroffenen; der Wortlaut „vorher“ nennt nicht, vor wann).
* **Art 3 Abs 2 mit Monaten:** Drei Monate sind je nach Beginn 89 bis 92 Tage lang; Drohungen in Tagen, die zwischen 89 und 92 liegen, sind `offen`, nicht „zulässig“ (`Dauer.innerhalbDreiMonaten`). Sechs Wochen sind 42 Tage.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Art 3: Ob eine Behörde „unabhängig“ ist und ob die Anfechtung „in vollem Umfang“ gewährleistet ist, sind Wertungen (Voreinstellung `offen`); `artikel3` verbindet sie mit Kleene-„und“, ein feststehender Mangel schlägt Offen
  (`artikel3_nein_bleibt`).
* Art 5: „Gelindere Mittel ausreichen“, „schwere Strafe“ und „angemessene Frist“ sind Wertungen. Das Ergebnis `Freilassung.keinePflichtAusSatz2` heißt **nur**, dass Art 5 Abs 2 Satz 2 keine Freilassung gebietet; es heißt nicht, dass die
  Anhaltung rechtmäßig ist (`gelindere_mittel_gehen_vor`).

## Befunde

* **Die Obergrenze gilt für jede Behörde (`art6_obergrenze`):** Entscheidet das Gericht am achten Tag nach dem Einlangen, ist das verspätet, gleich wie gut es begründet ist.
* **Grenzen beidseitig (`art6_grenze_beidseitig`, `drei_monate_grenzen`):** Eine Entscheidung am siebenten Tag nach dem Einlangen ist rechtzeitig, am achten nicht; 89 Tage Strafandrohung sind sicher innerhalb von drei Monaten, 93 sicher nicht.
* **Ein Ende der Anhaltung vor dem Fristende entbindet (`anhaltung_vorher_beendet`), ein Ende am letzten Tag nicht.**

## Nicht modelliert

* Die Hemmung der Frist durch einen Mängelbehebungsauftrag (§ 22a Abs 2 Satz 2 BFA-VG, `BFAVG.Schubhaftkontrolle`): Das PersFrBVG sagt sie nicht; hier nicht Teil von Art 6.
* Die Zuständigkeit (Bundesverwaltungsgericht, Landesverwaltungsgericht, Strafgericht), die Anfechtung im Einzelnen, die Haftprüfung nach StPO und die Rechtsfolgen einer verspäteten Entscheidung (Genugtuung: `PersFrBVG.Genugtuung`).
* Art 5 Abs 1 nur als Wertung über die Dauer des Verfahrens (keine Rechenregel zur „angemessenen Frist“); Art 5 Abs 2 Satz 2 nur für den Grund Z 2 lit b erste Alternative (Entziehen), die Beeinträchtigung von
  Beweismitteln (zweite Alternative) steht im Katalog unter demselben Grund (`Freiheitsgrund.verfahrensentziehung`; Lesart, siehe unten).

## Spannungen

* **Art: Höchstgericht.** Die Wochenfrist ohne Verschiebung (VfGH E4272/2019: »Obergrenze«) und die Verschiebung nach §§ 32, 33 AVG führen zu verschiedenen Endtagen (18. 12. 2026: 25. 12. gegen 28. 12.). Dieses Modell zu Art 6
  folgt dem VfGH; das Modell zu § 22a BFA-VG (`BFAVG.Schubhaftkontrolle`) lässt die Tage dazwischen offen. Ob die Verschiebung mit der Verfassung vereinbar ist, ist offen.
* **Art: Ergänzung.** Art 5 Abs 2 Satz 2 spricht vom Entziehen „dem Verfahren“, Z 2 lit b auch von Beweismitteln; das Modell hat dafür einen Grund (`verfahrensentziehung`) und wendet den Satz 2 auf ihn an. Wer lit b zweite Alternative anders behandelt (die Sicherheit
  hilft gegen Beweisvernichtung nicht), kommt zu einem anderen Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 3, 5, 6 PersFrBVG (Freiheitsstrafe durch Verwaltungsbehörden: sechs Wochen und drei Monate, Freilassung gegen Sicherheit, gelindere Mittel, Überprüfung binnen einer Woche, Anschluss an § 22a BFA-VG), OGH RS0112353, VfGH E4272/2019 | `sechs_wochen_grenzen`, `drei_monate_grenzen`, `schwere_offen_nie_freizulassen`, `freizulassen_iff`, `gelindere_mittel_gehen_vor`, `art6_grenze_beidseitig`, `folgepruefung_keine_wochenfrist`, `art6_hoechstens_bfavg`, `art6_bfavg_beispiel`

namespace AustrianLawLean.PersFrBVG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Katalog (Freiheitsgrund)
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-! ## Art 3: Strafen der Verwaltung -/

/-- Wer entscheidet auf Freiheitsentzug auf Grund einer mit Strafe bedrohten Handlung? -/
inductive Entscheidet where
  /-- Ein Gericht (Art 3 Abs 1). -/
  | gericht
  /-- Eine Verwaltungsbehörde, die nicht unabhängig ist (Art 3 Abs 2: je sechs Wochen). -/
  | verwaltungsbehoerde
  /-- Eine unabhängige Behörde (Art 3 Abs 2: je drei Monate). -/
  | unabhaengigeBehoerde
  deriving DecidableEq, Repr

/-- Die angedrohte Dauer eines Freiheitsentzuges. -/
inductive Dauer where
  /-- In Tagen. -/
  | tage (n : Nat)
  /-- In Wochen. -/
  | wochen (n : Nat)
  /-- In Monaten. -/
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Die Dauer in Tagen, wenn sie in Tagen oder Wochen angegeben ist. -/
def Dauer.tage? : Dauer → Option Nat
  | .tage n => some n
  | .wochen n => some (7 * n)
  | .monate _ => none

/-- Übersteigt die Dauer sechs Wochen (42 Tage) nicht? Ein Monat hat 28 bis 31 Tage, zwei Monate also mindestens 59: mehr als sechs Wochen. -/
def Dauer.innerhalbSechsWochen : Dauer → Wertung
  | .tage n => if n ≤ 42 then .ja else .nein
  | .wochen n => if n ≤ 6 then .ja else .nein
  | .monate n => if n ≤ 1 then .ja else .nein

/-- Übersteigt die Dauer drei Monate nicht? Drei Monate sind 89 bis 92 Tage; Tage dazwischen sind `offen`. -/
def Dauer.innerhalbDreiMonaten : Dauer → Wertung
  | .tage n => if n ≤ 89 then .ja else if n ≤ 92 then .offen else .nein
  | .wochen n => if 7 * n ≤ 89 then .ja else if 7 * n ≤ 92 then .offen else .nein
  | .monate n => if n ≤ 3 then .ja else .nein

/-- Eine Strafverfügung der Verwaltung (Art 3 Abs 2 und 3): Wer entscheidet, die Androhung der Freiheitsstrafe und der Ersatzfreiheitsstrafe und die Anfechtung. -/
structure Strafverfuegung where
  /-- Wer entscheidet? -/
  entscheidet : Entscheidet
  /-- Die angedrohte Freiheitsstrafe. -/
  freiheitsstrafe : Dauer
  /-- Die angedrohte Ersatzfreiheitsstrafe. -/
  ersatzfreiheitsstrafe : Dauer
  /-- Art 3 Abs 3: Die Anfechtung bei einer unabhängigen Behörde „in vollem Umfang und mit aufschiebender Wirkung“ ist gewährleistet. -/
  anfechtungGewaehrleistet : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 3 Abs 2 und 3: Ein Gericht darf immer (Abs 1); eine Verwaltungsbehörde, die nicht unabhängig ist, nur bis je sechs Wochen und mit gewährleisteter Anfechtung; eine unabhängige Behörde bis je drei Monate. Ergebnis: ja (zulässig), nein (Mangel) oder offen. -/
def artikel3 (s : Strafverfuegung) : Wertung :=
  match s.entscheidet with
  | .gericht => .ja
  | .verwaltungsbehoerde =>
    Wertung.und (Wertung.und s.freiheitsstrafe.innerhalbSechsWochen s.ersatzfreiheitsstrafe.innerhalbSechsWochen) s.anfechtungGewaehrleistet
  | .unabhaengigeBehoerde => Wertung.und s.freiheitsstrafe.innerhalbDreiMonaten s.ersatzfreiheitsstrafe.innerhalbDreiMonaten

/-- **Satz (ein Mangel schlägt Offen):** Überschreitet eine der beiden Androhungen die Grenze feststehend, ist das Ergebnis `nein`, auch wenn die Anfechtung offen ist. -/
theorem artikel3_nein_bleibt (s : Strafverfuegung) (h : s.entscheidet = .verwaltungsbehoerde)
    (hn : s.freiheitsstrafe.innerhalbSechsWochen = .nein ∨ s.ersatzfreiheitsstrafe.innerhalbSechsWochen = .nein) : artikel3 s = .nein := by
  unfold artikel3
  rw [h]
  rcases hn with hn | hn <;> simp only [hn] <;>
    cases s.freiheitsstrafe.innerhalbSechsWochen <;> cases s.ersatzfreiheitsstrafe.innerhalbSechsWochen <;>
    cases s.anfechtungGewaehrleistet <;> rfl

/-- **Satz (nur ein Gericht ohne Grenze, Abs 1):** Entscheidet ein Gericht, ist Art 3 nicht verletzt, gleich wie lang die Strafe ist. -/
theorem gericht_ohne_grenze (s : Strafverfuegung) (h : s.entscheidet = .gericht) : artikel3 s = .ja := by
  simp [artikel3, h]

/-- **Satz (Grenze beidseitig, sechs Wochen):** 42 Tage und 6 Wochen sind innerhalb, 43 Tage und 7 Wochen nicht. -/
theorem sechs_wochen_grenzen :
    (Dauer.tage 42).innerhalbSechsWochen = .ja ∧ (Dauer.tage 43).innerhalbSechsWochen = .nein ∧
    (Dauer.wochen 6).innerhalbSechsWochen = .ja ∧ (Dauer.wochen 7).innerhalbSechsWochen = .nein := by decide

/-- **Satz (Grenzen beidseitig, drei Monate):** 89 Tage sind sicher innerhalb, 90 bis 92 Tage offen, 93 Tage sicher nicht; 13 Wochen (91 Tage) sind offen, weil ein Zeitraum von drei Monaten auch nur 89 Tage lang sein kann. -/
theorem drei_monate_grenzen :
    (Dauer.tage 89).innerhalbDreiMonaten = .ja ∧ (Dauer.tage 90).innerhalbDreiMonaten = .offen ∧
    (Dauer.tage 92).innerhalbDreiMonaten = .offen ∧ (Dauer.tage 93).innerhalbDreiMonaten = .nein ∧
    (Dauer.wochen 13).innerhalbDreiMonaten = .offen ∧ (Dauer.monate 3).innerhalbDreiMonaten = .ja ∧
    (Dauer.monate 4).innerhalbDreiMonaten = .nein := by decide

/-- **Satz (die Grenzen sind nicht dieselben):** Eine Verwaltungsbehörde, die nicht unabhängig ist, darf 2 Monate nicht androhen; eine unabhängige darf es. -/
theorem zwei_monate_nur_unabhaengig :
    (Dauer.monate 2).innerhalbSechsWochen = .nein ∧ (Dauer.monate 2).innerhalbDreiMonaten = .ja := by decide

/-! ## Art 5: Absehen vom Freiheitsentzug, Freilassung gegen Sicherheit -/

/-- Die Lage für Art 5 Abs 2. -/
structure Freilassung where
  /-- Der Grund nach Art 2 Abs 1 (`PersFrBVG.Katalog`). -/
  grund : Freiheitsgrund
  /-- Art 5 Abs 2 Satz 1: Gelindere Mittel reichen aus (`ja`: vom Freiheitsentzug ist abzusehen). -/
  gelindereMittelReichen : Wertung := .offen
  /-- Art 5 Abs 2 Satz 2: Die Handlung ist „mit schwerer Strafe bedroht“ (`ja`: die Freilassung gegen Sicherheit besteht nicht). -/
  schwereStrafe : Wertung := .offen
  /-- Art 5 Abs 2 Satz 2: Der Angehaltene hat die festgesetzte Sicherheit beigestellt. -/
  sicherheitBeigestellt : Bool := false
  deriving DecidableEq, Repr

/-- Was Art 5 Abs 2 Satz 2 gebietet. `keinePflichtAusSatz2` heißt nur: Dieser Satz gebietet die Freilassung nicht; die Anhaltung kann trotzdem unzulässig sein (Art 1 bis 4, Satz 1). -/
inductive FreilassungErgebnis where
  /-- Der Angehaltene ist „jedenfalls freizulassen“. -/
  | freizulassen
  /-- Die Voraussetzungen des Satzes 2 liegen feststehend nicht vor; über die Rechtmäßigkeit der Anhaltung sagt das nichts. -/
  | keinePflichtAusSatz2
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 5 Abs 2 Satz 2: „Jedenfalls freizulassen“ ist, wer wegen einer nicht mit schwerer Strafe bedrohten Handlung angehalten wird, um ihn am Entziehen zu hindern, und die Sicherheit beistellt. -/
def pruefeSicherheit (f : Freilassung) : FreilassungErgebnis :=
  match f.grund with
  | .verfahrensentziehung =>
    if f.sicherheitBeigestellt then
      match f.schwereStrafe with
      | .nein => .freizulassen
      | .ja => .keinePflichtAusSatz2
      | .offen => .offen
    else .keinePflichtAusSatz2
  | _ => .keinePflichtAusSatz2

/-- **Satz (Freilassung nur gegen Sicherheit bei Z 2 lit b):** Bei jedem anderen Grund gebietet Art 5 Abs 2 Satz 2 die Freilassung nicht. -/
theorem sicherheit_nur_bei_entziehung (f : Freilassung) (h : f.grund ≠ .verfahrensentziehung) : pruefeSicherheit f = .keinePflichtAusSatz2 := by
  cases hg : f.grund <;> simp_all [pruefeSicherheit]

/-- **Satz (offen bleibt offen):** Ist die Sicherheit beigestellt und die Schwere offen, ist das Ergebnis `offen`: nie „freizulassen“. -/
theorem schwere_offen_nie_freizulassen (f : Freilassung) (hg : f.grund = .verfahrensentziehung) (hs : f.sicherheitBeigestellt = true)
    (hw : f.schwereStrafe = .offen) : pruefeSicherheit f = .offen := by
  simp [pruefeSicherheit, hg, hs, hw]

/-- **Satz (freizulassen verlangt alles):** `freizulassen` nur bei Z 2 lit b mit beigestellter Sicherheit und feststehend nicht schwerer Strafe. -/
theorem freizulassen_iff (f : Freilassung) :
    pruefeSicherheit f = .freizulassen ↔ f.grund = .verfahrensentziehung ∧ f.sicherheitBeigestellt = true ∧ f.schwereStrafe = .nein := by
  unfold pruefeSicherheit
  cases hg : f.grund <;> cases hs : f.sicherheitBeigestellt <;> cases hw : f.schwereStrafe <;> simp

/-- **Satz (gelindere Mittel gehen vor, Art 5 Abs 2 Satz 1):** Reichen gelindere Mittel feststehend aus, ist die Anhaltung bei einem Grund der Z 2 nach `PersFrBVG.Katalog.pruefeEntzug` nicht zulässig, gleich was Satz 2
    (die Freilassung gegen Sicherheit) ergibt: `keinePflichtAusSatz2` ist kein Ergebnis über die Rechtmäßigkeit. -/
theorem gelindere_mittel_gehen_vor (f : Freilassung) (l : Katalog.Entzugslage) (hz : l.zuordnung = .grund f.grund)
    (hg : l.gelindereMittelReichen = .ja) (hz2 : f.grund.istZ2 = true) : Katalog.pruefeEntzug l ≠ .zulaessig := by
  intro hzul
  have := (Katalog.zulaessig_iff l).1 hzul .gelindereMittel (by simp [Katalog.EntzugsStufe.alle])
  simp [Katalog.stufenWert, hz, hz2, hg, Wertung.nicht] at this

/-- Art 5 Abs 1: Die Dauer des Verfahrens ist angemessen (`nein` begründet das Recht auf Freilassung während des Verfahrens). -/
def rechtAufFreilassung (verfahrensdauerAngemessen : Wertung) : Wertung := Wertung.nicht verfahrensdauerAngemessen

/-- **Satz (Art 5 Abs 1):** Das Recht auf Freilassung besteht genau dann (`ja`), wenn die Dauer feststehend unangemessen ist; ist sie offen, ist auch das Recht offen. -/
theorem recht_auf_freilassung_iff (w : Wertung) : rechtAufFreilassung w = .ja ↔ w = .nein := by
  cases w <;> simp [rechtAufFreilassung, Wertung.nicht]

/-! ## Art 6: Überprüfung der Rechtmäßigkeit binnen einer Woche -/

/-- Art 6 Abs 1: Die Entscheidung hat „binnen einer Woche“ zu ergehen: spätestens am Tag `einlangen + 7`, ohne Verschiebung. -/
def art6Ende (einlangen : Tag) : Tag := einlangen + 7

/-- Eine Überprüfung der Rechtmäßigkeit: Das Einlangen der Beschwerde bei der zuständigen Behörde, der Stichtag der Prüfung, die Entscheidung (Tag der Erlassung) und das Ende der Anhaltung, soweit sie vorliegen. -/
structure Ueberpruefung where
  /-- Kalendertag, an dem die Beschwerde bei der zuständigen Behörde einlangte. -/
  einlangen : Tag
  /-- Kalendertag der Prüfung (die Frist ist nach diesem Tag noch nicht abgelaufen oder schon). -/
  stichtag : Tag
  /-- Kalendertag, an dem die Entscheidung dem Beschwerdeführer (gegebenenfalls seinem Rechtsvertreter) und der belangten Behörde zugeht (VfGH E4272/2019: „zugeht“), falls sie schon ergangen ist. -/
  entscheidung : Option Tag := none
  /-- Kalendertag, an dem die Anhaltung endete, falls sie schon geendet hat. -/
  anhaltungEnde : Option Tag := none
  /-- Art 6 Abs 1 oder 2: die erstmalige Überprüfung (Wochenfrist) oder eine spätere (angemessene Abstände). **Voreinstellung `true`** (die erstmalige Überprüfung ist der Regelfall, strenger: die Wochenfrist gilt); wer eine Folgeprüfung meint, muss `false` setzen. -/
  erstmalig : Bool := true
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung nach Art 6 Abs 1. -/
inductive PruefungErgebnis where
  /-- Die Entscheidung erging innerhalb der Woche. -/
  | rechtzeitig
  /-- Die Entscheidung erging nach der Woche (oder ist am Stichtag nach der Woche noch nicht ergangen): Verletzung des Art 6 Abs 1. -/
  | verspaetet
  /-- Die Anhaltung endete vor dem Fristende: keine Entscheidung nötig. -/
  | entfallen
  /-- Die Frist läuft noch (Stichtag vor oder am Fristende) und es ist noch nicht entschieden. -/
  | nochInFrist
  /-- Keine erstmalige Überprüfung: Art 6 Abs 2 verlangt „angemessene Abstände“, keine Wochenfrist (OGH RS0112353). -/
  | folgepruefung
  deriving DecidableEq, Repr

/-- Art 6 Abs 1 und 2. -/
def pruefeArt6 (u : Ueberpruefung) : PruefungErgebnis :=
  if !u.erstmalig then .folgepruefung
  else match u.anhaltungEnde with
    | some z => if z < art6Ende u.einlangen then .entfallen else pruefeEntscheidung u
    | none => pruefeEntscheidung u
where
  /-- Ohne Rücksicht auf ein Ende der Anhaltung vor dem Fristende. -/
  pruefeEntscheidung (u : Ueberpruefung) : PruefungErgebnis :=
    match u.entscheidung with
    | some e => if e ≤ art6Ende u.einlangen then .rechtzeitig else .verspaetet
    | none => if u.stichtag ≤ art6Ende u.einlangen then .nochInFrist else .verspaetet

/-- **Satz (Obergrenze, VfGH E4272/2019):** Bei der erstmaligen Überprüfung, ohne dass die Anhaltung vorher endete, ist die Entscheidung genau dann rechtzeitig, wenn sie spätestens am Tag `einlangen + 7` erging. -/
theorem art6_obergrenze (einlangen e : Tag) :
    pruefeArt6 { einlangen := einlangen, stichtag := e, entscheidung := some e } = .rechtzeitig ↔ e ≤ einlangen + 7 := by
  simp only [pruefeArt6, pruefeArt6.pruefeEntscheidung, art6Ende]
  by_cases h : e ≤ einlangen + 7 <;> simp [h]

/-- **Satz (Grenze beidseitig):** Am Tag `einlangen + 7` rechtzeitig, am Tag danach verspätet. -/
theorem art6_grenze_beidseitig (einlangen : Tag) :
    pruefeArt6 { einlangen := einlangen, stichtag := einlangen + 7, entscheidung := some (einlangen + 7) } = .rechtzeitig ∧
    pruefeArt6 { einlangen := einlangen, stichtag := einlangen + 8, entscheidung := some (einlangen + 8) } = .verspaetet := by
  simp [pruefeArt6, pruefeArt6.pruefeEntscheidung, art6Ende]

/-- **Satz (Anhaltung vorher beendet):** Endet die Anhaltung vor dem Fristende, entfällt die Pflicht; endet sie am Fristende, nicht. -/
theorem anhaltung_vorher_beendet (einlangen : Tag) :
    pruefeArt6 { einlangen := einlangen, stichtag := einlangen + 20, anhaltungEnde := some (einlangen + 6) } = .entfallen ∧
    pruefeArt6 { einlangen := einlangen, stichtag := einlangen + 20, anhaltungEnde := some (einlangen + 7) } = .verspaetet := by
  simp [pruefeArt6, pruefeArt6.pruefeEntscheidung, art6Ende]

/-- **Satz (Folgeprüfung):** Bei einer späteren Überprüfung gilt die Wochenfrist nicht (Art 6 Abs 2, OGH RS0112353): kein Ergebnis `verspaetet`. -/
theorem folgepruefung_keine_wochenfrist (u : Ueberpruefung) (h : u.erstmalig = false) : pruefeArt6 u = .folgepruefung := by
  simp [pruefeArt6, h]

/-- Art 6 Abs 2: Bei Anhaltung unbestimmter Dauer sind die Abstände der Überprüfung angemessen (`nein`: Mangel); bei bestimmter Dauer gilt Abs 2 nicht (`ja`). -/
def abs2Abstaende (unbestimmteDauer : Bool) (abstaendeAngemessen : Wertung) : Wertung :=
  if unbestimmteDauer then abstaendeAngemessen else .ja

/-- **Satz (Abs 2 nur bei unbestimmter Dauer):** Bei bestimmter Dauer ist die Stufe `ja`, gleich was der Aufrufer zu den Abständen sagt. -/
theorem abs2_nur_bei_unbestimmter_dauer (w : Wertung) : abs2Abstaende false w = .ja := by
  simp [abs2Abstaende]

/-- **Satz (Anschluss an das BFA-VG):** Ohne Hemmung ist das Ende der Wochenfrist des Art 6 das frühere Ende der Frist nach § 22a BFA-VG; das spätere liegt nie davor. -/
theorem art6_hoechstens_bfavg (einlangen : Tag) :
    art6Ende einlangen = (BFAVG.Schubhaftkontrolle.entscheidungSpaetestens einlangen 0).frueh ∧
    art6Ende einlangen ≤ (BFAVG.Schubhaftkontrolle.entscheidungSpaetestens einlangen 0).spaet := by
  have h := BFAVG.Schubhaftkontrolle.entscheidung_nie_frueher einlangen 0
  have e : BFAVG.Schubhaftkontrolle.entscheidungRohEnde einlangen 0 = art6Ende einlangen := by
    simp [BFAVG.Schubhaftkontrolle.entscheidungRohEnde, art6Ende]
  rw [e] at h
  exact ⟨h.1.symm, h.2⟩

/-- Beispiel: Beschwerde am Freitag, 18. Dezember 2026: Art 6 endet am 25. Dezember (Feiertag); die Frist des § 22a BFA-VG liegt zwischen dem 25. und dem 28. Dezember. -/
theorem art6_bfavg_beispiel :
    art6Ende (tagNr 2026 12 18) = tagNr 2026 12 25 ∧
    BFAVG.Schubhaftkontrolle.entscheidungSpaetestens (tagNr 2026 12 18) 0 = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    art6Ende (tagNr 2026 12 18) ≠ (BFAVG.Schubhaftkontrolle.entscheidungSpaetestens (tagNr 2026 12 18) 0).spaet := by
  decide

end AustrianLawLean.PersFrBVG.Verfahren
