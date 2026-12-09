import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Ernennung, provisorisches Dienstverhältnis und Definitivstellung (§§ 4, 10, 11 BDG 1979)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979)
§ 4 (`NOR40185488`), § 10 (`NOR40250333`), § 11 (`NOR40265542`). Die Bestimmungen lauten in der
Fassung vom 2. Jänner 2027 gleich (je einzeln aus dem RIS abgefragt); eine kundgemachte künftige Fassung gibt es
für sie nicht.

Zitate:
* **§ 4 Abs 1 BDG:** „Allgemeine Ernennungserfordernisse sind 1. a) bei Verwendungen gemäß § 42a die
  österreichische Staatsbürgerschaft, b) bei sonstigen Verwendungen die österreichische Staatsbürgerschaft
  oder unbeschränkter Zugang zum österreichischen Arbeitsmarkt, 2. die volle Handlungsfähigkeit, 3. die
  persönliche und fachliche Eignung für die Erfüllung der Aufgaben, die mit der vorgesehenen Verwendung
  verbunden sind, und 4. ein Lebensalter von mindestens 18 Jahren beim Eintritt in den Bundesdienst.“
* **§ 4 Abs 1a Satz 1 BDG:** „Das Erfordernis der fachlichen Eignung gemäß Abs. 1 Z 3 umfaßt auch die
  Beherrschung der deutschen Sprache in Wort und Schrift.“
* **§ 4 Abs 1b BDG:** „Das Erfordernis der vollen Handlungsfähigkeit gemäß Abs. 1 Z 2 kann im Einzelfall
  entfallen, wenn die für die vorgesehene Verwendung erforderliche Handlungsfähigkeit vorliegt.“
* **§ 10 Abs 1 und 2 BDG:** „Das Dienstverhältnis ist zunächst provisorisch. […] Das provisorische
  Dienstverhältnis kann mit Bescheid gekündigt werden. Die Kündigungsfrist beträgt während der ersten sechs
  Monate des Dienstverhältnisses (Probezeit) ………………………………………………………. 1 Kalendermonat, nach Ablauf der Probezeit
  ………………………………………. 2 Kalendermonate und nach Vollendung des zweiten Dienstjahres ………………… 3
  Kalendermonate. Die Kündigungsfrist hat mit Ablauf eines Kalendermonates zu enden.“
* **§ 10 Abs 3 BDG:** „Während der Probezeit ist die Kündigung ohne Angabe von Gründen, später nur mit Angabe
  des Grundes möglich. Die Bestimmungen über die Probezeit sind nicht anzuwenden auf 1. den Beamten, der
  unmittelbar vor Beginn des Dienstverhältnisses mindestens ein Jahr in einem privatrechtlichen
  Dienstverhältnis zum Bund in gleichwertiger Verwendung zugebracht hat, und 2. den Beamten, der unmittelbar
  nach Beendigung einer mindestens ein Jahr dauernden Dienstleistung als zeitverpflichteter Soldat auf eine
  Planstelle einer niedrigeren oder gleichwertigen Verwendungsgruppe ernannt wird.“
* **§ 10 Abs 4 BDG:** „Kündigungsgründe sind insbesondere: 1. Nichterfüllung von
  Definitivstellungserfordernissen, 2. Mangel der für die Erfüllung der dienstlichen Aufgaben erforderlichen
  gesundheitlichen Eignung, 3. unbefriedigender Arbeitserfolg, 4. pflichtwidriges Verhalten, 5.
  Bedarfsmangel.“
* **§ 10 Abs 5 BDG:** „Die Beamtin oder der Beamte im provisorischen Dienstverhältnis darf nicht aufgrund der
  Beantragung, Inanspruchnahme oder Ausübung 1. einer Telearbeit nach § 36a, 2. einer Herabsetzung der
  regelmäßigen Wochendienstzeit zur Betreuung eines Kindes nach § 50b, 3. einer Pflegeteilzeit nach § 50e, 4.
  einer zulässigen Nebenbeschäftigung nach § 56, 5. eines Frühkarenzurlaubes nach § 75d oder 6. einer
  Pflegefreistellung nach § 76 gekündigt werden. Gleiches gilt für das Verlangen nach Zurverfügungstellung von
  Informationen zum Dienstverhältnis gemäß § 5a.“
* **§ 10 Abs 7 BDG:** „Ist die Beamtin oder der Beamte der Ansicht, aufgrund eines in Abs. 5 Z 4 bis 6
  genannten Umstandes oder des Verlangens nach Zurverfügungstellung von Informationen zum Dienstverhältnis
  gemäß § 5a gekündigt worden zu sein, trägt der Dienstgeber die Beweislast dafür, dass die Kündigung aus
  anderen Gründen erfolgt ist.“
