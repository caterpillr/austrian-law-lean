import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pflichten des Zulassungsinhabers: Pharmakovigilanz-System, PSUR, Informationspflichten (§§ 75i, 75k bis 75m AMG; Übergang § 94h Abs 11)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 75i (`NOR40256844`), § 75k (`NOR40143571`), § 75l (`NOR40143572`), § 75m
(`NOR40153270`), § 94h (`NOR40153274`).

* **§ 75i Abs 2 Z 2:** Pharmakovigilanz-Stammdokumentation dem Bundesamt „jederzeit innerhalb von sieben Tagen zur Verfügung stellen“; Abs 5: Verantwortliche Person „im Europäischen Wirtschaftsraum
  ansässig und tätig“; Abs 7: Anwender und Apotheker unverzüglich über wesentliche Änderungen; Abs 8: keine Veröffentlichung „ohne vorherige oder gleichzeitige Meldung“.
* **§ 75k:** PSUR; Generika, § 10a und traditionelle pflanzliche nur bei Auflage oder Anordnung; Rhythmus für ältere Zulassungen: noch nicht in Verkehr „mindestens alle sechs Monate“, danach
  sechs Monate in den ersten zwei Jahren nach dem ersten Inverkehrbringen, jährlich in den folgenden zwei, dann alle drei Jahre (Abs 4).
* **§ 75k Abs 6 und 7:** Änderungen sind „sechs Monate nach Veröffentlichung in Kraft zu setzen“.
* **§ 94h Abs 11:** elektronisch an das Datenarchiv erst zwölf Monate nach Bekanntgabe der Agentur, bis dahin an das Bundesamt.
* **§ 75m:** Information über neue Risken, Beschränkungen und Verbote sowie die Gründe von Aufhebungsanträgen und Einstellungen.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 75i und 75k bis 75m: kein einschlägiger Treffer.

## Spannungen

Keine gefunden.

## Annahmen

* **Sieben Tage:** Fällt das Ende auf einen freien Tag, ist offen, ob es rückt.
* **Datenarchiv:** Nach Angabe der EMA (nicht im RIS) ist es seit 13. Juni 2016 verpflichtend; heutige Berichte gehen also dorthin.
* **Jahrestage des Rhythmus:** Der zweite und der vierte Jahrestag des ersten Inverkehrbringens gehören noch zum früheren Rhythmus.

## Nicht modelliert

* @nicht-modelliert p75i/abs3: Wissenschaftliche Auswertung und Maßnahmen nach eigenem Ermessen.
* @nicht-modelliert p75i/abs4/satz4: Erlaubnis, den Auditvermerk zu streichen.
* @nicht-modelliert p75k/abs1/satz2: Einleitung des Inhalts des Berichts.
* @nicht-modelliert p75k/abs1/z1-3: Inhalt des Berichts.
* @nicht-modelliert p75k/abs1/s1: Anforderungen an die Bewertung.
* @nicht-modelliert p75m/abs1/satz2: Welche Studien und Anwendungen zu berücksichtigen sind.
* @nicht-modelliert p75m/abs1/satz3: Berücksichtigung veröffentlichter Bewertungen und Empfehlungen.
* @nicht-modelliert p75k/abs5: Anwendung des Abs 4 auf nur in Österreich zugelassene; dieselbe Funktion.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75i, 75k–75m, 94h Abs 11 AMG: Stammdokumentation, PSUR-Rhythmus, Informationspflichten | `amg_psur_rhythmus`, `amg_stammdokumentation_sieben_tage`

namespace AustrianLawLean.AMG.Zulassungsinhaber

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Eine Pflicht im Pharmakovigilanz-System. -/
inductive Systempflicht where
  | systemBetreiben
  | verantwortlichePerson
  | stammdokumentation
  | risikomanagement
  | risikominimierungUeberwachen
  | risikomanagementAktualisieren
  | datenUeberwachen
  | audits
  | aktionsplan
  deriving DecidableEq, Repr

