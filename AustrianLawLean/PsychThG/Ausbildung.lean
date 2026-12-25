import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.PsychThG.AusbildungUebergang

/-!
# Ausbildung zur Psychotherapie (§§ 10, 13, 14, 16, 17, 18, 20, 21 PThG 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer 20012578.
Dokumentnummern: § 10 `NOR40261781`, § 13 `NOR40261784`, § 14 `NOR40261785`, § 16 `NOR40261787`, § 17 `NOR40261788`,
§ 18 `NOR40261789`, § 20 `NOR40261791`, § 21 `NOR40261792`, § 67 `NOR40271125`.

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 10 Abs 1 PThG 2024:** „als ersten Ausbildungsabschnitt ein Bachelorstudium gemäß § 11 an einer inländischen anerkannten
  postsekundären Bildungseinrichtung, mit mindestens 180 ECTS-Anrechnungspunkten“, „als zweiten Ausbildungsabschnitt ein
  Masterstudium der Psychotherapie gemäß § 12 an einer inländischen anerkannten postsekundären Bildungseinrichtung mit mindestens
  120 ECTS-Anrechnungspunkten“.
* **§ 13 Abs 2 Z 3 PThG 2024:** „im Rahmen der begleitenden Lehrsupervision mit einer Mindestanzahl an Stunden im Verhältnis 1:5“.
* **§ 14 Abs 2 PThG 2024:** „Sofern die praktische Ausbildung nicht in psychiatrisch-psychosomatischen Einrichtungen oder in
  psychotherapeutischen Versorgungseinrichtungen absolviert wird, hat im niedergelassenen Bereich die kontrollierende Lehrsupervision
  jedenfalls im Verhältnis 1:4 zu den Behandlungsstunden entsprechend engmaschig zu erfolgen.“
* **§ 16 Abs 3 PThG 2024:** „Eine Anerkennung oder Anrechnung von Prüfungen auf die Psychotherapeutische Approbationsprüfung ist
  nicht zulässig.“
* **§ 17 Abs 5 PThG 2024:** „Bei Ausscheiden aus der Fachausbildung ist die Person aus der Berufsliste (Psychotherapie) zu
  streichen.“
* **§ 18 Abs 5 PThG 2024:** „Bei Nichtbestehen ist eine dreimalige Wiederholung zulässig.“
* **§ 21 Abs 1 PThG 2024:** „Diese haben mindestens zehn ECTS-Anrechnungspunkte zu umfassen und einen wissenschaftlichen Kontext
  aufzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Zeitlicher Geltungsbereich

§ 67 Abs 2: Die §§ 9 bis 19 treten erst mit 1. Oktober 2026 in Kraft; die §§ 20 und 21 gelten seit 1. Jänner 2025 (§ 67 Abs 1).
Funktionen mit Tag geben vorher `none`. Wer noch nach altem Recht ausgebildet wird, steht in `PsychThG/AusbildungUebergang.lean`.

## Lesarten

* **Stundenverhältnis:** 1:5 (§ 13 Abs 2 Z 3) und 1:4 (§ 14 Abs 2) sind Mindestanzahlen: Supervisionsstunden mal 5 bzw. 4 erreichen
  mindestens die Behandlungsstunden. § 13 Abs 2 Z 3 nennt keine Bezugsgröße; dass 1:5 wie 1:4 zu den Behandlungsstunden steht
  (§ 14 Abs 2), ist eine Lesart.
* **Dreimalige Wiederholung (§ 18 Abs 5):** bis zu vier Antritte insgesamt.
* **Stunden des § 17 Abs 1:** Der RIS-Text liest „auf sonstige gleichwertige Art. 5 000 Stunden“; der Satz ist so nicht
  flüssig lesbar (ob ein Text- oder Abkürzungsfehler vorliegt, ist nicht geprüft). Ob die Stunden absolviert sind, ist deshalb eine
  Eingabe.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 mit `ris.py judikatur "PThG 2024 §10"` bei VwGH und OGH: keine Treffer. Die Vorschriften über die
Ausbildung gelten erst seit 1. Oktober 2026.

## Nicht modelliert

