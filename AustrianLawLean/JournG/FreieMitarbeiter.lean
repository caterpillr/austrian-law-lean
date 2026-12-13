import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Journalistengesetz: ständige freie Mitarbeiter und Gesamtverträge (§§ 16, 19, 20, 22 JournG)

Journalistengesetz (JournG), StGBl. Nr. 88/1920, Gesetzesnummer 10008068. Fassung: RIS, geltende Fassung am
13. Dezember 2026, CC BY 4.0. § 16 (`NOR12161618`), § 19 (`NOR12161621`), § 20 (`NOR12161622`), § 22 (`NOR12161624`), alle ab
1. 9. 1999.

Zitate:
* **§ 16 Abs 1 JournG:** „Ständiger freier Mitarbeiter im Sinne dieses Bundesgesetzes ist: wer – ohne in einem Arbeitsverhältnis
  zu stehen – in einem Medienunternehmen oder Mediendienst (ausgenommen im Österreichischen Rundfunk im Sinne des Bundesgesetzes
  BGBl. Nr. 379/1984) an der inhaltlichen Gestaltung eines Mediums oder der Mitteilungen eines Mediendienstes journalistisch
  mitwirkt, sofern er diese journalistische Tätigkeit ständig und nicht bloß als Nebenbeschäftigung ausübt, im wesentlichen
  persönlich erbringt und über keine unternehmerische Struktur verfügt.“
* **§ 19 Abs 2 JournG:** „Enthält der Gesamtvertrag keine Vorschriften über seinen Wirksamkeitsbeginn, so beginnen seine
  Rechtswirkungen mit dem auf die Kundmachung im „Amtsblatt zur Wiener Zeitung“ folgenden Tag.“
* **§ 20 Abs 1 Satz 1 JournG:** „Jeder Gesamtvertrag ist innerhalb von vierzehn Tagen nach seinem Abschluß von der daran
  beteiligten Interessenvertretung der ständigen freien Mitarbeiter im Sinne des § 16 in zwei gleichlautenden Ausfertigungen, die
  von den vertragsschließenden Parteien ordungsgemäß gezeichnet sein müssen, beim Bundesministerium für Arbeit, Gesundheit und
  Soziales unter Angabe der Anschriften der vertragsschließenden Parteien zu hinterlegen.“
* **§ 20 Abs 3 Satz 1 JournG:** „Das Bundesministerium für Arbeit, Gesundheit und Soziales hat den Abschluß eines jeden bei ihm
  hinterlegten Gesamtvertrages durch Einschaltung im „Amtsblatt zur Wiener Zeitung“ binnen einer Woche nach Vorlage des
  Gesamtvertrages kundzumachen.“
* **§ 22 Abs 1 Satz 1 JournG:** „Enthält der Gesamtvertrag keine Vorschriften über seine Geltungsdauer, so kann er nach Ablauf eines
  Jahres jederzeit mit einer Frist von drei Monaten zum Letzten eines Kalendermonates gekündigt werden.“
* **§ 22 Abs 2 Satz 1 JournG:** „Die kündigende Partei hat dem Bundesministerium für Arbeit, Gesundheit und Soziales binnen drei
  Tagen nach Ablauf der Kündigungsfrist das Erlöschen des Gesamtvertrages anzuzeigen.“

## Wie das Modell liest

* **Ständiger freier Mitarbeiter (§ 16 Abs 1):** Tatsachen (Medienunternehmen oder Mediendienst, journalistische Mitwirkung,
  Ausnahme ORF) sind Pflichtfelder; „ohne in einem Arbeitsverhältnis“, „ständig“, „nicht bloß als Nebenbeschäftigung“, „im
  wesentlichen persönlich“ und „keine unternehmerische Struktur“ sind Wertungen (`Wertung`, ohne Voreinstellung). Nach RS0121566
  hängt die Einordnung davon ab, ob die konkrete Gestaltung auf wirtschaftliche Abhängigkeit schließen lässt; das Modell führt
  diese Frage als eigene Wertung `wirtschaftlicheAbhaengigkeit` und verlangt sie zusätzlich (**Lesart**: Der Rechtssatz sagt,
  die Einordnung „hänge davon ab“, nicht, dass sie notwendig sei; eine mögliche Spannung zum Wortlaut des § 16 Abs 1 ist nicht geprüft). Das Ergebnis ist eine `Wertung` nach Kleene (`staendigerFreier`).