* **§ 11 Abs 1 BDG:** „Das Dienstverhältnis wird auf Antrag des Beamten definitiv, wenn er neben den
  Ernennungserfordernissen 1. die für seine Verwendung vorgesehenen Definitivstellungserfordernisse erfüllt
  und 2. eine Dienstzeit von sechs Jahren im provisorischen Dienstverhältnis vollendet hat. Der Eintritt der
  Definitivstellung ist mit Bescheid festzustellen.“
* **§ 11 Abs 3 BDG (Einleitung):** „In die Zeit des provisorischen Dienstverhältnisses können Zeiten […] ganz
  oder zum Teil, im Fall der Z 2 und 3 bis zum Höchstausmaß von zwei Jahren, eingerechnet werden, soweit sie
  zur Gänze als Vordienstzeiten auf das Besoldungsdienstalter angerechnet worden sind.“
* **§ 11 Abs 5 Satz 1 BDG:** „Die Wirkung des Abs. 1 tritt während eines Disziplinarverfahrens und bis zu drei
  Monaten nach dessen rechtskräftigem Abschluß nicht ein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §10" --gericht Vwgh --text` (229 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2023/12/0088 (ECLI:AT:VWGH:2025:RA2023120088.L01):** „In einem Verfahren betreffend die
  Kündigung des provisorischen Dienstverhältnisses kommt es nicht auf die Ursache für die Auslösung der
  Krankheit an“ (zu § 10 Abs 4 Z 2). Das Modell fragt deshalb für den Kündigungsgrund nur, dass einer vorliegt,
  nicht, wodurch er verursacht wurde.
* **VwGH Ra 2023/12/0088 (ECLI:AT:VWGH:2025:RA2023120088.L04, Stammrechtssatz):** „Es ist nicht rechtswidrig,
  insbesondere aus häufigen "Krankenständen" mit steigender Tendenz den Schluss zu ziehen, der Beamte habe
  sich in Ansehung seiner körperlichen Eignung nicht bewährt“. Ob ein Kündigungsgrund vorliegt, ist
  Wertung (Parameter `Kuendigungsgrund`).
* Zum Zeitpunkt, mit dem die Kündigung „erfolgt“ (Zustellung oder Erlassung des Bescheids), wurde keine
  Entscheidung gelesen; das Modell nimmt den Tag der Zustellung (Annahme, Kandidat für ein Issue).

## Befunde

* **Probezeit (`kuendigungsfrist_staffel`):** Die Kündigungsfrist ist 1, 2 oder 3 Kalendermonate, je nachdem, ob
  die Kündigung in den ersten sechs Monaten, danach oder ab dem zweiten Jahrestag des Dienstbeginns
  zugestellt wird. Sie wird nie kürzer, je später gekündigt wird (`kuendigungsfrist_monoton`).
* **Ende immer am Monatsletzten (`kuendigungsende_ist_monatsletzter`, `kuendigungsende_nicht_vor_fristablauf`):**
  Das Dienstverhältnis endet mit dem Monatsletzten, der nicht vor dem rechnerischen Fristablauf liegt. Wer am
  15. Jänner 2027 zugestellt bekommt (Probezeit), scheidet mit Ablauf des 28. Februar 2027 aus
  (`beispiel_kuendigung_probezeit`).
* **Nur der Probezeit-Fall braucht keinen Grund (`kuendigung_ohne_grund_nur_in_probezeit`):** Nach der Probezeit ist
  eine Kündigung ohne Angabe des Grundes unzulässig; ein Kündigungsanlass nach § 10 Abs 5 macht sie in jedem
  Fall unzulässig (`anlass_macht_unzulaessig`).
* **Beweislast bei Abs 5 nicht für alle sechs Anlässe (`beweislast_nur_ab_nebenbeschaeftigung`):** Die
  Beweislastumkehr des Abs 7 nennt nur Z 4 bis 6 und das Auskunftsverlangen (§ 5a); bei Telearbeit,
  Kinderteilzeit und Pflegeteilzeit (Z 1 bis 3) sieht der Wortlaut des Abs 7 sie nicht vor. Der Satz selbst
  ist ausgewiesen: Er entfaltet die Tabelle `dienstgeberTraegtBeweislast`, die den Wortlaut des Abs 7 abbildet.
* **Definitivstellung (`definitiv_ohne_antrag_nie`, `definitiv_nach_sechs_jahren`, `disziplinarverfahren_hemmt`):**
  Sie tritt nur auf Antrag ein, nach sechs Jahren provisorischem Dienstverhältnis einschließlich eingerechneter
  Zeiten, und nicht während eines Disziplinarverfahrens und bis zu drei Monate danach.