* §§ 11, 12, 15, 19: Studieninhalte, Fachgesellschaften und Verordnung (Kataloge und Organisation).
* @nicht-modelliert 20012578/p10/abs1/z3: Die Fachausbildung selbst (Inhalt in §§ 13, 14, 17); hier nicht als Abschluss geprüft.
* @nicht-modelliert 20012578/p10/abs1/z4: Bestehen der Approbationsprüfung: als Qualifikationsnachweis in `Eintragung.qualifikationsnachweis`.
* @nicht-modelliert 20012578/p10/abs1/satz1: Einleitungssatz („Wer die selbständige Berufsausübung … beabsichtigt, hat“); die Abschnitte stehen in Z 1 bis 4.
* @nicht-modelliert 20012578/p10/abs1/s1: Schlussteil des Abs 1; die Worte „sowie“ und die Aufzählung tragen keine eigene Regel.
* @nicht-modelliert 20012578/p13/abs2/satz1: Einleitungssatz der Fachausbildung; die Zahlen stehen in Z 3 (`mindestSupervision`).
* @nicht-modelliert 20012578/p13/abs2/z1: Theoretische Ausbildung; ohne Zahl.
* @nicht-modelliert 20012578/p13/abs2/z2: Tätigkeit unter Lehrsupervision und Anteil in Versorgungseinrichtungen; ohne Zahl.
* @nicht-modelliert 20012578/p13/abs2/z4: Selbsterfahrung; ohne Zahl.
* @nicht-modelliert 20012578/p13/abs2/z5: Schwerpunktsetzung; ohne Zahl.
* @nicht-modelliert 20012578/p13/abs2/z6: Vorbereitung zur Approbationsprüfung; ohne Zahl.
* @nicht-modelliert 20012578/p13/abs1: Zweck und Ausrichtung der Fachausbildung; keine Zahl.
* @nicht-modelliert 20012578/p13/abs3: Ort und Anleitung des Kompetenzerwerbs; ohne Zahl (die Verhältnisse stehen in `mindestSupervision`).
* @nicht-modelliert 20012578/p14/abs1: Einrichtungen und Lehrpraxen; `Ort` übernimmt nur die Unterscheidung des Abs 2.
* @nicht-modelliert 20012578/p14/abs3: Qualitätssicherung nach der Verordnung.
* @nicht-modelliert 20012578/p14/abs4: Ziel der Beschäftigungsverhältnisse und Verordnungsauftrag.
* @nicht-modelliert 20012578/p16/abs2: Anerkennung alter Ausbildungen nach § 78 UG sinngemäß.
* @nicht-modelliert 20012578/p17/abs2/satz3: Nachfristsetzung zur Ergänzung: „angemessen“, ohne Zahl.
* @nicht-modelliert 20012578/p17/abs4: Meldepflicht des Ausscheidens „unverzüglich“: ohne Zahl.
* @nicht-modelliert 20012578/p18/abs3/satz1: Zweck der Prüfung; ohne Zahl.
* @nicht-modelliert 20012578/p18/abs6: Öffentlichkeit mit beschränkter Teilnehmerzahl.
* @nicht-modelliert 20012578/p18/abs7: Inhalt des Abschlusszertifikats.
* @nicht-modelliert 20012578/p20/abs1: Zweck der Fortbildung.
* @nicht-modelliert 20012578/p20/abs3: Anbieter.
* @nicht-modelliert 20012578/p20/abs4: Gütesiegel.
* @nicht-modelliert 20012578/p20/abs5: Teilnahmebestätigung.
* @nicht-modelliert 20012578/p21/abs2: Beispiele für Weiterbildungen.
* @nicht-modelliert 20012578/p21/abs4: Anbieter.
* @nicht-modelliert 20012578/p21/abs5: Prüfung und Zeugnis.
* @nicht-modelliert 20012578/p21/abs6: Gütesiegel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 13, 14, 16, 17, 18, 20, 21 PThG 2024 | `pthg_vor_oktober_2026_keine_antwort`, `niedergelassen_strenger`, `vierter_antritt_letzter`, `abs2_ersetzt_master_nicht`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

namespace AustrianLawLean.PsychThG.Ausbildung

/-- Inkrafttreten der §§ 9 bis 19 (§ 67 Abs 2). -/
def inkraft : Datum := ⟨2026, 10, 1⟩

