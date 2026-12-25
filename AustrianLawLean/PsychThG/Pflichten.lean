import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.MTDG.Pflichten

/-!
# Fortbildung, Dokumentation, Anzeige, Meldung, Haftpflicht und Entziehung der Psychotherapie (§§ 41, 44, 45, 47, 50, 52, 54 PThG 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Bundesgesetz über die Ausübung der Psychotherapie (Psychotherapiegesetz 2024 –
PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer `20012578`. Dokumentnummern: § 41 (`NOR40261812`), § 44
(`NOR40261815`), § 45 (`NOR40261816`), § 46 (`NOR40261817`), § 47 (`NOR40261818`), § 50 (`NOR40261821`), § 52 (`NOR40261823`), § 54
(`NOR40261825`).

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 41 Abs 2 PThG 2024:** „zumindest im Ausmaß von sechs ECTS-Anrechnungspunkten innerhalb eines Zeitraumes von jeweils fünf Jahren
  zu erfüllen.“
* **§ 41 Abs 3 PThG 2024:** „Innerhalb der ersten fünf Jahre nach Eintragung in die Berufsliste (Psychotherapie) haben Berufsangehörige
  in Erfüllung der Fortbildungspflicht regelmäßig begleitende Supervision im Ausmaß von zumindest zwei ECTS-Anrechnungspunkten zu
  absolvieren.“
* **§ 41 Abs 6 PThG 2024:** „entbinden im Ausmaß von höchstens 2 ECTS-Anrechnungspunkten innerhalb eines Zeitraumes von jeweils fünf
  Jahren von der Fortbildungspflicht im jeweiligen Umfang.“
* **§ 44 Abs 2 PThG 2024:** „Zu Geheimnissen der Patientin bzw. des Patienten darf der gesetzlichen Vertreterin bzw. dem gesetzlichen
  Vertreter ausnahmslos keine Einsicht in die Dokumentation gegeben werden.“
* **§ 44 Abs 3 PThG 2024:** „Die Dokumentation ist zehn Jahre ab Beendigung der psychotherapeutischen Leistungen aufzubewahren.“
* **§ 45 Abs 6 Z 2 PThG 2024:** „die Anzeige im konkreten Fall die berufliche Tätigkeit beeinträchtigen würde, deren Wirksamkeit eines
  persönlichen Vertrauensverhältnisses bedarf, oder“
* **§ 46 Abs 5 PThG 2024:** „Soweit eine Minderjährige bzw. ein Minderjähriger über die behandlungsbezogene Entscheidungsfähigkeit
  verfügt, bedarf eine Einsichtnahme in die sie bzw. ihn betreffende Dokumentation durch mit der Obsorge betraute Personen ihrer bzw.
  seiner Einwilligung.“
* **§ 47 Abs 1 PThG 2024:** „binnen eines Monats jede Änderung der in der Berufsliste (Psychotherapie) eingetragenen Daten“
* **§ 50 Abs 2 Z 1 PThG 2024:** „Die Mindestversicherungssumme hat für jeden Versicherungsfall zur Deckung der aus der
  psychotherapeutischen Berufsausübung entstehenden Schadenersatzansprüche eine Million Euro zu betragen.“
* **§ 54 Abs 11 PThG 2024:** „ist eine Wiedereintragung in die Berufsliste (Psychotherapie) frühestens nach Ablauf von fünf Jahren nach
  rechtskräftiger Entziehung der Berufsberechtigung möglich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die §§ 41 bis 54 gelten seit 1. Jänner 2025 (§ 67 Abs 1). Die Funktionen mit Datum geben für frühere Tage `none`; das
Psychotherapiegesetz BGBl. Nr. 361/1990 ist für diese Pflichten nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 beim OGH (Justiz) und beim VwGH („PsychotherapieG 2024 §41“, „§44“, „§45“, „§54“), siehe den
Prüfbericht; keine Entscheidung ist eingearbeitet.

## Befunde