**Annahmen:** Zeiten sind ganze Tage; Fristen laufen wie nach § 32 Abs 2 AVG (Ende am Tag mit gleicher Zahl, am
letzten Tag des Monats, wenn der Tag fehlt; kein Verschieben auf Werktage nach § 33 Abs 2 AVG). Die Probezeit (sechs Monate
ab Dienstbeginn) und der zweite Jahrestag rechnen mit `Datum.plusMonate` und seiner Klemmregel: Beginnt das Dienstverhältnis
am 29., 30. oder 31. eines Monats, kann das Ende der Probezeit oder des zweiten Dienstjahres nach anderer Lesart einen
Tag später liegen (Beginn 31. August 2026: Probezeit nach dem Modell bis 27. Februar 2027, nach der Lesart, dass die Frist
am letzten Tag des Monats endet, bis 28. Februar 2027); der Fall ist nicht entschieden. Der Tag der Kündigung ist der Tag der
Zustellung. Bei Beamten, für die die Probezeit nicht gilt (Abs 3 Satz 2), nimmt das Modell die Kündigungsfrist
von zwei Kalendermonaten an (die zweite Stufe), den Wortlaut „nach Ablauf der Probezeit“ als erfüllt gelesen.
Das ist eine Lesart ohne Rechtsprechungsfund.

## Nicht modelliert

* Besondere Ernennungserfordernisse und Definitivstellungserfordernisse der Anlage 1 (§§ 4 Abs 2, 12), der
  Inhalt von § 42a, die Auswahl unter mehreren Bewerbern (§ 4 Abs 3) und die Ausschreibung.
* Ob die persönliche und fachliche Eignung vorliegt (Wertung, Parameter `eignung`) und was „gleichwertige“
  Verwendung (§ 10 Abs 3 Z 1) ist.
* Die Kündigungsgründe selbst (Wertung, Ermessen der Dienstbehörde), die schriftliche Begründung auf Verlangen
  (§ 10 Abs 6), die Bescheidform und das Rechtsmittel.
* Die Einrechnung von Zeiten in das provisorische Dienstverhältnis (§ 11 Abs 3, 4: Parameter `eingerechneteMonate`,
  Höchstausmaß von zwei Jahren nicht gerechnet), die rückwirkende Definitivstellung nach Einstellung oder
  Freispruch (§ 11 Abs 5 Satz 2 und 3, Abs 6) und die Beeinträchtigung nach Dienstunfall (§ 11 Abs 2).
* Die Gehaltsfolgen (Gehaltsgesetz 1956, AP 133) und die Zeiten vor der Ernennung nach § 12 GehG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BDG.Ernennung

open Grundlagen
open Grundlagen.Datum

/-! ## Ernennungserfordernisse (§ 4 BDG) -/

/-- Die allgemeinen Ernennungserfordernisse des § 4 Abs 1 BDG, die einem Bewerber fehlen können. -/
inductive Erfordernis where
  /-- § 4 Abs 1 Z 1 lit a: österreichische Staatsbürgerschaft (Verwendungen nach § 42a). -/
  | staatsbuergerschaft
  /-- § 4 Abs 1 Z 1 lit b: österreichische Staatsbürgerschaft oder unbeschränkter Arbeitsmarktzugang. -/
  | staatsbuergerschaftOderArbeitsmarkt
  /-- § 4 Abs 1 Z 2: volle Handlungsfähigkeit. -/
  | handlungsfaehigkeit
  /-- § 4 Abs 1 Z 3 und Abs 1a: persönliche und fachliche Eignung samt Deutschkenntnissen. -/
  | eignung
  /-- § 4 Abs 1 Z 4: Lebensalter von mindestens 18 Jahren beim Eintritt. -/
  | mindestalter
  deriving DecidableEq, Repr

/-- Sachverhalt eines Bewerbers für § 4 Abs 1 BDG. Alle Felder sind Angaben des Aufrufers. -/
structure Bewerber where
  /-- Besitzt die österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- Hat unbeschränkten Zugang zum österreichischen Arbeitsmarkt. -/
  unbeschraenkterArbeitsmarktzugang : Bool
  /-- Ist voll handlungsfähig. -/
  vollHandlungsfaehig : Bool
  /-- Die für die Verwendung erforderliche Handlungsfähigkeit liegt trotzdem vor (§ 4 Abs 1b, Einzelfall). -/
  erforderlicheHandlungsfaehigkeitVorhanden : Bool
  /-- Persönliche und fachliche Eignung einschließlich der Deutschkenntnisse (Wertung, § 4 Abs 1 Z 3, 1a). -/
  eignung : Bool
  /-- Lebensalter beim Eintritt in den Bundesdienst in Jahren. -/
  alterBeiEintritt : Nat
  deriving DecidableEq, Repr

