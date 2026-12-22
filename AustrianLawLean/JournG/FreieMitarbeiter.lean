import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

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
  selbst gilt als Tag 0, die Frist läuft bis zum 14. bzw. 7. Tag danach einschließlich (**Lesart** der Zählung). Fällt das Ende auf einen
  Samstag, Sonntag oder Feiertag (oder, bei der Verschiebung, auf den Karfreitag oder 24. Dezember), sagt das JournG nichts: Zwischen dem rechnerischen und dem nach § 33 Abs 2 AVG verschobenen Ende ist
  die Antwort `offen` (`Fristende.rechtzeitigMitOderOhneVerschiebung`). Eine Hinterlegung vor dem Abschluss oder eine Kundmachung vor
  der Vorlage gibt es nicht (`none`); eine Anzeige vor Ablauf der Kündigungsfrist regelt der Text nicht (`offen`).
* **Kündigung des Gesamtvertrags (§ 22 Abs 1):** Möglich „nach Ablauf eines Jahres“; das Gesetz sagt nicht, ab wann das Jahr zählt
  (Abschluss oder Wirksamkeitsbeginn); das Modell nimmt den Beginn als Parameter `jahresbeginn`. Das Jahr läuft mit dem Jahrestag ab
  (Klemmregel am 29. Februar), gekündigt werden kann ab dem Tag danach (`kuendigungZulaessig`, **Lesart**). Die Wendung „mit einer Frist von drei
  Monaten zum Letzten eines Kalendermonates“ liest das Modell so: Das Ende ist der Monatsletzte des Monats, in den das Ende der
  Dreimonatsfrist (`plusMonate`, Klemmregel) fällt (`gesamtvertragEnde`, **Lesart**: früher kann der Gesamtvertrag nicht enden, später
  nicht als am Ende des Monats des Fristendes).

## Rechtsprechung

Abgefragt: `ris.py judikatur "JournG §16"` bei der Justiz (ein Treffer) und beim VwGH (keiner); `"JournG §17"`, `"JournG §19"`,
`"JournG §20"`, `"JournG §22"` bei der Justiz: keine Treffer.
* **RS0121566** (OGH 4 Ob 231/06h, `ECLI:AT:OGH0002:2006:RS0121566`): »Ob jemand „ständiger freier Mitarbeiter“ im Sinn von § 16
  JournG ist, hängt davon ab, ob die konkrete Gestaltung der Tätigkeit auf eine wirtschaftliche Abhängigkeit vom jeweiligen
  Vertragspartner schließen lässt.« Das Modell macht daraus den Parameter `wirtschaftlicheAbhaengigkeit` (siehe oben, Lesart).

## Befunde

* **Wer im ORF mitwirkt, ist nie ständiger freier Mitarbeiter im Sinn des § 16, auch wenn alle anderen Wertungen offen sind**
  (`orf_nie`): Eine feststehende Ausnahme schlägt die offenen Wertungen.
* **Ein feststehend fehlendes Merkmal entscheidet gegen offene Wertungen** (`nein_trotz_offen`); ohne Entscheidung bleibt das Ergebnis
  offen (`offen_ohne_entscheidung`).
* **Grenzen der Hinterlegungsfrist** (`hinterlegung_grenze`): bis zum 14. Tag nach dem Abschluss rechtzeitig; fällt er auf
  einen freien Tag, sind die Tage bis zum nächsten Werktag offen; danach nein. Ebenso die Kundmachung nach einer Woche (`kundmachung_grenze`) und die
  Anzeige (`anzeige_grenze`).
* **Der Gesamtvertrag endet immer am Monatsletzten und nie vor dem Ende der Dreimonatsfrist** (`ende_ist_monatsletzter`,
  `ende_nicht_vor_fristende`, jeweils für alle Kündigungstage); Beispiele zeigen den Einfluss des Monatsendes (`ende_beispiele`).
* **Gekündigt werden kann frühestens nach dem ersten Jahr** (`kuendigung_grenze`): am Jahrestag selbst noch nicht, am Tag danach ja.

## Nicht modelliert

* Der Postlauf: `hinterlegung` und `anzeige` sind der für die Frist maßgebliche Tag. Ob die Tage der Beförderung nach § 33 Abs 3 AVG
  nicht einzurechnen sind (dann zählt die Postaufgabe) oder das Einlangen beim Bundesministerium zählt, entscheidet das Modul nicht.
  Wer nur das Einlangen kennt und eine frühere Postaufgabe nicht ausschließen kann, darf aus `nein` nicht auf Verspätung schließen.