/-- § 75i Abs 1, 2 und 4: Die Pflichten; der Aktionsplan nur, wenn ein Audit Mängel ergab.
    * @key p75i/abs1
    * @key p75i/abs2/satz1
    * @key p75i/abs2/z1
    * @key p75i/abs2/z3
    * @key p75i/abs2/z4
    * @key p75i/abs2/z5
    * @key p75i/abs2/z6
    * @key p75i/abs4/satz1
    * @key p75i/abs4/satz2
    * @key p75i/abs4/satz3 -/
def systempflichten (auditMaengel : Bool) : List Systempflicht :=
  [.systemBetreiben, .verantwortlichePerson, .stammdokumentation, .risikomanagement, .risikominimierungUeberwachen, .risikomanagementAktualisieren, .datenUeberwachen, .audits] ++
  (if auditMaengel then [.aktionsplan] else [])

/-- § 75i Abs 2 Z 2: War die Stammdokumentation am Tag `am` rechtzeitig (sieben Tage ab Aufforderung)?
    * @key p75i/abs2/z2 -/
def stammdokumentationRechtzeitig (aufforderung am : Datum) : Wertung :=
  if Datum.lt am aufforderung then .offen else rechtzeitigAvgOderArt5 (Datum.ofTag (aufforderung.toTag + 7)) am

/-- § 75i Abs 5 Satz 1: Genügt die verantwortliche Person? Sie muss im EWR ansässig und dort tätig sein.
    * @key p75i/abs5/satz1 -/
def verantwortlichePersonGenuegt (imEwrAnsaessig imEwrTaetig : Bool) : Bool := imEwrAnsaessig && imEwrTaetig

/-- Was dem Bundesamt und der Agentur zu melden ist. -/
inductive Personenmeldung where
  | nichts
  /-- Umgehend Namen und Kontaktangaben (und jede Änderung). -/
  | umgehend
  deriving DecidableEq, Repr

/-- § 75i Abs 5 Satz 2: Meldepflicht zur verantwortlichen Person.
    * @key p75i/abs5/satz2 -/
def personenMeldung (neuBestellt datenGeaendert : Bool) : Personenmeldung := if neuBestellt || datenGeaendert then .umgehend else .nichts

/-- § 75i Abs 6: Muss er eine Kontaktperson in Österreich benennen? Nur auf Verlangen des Bundesamts.
    * @key p75i/abs6 -/
def kontaktpersonOesterreich (verlangt : Bool) : Wertung := if verlangt then .ja else .offen

/-- § 75i Abs 7: Muss er Anwender und Apotheker unverzüglich informieren? Bei wesentlichen Änderungen in Kennzeichnung, Fach- oder Gebrauchsinformation auf Grund von Nebenwirkungsmeldungen.
    * @key p75i/abs7 -/
def anwenderInformieren (wegenNebenwirkungsmeldungen wesentlicheAenderung : Bool) : Wertung := if wegenNebenwirkungsmeldungen && wesentlicheAenderung then .ja else .offen

/-- § 75i Abs 8: Darf er Informationen zur Pharmakovigilanz öffentlich bekannt machen? Nur mit vorheriger oder gleichzeitiger Meldung und nur objektiv und nicht irreführend.
    * @key p75i/abs8/satz1
    * @key p75i/abs8/satz2 -/
def bekanntmachungZulaessig (zulassungsbezogen gemeldetVorOderGleichzeitig objektiv irrefuehrend : Bool) : Wertung :=
  if !zulassungsbezogen then .offen
  else if !gemeldetVorOderGleichzeitig || !objektiv || irrefuehrend then .nein else .ja

/-- Die Arzneispezialität für die PSUR-Pflicht. -/
inductive Psurart where
  /-- Generikum oder nach § 10a, oder Registrierung als traditionelle pflanzliche. -/
  | generikumOderTraditionell
  | andere
  deriving DecidableEq, Repr

/-- § 75k Abs 1 und 2: Muss er den PSUR übermitteln? Generika, § 10a und traditionelle pflanzliche nur bei Auflage (`auflage`) oder Anordnung wegen Bedenken (`angeordnet`).
    * @key p75k/abs1/satz1
    * @key p75k/abs2/satz1
    * @key p75k/abs2/z1
    * @key p75k/abs2/z2 -/
