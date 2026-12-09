import AustrianLawLean.WEG.Frist
import AustrianLawLean.HeizKG.Aufteilung

/-!
# Heizkosten: Abrechnung, Fristen und Einwendungen (§§ 16 bis 24 HeizKG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. HeizKG § 16 (`NOR40234275`), § 17 (`NOR40234276`),
§ 19 (`NOR40234278`), § 20 (`NOR40234279`), § 21 (`NOR40234280`), § 22 (`NOR40234281`), § 23
(`NOR40234282`), § 24 (`NOR40234283`).

Zitate:
* **§ 16 Abs 1 HeizKG:** „Die gesamten Versorgungskosten sowie die Verbrauchsanteile sind für einen
  Zeitraum von zwölf Monaten zu ermitteln (Abrechnungsperiode). Ein Abweichen von diesem Zeitraum ist nur
  aus sachlich gerechtfertigten Gründen, wie etwa in der Erstbezugsphase, bei baulichen Veränderungen,
  Änderungen der gemeinsamen Versorgungsanlage oder der Verbrauchsermittlung, zulässig. Beginn und Ende
  der Abrechnungsperiode hat der Abgeber festzulegen, wobei die Dauer von 16 Monaten nicht überschritten
  werden darf.“
* **§ 17 Abs 1 HeizKG:** „Über die einer Abrechnungsperiode (§ 16) zugeordneten gesamten
  Versorgungskosten hat der Abgeber spätestens sechs Monate nach Ablauf der Abrechnungsperiode eine
  schriftliche Abrechnung zu erstellen, jeden Abnehmer nach § 18 zu informieren und ihm Einsicht in die
  Abrechnung und die Belege zu gewähren. Für die Rechtzeitigkeit der Legung der Abrechnung ist der Beginn
  der Auflagefrist (§ 19 Abs. 3) maßgeblich.“
* **§ 19 Abs 3 HeizKG:** „Die Abrechnung samt der Belegsammlung ist an einer geeigneten Stelle zur
  Einsicht durch die Abnehmer aufzulegen. Der Zeitraum für die Einsicht muß mindestens vier Wochen
  betragen.“
* **§ 20 HeizKG:** „Wird die Abrechnung nicht gehörig gelegt oder die Einsicht in die Belege nicht
  gewährt (§§ 16 bis 19), so ist der Abgeber auf Antrag eines Abnehmers (Anm. 1) vom Gericht dazu unter
  Androhung einer Geldstrafe bis zu 10.000 Euro zu verhalten.“
* **§ 21 Abs 3 bis 6 HeizKG:** „Ergibt sich aus der Abrechnung ein Überschuß zugunsten des Abnehmers
  (Anm. 1) , so hat der Abgeber den Überschußbetrag binnen zwei Monaten ab der Abrechnung
  zurückzuerstatten. Diese Frist beginnt spätestens mit dem Zeitpunkt, zu dem die Abrechnung hätte gelegt
  werden müssen.“, „Ergibt sich aus der Abrechnung ein Überschuß von mehr als 10 vH zugunsten des
  Abnehmers (Anm. 1) und wird die Information über die Abrechnung nicht fristgerecht übersendet, so ist
  der Überschußbetrag ab dem Ablauf der Abrechnungsperiode mit einem Zinssatz von 6 vH über dem jeweils
  geltenden Zinsfuß für Eskontierungen der Oesterreichischen Nationalbank (Anm.: Basiszinssatz) zu
  verzinsen.“, „Ergibt sich aus der Abrechnung ein Fehlbetrag zu Lasten des Abnehmers (Anm. 1) , so hat
  ihn der Abnehmer binnen zwei Monaten ab der Abrechnung nachzuzahlen.“ und „Die Nachforderung an
  Versorgungskosten ist binnen einer Ausschlußfrist von einem Jahr nach Ablauf der Abrechnungsperiode
  geltend zu machen.“