* **Die Ausnahme wegen des Vertrauensverhältnisses hat im PThG keinen Gefahrenvorbehalt.** § 6a Abs 3 Z 2 HebG (`NOR40217996`) und § 37 Abs 2 Z 2
  MTD-Gesetz 2024 (`NOR40264042`) sagen „sofern nicht eine unmittelbare Gefahr für diese oder eine andere Person besteht“; § 45 Abs 6 Z 2 PThG 2024 sagt
  das nicht. Bei unmittelbarer Gefahr und beeinträchtigtem Vertrauensverhältnis besteht nach dem Wortlaut nach HebG und MTD-Gesetz
  eine Pflicht, nach dem PThG nicht (`vertrauen_und_gefahr_drei_gesetze`). Ob Auslegung oder andere Vorschriften (etwa § 286 StGB)
  zu einem anderen Ergebnis führen, sagt das Modell nicht.
* **Der Wille zählt im PThG auch bei Minderjährigen.** § 45 Abs 6 Z 1 nennt „des entscheidungsfähigen Patienten“, HebG und MTD-Gesetz
  verlangen zusätzlich die Volljährigkeit (`wille_minderjaehrig_drei_gesetze`).

## Nicht modelliert

* § 40, § 42, § 43, § 46 Abs 1 bis 4 (allgemeine Pflichten, Aufklärung, Auskunft, Einwilligung Minderjähriger).
* § 44 Abs 1 (Inhalt), Abs 3 Satz 3 (Richtigstellung), Abs 5 (Ton- und Bildaufnahmen).
* § 45 Abs 1 bis 4, 7, 8 (Verschwiegenheit und Entbindung).
* § 48, § 49, § 51, § 53; § 54 Abs 4 bis 7, 9 und 10 (Verfahren der Maßnahmen, Verständigungen).

* @nicht-modelliert 20012578/p41/abs1: Fortbildung als Teil der Berufspflicht, ohne eigenes Maß.
* @nicht-modelliert 20012578/p41/abs5: Nachweis auf Aufforderung.
* @nicht-modelliert 20012578/p44/abs1: Inhalt der Dokumentation.
* @nicht-modelliert 20012578/p44/abs4: Vernichtung durch Erben nach der Frist.
* @nicht-modelliert 20012578/p44/abs5: Ton- und Bildaufnahmen.
* @nicht-modelliert 20012578/p45/abs1: Verschwiegenheit.
* @nicht-modelliert 20012578/p45/abs2: Belehrung der Hilfspersonen.
* @nicht-modelliert 20012578/p45/abs3: Entbindung von der Verschwiegenheit.
* @nicht-modelliert 20012578/p45/abs4: Durchbrechung der Verschwiegenheit durch Anzeige und Mitteilung.
* @nicht-modelliert 20012578/p45/abs7: Gutachten.
* @nicht-modelliert 20012578/p45/abs8: Verteidigung in eigener Sache.
* @nicht-modelliert 20012578/p46/abs1: Allgemeine Sorgfalt bei Minderjährigen.
* @nicht-modelliert 20012578/p46/abs2: Einwilligung Minderjähriger.
* @nicht-modelliert 20012578/p46/abs3: Aufklärung der Obsorgeberechtigten.
* @nicht-modelliert 20012578/p46/abs4: Aufklärung und Einwilligung entscheidungsfähiger Minderjähriger.
* @nicht-modelliert 20012578/p47/abs2: Änderung der Berufsliste durch die Behörde.
* @nicht-modelliert 20012578/p50/abs3: Direktanspruch gegen den Versicherer.
* @nicht-modelliert 20012578/p50/abs4: Meldepflicht der Versicherer.
* @nicht-modelliert 20012578/p50/abs5: Nachweis auf Verlangen der Behörde.
* @nicht-modelliert 20012578/p50/abs6: Auskunft an Patientinnen.
* @nicht-modelliert 20012578/p52/abs2: Fiktion der Beendigung.
* @nicht-modelliert 20012578/p52/abs3: Streichung und Aufbewahrung der Daten.
* @nicht-modelliert 20012578/p52/abs4: Tod: Streichung.
* @nicht-modelliert 20012578/p52/abs5: Wahrnehmung von Amts wegen.
* @nicht-modelliert 20012578/p54/abs2: Umschreibung der gesundheitlichen Eignung: Wertung im Modell.
* @nicht-modelliert 20012578/p54/abs3: Umschreibung der Vertrauenswürdigkeit: Wertung im Modell.
* @nicht-modelliert 20012578/p54/abs5: Anhörung der Berufsvertretung.
* @nicht-modelliert 20012578/p54/abs6: Liste der Maßnahmen.
* @nicht-modelliert 20012578/p54/abs7: Anordnung der Maßnahmen.
* @nicht-modelliert 20012578/p54/abs9: Benachrichtigungen und Vermerke.
* @nicht-modelliert 20012578/p54/abs10: Meldung an EWR-Behörden.