/-- Welche der allgemeinen Ernennungserfordernisse einem Bewerber fehlen (§ 4 Abs 1 und 1b BDG).
    `verwendung42a` sagt, ob es eine Verwendung nach § 42a ist (dann ist die Staatsbürgerschaft
    nötig, sonst genügt unbeschränkter Arbeitsmarktzugang). Leere Liste: alle erfüllt. -/
def fehlendeErfordernisse (verwendung42a : Bool) (b : Bewerber) : List Erfordernis :=
  (if verwendung42a then (if b.staatsbuerger then [] else [Erfordernis.staatsbuergerschaft])
   else (if b.staatsbuerger || b.unbeschraenkterArbeitsmarktzugang then []
         else [Erfordernis.staatsbuergerschaftOderArbeitsmarkt]))
  ++ (if b.vollHandlungsfaehig || b.erforderlicheHandlungsfaehigkeitVorhanden then []
      else [Erfordernis.handlungsfaehigkeit])
  ++ (if b.eignung then [] else [Erfordernis.eignung])
  ++ (if 18 ≤ b.alterBeiEintritt then [] else [Erfordernis.mindestalter])

/-- Ergebnis der Prüfung der allgemeinen Ernennungserfordernisse: alle erfüllt oder die Liste der fehlenden.
    Die besonderen Erfordernisse der Anlage 1 und die Auswahl nach § 4 Abs 3 sind darin nicht enthalten. -/
inductive Ernennbarkeit where
  /-- Alle allgemeinen Erfordernisse des § 4 Abs 1 sind erfüllt. -/
  | allgemeineErfuellt
  /-- Diese Erfordernisse fehlen. -/
  | fehlt (e : List Erfordernis)
  deriving DecidableEq, Repr

/-- Prüfung des § 4 Abs 1 BDG als Ergebnistyp. -/
def ernennbarkeit (verwendung42a : Bool) (b : Bewerber) : Ernennbarkeit :=
  match fehlendeErfordernisse verwendung42a b with
  | [] => .allgemeineErfuellt
  | e => .fehlt e

/-- Befund: Wer beim Eintritt jünger als 18 ist, erfüllt die allgemeinen Ernennungserfordernisse nie
    (§ 4 Abs 1 Z 4), gleich wie alles andere liegt. -/
theorem unter_18_nie_ernennbar (v : Bool) (b : Bewerber) (h : b.alterBeiEintritt < 18) :
    ernennbarkeit v b ≠ .allgemeineErfuellt := by
  unfold ernennbarkeit
  have : Erfordernis.mindestalter ∈ fehlendeErfordernisse v b := by
    unfold fehlendeErfordernisse
    have h18 : ¬ 18 ≤ b.alterBeiEintritt := by omega
    simp [h18]
  match hf : fehlendeErfordernisse v b with
  | [] => rw [hf] at this; simp at this
  | e :: es => simp

/-- Befund: Bei einer Verwendung nach § 42a genügt der unbeschränkte Arbeitsmarktzugang nicht, bei einer
    sonstigen Verwendung schon (§ 4 Abs 1 Z 1 lit a gegen lit b). -/
theorem arbeitsmarktzugang_genuegt_nur_ohne_42a :
    let b : Bewerber := ⟨false, true, true, false, true, 30⟩
    ernennbarkeit true b = .fehlt [.staatsbuergerschaft] ∧ ernennbarkeit false b = .allgemeineErfuellt := by
  decide

/-- Beispiele: Eine volljährige Österreicherin mit Eignung ist ernennbar; mit 17 fehlt das Alter; ohne
    Handlungsfähigkeit fehlt die Handlungsfähigkeit, außer sie reicht im Einzelfall aus (Abs 1b). -/
example :
    ernennbarkeit false ⟨true, true, true, false, true, 25⟩ = .allgemeineErfuellt ∧
    ernennbarkeit false ⟨true, true, true, false, true, 17⟩ = .fehlt [.mindestalter] ∧
    ernennbarkeit false ⟨true, true, false, false, true, 25⟩ = .fehlt [.handlungsfaehigkeit] ∧
    ernennbarkeit false ⟨true, true, false, true, true, 25⟩ = .allgemeineErfuellt := by
  decide

