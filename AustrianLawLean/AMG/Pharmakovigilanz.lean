import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pharmakovigilanz des Bundesamts: Anwendungsbereich, Weiterleitung, Veröffentlichung und Inspektion (§§ 75 bis 75f AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 75 (`NOR40143546`), § 75b (`NOR40256839`), § 75c (`NOR40143549`), § 75d
(`NOR40256840`), § 75e (`NOR40256841`), § 75f (`NOR40256842`).

* **§ 75 Abs 2:** Bestimmungen über Zulassungsinhaber gelten „auch für Inhaber einer Registrierung einer traditionellen pflanzlichen Arzneispezialität“.
* **§ 75c Abs 2:** Betroffene können die Überprüfung einer Veröffentlichung verlangen; ist sie rechtswidrig, Richtigstellung oder auf Antrag Widerruf oder Entfernung.
* **§ 75d Abs 2:** Weiterleitung schwerwiegender Meldungen „innerhalb von 15 Tagen“, nicht schwerwiegender „innerhalb von 90 Tagen“ nach Eingang.
* **§ 75f Abs 4:** Erfüllt der Zulassungsinhaber die Anforderungen nicht, wird die Behebung nach Stellungnahme mit Bescheid angeordnet; bei Nichtbefolgung Maßnahmen nach § 23.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 75 bis 75f: kein einschlägiger Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **Behördenfristen (§ 75d Abs 2):** Bei freiem Ende ist offen, ob es rückt.

## Nicht modelliert

* @nicht-modelliert p75/abs1: Auslegungsmaßstab (Leitlinien der Kommission), keine Rechtsfolge.
* @nicht-modelliert p75/abs3: Betrieb eines Systems gegen gefährliche Arzneimittel durch das Bundesamt.
* @nicht-modelliert p75b: Aufbau, Auswertung, Audits und Vorabinformation des Pharmakovigilanz-Systems der Behörde; ohne Rechtsfolge für Bürger oder Betriebe.
* @nicht-modelliert p75c/abs1: Was die Behörde veröffentlicht.
* @nicht-modelliert p75d/abs1: Erfassung der Meldungen durch die Behörde.
* @nicht-modelliert p75d/abs3: Identifizierung biologischer Arzneimittel nach Verordnung.
* @nicht-modelliert p75d/abs4: Weiterleitung von Anwendungsfehlern.
* @nicht-modelliert p75d/abs5: Zusammenarbeit gegen Doppelerfassungen.
* @nicht-modelliert p75e/abs1: Überwachung durch die Behörde.
* @nicht-modelliert p75e/abs2: Information an Zulassungsinhaber und Agentur.
* @nicht-modelliert p75f/abs2: Verweis auf § 68 Abs 1 bis 3; dieselben Funktionen.
* @nicht-modelliert p75f/abs3: Niederschrift.
* @nicht-modelliert p75f/abs5: Information der Agentur und der Mitgliedstaaten.
* @nicht-modelliert p75f/abs6: Durchführung nach Leitlinien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75–75f AMG: wen die Zulassungsinhaber-Regeln treffen, Weiterleitungsfristen, Veröffentlichung, Mängelbehebung | `amg_weiterleitung_fristen`, `amg_veroeffentlichung_richtigstellen`

namespace AustrianLawLean.AMG.Pharmakovigilanz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Wer eine Arzneispezialität verantwortet. -/
inductive Inhaberart where
  /-- Zulassungsinhaber. -/
  | zulassung
  /-- Registrierung einer traditionellen pflanzlichen Arzneispezialität. -/
  | registrierungPflanzlich
  /-- Registrierung einer apothekeneigenen Arzneispezialität. -/
  | registrierungApothekeneigen
  /-- Genehmigung für den Vertrieb im Parallelimport. -/
  | parallelimport
  /-- Registrierung einer homöopathischen Arzneispezialität. -/
  | registrierungHomoeopathisch
  deriving DecidableEq, Repr

/-- § 75 Abs 2: Gelten die Bestimmungen über Zulassungsinhaber unmittelbar? `ja` für Zulassungsinhaber und traditionelle pflanzliche; für apothekeneigene und Parallelimport gilt nach § 94h altes
    Recht (`nein`, siehe `AMG.Nebenwirkungsmeldung`), für homöopathische sagt das Gesetz nichts (`offen`).
    * @key p75/abs2 -/
def zulassungsinhaberRegeln : Inhaberart → Wertung
  | .zulassung | .registrierungPflanzlich => .ja
  | .registrierungApothekeneigen | .parallelimport => .nein
  | .registrierungHomoeopathisch => .offen

/-- Rechnerisches Ende der Weiterleitungsfrist: 15 Tage bei schwerwiegenden, 90 bei anderen Meldungen. -/
def weiterleitungsEnde (eingang : Datum) (schwerwiegend : Bool) : Datum := Datum.ofTag (eingang.toTag + (if schwerwiegend then 15 else 90))

/-- § 75d Abs 2 Satz 1 und 2: War die Übermittlung an Eudravigilanz am Tag `am` rechtzeitig? Vor dem Eingang `offen`.
    * @key p75d/abs2/satz1
    * @key p75d/abs2/satz2 -/
def weiterleitungRechtzeitig (eingang am : Datum) (schwerwiegend : Bool) : Wertung :=
  if Datum.lt am eingang then .offen else rechtzeitigAvgOderArt5 (weiterleitungsEnde eingang schwerwiegend) am

/-- § 75d Abs 2 Satz 3: Ist auch der Zulassungsinhaber zu informieren? Nur „erforderlichenfalls“.
    * @key p75d/abs2/satz3 -/
def inhaberInformieren (erforderlich : Bool) : Wertung := if erforderlich then .ja else .offen

/-- Was das Bundesamt nach der Überprüfung einer Veröffentlichung zu tun hat. -/
inductive Korrektur where
  /-- Überprüfung mit Bescheid, noch nichts zu korrigieren. -/
  | nichts
  /-- Richtigstellen. -/
  | richtigstellen
  /-- Auf Antrag widerrufen oder aus dem Portal entfernen. -/
  | widerrufOderEntfernen
  deriving DecidableEq, Repr

/-- § 75c Abs 2: Welche Korrektur? `betroffen`: Die Person ist von der Veröffentlichung betroffen; `rechtswidrig`: im Verfahren festgestellt; `antragWiderruf`: Antrag auf Widerruf oder Entfernung.
    * @key p75c/abs2/satz1
    * @key p75c/abs2/satz2
    * @key p75c/abs2/satz3 -/
def veroeffentlichungKorrektur (betroffen rechtswidrig antragWiderruf : Bool) : Korrektur :=
  if betroffen && rechtswidrig then (if antragWiderruf then .widerrufOderEntfernen else .richtigstellen) else .nichts

/-- § 75f Abs 1: Wird er periodisch überprüft? Zulassungsinhaber, Betriebe nach § 62 Abs 1 und deren Beauftragte für Pharmakovigilanzaufgaben.
    * @key p75f/abs1 -/
def pharmakovigilanzInspektion (zulassungsinhaber betrieb beauftragter : Bool) : Bool := zulassungsinhaber || betrieb || beauftragter

/-- Was auf das Ergebnis der Inspektion folgt. -/
inductive Maengelfolge where
  | keine
  /-- Nach Stellungnahme Bescheid zur Mängelbehebung. -/
  | bescheidBehebung
  /-- Maßnahmen nach § 23 (Änderung, Ruhen, Aufhebung). -/
  | massnahmenNachP23
  deriving DecidableEq, Repr

/-- § 75f Abs 4: `erfuellt`: Der Zulassungsinhaber erfüllt die Anforderungen des Abschnitts; `auftragBefolgt`: dem Mängelbehebungsauftrag wurde nachgekommen (`none`: noch offen).
    * @key p75f/abs4/satz1
    * @key p75f/abs4/satz2 -/
def maengelfolge (erfuellt : Bool) (auftragBefolgt : Option Bool) : Maengelfolge :=
  if erfuellt then .keine else match auftragBefolgt with
    | some true => .keine
    | some false => .massnahmenNachP23
    | none => .bescheidBehebung

/-- Schwerwiegende Meldungen gehen in 15, andere in 90 Tagen weiter; der Tag davor, der letzte Tag und der Tag danach. -/
theorem amg_weiterleitung_fristen :
    weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ true = .ja ∧ weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ true = .nein ∧
    weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ true = .ja ∧ weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ false = .ja ∧
    weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ false = .nein ∧ weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ true = .offen ∧
    zulassungsinhaberRegeln .zulassung = .ja ∧ zulassungsinhaberRegeln .registrierungPflanzlich = .ja ∧ zulassungsinhaberRegeln .registrierungApothekeneigen = .nein ∧
    zulassungsinhaberRegeln .parallelimport = .nein ∧ zulassungsinhaberRegeln .registrierungHomoeopathisch = .offen ∧
    inhaberInformieren true = .ja ∧ inhaberInformieren false = .offen := by
  decide +kernel

/-- Rechtswidrige Veröffentlichungen werden auf Antrag Betroffener widerrufen oder entfernt, sonst richtiggestellt; Mängel führen zum Bescheid und dann zu Maßnahmen. -/
theorem amg_veroeffentlichung_richtigstellen :
    veroeffentlichungKorrektur true true true = .widerrufOderEntfernen ∧ veroeffentlichungKorrektur true true false = .richtigstellen ∧
    veroeffentlichungKorrektur true false true = .nichts ∧ veroeffentlichungKorrektur false true true = .nichts ∧
    pharmakovigilanzInspektion true false false = true ∧ pharmakovigilanzInspektion false true false = true ∧ pharmakovigilanzInspektion false false true = true ∧
    pharmakovigilanzInspektion false false false = false ∧ maengelfolge true none = .keine ∧ maengelfolge false none = .bescheidBehebung ∧
    maengelfolge false (some true) = .keine ∧ maengelfolge false (some false) = .massnahmenNachP23 := by
  decide

/-- Randtage der Weiterleitung: Eingangstag und 90. Tag. -/
theorem amg_weiterleitung_randtage :
    weiterleitungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 3⟩ true = .ja ∧ weiterleitungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 6, 1⟩ false = .ja ∧
    weiterleitungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 6, 2⟩ false = .nein := by
  decide +kernel

end AustrianLawLean.AMG.Pharmakovigilanz
