import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fachhochschulgesetz: Zugang zum Studium (§ 4 Abs 4 bis 8 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer 10009895), § 4 (`NOR40278443`, gültig ab 2. Juli 2026), gelesen am 13. Dezember
2026.

Zitate:
* **§ 4 Abs 4 FHG:** „Fachliche Zugangsvoraussetzung zu einem Fachhochschul-Bachelorstudiengang ist die allgemeine Universitätsreife
  oder eine einschlägige berufliche Qualifikation; fachliche Zugangsvoraussetzung zu einem Fachhochschul-Masterstudiengang ist ein
  abgeschlossener facheinschlägiger Fachhochschul-Bachelorstudiengang oder der Abschluss eines gleichwertigen Studiums an einer
  anerkannten inländischen oder ausländischen postsekundären Bildungseinrichtung. Dies ist eine Bildungseinrichtung, die Studien im
  Ausmaß von mindestens sechs Semestern durchführt, bei denen die Zulassung die allgemeine Universitätsreife im Sinne dieses
  Bundesgesetzes voraussetzt, und die auf Grund der Rechtsvorschriften des Staates, in dem sie ihren Sitz hat, als postsekundäre
  Bildungseinrichtung anerkannt ist. Wenn die Gleichwertigkeit grundsätzlich gegeben ist und nur einzelne Ergänzungen auf die volle
  Gleichwertigkeit fehlen, ist die Studiengangsleitung berechtigt, die Feststellung der Gleichwertigkeit mit der Auflage von Prüfungen
  zu verbinden, die während des jeweiligen Masterstudiums abzulegen sind. […]“
* **§ 4 Abs 5 FHG:** „Die allgemeine Universitätsreife ist durch eine der folgenden Urkunden nachzuweisen: 1. österreichisches
  Reifezeugnis einschließlich eines Zeugnisses über die Berufsreifeprüfung, 2. anderes österreichisches Zeugnis über die Zuerkennung der
  Studienberechtigung für eine bestimme Studienrichtungsgruppe an einer Universität, Pädagogischen Hochschule oder Fachhochschule, 3.
  ausländisches Zeugnis, das einem dieser österreichischen Zeugnisse auf Grund einer völkerrechtlichen Vereinbarung oder auf Grund einer
  Nostrifizierung oder auf Grund der Entscheidung der Studiengangsleitung des inländischen Fachhochschul-Studienganges im Einzelfall
  gleichwertig ist, 4. Urkunde über den Abschluss eines mindestens dreijährigen Studiums (mit 180 ECTS-Anrechnungspunkten) an einer
  anerkannten inländischen oder ausländischen postsekundären Bildungseinrichtung.“
* **§ 4 Abs 5a FHG:** „[…] Dafür kann vom Erhalter der Fachhochschule eine Kaution in der Höhe von höchstens 500 Euro eingehoben werden,
  welche der Studienwerberin oder dem Studienwerber rückzuerstatten ist, wenn die Überprüfung die Echtheit und Richtigkeit der Unterlagen
  ergeben hat und diese oder dieser die Zugangsvoraussetzungen erfüllt.“
* **§ 4 Abs 7 Satz 1 FHG:** „Wenn es das Ausbildungsziel des betreffenden Studienganges erfordert, haben Studienanfängerinnen und
  Studienanfänger mit einer einschlägigen beruflichen Qualifikation Zusatzprüfungen nachzuweisen.“