/-! ## Die ersten beiden Abschnitte und ihre Gleichstellungen (§ 10) -/

/-- Was eine Person an Studien und Berechtigungen mitbringt. -/
structure Vorbildung where
  /-- § 10 Abs 1 Z 1: Bachelor nach § 11 an inländischer anerkannter Einrichtung, ECTS (0: keiner). -/
  bachelorPsychotherapie : Nat
  /-- § 10 Abs 1 Z 2: Master der Psychotherapie nach § 12 an inländischer Einrichtung, ECTS (0: keiner). -/
  masterPsychotherapie : Nat
  /-- Abs 2 Z 1: abgeschlossenes Bachelor- und Master- oder Diplomstudium der Humanmedizin (ein Bachelor allein genügt nicht). -/
  humanmedizin : Bool
  /-- Abs 2 Z 2: Bachelor Psychologie (ECTS). -/
  bachelorPsychologie : Nat
  /-- Abs 2 Z 2: „an einer anerkannten inländischen oder ausländischen postsekundären Bildungseinrichtung“. -/
  psychologieAnerkannt : Bool
  /-- Abs 2 Z 3: Bachelor Soziale Arbeit (ECTS). -/
  bachelorSozialeArbeit : Nat
  /-- Abs 2 Z 3: an einer anerkannten Einrichtung. -/
  sozialeArbeitAnerkannt : Bool
  /-- Abs 2 Z 4, 5: Master Soziale Arbeit oder Sozialpädagogik (ECTS) und Grundstudium-Inhalte Soziale Arbeit (ECTS). -/
  masterSozialesOderPaedagogik : Nat
  grundkenntnisseSozialeArbeit : Nat
  /-- Abs 2 Z 4, 5: an einer anerkannten Einrichtung. -/
  masterAnerkannt : Bool
  /-- Abs 2 Z 6 bis 10: Musiktherapeutenliste, gehobener MTD-Dienst, gehobene Pflege, Hebamme oder Zeugnis der
      Lebens- und Sozialberatung. -/
  gleichgestellteBerechtigung : Bool
  /-- Abs 3: Ärzteliste nach lit a bis d, Musiktherapeutenliste (§ 7), Klinische oder Gesundheitspsychologie, altes
      Fachspezifikum oder alte Psychotherapeutenliste. -/
  abschnittZweiGleichgestellt : Bool

/-- § 10 Abs 2: dem ersten Abschnitt gleichgestellt (Z 4 und 5 mit 120 ECTS und 60 ECTS Grundkenntnissen).
    @key 20012578/p10/abs2 -/
def abschnittEinsGleichgestellt (v : Vorbildung) : Bool :=
  v.humanmedizin || (v.psychologieAnerkannt && v.bachelorPsychologie ≥ 180) ||
    (v.sozialeArbeitAnerkannt && v.bachelorSozialeArbeit ≥ 180) ||
    (v.masterAnerkannt && v.masterSozialesOderPaedagogik ≥ 120 && v.grundkenntnisseSozialeArbeit ≥ 60) ||
    v.gleichgestellteBerechtigung

/-- Erster Abschnitt erledigt: Abs 1 Z 1, Abs 2 oder Abs 3.
    @key 20012578/p10/abs1/z1 -/
def abschnittEins (v : Vorbildung) : Bool :=
  v.bachelorPsychotherapie ≥ 180 || abschnittEinsGleichgestellt v || v.abschnittZweiGleichgestellt

/-- Zweiter Abschnitt erledigt: Abs 1 Z 2 oder Abs 3. Die Gleichstellungen des Abs 2 ersetzen ihn nicht.
    @key 20012578/p10/abs1/z2
    @key 20012578/p10/abs3 -/
def abschnittZwei (v : Vorbildung) : Bool := v.masterPsychotherapie ≥ 120 || v.abschnittZweiGleichgestellt

/-! ## Fachausbildung (§§ 13, 14, 17) -/

/-- Ort der praktischen Ausbildung. -/
inductive Ort where
  | psychiatrischPsychosomatisch
  | versorgungseinrichtung
  | niedergelassen
  deriving DecidableEq