* **§ 22 HeizKG:** „Ergibt sich aus der Berichtigung für keinen der Abnehmer eine Abweichung von mehr
  als 5 vH von den auf ihn gemäß der Abrechnung entfallenden Versorgungskosten, so kann der Abgeber die
  Berichtigung auch erst bei der nächsten Abrechnung vornehmen.“ (Abs 3)
* **§ 23 Abs 5 HeizKG:** „Fehlbeträge, die sich aus der Abrechnung ergeben, sind von demjenigen
  nachzuzahlen, in dessen Nutzungszeitraum der jeweilige Fehlbetrag angefallen ist. Überschüsse kann nur
  derjenige zurückfordern, in dessen Nutzungszeitraum der jeweilige Überschuss angefallen ist. Wird bei
  einem Abnehmerwechsel keine Zwischenermittlung vorgenommen, so ist der Verbrauch nach gleich hohen
  monatlichen Anteilen und nur insoweit zu berücksichtigen, als der Abnehmerwechsel während der der
  Rechnungslegung unmittelbar vorangegangenen Abrechnungsperiode eingetreten ist.“
* **§ 24 HeizKG:** „Soweit ein Abnehmer gegen die gehörig gelegte Abrechnung nicht spätestens sechs
  Monate nach Rechnungslegung schriftlich begründete Einwendungen erhebt, gilt die Abrechnung im
  Verhältnis zwischen Abnehmer und Abgeber als genehmigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "HeizKG" --gericht Justiz` (32 Treffer, die ersten zehn gesichtet) und
`ris.py judikatur "HeizKG §17 Abs1" --gericht Justiz --text`. Zu § 24 HeizKG gab die Abfrage keinen Treffer.
* **RS0111294** (OGH 5 Ob 307/98b; 5 Ob 74/06b; 5 Ob 88/12w; 5 Ob 99/17w; 5 Ob 13/22f; 8 Ob 37/23h): „Die
  in § 17 Abs 1 HeizKG normierte Verpflichtung zur periodischen schriftlichen Abrechnung der Heizkosten
  trifft nur den Wärmeabgeber. Der nach § 14 Abs 1 Z 5, § 17 Abs 2 WEG bestellte
  Wohnungseigentumsverwalter scheidet als Adressat des im Verfahren nach § 25 Abs 1 Z 8 HeizKG
  durchzusetzenden gesetzlichen Rechnungslegungsanspruchs nach § 17 Abs 1, § 20 HeizKG aus.“
* **RS0111295** (OGH 5 Ob 307/98b): „Übernimmt die Wohnungseigentümergemeinschaft in Wahrnehmung ihrer
  Geschäftsfähigkeit in Angelegenheiten der Verwaltung der Liegenschaft (§ 13c WEG) Wärme vom Erzeuger
  und gibt sie im eigenen Namen an die einzelnen Miteigentümer und Wohnungseigentümer weiter, dann ist
  der Anspruch auf Abrechnung der Heizkosten und Warmwasserkosten nach § 17 Abs 1 HeizKG gegen sie zu
  richten, weil sie dadurch zum Wärmeabgeber geworden und dessen Verbindlichkeiten, darunter die
  Rechnungslegungsverpflichtung, eingegangen ist.“ Im Modell: `Rolle`, `istAdressat`.

## Befunde

* **Sechs Monate, Auflagebeginn zählt (`rechtzeitig_beispiele`):** Für die Periode 1. Jänner bis 31.
  Dezember 2026 muss die Auflage der Abrechnung spätestens am 30. Juni 2027 beginnen; am 1. Juli 2027
  ist sie verspätet (§ 17 Abs 1 Satz 2: Beginn der Auflagefrist ist maßgeblich).
* **Späte Abrechnung verschiebt die Rückzahlung nicht (`massgebliche_abrechnung_hoechstens_frist`):**
  Für die Frist von zwei Monaten zur Rückerstattung zählt spätestens der Tag, an dem die Abrechnung hätte
  gelegt werden müssen (§ 21 Abs 3 Satz 2). Eine Abrechnung am 15. September 2027 lässt die zwei Monate
  schon am 30. August 2027 enden (`rueckzahlung_beispiele`).
* **Einwendungen binnen sechs Monaten (`genehmigung_beispiele`):** Wer nach sechs Monaten oder ohne
  schriftliche Begründung einwendet, hat die Abrechnung nicht verhindert; sie gilt als genehmigt. Ist die
  Abrechnung nicht gehörig gelegt, gibt es keine Genehmigung.
* **Wechsel mitten in der Periode (`wechselanteile_summe_le`):** Gleich hohe Monatsanteile für den
  scheidenden und den neuen Abnehmer ergeben zusammen nie mehr als den Betrag.
* **Verwalter ist nicht der Abgeber (`verwalter_nie_adressat`):** Nach RS0111294 richtet sich der
  Abrechnungsanspruch nie gegen den Verwalter; nach RS0111295 gegen die Eigentümergemeinschaft nur, wenn
  sie selbst Wärme übernimmt und im eigenen Namen weitergibt.
* **Kleine Berichtigungen dürfen warten (`berichtigung_beispiele`):** Weicht kein Abnehmer um mehr als 5 vH
  ab, kann der Abgeber bis zur nächsten Abrechnung warten (bei genau 5 vH ja, bei 6 vH nein).

**Annahmen:** Zeitpunkte sind Kalendertage (`WEG.Frist.Tag`); eine Frist von `n` Monaten endet wie in
`WEG.Frist` mit dem gleichen Tag im Monat `n` Monate später (sonst dem letzten Tag des Monats). Als
„Ablauf der Abrechnungsperiode“ gilt der letzte Tag der Periode. Vier Wochen sind 28 Tage.

## Nicht modelliert

* Inhalt der Abrechnungsübersicht (§ 18) und der Belegsammlung (§ 19 Abs 1 und 2), Ablesefristen
  (§ 16 Abs 2), Verbrauchsinformationen (§ 17 Abs 4 und 5), Abrechnungsunternehmen, Rechnungsabgrenzung
  (§ 17 Abs 3).
* Das Gerichtsverfahren (§ 20, § 25) und die Hemmung der Ausschlussfrist des § 21 Abs 6 durch ein
  Verfahren (§ 25 Abs 4), Zwischenermittlung (§ 23 Abs 1 bis 4), die Höhe der Vorauszahlungen (§ 21 Abs 1
  und 2) und das Zinsrechnen selbst; modelliert ist nur der Zinssatz (6 vH über Basiszinssatz).
* Die Bezugsgröße der Grenze „mehr als 10 vH“ in § 21 Abs 4: Der Wortlaut nennt sie nicht. Das Modell
  nimmt als Annahme (keine Rechtsprechung gefunden) die geleisteten Vorauszahlungen und führt sie als Parameter.
  Die Erläuterungen (ErläutRV 716 BlgNR XVIII. GP, zu § 21, https://www.parlament.gv.at/dokument/XVIII/I/716/imfname_261840.pdf)
  nennen den Zweck der Regel („zur Vermeidung ungerechtfertigter Nachteile der Wärmeabnehmer für den Fall einer
  verspäteten Rechnungslegung“), sagen aber nichts zur Bezugsgröße der 10 vH. Sie beschreiben den Überschuss als
  Unterschied zwischen den „geleisteten Vorauszahlungen“ und der Abrechnung; das stützt die Annahme, entscheidet die
  Frage aber nicht.
  Abgefragt (Issue #61, Stand 9. 12. 2026): Justiz-Volltextsuche (Heizkostenabrechnung, Guthaben, Zinsen, Überschuß,
  Vorauszahlungen, HeizKG, Verzinsung) und Normsuche HeizKG §21: keine Entscheidung zur Bezugsgröße; einziger
  Treffer ist RS0107091 (Abs 5, 6). Parallelregeln in MRG und WEG und einzelne Entscheidungstexte wurden nicht gesucht.
* Gleichgestellte Personen (§ 24b) und Übergangsrecht (§ 29).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.HeizKG.Abrechnung

open AustrianLawLean.WEG.Frist

/-! ## Abrechnungsperiode und Abrechnung (§§ 16, 17, 19, 20) -/

/-- § 16 Abs 1: Eine Periode hat zwölf Monate; eine andere Dauer nur aus sachlich gerechtfertigtem Grund
    und höchstens 16 Monate. -/
def periodeZulaessig (monate : Nat) (sachlicherGrund : Bool) : Bool :=
  monate == 12 || (sachlicherGrund && 0 < monate && monate ≤ 16)

/-- § 17 Abs 1 Satz 1: Das Ende der Frist für die Abrechnung: sechs Monate nach Ablauf der Periode
    (`periodenEnde` ist der letzte Tag der Periode). -/
def abrechnungsfrist (periodenEnde : Tag) : Tag := Tag.fristende periodenEnde 6

/-- § 17 Abs 1: Die Abrechnung ist rechtzeitig gelegt, wenn der Beginn der Auflagefrist (§ 19 Abs 3)
    innerhalb von sechs Monaten nach Ablauf der Periode liegt. -/
def rechtzeitig (periodenEnde auflageBeginn : Tag) : Bool := innerhalb periodenEnde auflageBeginn 6

/-- § 19 Abs 3 Satz 2: Die Einsicht muss mindestens vier Wochen (28 Tage) möglich sein. -/
def auflageAusreichend (tage : Nat) : Bool := 28 ≤ tage

/-- § 20: Die gerichtliche Geldstrafe (Androhung) beträgt bis zu 10 000 Euro (in Cent). -/
def zwangsstrafeZulaessig (cent : Nat) : Bool := cent ≤ 1000000

/-- Wer in Beziehung zur Abrechnungspflicht steht. -/
inductive Rolle where
  /-- Der Abgeber im Sinn des § 2 Z 3 HeizKG. -/
  | abgeber
  /-- Der Wohnungseigentumsverwalter (RS0111294). -/
  | verwalter
  /-- Die Eigentümergemeinschaft (RS0111295). -/
  | eigentuemergemeinschaft
  deriving DecidableEq, Repr

/-- RS0111294 und RS0111295: Adressat des Anspruchs auf Abrechnung nach § 17 Abs 1, § 20 ist der
    Abgeber; der Verwalter nie; die Eigentümergemeinschaft nur, wenn sie Wärme übernimmt und im eigenen
    Namen weitergibt (`gemeinschaftIstAbgeber`). -/
def istAdressat (r : Rolle) (gemeinschaftIstAbgeber : Bool) : Bool :=
  match r with
  | .abgeber => true
  | .verwalter => false
  | .eigentuemergemeinschaft => gemeinschaftIstAbgeber

/-- Der Verwalter ist nie Adressat des Abrechnungsanspruchs (RS0111294). -/
theorem verwalter_nie_adressat (b : Bool) : istAdressat .verwalter b = false := rfl

/-- Periode 1. Jänner bis 31. Dezember 2026: Die Frist endet am 30. Juni 2027; Auflagebeginn am 30. Juni
    ist rechtzeitig, am 1. Juli nicht, vor dem Ende der Periode (am 1. Dezember) nicht möglich. Zwölf Monate
    gehen immer, 14 Monate nur mit sachlichem Grund, 17 nie; vier Wochen genügen, 27 Tage nicht. -/
theorem rechtzeitig_beispiele :
    abrechnungsfrist ⟨2026, 12, 31⟩ = ⟨2027, 6, 30⟩ ∧
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = true ∧ rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ = false ∧
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2026, 12, 1⟩ = false ∧
    periodeZulaessig 12 false = true ∧ periodeZulaessig 14 true = true ∧ periodeZulaessig 14 false = false ∧
    periodeZulaessig 17 true = false ∧ auflageAusreichend 28 = true ∧ auflageAusreichend 27 = false ∧
    zwangsstrafeZulaessig 1000000 = true ∧ zwangsstrafeZulaessig 1000001 = false := by
  decide

/-- Adressaten: Abgeber ja, Verwalter nein, Eigentümergemeinschaft nur als Abgeber. -/
theorem adressat_beispiele :
    istAdressat .abgeber false = true ∧ istAdressat .verwalter true = false ∧
    istAdressat .eigentuemergemeinschaft true = true ∧ istAdressat .eigentuemergemeinschaft false = false := by
  decide

/-! ## Überschüsse, Fehlbeträge, Nachforderung (§ 21) -/

private theorem hoechstens_refl (t : Tag) : t.hoechstens t = true := by
  simp [Tag.hoechstens]

/-- § 21 Abs 3 Satz 2: Maßgeblich für die zwei Monate ist der Tag der Abrechnung, spätestens aber der Tag,
    an dem die Abrechnung hätte gelegt werden müssen (Ende der Frist des § 17 Abs 1). -/
def massgeblicheAbrechnung (periodenEnde abrechnung : Tag) : Tag :=
  if abrechnung.hoechstens (abrechnungsfrist periodenEnde) then abrechnung else abrechnungsfrist periodenEnde

/-- § 21 Abs 3 Satz 1: Bis wann ein Überschuss zurückzuerstatten ist (zwei Monate ab der Abrechnung). -/
def rueckzahlungBis (periodenEnde abrechnung : Tag) : Tag :=
  Tag.fristende (massgeblicheAbrechnung periodenEnde abrechnung) 2

/-- Der maßgebliche Tag liegt nie nach dem Ende der Abrechnungsfrist: Eine verspätete Abrechnung
    verschiebt die Rückerstattung nicht. -/
theorem massgebliche_abrechnung_hoechstens_frist (periodenEnde abrechnung : Tag) :
    (massgeblicheAbrechnung periodenEnde abrechnung).hoechstens (abrechnungsfrist periodenEnde) = true := by
  unfold massgeblicheAbrechnung
  split
  · assumption
  · exact hoechstens_refl _

/-- Rechtzeitige Abrechnung am 15. April 2027: Rückzahlung bis 15. Juni 2027. Verspätete Abrechnung am 15.
    September 2027: es zählt der 30. Juni, also bis 30. August 2027. -/
theorem rueckzahlung_beispiele :
    rueckzahlungBis ⟨2026, 12, 31⟩ ⟨2027, 4, 15⟩ = ⟨2027, 6, 15⟩ ∧
    rueckzahlungBis ⟨2026, 12, 31⟩ ⟨2027, 9, 15⟩ = ⟨2027, 8, 30⟩ := by
  decide

/-- § 21 Abs 5: Der Fehlbetrag ist binnen zwei Monaten ab der Abrechnung nachzuzahlen. -/
def nachzahlungBis (abrechnung : Tag) : Tag := Tag.fristende abrechnung 2

/-- § 21 Abs 6: Die Nachforderung ist binnen einer Ausschlussfrist von einem Jahr (12 Monate) nach Ablauf der
    Periode geltend zu machen. Die Hemmung durch ein Verfahren (§ 25 Abs 4) ist nicht modelliert. -/
def nachforderungInFrist (periodenEnde geltendGemacht : Tag) : Bool := innerhalb periodenEnde geltendGemacht 12

/-- § 21 Abs 4: Der Überschuss ist zu verzinsen, wenn er mehr als 10 vH beträgt (Bezugsgröße `bezug` als
    Parameter, siehe Dateikopf) und die Information nicht fristgerecht übersandt wurde. -/
def verzinsung (ueberschuss bezug : Nat) (informationFristgerecht : Bool) : Bool :=
  bezug * 10 < ueberschuss * 100 && !informationFristgerecht

/-- § 21 Abs 4: Der Zinssatz in Hundertstel Prozent: 6 vH über dem Basiszinssatz (Hundertstel
    Prozent, kann negativ sein). -/
def zinssatz (basiszinssatz : Int) : Int := 600 + basiszinssatz

/-- Nachforderung am 31. Dezember 2027 noch in der Frist (Ende der Periode 31. Dezember 2026), am 1. Jänner
    2028 nicht. Zinsen bei 11 vH Überschuss und verspäteter Information ja, bei genau 10 vH oder bei
    fristgerechter Information nein. Zinssatz bei Basiszinssatz 3,5 vH: 9,5 vH. -/
theorem fristen_und_zinsen_beispiele :
    nachforderungInFrist ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ = true ∧
    nachforderungInFrist ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ = false ∧
    verzinsung 1100 10000 false = true ∧ verzinsung 1000 10000 false = false ∧
    verzinsung 1100 10000 true = false ∧ zinssatz 350 = 950 ∧
    nachzahlungBis ⟨2027, 6, 30⟩ = ⟨2027, 8, 30⟩ := by
  decide

/-- Beispiel aus Issue #61 mit beiden Bezugsgrößen nebeneinander. Vorauszahlungen 1700, Abrechnungssumme 1469,
    Überschuss 231: Bezug auf die Vorauszahlungen (13,6 vH) und auf die Abrechnungssumme (15,7 vH) ergeben beide
    Zinsen. Anders bei Vorauszahlungen 1000, Abrechnung 905, Überschuss 95: Bezug auf die Vorauszahlungen (9,5 vH)
    keine Zinsen, Bezug auf die Abrechnungssumme (10,5 vH) Zinsen. Die Bezugsgröße kann also entscheiden;
    das Modell nimmt die Vorauszahlungen an (keine Entscheidung gefunden). -/
theorem bezugsgroesse_beispiele :
    verzinsung 231 1700 false = true ∧ verzinsung 231 1469 false = true ∧
    verzinsung 95 1000 false = false ∧ verzinsung 95 905 false = true := by
  decide

/-! ## Berichtigung (§ 22 Abs 3) -/

/-- Der Unterschied zweier Beträge. -/
def abstand (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- § 22 Abs 3: Die Berichtigung darf bis zur nächsten Abrechnung warten, wenn für keinen Abnehmer die
    Abweichung mehr als 5 vH des abgerechneten Betrags beträgt. Je Abnehmer (abgerechnet, berichtigt). -/
def berichtigungAufschiebbar (abnehmer : List (Nat × Nat)) : Bool :=
  abnehmer.all fun (alt, neu) => 100 * abstand alt neu ≤ 5 * alt

/-- Ohne Abweichung darf immer aufgeschoben werden. -/
theorem berichtigung_ohne_abweichung (l : List Nat) :
    berichtigungAufschiebbar (l.map fun a => (a, a)) = true := by
  induction l with
  | nil => rfl
  | cons a r ih =>
    simp only [List.map_cons, berichtigungAufschiebbar, List.all_cons, Bool.and_eq_true] at ih ⊢
    refine ⟨?_, ih⟩
    simp [abstand]

/-- Genau 5 vH (100 Euro von 2 000 Euro) dürfen warten, 6 vH nicht; ein einziger Abnehmer über 5 vH
    verhindert das Aufschieben für alle. -/
theorem berichtigung_beispiele :
    berichtigungAufschiebbar [(200000, 210000)] = true ∧ berichtigungAufschiebbar [(200000, 212000)] = false ∧
    berichtigungAufschiebbar [(200000, 190000), (100000, 100000)] = true ∧
    berichtigungAufschiebbar [(200000, 200000), (100000, 106000)] = false := by
  decide

/-! ## Abnehmerwechsel (§ 23 Abs 5) -/

/-- § 23 Abs 5 Satz 3: Ohne Zwischenermittlung werden Kosten „nach gleich hohen monatlichen Anteilen“
    aufgeteilt: `monate` von `periodenMonate` Monaten (abgerundet auf Cent). -/
def monatsanteil (betrag monate periodenMonate : Nat) : Nat := betrag * monate / periodenMonate

/-- Der scheidende Abnehmer trägt `monate` Monate, der neue den Rest der Periode. Zusammen wird nie
    mehr als der Betrag verteilt. -/
theorem wechselanteile_summe_le (betrag monate periode : Nat) (h : monate ≤ periode) :
    monatsanteil betrag monate periode + monatsanteil betrag (periode - monate) periode ≤ betrag := by
  unfold monatsanteil
  have h1 : betrag * monate / periode + betrag * (periode - monate) / periode
      ≤ (betrag * monate + betrag * (periode - monate)) / periode := Nat.div_add_div_le_add_div ..
  have h2 : betrag * monate + betrag * (periode - monate) = betrag * periode := by
    rw [← Nat.mul_add]
    congr 1
    omega
  rw [h2] at h1
  rcases Nat.eq_zero_or_pos periode with hp | hp
  · subst hp; simp
  · rw [Nat.mul_div_cancel _ hp] at h1
    exact h1

/-- Wechsel nach 5 von 12 Monaten bei 1 200 Euro Kosten: 500 Euro und 700 Euro. Bei 1 000 Euro und 5 von
    12 Monaten: 416,66 Euro und 583,33 Euro (ein Cent bleibt unverteilt). -/
theorem wechsel_beispiele :
    monatsanteil 120000 5 12 = 50000 ∧ monatsanteil 120000 7 12 = 70000 ∧
    monatsanteil 100000 5 12 = 41666 ∧ monatsanteil 100000 7 12 = 58333 := by
  decide

/-! ## Genehmigung (§ 24) -/

/-- Ergebnis der Prüfung nach § 24. -/
inductive Genehmigung where
  /-- Keine rechtzeitigen schriftlich begründeten Einwendungen: die Abrechnung gilt als genehmigt. -/
  | genehmigt
  /-- Rechtzeitige, schriftlich begründete Einwendungen: keine Genehmigung. -/
  | nichtGenehmigt
  /-- Die Abrechnung wurde nicht gehörig gelegt: § 24 setzt eine „gehörig gelegte“ Abrechnung voraus. -/
  | nichtGehoerigGelegt
  deriving DecidableEq, Repr

/-- § 24: `einwendung` ist der Tag der Einwendung (falls erhoben), `schriftlichBegruendet` die Form;
    `rechnungslegung` der Tag der Rechnungslegung (Beginn der Auflagefrist). -/
def genehmigung (gehoerigGelegt : Bool) (rechnungslegung : Tag) (einwendung : Option Tag)
    (schriftlichBegruendet : Bool) : Genehmigung :=
  if !gehoerigGelegt then .nichtGehoerigGelegt
  else match einwendung with
    | none => .genehmigt
    | some t => if schriftlichBegruendet && innerhalb rechnungslegung t 6 then .nichtGenehmigt else .genehmigt

/-- Rechnungslegung am 30. Juni 2027: Einwendung am 30. Dezember 2027 wahrt, am 1. Jänner 2028 nicht (sechs
    Monate sind der 30. Dezember); ohne Begründung nicht; ohne Einwendung gilt die Abrechnung als genehmigt;
    nicht gehörig gelegte Abrechnung wird nicht genehmigt. -/
theorem genehmigung_beispiele :
    genehmigung true ⟨2027, 6, 30⟩ (some ⟨2027, 12, 30⟩) true = .nichtGenehmigt ∧
    genehmigung true ⟨2027, 6, 30⟩ (some ⟨2028, 1, 1⟩) true = .genehmigt ∧
    genehmigung true ⟨2027, 6, 30⟩ (some ⟨2027, 12, 30⟩) false = .genehmigt ∧
    genehmigung true ⟨2027, 6, 30⟩ none true = .genehmigt ∧
    genehmigung false ⟨2027, 6, 30⟩ none true = .nichtGehoerigGelegt := by
  decide

/-- Wer rechtzeitig und schriftlich begründet einwendet, verhindert die Genehmigung. -/
theorem rechtzeitige_einwendung_verhindert (r t : Tag) (h : innerhalb r t 6 = true) :
    genehmigung true r (some t) true = .nichtGenehmigt := by
  simp [genehmigung, h]

end AustrianLawLean.HeizKG.Abrechnung