* **Fristen der Gesamtverträge:** Hinterlegung binnen vierzehn Tagen (§ 20 Abs 1), Kundmachung binnen einer Woche nach Vorlage
  (Abs 3), Wirksamkeit am Tag nach der Kundmachung (§ 19 Abs 2), Anzeige des Erlöschens binnen drei Tagen nach Ablauf der
  Kündigungsfrist (§ 22 Abs 2). Das Modell rechnet die Tage mit `Datum.plusTage`; der Tag des Abschlusses bzw. der Vorlage
  selbst gilt als Tag 0, die Frist läuft bis zum 14. bzw. 7. Tag danach einschließlich; eine Handlung vor dem Abschluss oder vor der
  Vorlage ist nicht „nach“ ihm und wird nicht als rechtzeitig gewertet (**Lesart** der Zählung).
* **Kündigung des Gesamtvertrags (§ 22 Abs 1):** Möglich „nach Ablauf eines Jahres“; das Gesetz sagt nicht, ab wann das Jahr zählt
  (Abschluss oder Wirksamkeitsbeginn); das Modell nimmt den Beginn als Parameter `jahresbeginn`. Das Jahr läuft mit dem Jahrestag ab
  (Klemmregel am 29. Februar), gekündigt werden kann ab dem Tag danach (`kuendigungZulaessig`, **Lesart**). Die Wendung „mit einer Frist von drei
  Monaten zum Letzten eines Kalendermonates“ liest das Modell so: Das Ende ist der Monatsletzte des Monats, in den das Ende der
  Dreimonatsfrist (`plusMonate`, Klemmregel) fällt (`gesamtvertragEnde`, **Lesart**: früher kann der Gesamtvertrag nicht enden, später
  nicht als am Ende des Monats des Fristendes).

## Rechtsprechung

Abgefragt: `ris.py judikatur "JournG §16"` bei der Justiz (ein Treffer) und beim VwGH (keiner); `"JournG §17"`, `"JournG §19"`,
`"JournG §20"`, `"JournG §22"` bei der Justiz: keine Treffer.
* **RS0121566** (OGH 4 Ob 231/06h, `ECLI:AT:OGH0002:2006:RS0121566`): „Ob jemand „ständiger freier Mitarbeiter" im Sinn von § 16
  JournG ist, hängt davon ab, ob die konkrete Gestaltung der Tätigkeit auf eine wirtschaftliche Abhängigkeit vom jeweiligen
  Vertragspartner schließen lässt.“ Das Modell macht daraus den Parameter `wirtschaftlicheAbhaengigkeit` (siehe oben, Lesart).

## Befunde

* **Wer im ORF mitwirkt, ist nie ständiger freier Mitarbeiter im Sinn des § 16, auch wenn alle anderen Wertungen offen sind**
  (`orf_nie`): Eine feststehende Ausnahme schlägt die offenen Wertungen.
* **Ein feststehend fehlendes Merkmal entscheidet gegen offene Wertungen** (`nein_trotz_offen`); ohne Entscheidung bleibt das Ergebnis
  offen (`offen_ohne_entscheidung`).
* **Die Hinterlegungsfrist hat eine scharfe Grenze** (`hinterlegung_grenze`): 14 Tage nach dem Abschluss noch rechtzeitig, am 15. Tag
  nicht mehr; ebenso die Kundmachung nach einer Woche (`kundmachung_grenze`) und die Anzeige (`anzeige_grenze`).
* **Der Gesamtvertrag endet immer am Monatsletzten und nie vor dem Ende der Dreimonatsfrist** (`ende_ist_monatsletzter`,
  `ende_nicht_vor_fristende`, jeweils für alle Kündigungstage); Beispiele zeigen den Einfluss des Monatsendes (`ende_beispiele`).
* **Gekündigt werden kann frühestens nach dem ersten Jahr** (`kuendigung_grenze`): am Jahrestag selbst noch nicht, am Tag danach ja.

## Nicht modelliert

* Die Gesamtverträge selbst (§ 17: Inhalt, Kollektivvertragsfähigkeit, Günstigkeit), ihr Geltungsbereich (§ 18), ihre Nachwirkung
  (§ 23) und die Kosten der Kundmachung; ob eine Berufsvereinigung die Fähigkeit zum Abschluss hat.
* Das Erlöschen bei Verlust der Kollektivvertragsfähigkeit (§ 22 Abs 3), bei Abschluss eines anderen Gesamtvertrags (Abs 4) und die
  Kundmachung des Erlöschens (Abs 5, 6); Schriftform und eingeschriebener Brief der Kündigung (§ 22 Abs 1 Satz 2).
* Eine Verschiebung des Fristendes bei Samstag, Sonntag oder Feiertag: Das JournG enthält keine Regel dazu; das Modell
  verschiebt nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.JournG.FreieMitarbeiter

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 16: ständiger freier Mitarbeiter -/