/-- Behandlungsstunden je Stunde Lehrsupervision: 4 im niedergelassenen Bereich (§ 14 Abs 2), sonst 5 (§ 13 Abs 2 Z 3).
    @key 20012578/p13/abs2/z3
    @key 20012578/p14/abs2 -/
def verhaeltnis : Ort → Nat
  | .niedergelassen => 4
  | _ => 5

/-- Genügt die Lehrsupervision? Gerechnet in ganzen Stunden. -/
def mindestSupervision (ort : Ort) (behandlungsstunden supervisionsstunden : Nat) : Bool :=
  supervisionsstunden * verhaeltnis ort ≥ behandlungsstunden

/-- Voraussetzungen für die Eintragung in Fachausbildung unter Lehrsupervision (§ 17 Abs 1, Abs 2 Satz 1, 2). -/
structure FachausbildungsLage where
  vorbildung : Vorbildung
  aufgenommen : Bool
  /-- Theorie, Selbsterfahrung und Supervision im erforderlichen Umfang (Zahl nicht eindeutig, siehe Kopf). -/
  stundenAbsolviert : Bool
  bestaetigung : Bool
  /-- § 60 Abs 8: Studium der Psychotherapiewissenschaften in ECTS (0: keines). -/
  studiumPsychotherapiewissenschaftenEcts : Nat
  /-- § 60 Abs 8: an einer anerkannten inländischen oder ausländischen postsekundären Bildungseinrichtung. -/
  studiumAnerkannt : Bool
  /-- § 60 Abs 7: Die Kriterien zum 1. Oktober 2026 sind erfüllt (`AusbildungUebergang.meldungNach60Abs7`). -/
  meldefallNach60Abs7 : Bool

/-- § 17 Abs 1 und 2: ist in Fachausbildung einzutragen. Die Voraussetzungen des § 10 Abs 1 Z 1 und 2 entfallen nach § 60 Abs 8;
    wer unter § 60 Abs 7 fällt, ist nach dieser Bestimmung einzutragen (§ 23 Abs 7), ohne die Voraussetzungen des § 17 Abs 1.
    `none` vor dem Inkrafttreten.
    @key 20012578/p17/abs1
    @key 20012578/p17/abs2/satz1
    @key 20012578/p17/abs2/satz2 -/
def eintragungFachausbildung (l : FachausbildungsLage) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (l.meldefallNach60Abs7 ||
    (((abschnittEins l.vorbildung && abschnittZwei l.vorbildung) ||
        AusbildungUebergang.studiumErsetzt l.studiumPsychotherapiewissenschaftenEcts l.studiumAnerkannt tag) &&
      l.aufgenommen && l.stundenAbsolviert && l.bestaetigung))

/-- § 17 Abs 3 und 5: Während der Eintragung darf unter Anleitung, Aufsicht und Lehrsupervision ausgeübt werden; wer
    ausgeschieden ist, ist zu streichen und darf nicht mehr. Die §§ 40 bis 50 gelten sinngemäß (nicht gerechnet). `none` vor
    dem Inkrafttreten.
    @key 20012578/p17/abs3
    @key 20012578/p17/abs5 -/