/-! ## Provisorisches Dienstverhältnis (§ 10 BDG) -/

/-- Kündigungsgründe nach § 10 Abs 4 BDG (die Liste ist nicht abschließend: „insbesondere“). -/
inductive Kuendigungsgrund where
  /-- Z 1: Nichterfüllung von Definitivstellungserfordernissen. -/
  | definitivstellungserfordernisse
  /-- Z 2: Mangel der gesundheitlichen Eignung. -/
  | gesundheit
  /-- Z 3: unbefriedigender Arbeitserfolg. -/
  | arbeitserfolg
  /-- Z 4: pflichtwidriges Verhalten. -/
  | pflichtwidrigkeit
  /-- Z 5: Bedarfsmangel. -/
  | bedarfsmangel
  /-- Ein anderer Grund (die Aufzählung ist nur beispielhaft). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Anlässe, aus denen nicht gekündigt werden darf (§ 10 Abs 5 BDG, Z 1 bis 6 und das Auskunftsverlangen). -/
inductive Anlass where
  /-- Z 1: Telearbeit nach § 36a. -/
  | telearbeit
  /-- Z 2: Herabsetzung der Wochendienstzeit zur Kinderbetreuung nach § 50b. -/
  | kinderteilzeit
  /-- Z 3: Pflegeteilzeit nach § 50e. -/
  | pflegeteilzeit
  /-- Z 4: zulässige Nebenbeschäftigung nach § 56. -/
  | nebenbeschaeftigung
  /-- Z 5: Frühkarenzurlaub nach § 75d. -/
  | fruehkarenz
  /-- Z 6: Pflegefreistellung nach § 76. -/
  | pflegefreistellung
  /-- Satz 2: Verlangen nach Informationen zum Dienstverhältnis (§ 5a). -/
  | informationsverlangen
  deriving DecidableEq, Repr

/-- § 10 Abs 7 BDG: Trägt der Dienstgeber die Beweislast, dass die Kündigung aus anderen Gründen
    erfolgt ist? Der Wortlaut nennt Abs 5 Z 4 bis 6 und das Verlangen nach § 5a, nicht Z 1 bis 3. -/
def dienstgeberTraegtBeweislast : Anlass → Bool
  | .telearbeit | .kinderteilzeit | .pflegeteilzeit => false
  | .nebenbeschaeftigung | .fruehkarenz | .pflegefreistellung | .informationsverlangen => true

/-- Befund: Die Beweislastumkehr des § 10 Abs 7 trifft die Anlässe ab der Nebenbeschäftigung (Z 4 bis 6)
    und das Auskunftsverlangen, nicht die Telearbeit, die Kinderteilzeit und die Pflegeteilzeit. -/
theorem beweislast_nur_ab_nebenbeschaeftigung :
    dienstgeberTraegtBeweislast .telearbeit = false ∧ dienstgeberTraegtBeweislast .kinderteilzeit = false ∧
    dienstgeberTraegtBeweislast .pflegeteilzeit = false ∧ dienstgeberTraegtBeweislast .nebenbeschaeftigung = true ∧
    dienstgeberTraegtBeweislast .fruehkarenz = true ∧ dienstgeberTraegtBeweislast .pflegefreistellung = true ∧
    dienstgeberTraegtBeweislast .informationsverlangen = true := by
  decide

/-- Ende der Probezeit, genauer der erste Tag danach: sechs Monate nach dem Dienstbeginn (§ 10 Abs 2:
    „während der ersten sechs Monate des Dienstverhältnisses (Probezeit)“). -/
def probezeitEndeExklusiv (beginn : Datum) : Datum := plusMonate beginn 6

/-- Liegt die Kündigung in der Probezeit? Nein, wenn die Probezeit nach § 10 Abs 3 Satz 2 nicht gilt
    (`keineProbezeit`, Z 1 und Z 2 dort). -/
def inProbezeit (beginn kuendigung : Datum) (keineProbezeit : Bool) : Bool :=
  !keineProbezeit && lt kuendigung (probezeitEndeExklusiv beginn)

/-- Die Stufen der Kündigungsfrist (§ 10 Abs 2): in der Probezeit 1, sonst vor Vollendung des zweiten
    Dienstjahres 2, sonst 3 Kalendermonate. -/
def staffel (inProbezeit vorZweitemJahrestag : Bool) : Nat :=
  if inProbezeit then 1 else if vorZweitemJahrestag then 2 else 3

/-- Die Staffel wird nie kürzer, je später gekündigt wird: Wer später noch in der Probezeit ist (`p2`), war es
    auch früher (`p1`), und wer später noch vor dem zweiten Jahrestag ist (`q2`), war es auch früher (`q1`);
    dann ist `staffel p1 q1 ≤ staffel p2 q2` (die Frist beim späteren Termin ist mindestens so lang). -/