* Die Gesamtverträge selbst (§ 17: Inhalt, Kollektivvertragsfähigkeit, Günstigkeit), ihr Geltungsbereich (§ 18), ihre Nachwirkung
  (§ 23) und die Kosten der Kundmachung; ob eine Berufsvereinigung die Fähigkeit zum Abschluss hat.
* Das Erlöschen bei Verlust der Kollektivvertragsfähigkeit (§ 22 Abs 3), bei Abschluss eines anderen Gesamtvertrags (Abs 4) und die
  Kundmachung des Erlöschens (Abs 5, 6); Schriftform und eingeschriebener Brief der Kündigung (§ 22 Abs 1 Satz 2).
* Welche Regel ein Fristende an einem freien Tag verschöbe (§ 33 Abs 2 AVG, Art 5 EuFrÜb, § 903 ABGB): offen gelassen (siehe oben).
  Die Jahresfrist und die Kündigungsfrist des § 22 Abs 1 werden nicht verschoben (an ihrem Ende hängt keine Handlung; **Lesart**).
* § 21 (§ 20 gilt sinngemäß für Abänderungen und Verlängerungen von Gesamtverträgen): Das Modell rechnet die Fristen des § 20 nur für den
  Abschluss; für eine Abänderung oder Verlängerung gelten sie nach § 21 sinngemäß, ohne eigene Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 19, 20, 22 JournG, OGH RS0121566 | `orf_nie`, `ende_nicht_vor_fristende`, `hinterlegung_grenze`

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

/-- **Lesart zur wirtschaftlichen Abhängigkeit (RS0121566):** Der Satz zeigt den Unterschied: Sind alle Merkmale des Wortlauts bejaht, ist die Person nach dem Wortlaut allein ständige freie Mitarbeiterin;
    das Modell verlangt zusätzlich die wirtschaftliche Abhängigkeit, daher `nein`, wenn sie feststehend fehlt, und `offen`, wenn sie offen ist (der Rechtssatz sagt nur, die Einordnung „hänge davon ab“). -/
theorem abhaengigkeit_lesart :
    staendigerFreier { musterFreie with wirtschaftlicheAbhaengigkeit := .nein } = .nein ∧
    staendigerFreier { musterFreie with wirtschaftlicheAbhaengigkeit := .offen } = .offen ∧
    staendigerFreier musterFreie = .ja := by decide

/-- § 16 Abs 1 nur nach dem Wortlaut, ohne die Frage der wirtschaftlichen Abhängigkeit. -/
def staendigerFreierWortlaut (m : Mitarbeit) : Wertung :=
  Wertung.und (Wertung.ofBool (m.inMedienunternehmen && !m.imOrf && m.journalistischMitwirkend))
    (Wertung.und m.keinArbeitsverhaeltnis
      (Wertung.und m.staendig
        (Wertung.und m.keineNebenbeschaeftigung
          (Wertung.und m.persoenlich m.keineUnternehmerischeStruktur))))

/-- Hilfssatz: `und` ist assoziativ. -/
theorem und_assoc (a b c : Wertung) : Wertung.und (Wertung.und a b) c = Wertung.und a (Wertung.und b c) := by
  cases a <;> cases b <;> cases c <;> rfl

/-- **Satz (was die Lesart hinzufügt):** Für alle Eingaben ist das Modell der Wortlaut und die wirtschaftliche Abhängigkeit. -/
theorem staendiger_eq_wortlaut_und (m : Mitarbeit) :
    staendigerFreier m = Wertung.und (staendigerFreierWortlaut m) m.wirtschaftlicheAbhaengigkeit := by
  simp only [staendigerFreier, staendigerFreierWortlaut, und_assoc]

/-- **Satz (wo die Lesart den Ausgang ändert):** Modell und Wortlaut gehen genau dann auseinander, wenn der Wortlaut `ja` gibt und die
    Abhängigkeit nicht bejaht ist, oder der Wortlaut offen und die Abhängigkeit verneint ist. -/