def ausuebungInFachausbildung (eingetragen ausgeschieden anleitungAufsichtSupervision : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (eingetragen && !ausgeschieden && anleitungAufsichtSupervision)

/-! ## Approbationsprüfung (§§ 16, 18) -/

/-- § 18 Abs 1, 2: Antritt nach vorgelegten Bestätigungen und erfolgreich abgeschlossener gesamter Ausbildung des dritten
    Abschnitts. `none` vor dem Inkrafttreten.
    @key 20012578/p18/abs1
    @key 20012578/p18/abs2 -/
def antrittsVoraussetzungen (nachweiseBestaetigtVorgelegt ausbildungAbgeschlossen : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (nachweiseBestaetigtVorgelegt && ausbildungAbgeschlossen)

/-- § 18 Abs 5: darf zum `n`-ten Mal angetreten werden (1: erster Antritt)? Die erste Prüfung und drei Wiederholungen.
    @key 20012578/p18/abs5 -/
def antrittNummerZulaessig (n : Nat) : Bool := 1 ≤ n && n ≤ 4

/-- § 16 Abs 1 und 3: Für den dritten Abschnitt ist anzurechnen, wenn keine wesentlichen Unterschiede bestehen (Wertung); ob
    sonst angerechnet werden darf, sagt Abs 1 nicht (`offen`);
    auf die Approbationsprüfung wird nichts anerkannt oder angerechnet.
    @key 20012578/p16/abs1
    @key 20012578/p16/abs3 -/
def anrechnungZulaessig (aufApprobation : Bool) (wesentlicheUnterschiede : Wertung) : Wertung :=
  if aufApprobation then .nein else if wesentlicheUnterschiede = .nein then .ja else .offen

/-- Ärztliche Qualifikation im Sinn des § 18 Abs 3 Satz 2. -/
inductive Arztgruppe where
  | facharztPsychiatrie
  | facharztKinderJugendpsychiatrie
  | mitPsyDiplom
  | mitPsychosomatikUndPsyDiplom
  | andere
  deriving DecidableEq

/-- § 18 Abs 3 Satz 2: Für die genannten Ärztinnen und Ärzte sind medizinische Inhalte und Kernfächer nicht
    Prüfungsgegenstand; für andere sagt der Satz nichts (`offen`).
    @key 20012578/p18/abs3/satz2 -/
def medizinIstPruefungsstoff (a : Arztgruppe) : Wertung := if a == .andere then .offen else .nein

/-- § 18 Abs 4 Einleitung: eine Vorsitzende und zwei Beisitzende; Z 2: höchstens eine Beisitzende aus der Fachgesellschaft
    der zu prüfenden Person; wer befangen ist (§ 7 AVG), ist zu vertreten. `true` heißt nur, dass Zahl und Befangenheit stimmen.
    @key 20012578/p18/abs4 -/
def kommissionZulaessig (vorsitz beisitz ausEigenerGesellschaft befangenOhneVertretung : Nat) : Bool :=
  vorsitz == 1 && beisitz == 2 && ausEigenerGesellschaft ≤ 1 && befangenOhneVertretung == 0

/-- § 18 Abs 4 (Schlusssätze): Die Prüfung ist bestanden, wenn die Beurteilung positiv ist und kein Grund zum Veto besteht: Die
    Vorsitzende „hat ein Veto einzulegen“, sofern Grund zur Annahme besteht, dass die Qualifikation nicht ausreichend nachgewiesen ist
    (Wertung `vetoGrund`). -/
def bestanden (positivBeurteilt vetoGrund : Wertung) : Wertung := Wertung.und positivBeurteilt (Wertung.nicht vetoGrund)

/-- § 18 Abs 4 Z 1: Bestellt wird auf fünf Jahre; vor der Bestellung läuft sie nicht, am fünften Jahrestag bleibt offen, ob sie
    noch läuft. `none` vor dem Inkrafttreten. -/
def bestellungLaeuft (bestellt tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (if Datum.lt tag bestellt then .nein else if Datum.lt tag (bestellt.plusJahre 5) then .ja
    else if tag = bestellt.plusJahre 5 then .offen else .nein)

/-- § 18 Abs 4 Z 1: Im Zeitpunkt der Bestellung seit zumindest fünf Jahren in der Berufsliste eingetragen. `none` vor dem
    Inkrafttreten. -/
def vorsitzBestellbar (eingetragenSeit bestellung : Datum) : Option Bool :=
  if Datum.lt bestellung inkraft then none else some (Datum.le (eingetragenSeit.plusJahre 5) bestellung)

/-- § 18 Abs 4 Z 1: Der Kreis der Vorsitzenden umfasst zumindest 20 Personen. -/
def vorsitzKreisGross (n : Nat) : Bool := n ≥ 20

/-- § 18 Abs 8: Nach einem Wechsel wird in der Fachgesellschaft geprüft, in der der dritte Abschnitt beendet wurde.
    @key 20012578/p18/abs8 -/
def pruefungsgesellschaftRichtig (geprueftBei beendetBei : String) : Bool := geprueftBei == beendetBei

/-! ## Fort- und Weiterbildung (§§ 20, 21; seit 1. Jänner 2025) -/

/-- § 20 Abs 2: Fortbildung setzt die abgeschlossene Ausbildung oder die Eintragung in die Berufsliste voraus.
    @key 20012578/p20/abs2 -/
def fortbildungVoraussetzungErfuellt (ausbildungAbgeschlossen inBerufsliste : Bool) : Bool := ausbildungAbgeschlossen || inBerufsliste

/-- § 21 Abs 3: Weiterbildung setzt den erfolgreichen zweiten Abschnitt oder die Eintragung voraus. Geprüft wird nur Abs 3;
    Abs 1 nennt als Berechtigte nur Berufsangehörige und Personen in Fachausbildung.
    @key 20012578/p21/abs3 -/
def weiterbildungVoraussetzungErfuellt (abschnittZweiErfolgreich inBerufsliste : Bool) : Bool := abschnittZweiErfolgreich || inBerufsliste

/-- § 21 Abs 1: eine Weiterbildung hat mindestens zehn ECTS und wissenschaftlichen Kontext. `true` heißt nur, dass diese
    Mindestanforderungen erfüllt sind.
    @key 20012578/p21/abs1 -/
def weiterbildungGenuegt (ects : Nat) (wissenschaftlicherKontext : Bool) : Bool := ects ≥ 10 && wissenschaftlicherKontext

/-- § 21 Abs 7: Die Bezeichnung der Weiterbildung darf ab Abschluss der Ausbildung und Eintragung ergänzend geführt werden.
    @key 20012578/p21/abs7 -/
def weiterbildungsbezeichnung (erfolgreich ausbildungAbgeschlossen eingetragen : Bool) : Bool :=
  erfolgreich && ausbildungAbgeschlossen && eingetragen

/-! ## Sätze -/

/-- Vor dem 1. Oktober 2026 gibt das Modell keine Antwort zur neuen Fachausbildung. -/
theorem pthg_vor_oktober_2026_keine_antwort (l : FachausbildungsLage) (n a : Bool) :
    eintragungFachausbildung l ⟨2026, 9, 30⟩ = none ∧ antrittsVoraussetzungen n a ⟨2026, 9, 30⟩ = none := by
  have h : Datum.lt ⟨2026, 9, 30⟩ inkraft = true := by decide
  simp [eintragungFachausbildung, antrittsVoraussetzungen, h]

/-- Im niedergelassenen Bereich braucht es für jede Stundenzahl mindestens so viel Lehrsupervision wie sonst. -/
theorem niedergelassen_strenger (b s : Nat) (h : mindestSupervision .niedergelassen b s = true) (o : Ort) :
    mindestSupervision o b s = true := by
  cases o <;> simp_all [mindestSupervision, verhaeltnis] <;> omega

/-- Genügt eine Supervisionsstundenzahl, genügt auch jede höhere. -/
theorem mehr_supervision_genuegt (o : Ort) (b s t : Nat) (hst : s ≤ t) (h : mindestSupervision o b s = true) :
    mindestSupervision o b t = true := by
  cases o <;> simp_all [mindestSupervision, verhaeltnis] <;> omega

/-- Der vierte Antritt ist der letzte. -/
theorem vierter_antritt_letzter (n : Nat) (h : 4 < n) : antrittNummerZulaessig n = false := by
  simp [antrittNummerZulaessig]; omega

/-- Ausgewiesen (entfaltet die Definition): Auch ohne jeden wesentlichen Unterschied wird auf die Approbationsprüfung nichts angerechnet (§ 16 Abs 3). -/
theorem nichts_auf_approbation_anrechenbar (u : Wertung) : anrechnungZulaessig true u = .nein := rfl

/-- Ein Studium nach § 10 Abs 2 allein ersetzt den zweiten Abschnitt nicht. -/
theorem abs2_ersetzt_master_nicht (v : Vorbildung) (h : v.abschnittZweiGleichgestellt = false)
    (hm : v.masterPsychotherapie < 120) : abschnittZwei v = false := by
  simp [abschnittZwei, h]; omega

/-- Wer die Gleichstellung nach Abs 3 hat, hat beide Abschnitte. -/
theorem abs3_beide_abschnitte (v : Vorbildung) (h : v.abschnittZweiGleichgestellt = true) :
    abschnittEins v = true ∧ abschnittZwei v = true := by
  simp [abschnittEins, abschnittZwei, h]

/-! ## Beispiele -/

/-- Muster: nichts mitgebracht. -/
def musterVorbildung : Vorbildung :=
  { bachelorPsychotherapie := 0, masterPsychotherapie := 0, humanmedizin := false, bachelorPsychologie := 0,
    bachelorSozialeArbeit := 0, masterSozialesOderPaedagogik := 0, grundkenntnisseSozialeArbeit := 0,
    psychologieAnerkannt := true, sozialeArbeitAnerkannt := true, masterAnerkannt := true,
    gleichgestellteBerechtigung := false, abschnittZweiGleichgestellt := false }

example : abschnittEins { musterVorbildung with bachelorPsychotherapie := 180 } = true ∧
    abschnittEins { musterVorbildung with bachelorPsychotherapie := 179 } = false := by decide
example : abschnittEins { musterVorbildung with bachelorPsychologie := 180 } = true ∧
    abschnittEins { musterVorbildung with bachelorSozialeArbeit := 179 } = false := by decide
example : abschnittEins { musterVorbildung with bachelorPsychologie := 180, psychologieAnerkannt := false } = false ∧
    abschnittEins { musterVorbildung with bachelorSozialeArbeit := 180 } = true ∧
    abschnittEins { musterVorbildung with bachelorSozialeArbeit := 180, sozialeArbeitAnerkannt := false } = false ∧
    abschnittEins { musterVorbildung with
      masterSozialesOderPaedagogik := 120, grundkenntnisseSozialeArbeit := 60, masterAnerkannt := false } = false := by decide
example : abschnittEins { musterVorbildung with masterSozialesOderPaedagogik := 120, grundkenntnisseSozialeArbeit := 60 } = true ∧
    abschnittEins { musterVorbildung with masterSozialesOderPaedagogik := 120, grundkenntnisseSozialeArbeit := 59 } = false ∧
    abschnittEins { musterVorbildung with masterSozialesOderPaedagogik := 119, grundkenntnisseSozialeArbeit := 60 } = false := by
  decide
example : abschnittEins { musterVorbildung with bachelorPsychologie := 179 } = false := by decide
example : abschnittZwei { musterVorbildung with masterPsychotherapie := 120 } = true ∧
    abschnittZwei { musterVorbildung with masterPsychotherapie := 119 } = false := by decide
example : abschnittZwei { musterVorbildung with humanmedizin := true } = false :=
  abs2_ersetzt_master_nicht _ rfl (by decide)
example : abschnittEins { musterVorbildung with abschnittZweiGleichgestellt := true } = true ∧
    abschnittZwei { musterVorbildung with abschnittZweiGleichgestellt := true } = true := abs3_beide_abschnitte _ rfl
example : mindestSupervision .niedergelassen 100 25 = true ∧ mindestSupervision .niedergelassen 100 24 = false := by decide
example : mindestSupervision .versorgungseinrichtung 100 20 = true ∧
    mindestSupervision .psychiatrischPsychosomatisch 100 19 = false := by decide
example : mindestSupervision .psychiatrischPsychosomatisch 100 25 = true :=
  niedergelassen_strenger 100 25 (by decide) _
example : mindestSupervision .versorgungseinrichtung 100 30 = true := mehr_supervision_genuegt _ 100 20 30 (by decide) (by decide)

/-- Muster: alle Voraussetzungen der Eintragung in Fachausbildung. -/
def musterLage : FachausbildungsLage :=
  { vorbildung := { musterVorbildung with bachelorPsychotherapie := 180, masterPsychotherapie := 120 },
    aufgenommen := true, stundenAbsolviert := true, bestaetigung := true, studiumPsychotherapiewissenschaftenEcts := 0,
    studiumAnerkannt := true, meldefallNach60Abs7 := false }

example : eintragungFachausbildung musterLage ⟨2026, 10, 1⟩ = some true := by decide
example : eintragungFachausbildung { musterLage with aufgenommen := false } ⟨2026, 10, 1⟩ = some false := by decide
/-- Muster: ohne Vorbildung nach § 10, aber mit 300 ECTS Psychotherapiewissenschaften (§ 60 Abs 8). -/
def musterLage300 : FachausbildungsLage :=
  { vorbildung := musterVorbildung, aufgenommen := true, stundenAbsolviert := true, bestaetigung := true,
    studiumPsychotherapiewissenschaftenEcts := 300, studiumAnerkannt := true, meldefallNach60Abs7 := false }

example : eintragungFachausbildung musterLage300 ⟨2030, 9, 30⟩ = some true := by decide
example : eintragungFachausbildung musterLage300 ⟨2030, 10, 1⟩ = some false := by decide
example : eintragungFachausbildung { musterLage300 with studiumAnerkannt := false } ⟨2030, 9, 30⟩ = some false := by decide
example : eintragungFachausbildung { musterLage300 with aufgenommen := false, meldefallNach60Abs7 := true } ⟨2026, 10, 1⟩ =
    some true := by decide
example : ausuebungInFachausbildung true false true ⟨2027, 1, 1⟩ = some true ∧
    ausuebungInFachausbildung true true true ⟨2027, 1, 1⟩ = some false ∧
    ausuebungInFachausbildung true false false ⟨2027, 1, 1⟩ = some false ∧
    ausuebungInFachausbildung true false true ⟨2026, 9, 30⟩ = none := by decide
example : antrittsVoraussetzungen true true ⟨2027, 3, 1⟩ = some true ∧ antrittsVoraussetzungen true false ⟨2027, 3, 1⟩ = some false := by
  decide
example : antrittNummerZulaessig 4 = true ∧ antrittNummerZulaessig 5 = false ∧ antrittNummerZulaessig 0 = false := by decide
example : antrittNummerZulaessig 6 = false := vierter_antritt_letzter 6 (by decide)
example : anrechnungZulaessig true .nein = .nein := nichts_auf_approbation_anrechenbar _
example : anrechnungZulaessig false .nein = .ja ∧ anrechnungZulaessig false .ja = .offen ∧ anrechnungZulaessig false .offen = .offen := by
  decide
example : medizinIstPruefungsstoff .andere = .offen ∧ medizinIstPruefungsstoff .facharztPsychiatrie = .nein ∧
    medizinIstPruefungsstoff .mitPsyDiplom = .nein := by decide
example : kommissionZulaessig 1 2 1 0 = true ∧ kommissionZulaessig 1 2 2 0 = false ∧ kommissionZulaessig 1 3 0 0 = false ∧
    kommissionZulaessig 1 2 0 1 = false := by decide
example : bestanden .ja .nein = .ja ∧ bestanden .ja .ja = .nein ∧ bestanden .nein .nein = .nein ∧ bestanden .ja .offen = .offen := by
  decide
example : bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = some .ja ∧ bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = some .offen ∧
    bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = some .nein ∧ bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = some .nein ∧
    bestellungLaeuft ⟨2027, 3, 1⟩ ⟨2026, 9, 30⟩ = none := by decide
example : vorsitzBestellbar ⟨2025, 1, 1⟩ ⟨2030, 1, 1⟩ = some true ∧ vorsitzBestellbar ⟨2025, 1, 1⟩ ⟨2029, 12, 31⟩ = some false ∧
    vorsitzBestellbar ⟨2020, 1, 1⟩ ⟨2026, 9, 30⟩ = none := by decide
example : vorsitzKreisGross 20 = true ∧ vorsitzKreisGross 19 = false := by decide
example : pruefungsgesellschaftRichtig "B" "B" = true ∧ pruefungsgesellschaftRichtig "A" "B" = false := by decide
example : fortbildungVoraussetzungErfuellt false true = true ∧ fortbildungVoraussetzungErfuellt false false = false := by decide
example : weiterbildungVoraussetzungErfuellt true false = true ∧ weiterbildungVoraussetzungErfuellt false false = false := by decide
example : weiterbildungGenuegt 10 true = true ∧ weiterbildungGenuegt 9 true = false ∧ weiterbildungGenuegt 30 false = false := by
  decide
example : weiterbildungsbezeichnung true true true = true ∧ weiterbildungsbezeichnung true false true = false := by decide
example : eintragungFachausbildung musterLage ⟨2026, 9, 30⟩ = none := (pthg_vor_oktober_2026_keine_antwort musterLage true true).1

end AustrianLawLean.PsychThG.Ausbildung
