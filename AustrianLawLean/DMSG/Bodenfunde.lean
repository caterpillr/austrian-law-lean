import AustrianLawLean.ABGB.Fund

/-!
# Bodenfunde: Meldepflicht, Sicherung und Nachforschung (§§ 8 bis 10 DMSG), Schatz (§§ 398 bis 400 ABGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (BGBl. I Nr. 41/2024). DMSG § 8 (`NOR40261018`), § 9
(`NOR40261019`), § 10 (`NOR40261020`); ABGB § 398 (`NOR12018126`), § 399 (`NOR40032804`), § 400
(`NOR12018128`) (Wortlaut in `ABGB.Fund`). Eine Abfrage mit `--datum 2030-01-01` liefert für §§ 8, 9 und 10
DMSG dieselben Dokumentnummern wie heute; eine angekündigte Änderung gibt es im RIS nicht.

Zitate:
* **§ 8 Abs 1 DMSG:** „Werden Gegenstände aufgefunden, die unter der Erd- oder Wasseroberfläche verborgen
  waren und von geschichtlicher, künstlerischer oder sonstiger kultureller Bedeutung sind (archäologische
  Denkmale), so ist dies unverzüglich dem Bundesdenkmalamt zu melden.“
* **§ 8 Abs 2 DMSG:** „Die Meldung kann ersatzweise an die zuständige Bezirksverwaltungsbehörde, die
  nächstgelegene Dienststelle der Bundespolizei oder die zuständige Bürgermeisterin bzw. den zuständigen
  Bürgermeister oder an ein öffentlich zugängliches Museum erfolgen. Die Ersatzmeldestelle hat ihrerseits
  die Meldung umgehend an das Bundesdenkmalamt weiterzuleiten.“
* **§ 8 Abs 3 DMSG:** „Die Meldung ist von der Finderin bzw. vom Finder zu erstatten. Wenn der Fund von einer
  Hilfskraft im Rahmen einer selbstständigen oder unselbstständigen, entgeltlichen oder unentgeltlichen
  Tätigkeit gemacht wurde, ist die Anzeige von der bzw. von dem jeweiligen Vorgesetzten oder der
  Auftraggeberin bzw. dem Auftraggeber zu erstatten.“
* **§ 8 Abs 4 DMSG:** „Wer gewerblich oder sonst regelmäßig Arbeiten unter der Erd- oder Wasseroberfläche
  durchführt und sich dabei Hilfskräften bedient, hat diese nachweislich anzuleiten, archäologische Funde
  sofort der bzw. dem Vorgesetzten zu melden.“
* **§ 9 Abs 1 DMSG:** „Die Erhaltung der Fundstelle und der Fundgegenstände liegt ab der Auffindung bis zum
  Ablauf des fünften Werktages nach Einlangen der Fundmeldung im Bundesdenkmalamt im öffentlichen Interesse.
  Die Fundstelle ist daher unverändert zu belassen. Fundgegenstände, die an der Fundstelle abhandenkommen
  könnten, sind jedoch von der Finderin bzw. vom Finder gesichert zu verwahren.“
* **§ 9 Abs 2 DMSG:** „Erklärt das Bundesdenkmalamt innerhalb dieser fünf Werktage, dass die
  geschichtliche, künstlerische oder sonstige kulturelle Bedeutung der archäologischen Funde zumindest
  wahrscheinlich ist, liegt die Erhaltung für weitere acht Wochen im öffentlichen Interesse.“
* **§ 9 Abs 3 DMSG:** „Die Fundgegenstände sind dem Bundesdenkmalamt über Verlangen bis zu zwei Jahre zur
  wissenschaftlichen Auswertung und Dokumentation zur Verfügung zu stellen.“
* **§ 10 Abs 1 DMSG:** „Die Nachforschung nach archäologischen Denkmalen an Ort und Stelle, sei es durch
  Veränderungen der Erdoberfläche bzw. des Grundes unter Wasser (Grabungen), sei es durch Verwendung von
  Metallsuchgeräten oder systematische Messungen oder andere archäologische Prospektionsmethoden, ist ohne
  Bewilligung des Bundesdenkmalamtes verboten.“