## Annahmen

ECTS-Anrechnungspunkte in Zehnteln. Fünfjahreszeiträume gibt der Aufrufer an; ob sie gleitend oder fest sind, sagt das Gesetz nicht.
Die Zehnjahresfrist läuft ab dem Tag der Beendigung, der letzte Tag der Frist zählt noch (*Lesart*). Geld in Cent.
-/

-- Modultabelle: §§ 41, 44, 45, 47, 50, 52, 54 PThG 2024 | `vertrauen_und_gefahr_drei_gesetze`, `wille_minderjaehrig_drei_gesetze`, `fremde_fortbildung_hoechstens_zwei`, `geheimnisse_nie_an_vertreter`

namespace AustrianLawLean.PsychThG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (Anzeigelage Verdachtsfall)

/-- Beginn der Geltung der §§ 41 ff (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-! ## § 41: Fortbildungspflicht -/

/-- Absolvierte Fortbildung eines Fünfjahreszeitraums, in Zehntel-ECTS. `andereGesetze`: Fort- und Weiterbildungszeiten nach Abs 6. -/
structure Fortbildung where
  veranstaltungen : Nat
  supervision : Nat
  intervision : Nat
  andereGesetze : Nat
  /-- Zeitraum innerhalb der ersten fünf Jahre nach Eintragung in die Berufsliste (Abs 3). -/
  ersteFuenfJahre : Bool
  /-- Lehrend im dritten Ausbildungsabschnitt (Abs 4). -/
  lehrend : Bool
  /-- Fortbildung zu Ethik, Recht und Didaktik (Abs 4). -/
  ethikRechtDidaktik : Nat

/-- § 41 Abs 2 und 6: anrechenbar sind Veranstaltungen, Supervision und Intervision, andere Fortbildungen nur bis 2 ECTS. -/
def anrechenbar (f : Fortbildung) : Nat := f.veranstaltungen + f.supervision + f.intervision + min f.andereGesetze 20

/-- § 41 Abs 2, 3, 4 und 6: ist die Fortbildungspflicht im Zeitraum erfüllt? `none`: der Zeitraum beginnt vor dem 1. Jänner 2025.
@key 20012578/p41/abs2
@key 20012578/p41/abs3
@key 20012578/p41/abs4
@key 20012578/p41/abs6 -/
def fortbildungErfuellt (fensterBeginn : Datum) (f : Fortbildung) : Option Bool :=
  if Datum.lt fensterBeginn inkraft then none
  else some (decide (60 ≤ anrechenbar f) && (!f.ersteFuenfJahre || decide (20 ≤ f.supervision))
    && (!f.lehrend || decide (10 ≤ f.ethikRechtDidaktik)))

/-- Mehr als 2 ECTS aus anderen Gesetzen ändern nichts. -/
theorem fremde_fortbildung_hoechstens_zwei (f : Fortbildung) (n : Nat) (h : 20 ≤ f.andereGesetze) (hn : 20 ≤ n) :
    anrechenbar { f with andereGesetze := n } = anrechenbar f := by
  simp [anrechenbar, Nat.min_eq_right h, Nat.min_eq_right hn]

/-- In den ersten fünf Jahren ersetzt Intervision die Supervision nicht. -/
theorem intervision_ersetzt_supervision_nicht (d : Datum) (f : Fortbildung) (hd : Datum.lt d inkraft = false)
    (h1 : f.ersteFuenfJahre = true) (h2 : f.supervision < 20) : fortbildungErfuellt d f = some false := by
  have h3 : ¬ 20 ≤ f.supervision := by omega
  simp [fortbildungErfuellt, hd, h1, h3]

/-- Beispiel: 4 ECTS Veranstaltungen, 2 ECTS Supervision, erste fünf Jahre: erfüllt. -/
def beispielFortbildung : Fortbildung :=
  { veranstaltungen := 40, supervision := 20, intervision := 0, andereGesetze := 0, ersteFuenfJahre := true, lehrend := false,
    ethikRechtDidaktik := 0 }

example : fortbildungErfuellt ⟨2025, 1, 1⟩ beispielFortbildung = some true := by decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with veranstaltungen := 39 } = some false := by decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with supervision := 19, veranstaltungen := 41 } = some false := by
  decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with veranstaltungen := 10, andereGesetze := 30 } = some false := by
  decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with lehrend := true, ethikRechtDidaktik := 9 } = some false := by
  decide +kernel