theorem staffel_mono (p1 p2 q1 q2 : Bool) (hp : p2 = true → p1 = true) (hq : q2 = true → q1 = true) :
    staffel p1 q1 ≤ staffel p2 q2 := by
  cases p1 <;> cases p2 <;> cases q1 <;> cases q2 <;> simp_all [staffel]

/-- § 10 Abs 2: Kündigungsfrist in Kalendermonaten: 1 in der Probezeit, 2 danach, 3 nach Vollendung des
    zweiten Dienstjahres (ab dem zweiten Jahrestag des Dienstbeginns). Gilt die Probezeit nicht, so
    beginnt das Modell mit der zweiten Stufe (Annahme, siehe Kopf). -/
def kuendigungsfristMonate (beginn kuendigung : Datum) (keineProbezeit : Bool) : Nat :=
  staffel (inProbezeit beginn kuendigung keineProbezeit) (lt kuendigung (plusJahre beginn 2))

/-- § 10 Abs 2 letzter Satz: Das Dienstverhältnis endet mit Ablauf des Kalendermonats, der nicht vor dem
    Ablauf der Frist von `n` Kalendermonaten liegt (Fristablauf am Tag gleicher Zahl wie die Kündigung,
    dann bis zum Monatsletzten verlängert). Das ist der frühestmögliche zulässige Endtermin. -/
def kuendigungsende (kuendigung : Datum) (n : Nat) : Datum :=
  let d := plusMonate kuendigung n
  ⟨d.jahr, d.monat, tageImMonat d.jahr d.monat⟩

/-- Befund (ausgewiesen: Das folgt aus der Definition von `kuendigungsende`): Der Endtermin ist ein Monatsletzter. -/
theorem kuendigungsende_ist_monatsletzter (k : Datum) (n : Nat) :
    (kuendigungsende k n).tag = tageImMonat (kuendigungsende k n).jahr (kuendigungsende k n).monat := by
  rfl

/-- Befund: Der Endtermin liegt nie vor dem rechnerischen Ablauf der Frist. -/
theorem kuendigungsende_nicht_vor_fristablauf (k : Datum) (n : Nat) :
    le (plusMonate k n) (kuendigungsende k n) = true := by
  unfold kuendigungsende plusMonate le
  simp
  exact Nat.min_le_right _ _

/-- Befund: Die Staffel der Kündigungsfrist: Wer vor dem zweiten Jahrestag gekündigt wird, hat höchstens
    zwei Monate Frist (in der Probezeit einen), danach drei. -/
theorem kuendigungsfrist_staffel :
    kuendigungsfristMonate ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ false = 1 ∧
    kuendigungsfristMonate ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ false = 2 ∧
    kuendigungsfristMonate ⟨2026, 3, 1⟩ ⟨2028, 2, 29⟩ false = 2 ∧
    kuendigungsfristMonate ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ false = 3 ∧
    kuendigungsfristMonate ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true = 2 := by
  decide

/-- Befund: Die Kündigungsfrist wird nie kürzer, je später gekündigt wird: Wird am Tag `k1` zugestellt und
    liegt `k2` nicht vor `k1`, so ist die Frist bei `k2` mindestens so lang wie bei `k1` (Dienstbeginn und
    Geltung der Probezeit unverändert). -/