* **§ 10 Abs 2 DMSG:** „Auf Grundstücken, auf denen sich archäologische Denkmale befinden, die unter
  Denkmalschutz stehen, ist jede Verwendung von Metallsuchgeräten ohne Bewilligung des Bundesdenkmalamtes
  verboten. Dies gilt nicht für die Verwendung von Metallsuchgeräten im Rahmen der Vollziehung der Gesetze.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DMSG §8"` beim VwGH: kein Treffer; `"DMSG §10"`: zwei Rechtssätze
(VwGH AW 2005/09/0024, VwGH 98/09/0307), beide zur Fassung vor 2000 bzw. 1999 und zu Verfahrensfragen, für
das Modell nicht verwendet. Eine Rechtsprechung zur Meldefrist („unverzüglich“) wurde nicht gefunden.

## Befunde

Annahme für alle Befunde: Ob ein Gegenstand verborgen war und kulturelle Bedeutung hat, und ob ein Schatz im
Sinn des § 398 ABGB vorliegt, sind Parameter des Aufrufers. „Werktag“ (§ 9) ist im DMSG nicht erklärt; das
Modell zählt Montag bis Samstag ohne gesetzliche Feiertage (`AVG.Fristen.werktagMoSa`, **Annahme**, keine
Rechtsprechung zu § 9 DMSG). Dafür spricht nur § 903 Satz 3 ABGB, der als Gegenstück zum „Werktag“ den
‚Sonntag oder anerkannten Feiertag‘ nennt (der Samstag ist danach Werktag); § 33 Abs 2 AVG behandelt den
Samstag für Verfahrensfristen anders und gilt hier nicht (kein Verfahren). Rückt der fünfte Werktag um
einen Tag, ändert sich das Fristende; der Samstag ist der empfindliche Punkt.
* **Wer melden muss (`melder_hilfskraft`):** Findet eine Hilfskraft (etwa der Bauarbeiter) den Gegenstand,
  meldet der Vorgesetzte oder Auftraggeber (§ 8 Abs 3); sonst der Finder. Ersatzweise genügt die Meldung an
  Bezirksverwaltungsbehörde, Polizeidienststelle, Bürgermeister oder ein öffentlich zugängliches Museum
  (`ersatzmeldestelle_genuegt`); die Meldung an andere gilt nicht.
* **Fundstelle bleibt mindestens fünf Werktage unberührt (`schutz_mindestens_fuenf_tage`,
  `schutz_acht_wochen_nur_bei_rechtzeitiger_erklaerung`):** Das öffentliche Interesse an der Erhaltung der
  Fundstelle dauert bis zum Ablauf des fünften Werktages nach Einlangen der Meldung; erklärt das Bundesdenkmalamt
  in dieser Zeit die Bedeutung für wahrscheinlich, weitere acht Wochen (56 Tage), sonst nicht.
* **Ohne Meldung endet die Frist nicht (`ohne_meldung_kein_ende`):** § 9 Abs 1 lässt die Frist erst mit dem
  Einlangen der Meldung beginnen; ohne Meldung gibt es nach dem Wortlaut kein Ende. **Lesart des Wortlauts**,
  keine Rechtsprechung.
* **Metallsuchgerät (`sondengaenger_ohne_bewilligung_verboten`, `metall_auf_geschuetztem_grund_verboten`):**
  Wer mit dem Metallsuchgerät nach archäologischen Denkmalen sucht, braucht eine Bewilligung (§ 10 Abs 1); auf
  einem Grundstück mit geschütztem archäologischem Denkmal ist jede Verwendung ohne Bewilligung verboten,
  auch zu einem anderen Zweck (Abs 2, ausgenommen Vollziehung der Gesetze). Wer einen verlorenen Ring auf
  einer gewöhnlichen Wiese sucht, begeht nach § 10 nichts (`ringsuche_auf_wiese_frei`).
* **Meldepflicht (DMSG) und Schatzteilung (ABGB) laufen nebeneinander
  (`meldung_unabhaengig_von_schatz`, `teilung_unabhaengig_von_meldung`):** Ob und von wem zu melden ist, hängt
  nur von Verborgenheit, Bedeutung und der Person des Finders ab; die Teilung nach §§ 399, 400 ABGB nur von
  Wert, Kostbarkeit und Verwirkung. Römische Münzen, die ein Bauarbeiter findet, lösen beides aus: die
  Meldung durch den Vorgesetzten und die Hälftung zwischen Finder und Grundeigentümer
  (`roemische_muenzen`). Ein bedeutender, aber nicht kostbarer Gegenstand (Scherben) ist meldepflichtig,
  aber kein Schatz (`scherben_kein_schatz`).