example : fortbildungErfuellt ⟨2024, 12, 31⟩ beispielFortbildung = none := by decide +kernel

/-! ## § 44 und § 46 Abs 5: Dokumentation -/

/-- § 44 Abs 3 Satz 1 und 5: am Tag `tag` aufzubewahren? Danach ist zu vernichten (`some false`). `none`: die Leistungen endeten vor dem
1. Jänner 2025.
@key 20012578/p44/abs3 -/
def aufbewahren (ende tag : Datum) : Option Bool :=
  if Datum.lt ende inkraft then none else some (Datum.le tag (ende.plusJahre 10))

/-- Wer Einsicht verlangt. -/
structure Einsichtsfall where
  /-- Die gesetzliche Vertretung (nicht die Patientin selbst). -/
  durchVertretung : Bool
  /-- Es geht um ein Geheimnis der Patientin. -/
  geheimnis : Bool
  /-- Die Einsicht würde das Vertrauensverhältnis gefährden (§ 44 Abs 2 Satz 1). -/
  vertrauenGefaehrdet : Wertung
  /-- Mit der Obsorge betraute Person bei einer minderjährigen, behandlungsbezogen entscheidungsfähigen Patientin (§ 46 Abs 5). -/
  obsorgeBeiFaehigerMinderjaehriger : Bool
  /-- Deren Einwilligung liegt vor. -/
  minderjaehrigeWilligtEin : Bool

/-- § 44 Abs 2 mit § 46 Abs 5: ist Einsicht zu gewähren? Die Ausnahmen nach § 45 bleiben unberührt und sind nicht geprüft.
@key 20012578/p44/abs2
@key 20012578/p46/abs5 -/
def einsicht (f : Einsichtsfall) : Wertung :=
  if f.durchVertretung && f.geheimnis then .nein
  else f.vertrauenGefaehrdet.nicht.und
    (Wertung.ofBool (!(f.durchVertretung && f.obsorgeBeiFaehigerMinderjaehriger) || f.minderjaehrigeWilligtEin))

/-- Der gesetzlichen Vertretung wird zu Geheimnissen nie Einsicht gegeben, auch wenn das Vertrauensverhältnis offen ist. -/
theorem geheimnisse_nie_an_vertreter (f : Einsichtsfall) (h1 : f.durchVertretung = true) (h2 : f.geheimnis = true) :
    einsicht f = .nein := by
  simp [einsicht, h1, h2]

/-- Beispiel: Vertretung einer fähigen Minderjährigen ohne deren Einwilligung. -/
example : einsicht ⟨true, false, .nein, true, false⟩ = .nein := by decide
example : einsicht ⟨true, false, .nein, true, true⟩ = .ja := by decide
example : einsicht ⟨false, true, .nein, false, false⟩ = .ja := by decide
example : einsicht ⟨false, false, .offen, false, false⟩ = .offen := by decide
example : aufbewahren ⟨2025, 6, 30⟩ ⟨2035, 6, 30⟩ = some true := by decide +kernel
example : aufbewahren ⟨2025, 6, 30⟩ ⟨2035, 7, 1⟩ = some false := by decide +kernel
example : aufbewahren ⟨2024, 12, 31⟩ ⟨2026, 1, 1⟩ = none := by decide +kernel