/-- Tatsachen und Wertungen zu § 16 Abs 1 JournG; keine Voreinstellungen. -/
structure Mitarbeit where
  /-- In einem Medienunternehmen oder Mediendienst (§ 1 Z 6, 7 MedienG). -/
  inMedienunternehmen : Bool
  /-- Im Österreichischen Rundfunk (dann ausgenommen). -/
  imOrf : Bool
  /-- Wirkt journalistisch an der inhaltlichen Gestaltung eines Mediums oder Mediendienstes mit. -/
  journalistischMitwirkend : Bool
  /-- „Ohne in einem Arbeitsverhältnis zu stehen“ (`ja`: es besteht kein Arbeitsverhältnis). -/
  keinArbeitsverhaeltnis : Wertung
  /-- „Ständig“ ausgeübt. -/
  staendig : Wertung
  /-- „Nicht bloß als Nebenbeschäftigung“ (`ja`: keine bloße Nebenbeschäftigung). -/
  keineNebenbeschaeftigung : Wertung
  /-- „Im wesentlichen persönlich“ erbracht. -/
  persoenlich : Wertung
  /-- „Über keine unternehmerische Struktur“ verfügt (`ja`: keine unternehmerische Struktur). -/
  keineUnternehmerischeStruktur : Wertung
  /-- RS0121566: Die konkrete Gestaltung lässt auf wirtschaftliche Abhängigkeit schließen (Lesart: zusätzlich verlangt). -/
  wirtschaftlicheAbhaengigkeit : Wertung
  deriving Repr

/-- § 16 Abs 1: Ist die Person ständiger freier Mitarbeiter? Kleene-Verknüpfung aller Merkmale; ein feststehend fehlendes
    Merkmal ergibt `nein`. -/
def staendigerFreier (m : Mitarbeit) : Wertung :=
  Wertung.und (Wertung.ofBool (m.inMedienunternehmen && !m.imOrf && m.journalistischMitwirkend))
    (Wertung.und m.keinArbeitsverhaeltnis
      (Wertung.und m.staendig
        (Wertung.und m.keineNebenbeschaeftigung
          (Wertung.und m.persoenlich (Wertung.und m.keineUnternehmerischeStruktur m.wirtschaftlicheAbhaengigkeit)))))

/-- Muster: eine freie Bildjournalistin einer Tageszeitung, alle Wertungen bejaht. -/
def musterFreie : Mitarbeit :=
  { inMedienunternehmen := true, imOrf := false, journalistischMitwirkend := true, keinArbeitsverhaeltnis := .ja,
    staendig := .ja, keineNebenbeschaeftigung := .ja, persoenlich := .ja, keineUnternehmerischeStruktur := .ja,
    wirtschaftlicheAbhaengigkeit := .ja }

/-- Nicht-Leerheit: Das Muster ist ständige freie Mitarbeiterin. -/
theorem muster_ja : staendigerFreier musterFreie = .ja := by decide

/-- Wer im ORF mitwirkt, ist nie ständiger freier Mitarbeiter im Sinn des § 16, auch wenn alle Wertungen offen sind. -/
theorem orf_nie (m : Mitarbeit) (h : m.imOrf = true) : staendigerFreier m = .nein := by
  simp [staendigerFreier, h, Wertung.ofBool, Wertung.und]

/-- Ein feststehend fehlendes Merkmal ergibt `nein`, auch wenn eine andere Wertung offen ist. -/
theorem nein_trotz_offen :
    staendigerFreier { musterFreie with persoenlich := .nein, staendig := .offen } = .nein := by decide

/-- Ohne Entscheidung der Wertung bleibt das Ergebnis offen. -/
theorem offen_ohne_entscheidung :
    staendigerFreier { musterFreie with staendig := .offen } = .offen := by decide

/-! ## Fristen der Gesamtverträge -/

/-- § 20 Abs 1: Hinterlegung innerhalb von vierzehn Tagen nach dem Abschluss (Zählung **Lesart**: ab dem Tag des Abschlusses). -/
def hinterlegungRechtzeitig (abschluss hinterlegung : Datum) : Bool :=
  Datum.le abschluss hinterlegung && Datum.le hinterlegung (Datum.plusTage abschluss 14)

/-- § 20 Abs 3: Kundmachung binnen einer Woche nach Vorlage des Gesamtvertrags. -/
def kundmachungRechtzeitig (vorlage kundmachung : Datum) : Bool :=
  Datum.le vorlage kundmachung && Datum.le kundmachung (Datum.plusTage vorlage 7)

/-- § 19 Abs 2: Beginn der Rechtswirkungen ohne eigene Vorschrift: der auf die Kundmachung folgende Tag. -/
def wirkungsbeginn (kundmachung : Datum) : Datum := Datum.plusTage kundmachung 1