* **Ein Sondengänger auf fremdem Grund verliert seinen Anteil (`sondengaenger_verliert_anteil`):** Wer den
  Schatz ohne Wissen und Willen des Nutzungseigentümers aufgesucht hat, verliert nach § 400 ABGB seinen
  Anteil, der dem Angeber, sonst dem Staat zufällt; die Summe bleibt der ganze Schatz (`teilung_summe`).
  Dass die Meldepflicht des DMSG zusätzlich besteht, ändert daran nichts.
* **Das DMSG enthält in §§ 8 bis 11 keine Regel über das Eigentum am Fund.** Eigentum und Teilung richten
  sich im Modell allein nach dem ABGB. Die Verwahrung nach § 9 Abs 3 ändert das Eigentum nicht (Wortlaut:
  „zur Verfügung zu stellen“). **Offen** ist, was der Verfall nach § 37 Abs 3 Satz 2 (‚die aus einer
  Nachforschung stammenden Gegenstände‘) für die Teilung nach §§ 399, 400 ABGB bedeutet: § 17 Abs 1 VStG
  lässt den Verfall nur für Gegenstände im Eigentum des Täters zu, ‚sofern die Verwaltungsvorschriften nicht
  anderes bestimmen‘; das DMSG sagt dazu nichts. Das Modell teilt nach ABGB und lässt den Verfall daneben
  stehen (siehe `Strafen.verfallMoeglich`); die Wechselwirkung ist nicht modelliert.
  Die Materialien zur Novelle BGBl. I Nr. 41/2024 (ErläutRV 2463 BlgNR XXVII. GP, ‚Zu § 37 (Z 50)‘)
  äußern sich zum Verfall nicht: Sie nennen nur die Anpassung der Strafbestimmungen ‚bei gleichzeitiger
  Beibehaltung der bestehenden Systematik‘, die Erhaltungspflicht in § 4 Abs 1 und die Streichung des
  Abs 6 (Issue 83, teilweise). Zum Verfall nach § 37 Abs 3 DMSG fand sich weder beim VwGH noch bei den
  Landesverwaltungsgerichten eine Entscheidung (RIS, Abfrage 5. Dezember 2026).
  Zum allgemeinen Verhältnis von § 17 Abs 1 VStG zu Sonderregeln gibt es Rechtssätze des VwGH: VwGH
  Ra 2019/02/0022, 22. 10. 2019 (`ECLI:AT:VWGH:2019:RA2019020022.L02`): „Nach seiner Textierung kommt § 17 Abs. 1
  VStG subsidiärer Charakter zu; der Materiengesetzgeber einer Verwaltungsvorschrift kann auch von § 17 Abs. 1
  VStG Abweichendes normieren und zwar - aufgrund der Wortfolge "nicht anderes bestimmen" - ohne Bindung an die strengen Anforderungen des Art. 11 Abs. 2 B-VG […]. Damit steht es dem Materiengesetzgeber jedenfalls auch offen, abweichende
  Umschreibungen verfallsbedrohter Gegenstände vorzusehen oder den Verfall auf Gegenstände des Täters oder
  Mitbeschuldigten einzuschränken.“ (dort zum Wiener Wettengesetz von 1919). VwGH 2000/05/0240, 21. 11. 2000
  (`ECLI:AT:VWGH:2000:2000050240.X02`, zu § 3c Abs 1 Slbg LPolG): „‚Anderes bestimmen‘ insbesondere jene
  Verwaltungsvorschriften, die den Verfall nicht als Strafe, sondern als verwaltungspolizeiliche Maßnahme, im
  Besonderen als Sicherungsmittel gestalten, das nach den Verfahrensvorschriften des AVG zu verwirklichen ist.“ In 2000/05/0240 nahm der VwGH im Salzburger Fall keine solche
  abweichende Gestaltung an: Der Verfall sei dort wegen der Strafdrohung und der Anknüpfung an eine
  Verwaltungsübertretung „(Neben-) Strafe“. Beide Entscheidungen betreffen andere Gesetze und sagen
  nicht, ob § 37 Abs 3 Satz 2 DMSG eine solche abweichende Bestimmung ist; die Frage bleibt offen.

## Nicht modelliert