/-! ## § 45: Anzeigepflicht -/

/-- § 45 Abs 6 letzter Satz: in Fällen des Abs 5 Z 2 kann die Anzeige unterbleiben (wie § 6a Abs 4 HebG).
@key 20012578/p45/abs6 -/
def darfUnterbleiben (l : Anzeigelage) : Wertung := HebG.Pflichten.darfUnterbleiben l

/-- § 45 Abs 5 und 6: die Pflicht. `volljaehrig` spielt in Z 1 keine Rolle, Z 2 hat keinen Gefahrenvorbehalt.
@key 20012578/p45/abs5 -/
def anzeigepflicht (l : Anzeigelage) : Wertung :=
  let z1 := (Wertung.ofBool (l.entscheidungsfaehig && l.widerspricht)).und l.gefahr.nicht
  let z2 := l.vertrauenBeeintraechtigt
  let z3 := Wertung.ofBool l.dienstgeberHatAngezeigt
  l.begruendet.und ((z1.oder (z2.oder z3)).oder (darfUnterbleiben l)).nicht

/-- Vertrauensverhältnis beeinträchtigt und unmittelbare Gefahr: nach dem Wortlaut besteht die Pflicht nach HebG und MTD-Gesetz, nach
dem PThG nicht. Die übrigen Ausnahmen greifen in diesem Fall nicht (Dienstgeber hat nicht angezeigt, Abs 4 nicht anwendbar). -/
theorem vertrauen_und_gefahr_drei_gesetze :
    let l : Anzeigelage := { HebG.Pflichten.beispielWille with widerspricht := false, vertrauenBeeintraechtigt := .ja, gefahr := .ja }
    HebG.Pflichten.anzeigepflicht l = .ja ∧ MTDG.Pflichten.anzeigepflicht l = .ja ∧ anzeigepflicht l = .nein := by
  decide

/-- Wille einer minderjährigen entscheidungsfähigen Patientin, keine Gefahr: PThG ohne Pflicht, HebG und MTD-Gesetz mit Pflicht. -/
theorem wille_minderjaehrig_drei_gesetze :
    let l : Anzeigelage := { HebG.Pflichten.beispielWille with volljaehrig := false }
    HebG.Pflichten.anzeigepflicht l = .ja ∧ MTDG.Pflichten.anzeigepflicht l = .ja ∧ anzeigepflicht l = .nein := by
  decide

/-- Das PThG verlangt nie mehr als HebG und MTD-Gesetz, wenn das Vertrauensverhältnis sicher beeinträchtigt ist. -/
theorem pthg_vertrauen_hebt_immer_auf (l : Anzeigelage) (h : l.vertrauenBeeintraechtigt = .ja) : anzeigepflicht l = .nein := by
  cases hb : l.begruendet <;> cases hd : darfUnterbleiben l <;> cases hg : l.gefahr <;>
    cases hw : (l.entscheidungsfaehig && l.widerspricht) <;> cases hm : l.dienstgeberHatAngezeigt <;>
    simp [anzeigepflicht, h, hb, hd, hg, hw, hm, Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool]

example : anzeigepflicht { HebG.Pflichten.beispielWille with widerspricht := false } = .ja := by decide
example : anzeigepflicht { HebG.Pflichten.beispielWille with gefahr := .ja } = .ja := by decide

/-! ## § 47 und § 52 Abs 1: Meldepflichten -/

/-- § 47 Abs 1: jede Änderung binnen eines Monats. Ob das Monatsende an einem freien Tag auf den nächsten Werktag rückt, bleibt
offen (*Lesart*). Dasselbe gilt nach § 52 Abs 1 für die Beendigung der Berufstätigkeit. `none`: Änderung vor dem 1. Jänner 2025.
@key 20012578/p47/abs1
@key 20012578/p52/abs1 -/
def meldungRechtzeitig (aenderung meldung : Datum) : Option Wertung :=
  if Datum.lt aenderung inkraft then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (aenderung.plusMonate 1) meldung)