def psurPflicht (a : Psurart) (auflage angeordnet : Bool) : Bool :=
  match a with
  | .andere => true
  | .generikumOderTraditionell => auflage || angeordnet

/-- § 75k Abs 3: Aus dem Zulassungsbescheid: Rhythmus in Monaten ab Rechtskraft. Der Termin ist Rechtskraft plus Rhythmus.
    * @key p75k/abs3/satz1
    * @key p75k/abs3/satz2 -/
def psurTerminLautBescheid (rechtskraft : Datum) (rhythmusMonate : Nat) : Datum :=
  rechtskraft.plusMonate rhythmusMonate

/-- § 75k Abs 4 Z 1 und 2: Höchstabstand der Berichte in Monaten, wenn der Rhythmus nicht im Bescheid steht (Zulassung vor der Novelle BGBl. I Nr. 110/2012 oder nur in Österreich, Abs 5). `ersteAbgabe`: Tag des ersten Inverkehrbringens (`none`: noch nicht);
    `stichtag`: Tag, für den gefragt ist. Vor dem Inverkehrbringen sechs, in den ersten zwei Jahren sechs, in den folgenden zwei zwölf, danach 36.
    * @key p75k/abs4/satz1
    * @key p75k/abs4/z1
    * @key p75k/abs4/z2 -/
def psurAbstandMonate (ersteAbgabe : Option Datum) (stichtag : Datum) : Nat :=
  match ersteAbgabe with
  | none => 6
  | some a =>
      if Datum.lt stichtag a then 6
      else if !Datum.lt ⟨a.jahr + 2, a.monat, a.tag⟩ stichtag then 6
      else if !Datum.lt ⟨a.jahr + 4, a.monat, a.tag⟩ stichtag then 12
      else 36

/-- § 75k Abs 4 Z 3: Auf Aufforderung unverzüglich, unabhängig vom Rhythmus. Und Abs 4 Schlussteil: Bis ein anderer Rhythmus festgelegt ist.
    * @key p75k/abs4/z3
    * @key p75k/abs4/s1 -/
def psurUnverzueglich (aufforderung : Bool) : Wertung := if aufforderung then .ja else .offen

/-- § 75k Abs 6 und 7: Bis wann ist eine harmonisierte Änderung der Zulassung in Kraft zu setzen? Sechs Monate nach Veröffentlichung.
    * @key p75k/abs6/satz1
    * @key p75k/abs6/satz2
    * @key p75k/abs7/s1/satz3
    * @key p75k/abs7/s1/satz4 -/
def psurAenderungBis (veroeffentlicht : Datum) : Datum :=
  veroeffentlicht.plusMonate 6

/-- § 75k Abs 7: Aus welchen Gründen kann er bei der Agentur-Gremien eine Änderung beantragen? -/
inductive Antragsgrund where
  | oeffentlicheGesundheit
  | doppelbeurteilungVermeiden
  | internationaleHarmonisierung
  | anderer
  deriving DecidableEq, Repr

/-- § 75k Abs 7: Ist der Antrag möglich? Nur aus den drei Gründen, schriftlich und begründet.
    * @key p75k/abs7/satz1
    * @key p75k/abs7/z1
    * @key p75k/abs7/z2
    * @key p75k/abs7/z3
    * @key p75k/abs7/s1/satz1
    * @key p75k/abs7/s1/satz2 -/
def rhythmusAntragZulaessig (g : Antragsgrund) (schriftlich begruendet : Bool) : Bool := g != .anderer && schriftlich && begruendet

/-- Empfänger des PSUR. -/
inductive Psurempfaenger where
  | datenarchiv
  | bundesamt
  | offen
  deriving DecidableEq, Repr