theorem kuendigungsfrist_monoton (b k1 k2 : Datum) (kp : Bool) (h : le k1 k2 = true) :
    kuendigungsfristMonate b k1 kp ≤ kuendigungsfristMonate b k2 kp := by
  have key : ∀ x : Datum, lt k2 x = true → lt k1 x = true := by
    intro x hx
    simp only [le, lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h hx ⊢
    omega
  unfold kuendigungsfristMonate inProbezeit
  apply staffel_mono
  · intro h2
    simp only [Bool.and_eq_true] at h2 ⊢
    exact ⟨h2.1, key _ h2.2⟩
  · exact key _

/-- Beispiel: Probezeit, zugestellt am 15. Jänner 2027 bei Dienstbeginn 1. Oktober 2026: ein Monat Frist
    (der rechnerische Ablauf ist der 15. Februar 2027), Ende mit Ablauf des 28. Februar 2027. -/
theorem beispiel_kuendigung_probezeit :
    kuendigungsfristMonate ⟨2026, 10, 1⟩ ⟨2027, 1, 15⟩ false = 1 ∧
    kuendigungsende ⟨2027, 1, 15⟩ 1 = ⟨2027, 2, 28⟩ := by
  decide

/-- Beispiel: Nach der Probezeit (zugestellt 15. Jänner 2027, Dienstbeginn 1. März 2026) zwei Monate,
    Ende mit Ablauf des 31. März 2027. -/
theorem beispiel_kuendigung_nach_probezeit :
    kuendigungsfristMonate ⟨2026, 3, 1⟩ ⟨2027, 1, 15⟩ false = 2 ∧
    kuendigungsende ⟨2027, 1, 15⟩ 2 = ⟨2027, 3, 31⟩ := by
  decide

/-- Ergebnis der Prüfung einer Kündigung des provisorischen Dienstverhältnisses (§ 10 Abs 3 bis 5 BDG). -/
inductive Kuendigungspruefung where
  /-- Kündigung in der Probezeit: ohne Angabe von Gründen möglich (Abs 3 Satz 1). -/
  | zulaessigInProbezeit
  /-- Kündigung nach der Probezeit mit angegebenem Grund (Abs 3 Satz 1, Abs 4). -/
  | zulaessigMitGrund (g : Kuendigungsgrund)
  /-- Nach der Probezeit ohne Angabe eines Grundes: nicht möglich. -/
  | unzulaessigGrundFehlt
  /-- Die Kündigung beruht auf einem Anlass nach Abs 5: nicht zulässig. -/
  | unzulaessigAnlass (a : Anlass)
  deriving DecidableEq, Repr

/-- § 10 Abs 3 bis 5 BDG: Prüfung einer Kündigung. `tragenderAnlass` ist ein Anlass nach Abs 5, auf dem
    die Kündigung beruht (Feststellung, bei Abs 7 mit Beweislast). Zuerst entscheidet Abs 5, dann
    die Probezeit, dann der Grund. -/
def pruefeKuendigung (inProbe : Bool) (grund : Option Kuendigungsgrund) (tragenderAnlass : Option Anlass) :
    Kuendigungspruefung :=
  match tragenderAnlass with
  | some a => .unzulaessigAnlass a
  | none =>
    if inProbe then .zulaessigInProbezeit
    else match grund with
      | some g => .zulaessigMitGrund g
      | none => .unzulaessigGrundFehlt

/-- Befund: Ohne Angabe des Grundes ist eine Kündigung nur in der Probezeit zulässig. -/
theorem kuendigung_ohne_grund_nur_in_probezeit (a : Option Anlass) (h : a = none) :
    pruefeKuendigung true none a = .zulaessigInProbezeit ∧
    pruefeKuendigung false none a = .unzulaessigGrundFehlt := by
  subst h; simp [pruefeKuendigung]

/-- Befund: Beruht die Kündigung auf einem Anlass des Abs 5, ist sie in jedem Fall unzulässig, in der Probezeit
    ebenso wie danach und mit oder ohne Grund. -/
theorem anlass_macht_unzulaessig (inProbe : Bool) (g : Option Kuendigungsgrund) (a : Anlass) :
    pruefeKuendigung inProbe g (some a) = .unzulaessigAnlass a := by
  simp [pruefeKuendigung]

/-- Beispiele: Jeder der vier Ausgänge ist erreichbar. -/
example :
    pruefeKuendigung true none none = .zulaessigInProbezeit ∧
    pruefeKuendigung false (some .bedarfsmangel) none = .zulaessigMitGrund .bedarfsmangel ∧
    pruefeKuendigung false none none = .unzulaessigGrundFehlt ∧
    pruefeKuendigung true none (some .nebenbeschaeftigung) = .unzulaessigAnlass .nebenbeschaeftigung := by
  decide

/-! ## Definitivstellung (§ 11 BDG) -/

/-- Stand eines Disziplinarverfahrens für § 11 Abs 5 Satz 1 BDG. -/
inductive Disziplinarstand where
  /-- Kein Disziplinarverfahren. -/
  | keines
  /-- Ein Disziplinarverfahren ist anhängig. -/
  | anhaengig
  /-- Rechtskräftig abgeschlossen am angegebenen Tag. -/
  | abgeschlossen (am : Datum)
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung, ob das Dienstverhältnis auf Antrag definitiv wird (§ 11 Abs 1 und 5 BDG). -/
inductive Definitivstellung where
  /-- Das Dienstverhältnis wird definitiv (Bescheid stellt es fest). -/
  | trittEin
  /-- Es fehlt der Antrag des Beamten. -/
  | keinAntrag
  /-- Definitivstellungserfordernisse (oder Ernennungserfordernisse) sind nicht erfüllt. -/
  | erfordernisseFehlen
  /-- Es fehlen noch so viele Monate Dienstzeit im provisorischen Dienstverhältnis. -/
  | dienstzeitFehlt (monate : Nat)
  /-- Die Wirkung tritt wegen eines Disziplinarverfahrens (und der drei Monate danach) nicht ein. -/
  | gehemmtDurchDisziplinarverfahren
  deriving DecidableEq, Repr

/-- Gilt die Wirkung des § 11 Abs 1 an diesem Stichtag als gehemmt (§ 11 Abs 5 Satz 1)? Ja während des
    Verfahrens und bis zum Tag, der drei Monate nach der Rechtskraft dieselbe Zahl trägt (einschließlich). -/
def gehemmt (stichtag : Datum) : Disziplinarstand → Bool
  | .keines => false
  | .anhaengig => true
  | .abgeschlossen am => le stichtag (plusMonate am 3)

/-- § 11 Abs 1 und 5 BDG: Wird das Dienstverhältnis am `stichtag` definitiv? Dienstzeit ist die Zahl der
    vollendeten Monate im provisorischen Dienstverhältnis, dazu die Monate, die nach Abs 3 eingerechnet
    wurden (Entscheidung der Dienstbehörde, Parameter). Verlangt sind 72 Monate (sechs Jahre). -/
def definitivstellung (antrag erfordernisseErfuellt : Bool) (dienstMonate eingerechneteMonate : Nat)
    (stichtag : Datum) (d : Disziplinarstand) : Definitivstellung :=
  if !antrag then .keinAntrag
  else if !erfordernisseErfuellt then .erfordernisseFehlen
  else if dienstMonate + eingerechneteMonate < 72 then .dienstzeitFehlt (72 - (dienstMonate + eingerechneteMonate))
  else if gehemmt stichtag d then .gehemmtDurchDisziplinarverfahren
  else .trittEin

/-- Befund: Ohne Antrag wird das Dienstverhältnis nie definitiv. -/
theorem definitiv_ohne_antrag_nie (e : Bool) (m n : Nat) (s : Datum) (d : Disziplinarstand) :
    definitivstellung false e m n s d = .keinAntrag := by
  simp [definitivstellung]

/-- Befund: Mit Antrag, erfüllten Erfordernissen, sechs Jahren (72 Monate, davon beliebig viele
    eingerechnet) und ohne Disziplinarverfahren tritt die Definitivstellung ein. -/
theorem definitiv_nach_sechs_jahren (m n : Nat) (s : Datum) (h : 72 ≤ m + n) :
    definitivstellung true true m n s .keines = .trittEin := by
  have h' : ¬ (m + n < 72) := by omega
  simp [definitivstellung, h', gehemmt]

/-- Befund: Ein anhängiges Disziplinarverfahren verhindert die Wirkung, auch wenn alles andere vorliegt. -/
theorem disziplinarverfahren_hemmt (m n : Nat) (s : Datum) (h : 72 ≤ m + n) :
    definitivstellung true true m n s .anhaengig = .gehemmtDurchDisziplinarverfahren := by
  have h' : ¬ (m + n < 72) := by omega
  simp [definitivstellung, h', gehemmt]

/-- Beispiele: Alle Ausgänge sind erreichbar. Mit 48 Monaten und 24 eingerechneten Monaten (zwei Jahre
    nützliche Berufstätigkeit, Abs 3 Z 3, am Höchstausmaß) treten sechs Jahre ein; ein am 1. Jänner 2027
    rechtskräftig abgeschlossenes Verfahren hemmt bis einschließlich 1. April 2027. -/
example :
    definitivstellung true true 48 24 ⟨2027, 1, 1⟩ .keines = .trittEin ∧
    definitivstellung false true 80 0 ⟨2027, 1, 1⟩ .keines = .keinAntrag ∧
    definitivstellung true false 80 0 ⟨2027, 1, 1⟩ .keines = .erfordernisseFehlen ∧
    definitivstellung true true 60 0 ⟨2027, 1, 1⟩ .keines = .dienstzeitFehlt 12 ∧
    definitivstellung true true 80 0 ⟨2027, 1, 1⟩ .anhaengig = .gehemmtDurchDisziplinarverfahren ∧
    definitivstellung true true 80 0 ⟨2027, 4, 1⟩ (.abgeschlossen ⟨2027, 1, 1⟩) = .gehemmtDurchDisziplinarverfahren ∧
    definitivstellung true true 80 0 ⟨2027, 4, 2⟩ (.abgeschlossen ⟨2027, 1, 1⟩) = .trittEin := by
  decide

end AustrianLawLean.BDG.Ernennung