theorem abhaengigkeit_aendert_gdw (m : Mitarbeit) :
    staendigerFreier m ≠ staendigerFreierWortlaut m ↔
      (staendigerFreierWortlaut m = .ja ∧ m.wirtschaftlicheAbhaengigkeit ≠ .ja) ∨
      (staendigerFreierWortlaut m = .offen ∧ m.wirtschaftlicheAbhaengigkeit = .nein) := by
  rw [staendiger_eq_wortlaut_und]
  cases staendigerFreierWortlaut m <;> cases m.wirtschaftlicheAbhaengigkeit <;> decide

/-- Beispiel: Alle Merkmale des Wortlauts bejaht, Abhängigkeit verneint: Wortlaut `ja`, Modell `nein`. -/
example : staendigerFreierWortlaut { musterFreie with wirtschaftlicheAbhaengigkeit := .nein } = .ja ∧
    staendigerFreier { musterFreie with wirtschaftlicheAbhaengigkeit := .nein } = .nein := by
  decide

/-! ## Fristen der Gesamtverträge -/

/-- § 20 Abs 1 (`hinterlegung`: maßgeblicher Tag, zum Postlauf siehe „Nicht modelliert“): Hinterlegung innerhalb von vierzehn Tagen nach dem Abschluss (Zählung **Lesart**: der Tag des Abschlusses ist Tag 0).
    Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, ist offen, ob es auf den nächsten Werktag rückt
    (`Fristende.rechtzeitigMitOderOhneVerschiebung`; das JournG regelt es nicht). `none`: eine Hinterlegung vor dem Abschluss gibt es nicht. -/
def hinterlegungRechtzeitig (abschluss hinterlegung : Datum) : Option Wertung :=
  if Datum.lt hinterlegung abschluss then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage abschluss 14) hinterlegung)

/-- § 20 Abs 3: Kundmachung binnen einer Woche nach Vorlage des Gesamtvertrags (Ende wie bei der Hinterlegung; `none` vor der Vorlage). -/
def kundmachungRechtzeitig (vorlage kundmachung : Datum) : Option Wertung :=
  if Datum.lt kundmachung vorlage then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage vorlage 7) kundmachung)

/-- § 19 Abs 2: Beginn der Rechtswirkungen ohne eigene Vorschrift: der auf die Kundmachung folgende Tag. -/
def wirkungsbeginn (kundmachung : Datum) : Datum := Datum.plusTage kundmachung 1

/-- § 22 Abs 2 (`anzeige`: maßgeblicher Tag, zum Postlauf siehe „Nicht modelliert“): Anzeige des Erlöschens binnen drei Tagen nach Ablauf der Kündigungsfrist (**Lesart**: ab dem Tag nach dem Ende; Ende an
    freien Tagen wie oben). Zu einer Anzeige am letzten Tag der Kündigungsfrist oder davor sagt der Text nichts: `offen`. -/
def anzeigeRechtzeitig (ende anzeige : Datum) : Wertung :=
  if Datum.lt ende anzeige then Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage ende 3) anzeige
  else .offen

/-- Grenzen der Hinterlegung: Abschluss am 1. 3. 2026: Der 14. Tag ist Sonntag, der 15. 3.; am 13. 3. rechtzeitig, am Sonntag noch, am
    Montag, 16. 3., offen (Verschiebung), am 17. 3. nicht mehr; vor dem Abschluss `none`. -/
theorem hinterlegung_grenze :
    hinterlegungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 13⟩ = some .ja ∧
    hinterlegungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = some .ja ∧ hinterlegungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ = some .offen ∧
    hinterlegungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ = some .nein ∧ hinterlegungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none := by
  decide +kernel

/-- Grenzen der Kundmachung: Vorlage am 2. 3. 2026: der 9. 3. (Montag, eine Woche) noch, der 10. 3. nicht mehr; vor der Vorlage `none`. -/
theorem kundmachung_grenze :
    kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja ∧ kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    kundmachungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- Grenzen der Anzeige: Ende am 30. 6. 2027: Der dritte Tag ist Samstag, der 3. 7.; am Samstag rechtzeitig, am Montag, 5. 7., offen, am
    6. 7. nicht mehr; am letzten Tag der Kündigungsfrist selbst sagt der Text nichts. -/
theorem anzeige_grenze :
    anzeigeRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 7, 3⟩ = .ja ∧ anzeigeRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 7, 5⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 7, 6⟩ = .nein ∧ anzeigeRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = .offen := by
  decide +kernel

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