* Was „unverzüglich“ ist, Inhalt der Meldung, Nachweis der Anleitung der Hilfskräfte (§ 8 Abs 4) und der
  Zeitpunkt des Einlangens bei einer Ersatzmeldestelle (der Zeitpunkt zählt erst ab dem Bundesdenkmalamt).
* Bewilligung der Nachforschung: Voraussetzungen (§ 10 Abs 3 bis 8), Berichtspflichten (Abs 9, 10), dauernde
  Fundverwahrung und Kostenersatz (§ 11); wie viele Funde, Prospektion im Einzelnen, Verfall der
  Fundgegenstände (§ 37 Abs 3).
* Funde im Wasser, Meldepflicht des Grundeigentümers über § 8 Abs 3 hinaus, Fundtiere, Fund und Finderlohn nach
  §§ 388 ff ABGB bei verborgenen Sachen mit bekanntem Eigentümer (§ 397), Anzeige des Schatzes „von der
  Obrigkeit der Landesstelle“ (§ 398 Satz 2 ABGB).
* Die Frage, ob römische Münzen „Geld“ oder „Kostbarkeiten“ im Sinn des § 398 ABGB sind (Parameter `kostbar`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DMSG.Bodenfunde

open AustrianLawLean.AVG.Fristen AustrianLawLean.ABGB.Fund

/-! ## Meldepflicht (§ 8) -/

/-- Wer die Fundmeldung zu erstatten hat (§ 8 Abs 3). -/
inductive Melder where
  /-- § 8 Abs 3 Satz 1: die Finderin bzw. der Finder. -/
  | finder
  /-- § 8 Abs 3 Satz 2: bei einem Fund durch eine Hilfskraft der Vorgesetzte oder Auftraggeber. -/
  | vorgesetzterOderAuftraggeber
  deriving DecidableEq, Repr

/-- Die Umstände des Fundes. -/
structure Fundumstand where
  /-- § 8 Abs 1: Der Gegenstand war unter der Erd- oder Wasseroberfläche verborgen. -/
  verborgen : Bool
  /-- § 8 Abs 1: von geschichtlicher, künstlerischer oder sonstiger kultureller Bedeutung. -/
  bedeutung : Bool
  /-- § 8 Abs 3 Satz 2: Der Fund wurde von einer Hilfskraft im Rahmen einer (selbstständigen oder
      unselbstständigen, entgeltlichen oder unentgeltlichen) Tätigkeit gemacht. -/
  vonHilfskraft : Bool := false
  deriving DecidableEq, Repr

/-- § 8 Abs 1: archäologisches Denkmal: verborgen und kulturell bedeutend. -/
def archaeologischesDenkmal (f : Fundumstand) : Bool := f.verborgen && f.bedeutung

/-- § 8 Abs 1 und 3: Wer muss melden? `none`: keine Meldepflicht nach § 8 (kein archäologisches Denkmal). -/
def melder (f : Fundumstand) : Option Melder :=
  if archaeologischesDenkmal f then
    some (if f.vonHilfskraft then .vorgesetzterOderAuftraggeber else .finder)
  else none

/-- Stellen, an die gemeldet werden kann. -/
inductive Meldestelle where
  | bundesdenkmalamt
  /-- Zuständige Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  /-- Nächstgelegene Dienststelle der Bundespolizei. -/
  | bundespolizei
  /-- Zuständige Bürgermeisterin bzw. zuständiger Bürgermeister. -/
  | buergermeister
  /-- Öffentlich zugängliches Museum. -/
  | oeffentlichesMuseum
  /-- Jede andere Stelle oder Person (zum Beispiel ein Nachbar oder der Arbeitgeber). -/
  | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2: Das Bundesdenkmalamt oder ersatzweise eine der in Abs 2 genannten Stellen. -/
def Meldestelle.genuegt : Meldestelle → Bool
  | .andere => false
  | _ => true

/-- Befund (§ 8 Abs 3): Bei einem Fund durch eine Hilfskraft meldet der Vorgesetzte oder Auftraggeber, sonst
    der Finder, und das nur bei einem archäologischen Denkmal. -/
theorem melder_hilfskraft (f : Fundumstand) (h : archaeologischesDenkmal f = true) :
    melder f = some (if f.vonHilfskraft then .vorgesetzterOderAuftraggeber else .finder) := by
  simp [melder, h]

/-- Befund (§ 8 Abs 1): Was nicht verborgen war oder keine kulturelle Bedeutung hat, löst keine Meldepflicht
    nach § 8 aus. -/
theorem keine_meldepflicht_ohne_denkmal (f : Fundumstand) (h : archaeologischesDenkmal f = false) :
    melder f = none := by
  simp [melder, h]

/-- Befund (§ 8 Abs 2): Die Meldung an eine Ersatzmeldestelle genügt; die an eine andere Stelle nicht. -/
theorem ersatzmeldestelle_genuegt :
    Meldestelle.bundesdenkmalamt.genuegt = true ∧ Meldestelle.bundespolizei.genuegt = true ∧
    Meldestelle.oeffentlichesMuseum.genuegt = true ∧ Meldestelle.andere.genuegt = false := by
  decide

/-! ## Sicherung der Fundstelle (§ 9) -/

/-- Der `n`-te Werktag nach dem Tag `t` (Montag bis Samstag ohne gesetzliche Feiertage), mit höchstens
    14 Tagen Suche je Schritt (mehr aufeinanderfolgende freie Tage gibt es nicht). -/
def sucheWerktag (k : Kalender) : Nat → Tag → Tag
  | 0, t => t
  | f + 1, t => if werktagMoSa k t then t else sucheWerktag k f (t + 1)

/-- Der erste Werktag nach `t`. -/
def naechsterWerktag (k : Kalender) (t : Tag) : Tag := sucheWerktag k 14 (t + 1)

/-- Der `n`-te Werktag nach `t`. -/
def nteWerktag (k : Kalender) : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => nteWerktag k n (naechsterWerktag k t)

/-- § 9 Abs 1 und 2: Letzter Tag, an dem die Erhaltung der Fundstelle im öffentlichen Interesse liegt:
    Ablauf des fünften Werktages nach Einlangen der Meldung beim Bundesdenkmalamt, und, wenn das
    Bundesdenkmalamt innerhalb dieser Werktage die Bedeutung für wahrscheinlich erklärt, weitere
    acht Wochen (56 Tage). -/
def schutzEnde (k : Kalender) (einlangen : Tag) (erklaerung : Option Tag) : Tag :=
  let e1 := nteWerktag k 5 einlangen
  match erklaerung with
  | some t => if t ≤ e1 then e1 + 56 else e1
  | none => e1

/-- § 9 Abs 1: Ist die Erhaltung der Fundstelle am Tag `heute` im öffentlichen Interesse? Ab der Auffindung
    (`fund`); ohne eingelangte Meldung (`einlangen = none`) gibt es nach dem Wortlaut kein Ende. -/
def geschuetztAm (k : Kalender) (fund : Tag) (einlangen : Option Tag) (erklaerung : Option Tag)
    (heute : Tag) : Bool :=
  decide (fund ≤ heute) &&
  (match einlangen with
   | none => true
   | some e => decide (heute ≤ schutzEnde k e erklaerung))

/-- Hilfssatz: Die Suche nach einem Werktag geht nie hinter den Startpunkt zurück. -/
theorem sucheWerktag_ge (k : Kalender) : ∀ (f t : Nat), t ≤ sucheWerktag k f t := by
  intro f
  induction f with
  | zero => intro t; simp [sucheWerktag]
  | succ f ih =>
    intro t
    unfold sucheWerktag
    split
    · exact Nat.le_refl t
    · have := ih (t + 1)
      omega

/-- Hilfssatz: Der nächste Werktag liegt mindestens einen Tag später. -/
theorem naechsterWerktag_gt (k : Kalender) (t : Nat) : t + 1 ≤ naechsterWerktag k t :=
  sucheWerktag_ge k 14 (t + 1)

/-- Befund (§ 9 Abs 1): Fünf Werktage dauern mindestens fünf Kalendertage: Die Fundstelle bleibt
    mindestens fünf Tage nach Einlangen der Meldung geschützt. -/
theorem schutz_mindestens_fuenf_tage (k : Kalender) (e : Nat) (x : Option Nat) :
    e + 5 ≤ schutzEnde k e x := by
  have h : ∀ (n t : Nat), t + n ≤ nteWerktag k n t := by
    intro n
    induction n with
    | zero => intro t; simp [nteWerktag]
    | succ n ih =>
      intro t
      have h1 := ih (naechsterWerktag k t)
      have h2 := naechsterWerktag_gt k t
      simp only [nteWerktag]
      omega
  have := h 5 e
  unfold schutzEnde
  cases x with
  | none => simpa using this
  | some t =>
    simp only
    split <;> omega

/-- Befund (§ 9 Abs 2): Die weiteren acht Wochen (56 Tage) gibt es nur bei rechtzeitiger Erklärung; sonst
    endet der Schutz mit dem fünften Werktag. -/
theorem schutz_acht_wochen_nur_bei_rechtzeitiger_erklaerung (k : Kalender) (e t : Nat) :
    (t ≤ nteWerktag k 5 e → schutzEnde k e (some t) = nteWerktag k 5 e + 56) ∧
    (nteWerktag k 5 e < t → schutzEnde k e (some t) = nteWerktag k 5 e) ∧
    schutzEnde k e none = nteWerktag k 5 e := by
  refine ⟨fun h => ?_, fun h => ?_, rfl⟩
  · simp [schutzEnde, h]
  · have : ¬ t ≤ nteWerktag k 5 e := Nat.not_le.mpr h
    simp [schutzEnde, this]

/-- Befund (§ 9 Abs 1, Lesart des Wortlauts): Ohne eingelangte Meldung endet die Sicherungswirkung nie. -/
theorem ohne_meldung_kein_ende (k : Kalender) (fund heute : Nat) (x : Option Nat) (h : fund ≤ heute) :
    geschuetztAm k fund none x heute = true := by
  simp [geschuetztAm, h]

/-! ## Nachforschung und Metallsuchgeräte (§ 10 Abs 1 und 2) -/

/-- Methode der Nachforschung (§ 10 Abs 1). -/
inductive Methode where
  /-- Veränderung der Erdoberfläche oder des Grundes unter Wasser. -/
  | grabung
  /-- Verwendung von Metallsuchgeräten. -/
  | metallsuchgeraet
  /-- Systematische Messungen oder andere archäologische Prospektionsmethoden. -/
  | prospektion
  deriving DecidableEq, Repr

/-- Die Suche vor Ort. -/
structure Nachforschung where
  methode : Methode
  /-- § 10 Abs 1: Die Suche gilt archäologischen Denkmalen. -/
  suchtDenkmale : Bool
  /-- § 10 Abs 2: Das Grundstück enthält ein archäologisches Denkmal, das unter Denkmalschutz steht. -/
  grundstueckMitGeschuetztemDenkmal : Bool := false
  /-- Das Bundesdenkmalamt hat die Nachforschung bewilligt. -/
  bewilligt : Bool := false
  /-- § 10 Abs 2 Satz 2: im Rahmen der Vollziehung der Gesetze. -/
  vollziehung : Bool := false
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Nachforschung nach archäologischen Denkmalen ohne Bewilligung. -/
def verbotenAbs1 (n : Nachforschung) : Bool := n.suchtDenkmale && !n.bewilligt

/-- § 10 Abs 2: Metallsuchgerät auf dem Grundstück mit geschütztem archäologischem Denkmal ohne Bewilligung,
    unabhängig vom Zweck, außer bei Vollziehung der Gesetze. -/
def verbotenAbs2 (n : Nachforschung) : Bool :=
  decide (n.methode = .metallsuchgeraet) && n.grundstueckMitGeschuetztemDenkmal && !n.bewilligt &&
    !n.vollziehung

/-- § 10 Abs 1 oder 2: Die Suche ist verboten. -/
def verboten (n : Nachforschung) : Bool := verbotenAbs1 n || verbotenAbs2 n

/-- Befund (§ 10 Abs 1): Wer mit dem Metallsuchgerät nach archäologischen Denkmalen sucht und keine
    Bewilligung hat, handelt verbotswidrig. -/
theorem sondengaenger_ohne_bewilligung_verboten (n : Nachforschung) (h : n.suchtDenkmale = true)
    (hb : n.bewilligt = false) : verboten n = true := by
  simp [verboten, verbotenAbs1, h, hb]

/-- Befund (§ 10 Abs 2): Auf einem Grundstück mit geschütztem archäologischem Denkmal ist jede Verwendung
    eines Metallsuchgeräts ohne Bewilligung verboten, auch wenn die Suche einem anderen Zweck gilt (der
    verlorene Ring), außer bei Vollziehung der Gesetze. -/
theorem metall_auf_geschuetztem_grund_verboten (n : Nachforschung) (hm : n.methode = .metallsuchgeraet)
    (hg : n.grundstueckMitGeschuetztemDenkmal = true) (hb : n.bewilligt = false)
    (hv : n.vollziehung = false) : verboten n = true := by
  simp [verboten, verbotenAbs2, hm, hg, hb, hv]

/-- Befund (§ 10): Eine Bewilligung des Bundesdenkmalamtes beseitigt beide Verbote. -/
theorem bewilligt_nie_verboten (n : Nachforschung) (h : n.bewilligt = true) : verboten n = false := by
  simp [verboten, verbotenAbs1, verbotenAbs2, h]

/-- Der Hobby-Sondengänger sucht auf einem Acker (kein bekanntes Denkmal) nach alten Münzen. -/
def sondengaenger : Nachforschung := { methode := .metallsuchgeraet, suchtDenkmale := true }

/-- Beispiele: der Sondengänger ohne Bewilligung (verboten), mit Bewilligung (nicht verboten); die Ringsuche
    auf einer gewöhnlichen Wiese (nicht verboten nach § 10); dasselbe Gerät auf geschütztem Grund (verboten);
    Vollziehung der Gesetze (nicht verboten nach Abs 2); eine Grabung ohne Bewilligung (verboten). -/
theorem ringsuche_auf_wiese_frei :
    verboten sondengaenger = true ∧
    verboten { sondengaenger with bewilligt := true } = false ∧
    verboten { sondengaenger with suchtDenkmale := false } = false ∧
    verboten { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true } = true ∧
    verboten { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true,
                                  vollziehung := true } = false ∧
    verboten { methode := .grabung, suchtDenkmale := true } = true := by
  decide

/-! ## Zusammenspiel mit dem Schatz (§§ 398 bis 400 ABGB) -/

/-- Ein Bodenfund mit allen Angaben für DMSG und ABGB. -/
structure Bodenfund where
  /-- Umstände des Fundes für die Meldepflicht (§ 8). -/
  umstand : Fundumstand
  /-- § 398 ABGB: Geld, Schmuck oder andere Kostbarkeiten. -/
  kostbar : Bool
  /-- § 398 ABGB: so lange verborgen, dass man den früheren Eigentümer nicht mehr erfahren kann. -/
  eigentuemerNichtMehrErfahrbar : Bool
  /-- Wert und Verwirkungsgründe nach §§ 399, 400 ABGB (`Fund.Schatzfund`). -/
  schatz : Schatzfund

/-- Folgen eines Bodenfundes nach beiden Gesetzen. -/
structure Folgen where
  /-- DMSG § 8: Wer muss melden (`none`: keine Meldepflicht). -/
  meldung : Option Melder
  /-- ABGB § 398: Ist der Fund ein Schatz? -/
  schatz : Bool
  /-- ABGB §§ 399, 400: Teilung, wenn ein Schatz vorliegt (`none`: kein Schatz, die Teilung nach § 399
      gilt nicht; Fundregeln der §§ 397 ff bleiben unberührt). -/
  teilung : Option Teilung
  deriving DecidableEq, Repr

/-- Folgen des Bodenfundes: die Meldepflicht aus § 8 DMSG und, bei einem Schatz, die Teilung aus §§ 399 und
    400 ABGB; beide Rechtsfolgen sind voneinander unabhängig. -/
def folgen (b : Bodenfund) : Folgen :=
  { meldung := melder b.umstand
    schatz := istSchatz b.kostbar b.eigentuemerNichtMehrErfahrbar
    teilung := if istSchatz b.kostbar b.eigentuemerNichtMehrErfahrbar then some (schatzteilung b.schatz)
               else none }

/-- Befund: Die Meldepflicht hängt nicht davon ab, ob ein Schatz vorliegt oder wie er geteilt wird. -/
theorem meldung_unabhaengig_von_schatz (b : Bodenfund) (k e : Bool) (s : Schatzfund) :
    (folgen { b with kostbar := k, eigentuemerNichtMehrErfahrbar := e, schatz := s }).meldung
      = (folgen b).meldung := rfl

/-- Befund: Die Teilung des Schatzes hängt nicht davon ab, ob und von wem gemeldet werden muss. -/
theorem teilung_unabhaengig_von_meldung (b : Bodenfund) (u : Fundumstand) :
    (folgen { b with umstand := u }).teilung = (folgen b).teilung := rfl

/-- Befund: Ist die Teilung bestimmt, so verteilt sie den ganzen Schatz (nichts geht verloren; Anwendung
    von `ABGB.Fund.schatz_summe`). -/
theorem teilung_summe (b : Bodenfund) (t : Teilung) (h : (folgen b).teilung = some t) :
    t.finder + t.grundeigentuemer + t.angeber + t.staat = b.schatz.wert := by
  unfold folgen at h
  simp only at h
  split at h
  · simp at h
    subst h
    exact schatz_summe b.schatz
  · simp at h

/-- Die römischen Münzen: 4 000 Euro Wert (Parameter), vom Bauarbeiter (Hilfskraft) unter der Erde
    gefunden, kostbar, früherer Eigentümer nicht mehr erfahrbar. -/
def muenzen : Bodenfund :=
  { umstand := { verborgen := true, bedeutung := true, vonHilfskraft := true }
    kostbar := true, eigentuemerNichtMehrErfahrbar := true, schatz := { wert := 400000 } }

/-- Beispiel: Die römischen Münzen lösen beides aus: der Vorgesetzte oder Auftraggeber muss melden
    (DMSG § 8 Abs 3), und der Schatz wird je zur Hälfte zwischen Finder und Grundeigentümerin geteilt
    (ABGB § 399). -/
theorem roemische_muenzen :
    folgen muenzen = ⟨some .vorgesetzterOderAuftraggeber, true, some ⟨200000, 200000, 0, 0⟩⟩ := by
  decide

/-- Beispiel: Scherben mit kultureller Bedeutung, nicht kostbar: meldepflichtig, aber kein Schatz. -/
theorem scherben_kein_schatz :
    folgen { muenzen with kostbar := false, umstand := { verborgen := true, bedeutung := true } }
      = ⟨some .finder, false, none⟩ := by
  decide

/-- Beispiel: Der Sondengänger findet die Münzen auf fremdem Grund ohne Wissen des Grundeigentümers
    (§ 400 ABGB): Er verliert seinen Anteil an den Staat (ohne Angeber), die Grundeigentümerin behält ihre
    Hälfte; die Meldepflicht trifft ihn als Finder (keine Hilfskraft). -/
theorem sondengaenger_verliert_anteil :
    folgen { muenzen with umstand := { verborgen := true, bedeutung := true },
                          schatz := { wert := 400000, finderVerwirkt := true } }
      = ⟨some .finder, true, some ⟨0, 200000, 0, 200000⟩⟩ := by
  decide

/-- Beispiel: Ein Gegenstand, der nicht verborgen war, ist keine Meldesache nach § 8, und ist er auch
    nicht kostbar, kein Schatz. -/
theorem nichts_zu_melden :
    folgen { muenzen with kostbar := false, umstand := { verborgen := false, bedeutung := true } }
      = ⟨none, false, none⟩ := by
  decide

/-- Beispiele zur Schutzfrist (Kalender 2026): Meldung am Montag, 5. Oktober 2026: fünf Werktage (Mo bis Sa,
    keine Feiertage) enden mit Samstag, dem 10. Oktober; mit rechtzeitiger Erklärung am 8. Oktober weitere
    56 Tage; eine Erklärung am 12. Oktober kommt zu spät. Ohne Meldung gilt der Schutz noch Monate später. -/
theorem schutzfrist_beispiele :
    schutzEnde kalender2026 (tagNr 2026 10 5) none = tagNr 2026 10 10 ∧
    schutzEnde kalender2026 (tagNr 2026 10 5) (some (tagNr 2026 10 8)) = tagNr 2026 10 10 + 56 ∧
    schutzEnde kalender2026 (tagNr 2026 10 5) (some (tagNr 2026 10 12)) = tagNr 2026 10 10 ∧
    geschuetztAm kalender2026 (tagNr 2026 10 1) (some (tagNr 2026 10 5)) none (tagNr 2026 10 10) = true ∧
    geschuetztAm kalender2026 (tagNr 2026 10 1) (some (tagNr 2026 10 5)) none (tagNr 2026 10 12) = false ∧
    geschuetztAm kalender2026 (tagNr 2026 10 1) none none (tagNr 2027 3 1) = true := by
  decide

end AustrianLawLean.DMSG.Bodenfunde