* **§ 4 Abs 8 Satz 1 und 2 FHG:** „Studienanfängerinnen und Studienanfänger mit einschlägiger beruflicher Qualifikation haben die
  vorgeschriebenen Zusatzprüfungen entweder vor Aufnahme des Studiums abzulegen oder bis zu einem bestimmten Zeitpunkt des Studiums,
  jedenfalls vor Eintritt in das zweite Studienjahr, nachzuweisen. Im Falle eines berufsbegleitend organisierten Studiums kann eine
  angemessene Verlängerung dieser Frist bis längstens Ende des dritten Semesters vorgesehen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "FHStG"` bei VwGH (25 Treffer, zehn angesehen) und VfGH (0 Treffer). Der VwGH hat am
25. 4. 2019 zu Ro 2018/09/0008 (`ECLI:AT:VWGH:2019:RO2018090008.J00`) Rechtssätze mit den Normen FHStG 1993 §§ 3, 4, 5 verzeichnet (nach
dem Normenvermerk geht es um die Frage, ob Studierende eines Fachhochschul-Studienganges unter das AuslBG fallen: § 1 Abs 2 lit i AuslBG);
der Wortlaut des Rechtssatzes wurde nicht gelesen und wird nicht zitiert. Keine gelesene Entscheidung betrifft die Zugangsvoraussetzungen.

## Befunde

* **Feststehend schlägt offen (`bachelor_reife_ja`):** Liegt die allgemeine Universitätsreife fest vor, ist der Zugang zum Bachelorstudiengang
  gegeben, gleich wie die Wertung der „einschlägigen beruflichen Qualifikation“ ausfällt; zusätzliche Prüfungen nach Abs 7 gibt es dann nicht.
* **Berufliche Qualifikation: Zusatzprüfungen (`bachelor_beruflich_mit_zusatz`):** Wer nur die berufliche Qualifikation hat, braucht Zusatzprüfungen,
  wenn das Ausbildungsziel es erfordert (Eingabe `zusatzNoetig`), sonst nicht.
* **Die Wertungen und der Offen-Ausgang (`bachelor_monoton`):** Wird eine offene Wertung entschieden, verfeinert sich das Ergebnis. Ob der Offen-Ausgang
  jeweils genau an einer offenen Wertung hängt (Exaktheit im Sinn von `Grundlagen.WertungSchnittstelle`), ist hier nicht bewiesen.
* **Universitätsreife aus vier Urkunden (`universitaetsreife`):** Ist eine der Urkunden Z 1, 2 oder 4 da, steht die Reife fest (`reife_ja`);
  Z 3 (ausländisches Zeugnis) hängt an der Gleichwertigkeit (Wertung: völkerrechtliche Vereinbarung, Nostrifizierung oder Einzelfallentscheidung
  der Studiengangsleitung). Nach dem Wortlaut steht die Reife in Abs 5 an die Urkunden gebunden; das Modell übernimmt das („eine der folgenden Urkunden“).
* **Master: drei Ausgänge außer offen (`master`):** abgeschlossener facheinschlägiger Bachelor genügt (`master_fh_bachelor_ja`); sonst zählt das
  gleichwertige Studium an einer postsekundären Einrichtung (Satz 2: mindestens sechs Semester, Zulassung nur mit Universitätsreife, im Sitzstaat
  anerkannt; Grenze beidseitig `postsekundaer_grenze`); fehlen nur Ergänzungen, kann die Studiengangsleitung Prüfungen während des Masterstudiums
  vorschreiben (`mitAuflage`). Das Modell setzt „ist berechtigt“ der Satz 3 als Ausgang `mitAuflage`, die Entscheidung der Studiengangsleitung
  (Ermessen, Parameter `Gleichwertigkeit.ergaenzungenFehlen`) wird nicht modelliert.
* **Zusatzprüfungen: gesetzliche Höchstfrist (`zusatz_frist_grenze`, `zusatz_frist_berufsbegleitend`):** Nachweis „jedenfalls“ vor dem zweiten Studienjahr, im Modell: spätestens im
  zweiten Semester (`innerhalbHoechstfrist`; eine frühere Frist, etwa vor Aufnahme des Studiums, kann das Curriculum festlegen und ist nicht modelliert) (Lesart: Studienjahr = zwei Semester, § 3 Abs 2 Z 2 FHG mit 60 ECTS je Studienjahr und 30 je Semester); bei berufsbegleitendem Studium und
  vorgesehener Verlängerung bis Ende des dritten Semesters, nie darüber (`zusatz_frist_hoechstens_drittes_semester`).
* **Kaution (`kaution_grenze`, `rueckerstattungPflicht`):** höchstens 500 Euro; Rückerstattung ist Pflicht, wenn Echtheit und Richtigkeit ergeben sind und die
  Voraussetzungen erfüllt sind (Wortlaut „wenn“); was bei anderem Ausgang gilt, sagt Abs 5a nicht (das Modell nennt die Funktion deshalb `…Pflicht` und nicht „zurückzuzahlen“).

## Nicht modelliert

* Die Beurteilung, ob eine berufliche Qualifikation „einschlägig“ ist und welche Zusatzprüfungen nötig sind (Curriculum oder Studiengangsleitung, Abs 7 Satz 3);
  das Modell führt sie als Wertung beziehungsweise Eingabe.
* Ergänzungsprüfungen vor der Zulassung bei nicht gleichwertigen ausländischen Zeugnissen (Abs 6): Sie sind vor der Zulassung abzulegen (anders als die Zusatzprüfungen
  nach Abs 7 und 8); dieser Unterschied ist nicht eigens modelliert.
* Beschränkung des Zugangs auf eine Zielgruppe bei berufserfahrungsbasierten Studiengängen und Sprachnachweise (Abs 4 Satz 5 und 6), Aufnahmeverfahren (§ 3 Abs 2 Z 5, § 2 Abs 2a).
* Diploma Supplement, Mitgliedschaft in der Hochschülerschaft, Matrikelnummer (Abs 9 bis 11).
* Die Echtheitsprüfung selbst (Abs 5a Satz 1).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FHG.Zugang

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Die Urkunden einer Studienwerberin oder eines Studienwerbers (§ 4 Abs 5 Z 1 bis 4 FHG); alle Felder sind Pflicht. -/
structure Urkunden where
  /-- Z 1: österreichisches Reifezeugnis einschließlich eines Zeugnisses über die Berufsreifeprüfung (Tatsache). -/
  reifezeugnis : Bool
  /-- Z 2: anderes österreichisches Zeugnis über die Zuerkennung der Studienberechtigung (Tatsache). -/
  studienberechtigung : Bool
  /-- Z 3: Das ausländische Zeugnis ist einem der österreichischen Zeugnisse gleichwertig, auf Grund einer völkerrechtlichen
      Vereinbarung, einer Nostrifizierung oder einer Entscheidung der Studiengangsleitung im Einzelfall (Wertung; es gibt kein
      ausländisches Zeugnis: `.nein`). -/
  auslaendischGleichwertig : Wertung
  /-- Z 4: Urkunde über den Abschluss eines mindestens dreijährigen Studiums (mit 180 ECTS) an einer anerkannten postsekundären
      Bildungseinrichtung (Tatsache). -/
  postsekundaerAbschluss : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 5 FHG: Die allgemeine Universitätsreife ist durch eine der vier Urkunden nachzuweisen. -/
def universitaetsreife (u : Urkunden) : Wertung :=
  Wertung.oder (Wertung.ofBool (u.reifezeugnis || u.studienberechtigung || u.postsekundaerAbschluss)) u.auslaendischGleichwertig

/-- Ergebnis des Zugangs zu einem Fachhochschul-Bachelorstudiengang. -/
inductive Zugang where
  /-- Zugang ohne zusätzliche Prüfungen. -/
  | ohneAuflage
  /-- Zugang über die berufliche Qualifikation mit Zusatzprüfungen (§ 4 Abs 7, 8). -/
  | mitZusatzpruefungen
  /-- Die fachliche Zugangsvoraussetzung fehlt. -/
  | nichtErfuellt
  /-- Von noch nicht entschiedenen Wertungen abhängig. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Zugang := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Zugang.offen

/-- § 4 Abs 4 Halbsatz 1 mit Abs 7 FHG: Zugang zum Bachelorstudiengang bei `reife` (allgemeine Universitätsreife) und
    `beruflich` (einschlägige berufliche Qualifikation, Wertung); `zusatzNoetig`: Das Ausbildungsziel erfordert Zusatzprüfungen. -/
def bachelor (reife beruflich : Wertung) (zusatzNoetig : Bool) : Zugang :=
  match reife, beruflich with
  | .ja, _ => .ohneAuflage
  | .nein, .ja => if zusatzNoetig then .mitZusatzpruefungen else .ohneAuflage
  | .nein, .nein => .nichtErfuellt
  | .nein, .offen => .offen
  | .offen, .ja => if zusatzNoetig then .offen else .ohneAuflage
  | .offen, .nein => .offen
  | .offen, .offen => .offen

/-- Beispiel einer vollständigen Eingabe: Die Urkunden einer Person mit österreichischem Reifezeugnis. -/
def mitMatura : Urkunden where
  reifezeugnis := true
  studienberechtigung := false
  auslaendischGleichwertig := .nein
  postsekundaerAbschluss := false

/-- Beispiel: Eine Person ohne eine der Urkunden (kein ausländisches Zeugnis). -/
def ohneUrkunde : Urkunden where
  reifezeugnis := false
  studienberechtigung := false
  auslaendischGleichwertig := .nein
  postsekundaerAbschluss := false

/-- Befund: Jede der Urkunden Z 1, 2, 4 genügt für die Reife. Dass sie ohne Urkunde und ohne ausländisches Zeugnis fehlt, zeigt nur `reife_beispiele`. -/
theorem reife_ja (u : Urkunden) (h : (u.reifezeugnis || u.studienberechtigung || u.postsekundaerAbschluss) = true) :
    universitaetsreife u = .ja := by
  simp [universitaetsreife, h, Wertung.ofBool, Wertung.oder]

/-- Beispiele: Matura ergibt die Reife; keine Urkunde ergibt `nein`; ein ausländisches Zeugnis mit offener Gleichwertigkeit `offen`. -/
theorem reife_beispiele :
    universitaetsreife mitMatura = .ja ∧ universitaetsreife ohneUrkunde = .nein ∧
    universitaetsreife { ohneUrkunde with auslaendischGleichwertig := .offen } = .offen ∧
    universitaetsreife { ohneUrkunde with auslaendischGleichwertig := .ja } = .ja := by decide

/-- Befund: Steht die Reife fest, ist der Zugang gegeben, gleich wie die Wertung der beruflichen Qualifikation ausfällt
    (feststehend schlägt offen), und es gibt keine Zusatzprüfungen. -/
theorem bachelor_reife_ja (b : Wertung) (z : Bool) : bachelor .ja b z = .ohneAuflage := by
  cases b <;> rfl

/-- Ausgewiesen (folgt aus der Definition `bachelor`): Wer nur die berufliche Qualifikation hat (keine Reife), braucht Zusatzprüfungen genau dann, wenn das Ausbildungsziel es erfordert. -/
theorem bachelor_beruflich_mit_zusatz (z : Bool) :
    bachelor .nein .ja z = (if z then .mitZusatzpruefungen else .ohneAuflage) := rfl

/-- Beispiele: alle vier Ausgänge von `bachelor`. -/
theorem bachelor_beispiele :
    bachelor .ja .nein false = .ohneAuflage ∧
    bachelor .nein .ja true = .mitZusatzpruefungen ∧
    bachelor .nein .nein true = .nichtErfuellt ∧
    bachelor .offen .ja true = .offen ∧
    bachelor .offen .ja false = .ohneAuflage ∧
    bachelor .nein .offen false = .offen := by decide

/-- Satz (Monotonie, Schnittstelle): Entscheidet man die Wertungen zur Reife und zur beruflichen Qualifikation, verfeinert sich der Zugang
    (flach: `offen` wird zu einem der entschiedenen Ausgänge, Entschiedenes bleibt). -/
theorem bachelor_monoton (z : Bool) :
    Monoton (fun p : Wertung × Wertung => bachelor p.1 p.2 z) := by
  intro ⟨r, b⟩ ⟨r', b'⟩ ⟨hr, hb⟩
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at hr hb ⊢
  cases r <;> cases r' <;> cases b <;> cases b' <;> cases z <;> simp_all [bachelor]

/-! ## Master (§ 4 Abs 4 Halbsatz 2) -/

/-- Eine Bildungseinrichtung ist „postsekundär“ im Sinn des § 4 Abs 4 Satz 2 FHG: Studien im Ausmaß von mindestens sechs Semestern,
    Zulassung setzt die allgemeine Universitätsreife voraus, im Sitzstaat als postsekundär anerkannt. -/
def postsekundaer (semester : Nat) (zulassungUniReife anerkannt : Bool) : Bool :=
  decide (6 ≤ semester) && zulassungUniReife && anerkannt

/-- Grenze beidseitig: Sechs Semester genügen, fünf nicht. -/
theorem postsekundaer_grenze :
    postsekundaer 6 true true = true ∧ postsekundaer 5 true true = false ∧
    postsekundaer 6 false true = false ∧ postsekundaer 6 true false = false := by decide

/-- Gleichwertigkeit eines anderen Studiums nach der Feststellung durch die Studiengangsleitung (§ 4 Abs 4 Satz 3). -/
inductive Gleichwertigkeit where
  /-- Voll gleichwertig. -/
  | voll
  /-- Grundsätzlich gleichwertig; nur einzelne Ergänzungen fehlen (Prüfungen während des Masterstudiums möglich). -/
  | ergaenzungenFehlen
  /-- Nicht gleichwertig. -/
  | nein
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Zugang zum Masterstudiengang. -/
inductive MasterZugang where
  /-- Zugang ohne Auflage. -/
  | ohneAuflage
  /-- Zugang mit der Auflage, Prüfungen während des Masterstudiums abzulegen (Satz 3). -/
  | mitAuflage
  /-- Die fachliche Zugangsvoraussetzung fehlt. -/
  | nichtErfuellt
  /-- Von noch nicht entschiedenen Wertungen abhängig. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar MasterZugang := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach MasterZugang.offen

/-- Der Weg über ein anderes Studium (zweite Alternative von Abs 4 Halbsatz 2): Ausgang bei postsekundärer Einrichtung (`postsek`) und
    festgestellter Gleichwertigkeit. -/
def andereStudium (postsek : Bool) (g : Gleichwertigkeit) : MasterZugang :=
  if !postsek then .nichtErfuellt
  else match g with
    | .voll => .ohneAuflage
    | .ergaenzungenFehlen => .mitAuflage
    | .nein => .nichtErfuellt
    | .offen => .offen

/-- § 4 Abs 4 Halbsatz 2 FHG: Zugang zum Masterstudiengang. `fhBachelor`: abgeschlossener facheinschlägiger Fachhochschul-Bachelorstudiengang
    (Wertung, „facheinschlägig“ ist unbestimmt); `alt`: Ausgang des Wegs über ein gleichwertiges anderes Studium. -/
def master (fhBachelor : Wertung) (alt : MasterZugang) : MasterZugang :=
  match fhBachelor, alt with
  | .ja, _ => .ohneAuflage
  | .nein, a => a
  | .offen, .ohneAuflage => .ohneAuflage
  | .offen, _ => .offen

/-- Befund: Ein abgeschlossener facheinschlägiger Fachhochschul-Bachelor genügt, ohne dass das andere Studium eine Rolle spielt. -/
theorem master_fh_bachelor_ja (a : MasterZugang) : master .ja a = .ohneAuflage := by
  cases a <;> rfl

/-- Beispiele: jeder Ausgang von `master`; mit festgestelltem Fehlen nur von Ergänzungen kommt `mitAuflage`. -/
theorem master_beispiele :
    master .nein (andereStudium true .voll) = .ohneAuflage ∧
    master .nein (andereStudium true .ergaenzungenFehlen) = .mitAuflage ∧
    master .nein (andereStudium true .nein) = .nichtErfuellt ∧
    master .nein (andereStudium false .voll) = .nichtErfuellt ∧
    master .nein (andereStudium true .offen) = .offen ∧
    master .offen (andereStudium true .ergaenzungenFehlen) = .offen ∧
    master .offen (andereStudium true .voll) = .ohneAuflage := by decide

/-- Satz (Monotonie, Schnittstelle): Entscheidet man die Wertung zum Fachhochschul-Bachelor, verfeinert sich der Zugang. -/
theorem master_monoton (alt : MasterZugang) :
    Monoton (fun w : Wertung => master w alt) := by
  intro a a' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at h ⊢
  cases a <;> cases a' <;> cases alt <;> simp_all [master]

/-! ## Zusatzprüfungen: Frist (Abs 8) -/

/-- § 4 Abs 8 FHG: Letztes Semester des Studiums (gezählt ab 1), in dem der Nachweis der Zusatzprüfungen noch rechtzeitig ist. Grundregel:
    „jedenfalls vor Eintritt in das zweite Studienjahr“, im Modell das zweite Semester (Lesart: Studienjahr = zwei Semester). Bei
    berufsbegleitend organisiertem Studium kann die Frist „bis längstens Ende des dritten Semesters“ verlängert werden (`verlaengerung`:
    Das Curriculum oder die Satzung sieht sie vor, Eingabe). -/
def letztesSemester (berufsbegleitend verlaengerung : Bool) : Nat :=
  if berufsbegleitend && verlaengerung then 3 else 2

/-- Ob der Nachweis im Semester `s` (ab 1) innerhalb der gesetzlichen Höchstfrist liegt (Abs 8: „jedenfalls“, „bis längstens“). Der Nachweis „vor Aufnahme des Studiums“ ist Semester 0.
    Eine kürzere Frist nach dem Curriculum ist nicht modelliert: Das Ergebnis `true` heißt nur, dass das Gesetz die Frist nicht schon abgelaufen sein lässt. -/
def innerhalbHoechstfrist (berufsbegleitend verlaengerung : Bool) (s : Nat) : Bool :=
  decide (s ≤ letztesSemester berufsbegleitend verlaengerung)

/-- Grenze beidseitig (Grundregel): Das zweite Semester liegt noch innerhalb der Höchstfrist, das dritte nicht. -/
theorem zusatz_frist_grenze :
    innerhalbHoechstfrist false false 2 = true ∧ innerhalbHoechstfrist false false 3 = false ∧
    innerhalbHoechstfrist false false 0 = true := by decide

/-- Grenze beidseitig (berufsbegleitend mit Verlängerung): Das dritte Semester liegt noch innerhalb der Höchstfrist, das vierte nicht. Ohne vorgesehene
    Verlängerung bleibt es bei der Grundregel, auch bei berufsbegleitendem Studium. -/
theorem zusatz_frist_berufsbegleitend :
    innerhalbHoechstfrist true true 3 = true ∧ innerhalbHoechstfrist true true 4 = false ∧
    innerhalbHoechstfrist true false 3 = false ∧ innerhalbHoechstfrist false true 3 = false := by decide

/-- Satz (`zusatz_frist_hoechstens_drittes_semester`): Für jede Eingabe liegt das letzte Semester der Höchstfrist zwischen zwei und drei: Die Verlängerung
    geht nie über das dritte Semester hinaus, und die Höchstfrist der Grundregel reicht bis zum zweiten Semester (eine kürzere Frist des Curriculums ist nicht modelliert). -/
theorem zusatz_frist_hoechstens_drittes_semester (b v : Bool) :
    2 ≤ letztesSemester b v ∧ letztesSemester b v ≤ 3 := by
  cases b <;> cases v <;> simp [letztesSemester]

/-! ## Kaution bei der Überprüfung der Unterlagen (Abs 5a) -/

/-- § 4 Abs 5a FHG: Höchstbetrag der Kaution in Cent (500 Euro). -/
def kautionHoechstCent : Nat := 50000

/-- Ob eine Kaution in der Höhe von `cent` zulässig ist. -/
def kautionZulaessig (cent : Nat) : Bool := decide (cent ≤ kautionHoechstCent)

/-- Grenze beidseitig: 500,00 Euro sind zulässig, 500,01 Euro nicht. -/
theorem kaution_grenze : kautionZulaessig 50000 = true ∧ kautionZulaessig 50001 = false := by decide

/-- § 4 Abs 5a FHG: Die Kaution ist rückzuerstatten, wenn die Überprüfung die Echtheit und Richtigkeit der Unterlagen ergeben hat und die
    Person die Zugangsvoraussetzungen erfüllt. Die Funktion heißt `…Pflicht`: `false` heißt nur, dass diese Pflicht nach Abs 5a nicht
    besteht, nicht, dass der Erhalter die Kaution behalten dürfte (das sagt die Bestimmung nicht). -/
def rueckerstattungPflicht (echtUndRichtig zugangserfuellt : Bool) : Bool := echtUndRichtig && zugangserfuellt

/-- Beispiele: Nur wenn beides vorliegt, besteht die Pflicht. -/
theorem rueckerstattung_beispiele :
    rueckerstattungPflicht true true = true ∧ rueckerstattungPflicht true false = false ∧
    rueckerstattungPflicht false true = false := by decide

end AustrianLawLean.FHG.Zugang