/-- § 47 Abs 1 Z 5: ein zeitweiliger Verzicht ist zu melden, wenn die Unterbrechung voraussichtlich mehr als drei Monate übersteigt.
@key 20012578/p47/abs1 -/
def unterbrechungMeldepflichtig (beginn voraussichtlichesEnde : Datum) : Bool :=
  Datum.lt (beginn.plusMonate 3) voraussichtlichesEnde

example : meldungRechtzeitig ⟨2026, 1, 16⟩ ⟨2026, 2, 16⟩ = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2026, 1, 16⟩ ⟨2026, 2, 17⟩ = some .nein := by decide +kernel
example : meldungRechtzeitig ⟨2026, 1, 7⟩ ⟨2026, 2, 9⟩ = some .offen := by decide +kernel
example : meldungRechtzeitig ⟨2024, 12, 31⟩ ⟨2025, 1, 2⟩ = none := by decide +kernel
example : unterbrechungMeldepflichtig ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = false := by decide +kernel
example : unterbrechungMeldepflichtig ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = true := by decide +kernel

/-! ## § 50: Berufshaftpflichtversicherung -/

/-- § 50 Abs 2 Z 1: eine Million Euro je Versicherungsfall, in Cent. -/
def mindestsummeCent : Nat := 100000000

/-- § 50 Abs 2 Z 1 bis 3.
@key 20012578/p50/abs2 -/
def vertragGenuegt (v : MTDG.Pflichten.Vertrag) : Bool :=
  decide (mindestsummeCent ≤ v.summeCent) &&
    (match v.jahresGrenzeCent with | none => true | some g => decide (3 * mindestsummeCent ≤ g)) &&
    !v.nachhaftungBeschraenkt