/-- § 94h Abs 11: Wohin geht der PSUR? `bekanntgabe`: Tag der Bekanntgabe der Agentur, dass das Datenarchiv funktioniert (`none`: nicht bekannt). Elektronisch an das Archiv erst zwölf Monate
    danach; der Jahrestag selbst ist offen.
    * @key p94h/abs11/satz1
    * @key p94h/abs11/satz2 -/
def psurEmpfaenger (bekanntgabe : Option Datum) (heute : Datum) : Psurempfaenger :=
  match bekanntgabe with
  | none => .offen
  | some b =>
      let tag : Datum := ⟨b.jahr + 1, b.monat, b.tag⟩
      if Datum.lt heute tag then .bundesamt else if heute = tag then .offen else .datenarchiv

/-- § 75l: Auflagen, Aufhebung oder Ruhen nach Beurteilung des PSUR, wenn erforderlich; bei `nein` zur Gefährdung sagt die Stelle nichts.
    * @key p75l/t1/satz1
    * @key p75l/t1/satz2 -/
def massnahmeNachPsur (gefaehrdung erforderlich : Bool) : Wertung := if gefaehrdung && erforderlich then .ja else .offen

/-- Was § 75m die Zulassungsinhaber mitteilen lässt. -/
inductive Mitteilung where
  /-- Neue oder veränderte Risken, geändertes Nutzen-Risiko-Verhältnis (Abs 1). -/
  | neueRisken
  /-- Beschränkungen und Verbote irgendeines Staats (Abs 1 Satz 4). -/
  | beschraenkungOderVerbot
  /-- Gründe eines Antrags auf Aufhebung oder der Nichtverlängerung (Abs 2). -/
  | gruendeAufhebungOderNichtverlaengerung
  /-- Einstellung des Inverkehrbringens oder Aufhebung/Nichtverlängerung im Drittstaat aus Richtlinien-Gründen (Abs 3). -/
  | einstellungOderDrittstaat
  deriving DecidableEq, Repr

/-- § 75m: Welche Mitteilungen sind fällig?
    * @key p75m/abs1/satz1
    * @key p75m/abs1/satz4
    * @key p75m/abs2
    * @key p75m/abs3 -/
def mitteilungen (neueRisken beschraenkung aufhebungOderNichtverlaengerung einstellungOderDrittstaat : Bool) : List Mitteilung :=
  (if neueRisken then [.neueRisken] else []) ++ (if beschraenkung then [.beschraenkungOderVerbot] else []) ++
  (if aufhebungOderNichtverlaengerung then [.gruendeAufhebungOderNichtverlaengerung] else []) ++ (if einstellungOderDrittstaat then [.einstellungOderDrittstaat] else [])

/-- Der Höchstabstand der PSUR-Berichte wechselt am zweiten und vierten Jahrestag des ersten Inverkehrbringens. -/
theorem amg_psur_rhythmus :
    psurAbstandMonate none ⟨2027, 1, 1⟩ = 6 ∧ psurAbstandMonate (some ⟨2025, 3, 1⟩) ⟨2025, 2, 28⟩ = 6 ∧ psurAbstandMonate (some ⟨2025, 3, 1⟩) ⟨2027, 3, 1⟩ = 6 ∧
    psurAbstandMonate (some ⟨2025, 3, 1⟩) ⟨2027, 3, 2⟩ = 12 ∧ psurAbstandMonate (some ⟨2025, 3, 1⟩) ⟨2029, 3, 1⟩ = 12 ∧ psurAbstandMonate (some ⟨2025, 3, 1⟩) ⟨2029, 3, 2⟩ = 36 ∧
    psurPflicht .andere false false = true ∧ psurPflicht .generikumOderTraditionell false false = false ∧ psurPflicht .generikumOderTraditionell true false = true ∧
    psurPflicht .generikumOderTraditionell false true = true ∧ psurTerminLautBescheid ⟨2027, 1, 15⟩ 12 = ⟨2028, 1, 15⟩ ∧ psurTerminLautBescheid ⟨2027, 7, 15⟩ 6 = ⟨2028, 1, 15⟩ ∧
    psurTerminLautBescheid ⟨2027, 1, 15⟩ 11 = ⟨2027, 12, 15⟩ ∧ psurAenderungBis ⟨2027, 6, 30⟩ = ⟨2027, 12, 30⟩ ∧ psurAenderungBis ⟨2027, 7, 1⟩ = ⟨2028, 1, 1⟩ ∧ psurAenderungBis ⟨2027, 8, 31⟩ = ⟨2028, 2, 29⟩ ∧
    psurTerminLautBescheid ⟨2027, 8, 31⟩ 6 = ⟨2028, 2, 29⟩ ∧
    psurEmpfaenger (some ⟨2015, 6, 13⟩) ⟨2016, 6, 12⟩ = .bundesamt ∧ psurEmpfaenger (some ⟨2015, 6, 13⟩) ⟨2016, 6, 13⟩ = .offen ∧
    psurEmpfaenger (some ⟨2015, 6, 13⟩) ⟨2016, 6, 14⟩ = .datenarchiv ∧ psurEmpfaenger none ⟨2027, 1, 1⟩ = .offen := by
  decide