/-- § 22 Abs 2: Anzeige des Erlöschens binnen drei Tagen nach Ablauf der Kündigungsfrist (**Lesart**: ab dem Tag nach dem Ende). -/
def anzeigeRechtzeitig (ende anzeige : Datum) : Bool :=
  Datum.lt ende anzeige && Datum.le anzeige (Datum.plusTage ende 3)

/-- Grenzen der Hinterlegung: Abschluss am 1. 3. 2026: der 15. 3. (14. Tag) noch rechtzeitig, der 16. 3. nicht mehr. -/
theorem hinterlegung_grenze :
    hinterlegungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = true ∧ hinterlegungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ = false := by
  decide

/-- Grenzen der Kundmachung: Vorlage am 1. 3. 2026: der 8. 3. (eine Woche) noch, der 9. 3. nicht mehr. -/
theorem kundmachung_grenze :
    kundmachungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 8⟩ = true ∧ kundmachungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ = false := by
  decide

/-- Grenzen der Anzeige: Ende am 30. 4. 2027: der 3. 5. (drei Tage danach) noch, der 4. 5. nicht mehr; am Ende selbst nicht. -/
theorem anzeige_grenze :
    anzeigeRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 5, 3⟩ = true ∧ anzeigeRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 5, 4⟩ = false ∧
    anzeigeRechtzeitig ⟨2027, 4, 30⟩ ⟨2027, 4, 30⟩ = false := by decide

set_option maxRecDepth 100000 in
/-- Beispiel zu § 19 Abs 2: Kundmachung am 31. 12. 2026, Wirkung ab dem 1. 1. 2027. -/
theorem wirkungsbeginn_beispiel : wirkungsbeginn ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ := by decide

/-! ## § 22 Abs 1: Kündigung eines Gesamtvertrags ohne Geltungsdauer -/

/-- Letzter Tag des Monats, in den `d` fällt. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 22 Abs 1: Kündigung nach Ablauf eines Jahres ab `jahresbeginn`: möglich ab dem Tag nach dem Jahrestag (**Lesart**). -/
def kuendigungZulaessig (jahresbeginn kuendigung : Datum) : Bool :=
  Datum.lt (Datum.plusJahre jahresbeginn 1) kuendigung

/-- § 22 Abs 1: Ende des Gesamtvertrags bei Kündigung am `kuendigung`: Monatsletzter des Monats, in den das Ende der
    Dreimonatsfrist fällt (**Lesart**). -/
def gesamtvertragEnde (kuendigung : Datum) : Datum := monatsletzter (Datum.plusMonate kuendigung 3)

/-- Das Ende ist immer ein Monatsletzter (für alle Kündigungstage; entfaltet die Definition, ausgewiesen). -/
theorem ende_ist_monatsletzter (k : Datum) :
    (gesamtvertragEnde k).tag = Datum.tageImMonat (gesamtvertragEnde k).jahr (gesamtvertragEnde k).monat := rfl

/-- Das Ende liegt nie vor dem Ende der Dreimonatsfrist (für alle Kündigungstage). -/
theorem ende_nicht_vor_fristende (k : Datum) : Datum.le (Datum.plusMonate k 3) (gesamtvertragEnde k) = true := by
  simp only [gesamtvertragEnde, monatsletzter, Datum.le, Datum.plusMonate]
  simp only [Nat.lt_irrefl, beq_self_eq_true, Bool.true_and, Bool.or_eq_true, decide_eq_true_eq]
  exact Or.inr (Or.inr (decide_eq_true (Nat.min_le_right _ _)))

/-- Beispiele: Kündigung am 15. 1. 2027 endet am 30. 4. 2027; am 30. 1. 2027 (Fristende 30. 4., selbst ein Monatsletzter)
    ebenfalls am 30. 4.; am 31. 1. 2027 (Klemmregel: Fristende 30. 4.) am 30. 4.; am 1. 2. 2027 (Fristende 1. 5.) am 31. 5. -/
theorem ende_beispiele :
    gesamtvertragEnde ⟨2027, 1, 15⟩ = ⟨2027, 4, 30⟩ ∧ gesamtvertragEnde ⟨2027, 1, 30⟩ = ⟨2027, 4, 30⟩ ∧
    gesamtvertragEnde ⟨2027, 1, 31⟩ = ⟨2027, 4, 30⟩ ∧ gesamtvertragEnde ⟨2027, 2, 1⟩ = ⟨2027, 5, 31⟩ := by decide

/-- Grenze: Jahresbeginn 1. 3. 2026: am Jahrestag (1. 3. 2027) noch nicht, am Tag danach ja. -/
theorem kuendigung_grenze :
    kuendigungZulaessig ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧ kuendigungZulaessig ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = true := by decide

end AustrianLawLean.JournG.FreieMitarbeiter