/-- § 50 Abs 1: Versicherungspflicht trifft Berufsangehörige, Fachausbildungsteilnehmende und Anpassungslehrgang, auch im
Arbeitsverhältnis. `none`: vor dem 1. Jänner 2025.
@key 20012578/p50/abs1 -/
def versicherungspflichtig (berufsangehoerig inFachausbildung anpassungslehrgang : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (berufsangehoerig || inFachausbildung || anpassungslehrgang)

/-- Wer der PThG-Summe genügt, genügt auch der MTD-Summe (PThG verlangt mehr). -/
theorem pthg_strenger_als_mtd (v : MTDG.Pflichten.Vertrag) (h : vertragGenuegt v = true) : MTDG.Pflichten.vertragGenuegt v = true := by
  obtain ⟨s, g, n⟩ := v
  cases g <;> simp only [vertragGenuegt, mindestsummeCent, MTDG.Pflichten.vertragGenuegt, MTDG.Pflichten.mindestsummeCent,
    Bool.and_eq_true] at h ⊢
  · exact ⟨⟨decide_eq_true (Nat.le_trans (by decide) (of_decide_eq_true h.1.1)), h.1.2⟩, h.2⟩
  · exact ⟨⟨decide_eq_true (Nat.le_trans (by decide) (of_decide_eq_true h.1.1)),
      decide_eq_true (Nat.le_trans (by decide) (of_decide_eq_true h.1.2))⟩, h.2⟩

example : vertragGenuegt ⟨100000000, some 300000000, false⟩ = true := by decide
example : vertragGenuegt ⟨99999999, none, false⟩ = false := by decide
example : vertragGenuegt ⟨100000000, some 299999999, false⟩ = false := by decide
example : MTDG.Pflichten.vertragGenuegt ⟨40000000, none, false⟩ = true ∧ vertragGenuegt ⟨40000000, none, false⟩ = false := by decide
example : versicherungspflichtig false false true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : versicherungspflichtig false false false ⟨2026, 1, 1⟩ = some false := by decide +kernel

/-! ## § 54: Entziehung und Wiedereintragung -/

/-- Stand der Maßnahmen nach § 54 Abs 6 zu einer Beeinträchtigung der Eignung oder Vertrauenswürdigkeit. -/
inductive Massnahmen where
  /-- Maßnahmen sind nicht geeignet, Eignung oder Vertrauen wiederherzustellen. -/
  | ungeeignet
  /-- Nicht binnen der gesetzten Frist erfüllt (Abs 8 Z 1). -/
  | fristVersaeumt
  /-- Erfüllt, aber ohne Wiederherstellung (Abs 8 Z 2). -/
  | ohneErfolg
  /-- Wiederherstellung nachgewiesen: das Verfahren ist einzustellen. -/
  | wiederhergestellt
  /-- Verfahren läuft, noch nicht entschieden. -/
  | laufend
  deriving DecidableEq, Repr

/-- Voraussetzungen des § 22 Abs 1 Z 1 bis 5, je als Wertung. `eignungUndVertrauen` ist Z 2. -/
abbrev Voraussetzungen := HebG.Pflichten.Voraussetzungen

/-- § 54 Abs 1, 4 und 8: ist zu entziehen? Z 5 ist hier die Versicherung, als letztes Feld `imRegister` steht. Fehlt eine Voraussetzung
außer Z 2, wird entzogen; bei Z 2 entscheidet der Stand der Maßnahmen.
@key 20012578/p54/abs1
@key 20012578/p54/abs4
@key 20012578/p54/abs8 -/
def zuEntziehen (handlungsfaehig eignungUndVertrauen qualifikation sprache versicherung : Wertung) (m : Massnahmen) : Wertung :=
  let andere := (handlungsfaehig.und (qualifikation.und (sprache.und versicherung))).nicht
  let z2 := eignungUndVertrauen.nicht.und
    (match m with
     | .ungeeignet => .ja
     | .fristVersaeumt => .ja
     | .ohneErfolg => .ja
     | .wiederhergestellt => .nein
     | .laufend => .offen)
  andere.oder z2

/-- Fehlt nur die Eignung oder Vertrauenswürdigkeit und ist sie durch Maßnahmen wiederhergestellt, wird nicht entzogen; beim
Versäumen der Frist schon. -/
theorem massnahmen_entscheiden_z2 :
    zuEntziehen .ja .nein .ja .ja .ja .wiederhergestellt = .nein ∧ zuEntziehen .ja .nein .ja .ja .ja .fristVersaeumt = .ja := by
  decide

/-- Ohne Versicherung hilft keine Maßnahme. -/
theorem ohne_versicherung_entzogen (h e q s : Wertung) (m : Massnahmen) : zuEntziehen h e q s .nein m = .ja := by
  cases h <;> cases e <;> cases q <;> cases s <;> cases m <;> rfl

example : zuEntziehen .ja .ja .ja .ja .ja .laufend = .nein := by decide
example : zuEntziehen .ja .nein .ja .ja .ja .laufend = .offen := by decide

/-- § 54 Abs 11: Wiedereintragung nach Entziehung mangels Vertrauenswürdigkeit frühestens ‚nach Ablauf von fünf Jahren‘; der Tag
fünf Jahre nach Rechtskraft zählt noch zur Frist (*Lesart*). `none`: anderer Entziehungsgrund (keine Frist genannt) oder Entziehung vor
dem 1. Jänner 2025.
@key 20012578/p54/abs11 -/
def wiedereintragungMoeglich (mangelsVertrauen : Bool) (rechtskraft tag : Datum) : Option Bool :=
  if mangelsVertrauen = false || Datum.lt rechtskraft inkraft then none
  else some (Datum.lt (rechtskraft.plusJahre 5) tag)

example : wiedereintragungMoeglich true ⟨2026, 3, 3⟩ ⟨2031, 3, 3⟩ = some false := by decide +kernel
example : wiedereintragungMoeglich true ⟨2026, 3, 3⟩ ⟨2031, 3, 4⟩ = some true := by decide +kernel
example : wiedereintragungMoeglich false ⟨2026, 3, 3⟩ ⟨2027, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.PsychThG.Pflichten