/-- Stammdokumentation: sieben Tage ab Aufforderung, der siebte zählt noch. Bekanntmachungen ohne Meldung sind verboten. -/
theorem amg_stammdokumentation_sieben_tage :
    stammdokumentationRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ stammdokumentationRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    stammdokumentationRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ bekanntmachungZulaessig true false true false = .nein ∧
    bekanntmachungZulaessig true true true false = .ja ∧ bekanntmachungZulaessig true true false false = .nein ∧ bekanntmachungZulaessig true true true true = .nein ∧
    bekanntmachungZulaessig false false false true = .offen ∧ verantwortlichePersonGenuegt true true = true ∧ verantwortlichePersonGenuegt false true = false ∧
    verantwortlichePersonGenuegt true false = false := by
  decide +kernel

/-- Informationspflichten. -/
theorem amg_informationspflichten :
    personenMeldung true false = .umgehend ∧ personenMeldung false true = .umgehend ∧ personenMeldung false false = .nichts ∧ kontaktpersonOesterreich true = .ja ∧
    kontaktpersonOesterreich false = .offen ∧ anwenderInformieren true true = .ja ∧ anwenderInformieren false true = .offen ∧ anwenderInformieren true false = .offen ∧
    psurUnverzueglich true = .ja ∧ psurUnverzueglich false = .offen ∧ massnahmeNachPsur true true = .ja ∧ massnahmeNachPsur false true = .offen ∧ massnahmeNachPsur true false = .offen ∧
    mitteilungen false false false false = [] ∧ mitteilungen true true true true =
      [.neueRisken, .beschraenkungOderVerbot, .gruendeAufhebungOderNichtverlaengerung, .einstellungOderDrittstaat] ∧
    rhythmusAntragZulaessig .oeffentlicheGesundheit true true = true ∧ rhythmusAntragZulaessig .doppelbeurteilungVermeiden true true = true ∧
    rhythmusAntragZulaessig .internationaleHarmonisierung true true = true ∧ rhythmusAntragZulaessig .anderer true true = false ∧
    rhythmusAntragZulaessig .oeffentlicheGesundheit false true = false ∧ rhythmusAntragZulaessig .oeffentlicheGesundheit true false = false ∧
    systempflichten false ≠ systempflichten true ∧ (systempflichten true).length = 9 := by
  decide

/-- Nach einem Audit mit Mängeln stehen alle Pflichten an; ohne Mängel alle außer dem Aktionsplan. -/
theorem amg_systempflichten_vollstaendig (p : Systempflicht) : p ∈ systempflichten true ∧ (p ∈ systempflichten false ↔ p ≠ .aktionsplan) := by
  cases p <;> decide

/-- Randtage der Stammdokumentation: der Tag der Aufforderung und der siebte Tag danach zählen. -/
theorem amg_stammdokumentation_randtage :
    stammdokumentationRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ stammdokumentationRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ = .ja ∧
    stammdokumentationRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 9⟩ = .nein := by
  decide +kernel

end AustrianLawLean.AMG.Zulassungsinhaber
