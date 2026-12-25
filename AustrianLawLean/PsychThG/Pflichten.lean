import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.MTDG.Pflichten

/-!
# Fortbildung, Dokumentation, Anzeige, Meldung, Haftpflicht und Entziehung der Psychotherapie (§§ 41, 44, 45, 47, 50, 52, 54 PThG 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Bundesgesetz über die Ausübung der Psychotherapie (Psychotherapiegesetz 2024 –
PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer `20012578`. Dokumentnummern: § 24 (`NOR40261795`), § 41 (`NOR40261812`), § 44
(`NOR40261815`), § 45 (`NOR40261816`), § 46 (`NOR40261817`), § 47 (`NOR40261818`), § 50 (`NOR40261821`), § 52 (`NOR40261823`), § 53 (`NOR40261824`), § 54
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
* **§ 53 Abs 2 PThG 2024:** „Der Verzicht ist der für das Gesundheitswesen zuständigen Bundesministerin bzw. dem für das
  Gesundheitswesen zuständigen Bundesminister schriftlich zu melden.“
* **§ 54 Abs 11 PThG 2024:** „ist eine Wiedereintragung in die Berufsliste (Psychotherapie) frühestens nach Ablauf von fünf Jahren nach
  rechtskräftiger Entziehung der Berufsberechtigung möglich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die §§ 41 bis 54 gelten seit 1. Jänner 2025 (§ 67 Abs 1). Die Funktionen mit Datum oder mit der Endung `Am` geben für frühere Tage `none`; die übrigen formulieren nur die Regel der
gelesenen Fassung. Das
Psychotherapiegesetz BGBl. Nr. 361/1990 ist für diese Pflichten nicht gelesen.

**Anhängige Verfahren (§ 63 Abs 1, `NOR40261834`):** „Bis zum Inkrafttreten dieses Bundesgesetzes bei der für das Gesundheitswesen
zuständigen Bundesministerin bzw. dem für das Gesundheitswesen zuständigen Bundesminister anhängige Verfahren sind von dieser bzw.
diesem nach dem bis zum Inkrafttreten dieses Bundesgesetzes geltenden Bestimmungen mit Ausnahme der in den §§ 4, 5, 7, 8, 11, 12, 17
und 19 des Psychotherapiegesetzes BGBl. Nr. 361/1990, vorgesehenen verpflichtenden Anhörung, der gemäß § 10 vorgesehenen
Begutachtung des Psychotherapiebeirats sowie der Eignung gemäß § 10 Abs. 1 Z 5 und 6, fortzuführen und abzuschließen.“ Ein damals
laufendes Entziehungsverfahren läuft also nach altem Recht; `zuEntziehenAm` gibt dafür `none` (das alte Recht rechnet das Modul
nicht). § 63 Abs 2 (günstigere Bestimmungen des § 60, der die Ausbildung betrifft) ist nicht modelliert.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 beim OGH (Justiz) und beim VwGH (‚PsychotherapieG 2024 §41‘, ‚§44‘, ‚§45‘, ‚§54‘), siehe den
Prüfbericht: kein Treffer; ebenso beim LVwG zu § 54 und beim VfGH zu § 45. Zur Entziehung nach dem Psychotherapiegesetz BGBl. Nr. 361/1990
(§ 19 mit § 11 Z 4) gibt es Rechtssätze des VwGH. Ihre Übertragung auf § 54 PThG 2024 ist eine **Analogie**; im Modell sind Eignung und
Vertrauenswürdigkeit eine Wertung, die der Aufrufer trifft:

* **VwGH 2011/11/0056, 17. 6. 2013** (ECLI:AT:VWGH:2013:2011110056.X01), gesundheitliche Eignung: »dass die Fähigkeit besteht, den Beruf entsprechend den Anforderungen fachgerecht auszuüben, dass die erforderliche Intelligenz und psychische Stabilität vorliegen und dass in diesem Zusammenhang auch die Fähigkeit vorhanden ist, entsprechende Strategien zur persönlichen Bewältigung der psychischen Anforderungen des Berufs zu entwickeln«.
* **VwGH 2013/11/0210, 10. 6. 2015** (ECLI:AT:VWGH:2015:2013110210.X01): Eine sexuelle Beziehung während aufrechter Therapie als schwere
  Berufspflichtverletzung, die Vertrauensunwürdigkeit begründet, wurde nicht in Zweifel gezogen.

## Befunde

* **Die Ausnahme wegen des Vertrauensverhältnisses hat im PThG keinen Gefahrenvorbehalt.** § 6a Abs 3 Z 2 HebG (`NOR40217996`) und § 37 Abs 2 Z 2
  MTD-Gesetz 2024 (`NOR40264042`) sagen „sofern nicht eine unmittelbare Gefahr für diese oder eine andere Person besteht“; § 45 Abs 6 Z 2 PThG 2024 sagt
  das nicht. Bei unmittelbarer Gefahr und beeinträchtigtem Vertrauensverhältnis, wenn keine andere Ausnahme greift, besteht nach dem Wortlaut nach HebG und MTD-Gesetz
  eine Pflicht, nach dem PThG nicht (Beispiel `vertrauen_und_gefahr_drei_gesetze`). Die Erläuterungen (ErläutRV 2503 BlgNR 27. GP, Zu § 45,
  S. 74) verlangen für die unmittelbare Gefahr eine Abwägung: Ist dann eine Information an Dritte erforderlich, etwa eine Anzeige,
  ‚haben sich Berufsangehörige nach bestem Wissen und Gewissen nach Durchführung einer Rechtsgüterabwägung für die Weitergabe auch von
  Geheimnissen als adäquate Lösung zu entscheiden‘; sie weisen auch auf § 286 StGB und die Garantenstellung (§ 2 StGB) hin. Das Modell
  folgt dem Wortlaut: `nein` heißt nur, dass § 45 Abs 5 keine Anzeigepflicht gibt, nicht, dass nichts zu tun ist.
* **Der Wille zählt im PThG auch bei Minderjährigen.** § 45 Abs 6 Z 1 nennt „des entscheidungsfähigen Patienten“, HebG und MTD-Gesetz
  verlangen zusätzlich die Volljährigkeit (`wille_minderjaehrig_drei_gesetze`).

## Nicht modelliert

* § 40, § 42, § 43, § 46 Abs 1 bis 4 (allgemeine Pflichten, Aufklärung, Auskunft, Einwilligung Minderjähriger).
* § 44 Abs 1 (Inhalt), Abs 3 Satz 3 (Richtigstellung), Abs 5 (Ton- und Bildaufnahmen).
* § 45 Abs 1 bis 4, 7, 8 (Verschwiegenheit und Entbindung).
* § 48, § 49, § 51, § 53 Abs 1 und 3 bis 5; § 54 Abs 4 bis 7, 9 und 10 (Verfahren der Maßnahmen, Verständigungen).

* Ob die Sperre des § 54 Abs 11 auch für eine Entziehung gilt, die nach § 63 Abs 1 noch nach altem Recht ausgesprochen wird, sagt
  das Gesetz nicht ausdrücklich: `wiedereintragungNach54Abs11` gibt dafür `offen`.

* @nicht-modelliert 20012578/p41/abs1: Fortbildung als Teil der Berufspflicht, ohne eigenes Maß.
* @nicht-modelliert 20012578/p41/abs5/satz1: Nachweis auf Aufforderung.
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
* @nicht-modelliert 20012578/p53/abs1: Gründe des Ruhens (Verzicht oder Maßnahme nach § 54 Abs 6 Z 11 oder 12).
* @nicht-modelliert 20012578/p53/abs3: Wiederausübung nach Meldung der Rücknahme oder nach Ablauf des Verzichts.
* @nicht-modelliert 20012578/p53/abs4: Verbot der Berufsausübung während einer Maßnahme.
* @nicht-modelliert 20012578/p53/abs5: Vermerk in der Berufsliste.
* @nicht-modelliert 20012578/p54/abs2: Umschreibung der gesundheitlichen Eignung: Wertung im Modell.
* @nicht-modelliert 20012578/p54/abs3: Umschreibung der Vertrauenswürdigkeit: Wertung im Modell.
* @nicht-modelliert 20012578/p54/abs5: Anhörung der Berufsvertretung.
* @nicht-modelliert 20012578/p54/abs6: Liste der Maßnahmen.
* @nicht-modelliert 20012578/p54/abs7: Anordnung der Maßnahmen.
* @nicht-modelliert 20012578/p54/abs9: Benachrichtigungen und Vermerke.
* @nicht-modelliert 20012578/p54/abs10: Meldung an EWR-Behörden.

* **Mutmaßlicher Verweisfehler:** § 59 Abs 2 lässt Berufssitze ‚entgegen der Bestimmung des § 37 Abs. 1‘ bestehen; die Grenze von
  zwei Berufssitzen steht in § 37 Abs 2 Satz 2, Abs 1 nennt keine Zahl. So steht es auch im Bundesgesetzblatt (BGBl. I Nr. 49/2024),
  siehe `site/fehler/pthg-59-abs-2-verweis-37-abs-1.md`.
* § 54 Abs 11 Satz 2 im Einzelnen (welche Maßnahmen) und die ‚Regelmäßigkeit‘ von Fortbildung und Supervision (§ 41 Abs 2, 3).

* @nicht-modelliert 20012578/p24/abs1: Antrag und Nachweise zur Eintragung.
* @nicht-modelliert 20012578/p24/abs2/satz1: Angabe des Berufssitzes im Antrag.
* @nicht-modelliert 20012578/p24/abs3: Zeugnisse zur Eignung.
* @nicht-modelliert 20012578/p24/abs4: Nachweis der Vertrauenswürdigkeit.
* @nicht-modelliert 20012578/p24/abs5: Sprachnachweis.
* @nicht-modelliert 20012578/p24/abs6: Prüfung durch die Behörde.
* @nicht-modelliert 20012578/p24/abs7: Aufbewahrung der Antragsdaten.

## Annahmen

ECTS-Anrechnungspunkte in Zehnteln. Fünfjahreszeiträume gibt der Aufrufer an; ob sie gleitend oder fest sind, sagt das Gesetz nicht.
Die Zehnjahresfrist läuft ab dem Tag der Beendigung, der letzte Tag der Frist zählt noch (*Lesart*). Geld in Cent.
-/

-- Modultabelle: §§ 41, 44, 45, 47, 50, 52, 54 PThG 2024 | `pthg_vertrauen_hebt_immer_auf`, `intervision_ersetzt_supervision_nicht`, `fremde_fortbildung_hoechstens_zwei`, `geheimnisse_nie_an_vertreter`

namespace AustrianLawLean.PsychThG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (Anzeigelage Verdachtsfall abStichtag)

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
  /-- Zur selbständigen Berufsausübung berechtigt, ausgewiesen durch die Eintragung (§ 41 Abs 5 Satz 2). -/
  berechtigt : Bool

/-- § 41 Abs 2 und 6: anrechenbar sind Veranstaltungen, Supervision und Intervision, andere Fortbildungen nur bis 2 ECTS. -/
def anrechenbar (f : Fortbildung) : Nat := f.veranstaltungen + f.supervision + f.intervision + min f.andereGesetze 20

/-- § 41 Abs 2 bis 6: ist die Fortbildungspflicht im Zeitraum erfüllt? Abs 2 nennt Veranstaltungen „sowie“ Supervision oder
Intervision; ob die 6 ECTS auch nur aus einer Art bestehen dürfen, bleibt `offen`. `none`: Zeitraum vor dem 1. Jänner 2025, keine
Berechtigung (dann keine Pflicht nach dem Modell) oder mehr Ethik-Fortbildung als Veranstaltungen überhaupt (unmöglich).
@key 20012578/p41/abs2
@key 20012578/p41/abs3
@key 20012578/p41/abs4
@key 20012578/p41/abs5/satz2
@key 20012578/p41/abs6 -/
def fortbildungErfuellt (fensterBeginn : Datum) (f : Fortbildung) : Option Wertung :=
  if Datum.lt fensterBeginn inkraft || !f.berechtigt || decide (f.veranstaltungen + f.andereGesetze < f.ethikRechtDidaktik) then none
  else if decide (anrechenbar f < 60) || (f.ersteFuenfJahre && decide (f.supervision < 20))
      || (f.lehrend && decide (f.ethikRechtDidaktik < 10)) then some .nein
  else if decide (0 < f.veranstaltungen + f.andereGesetze) && decide (0 < f.supervision + f.intervision) then some .ja
  else some .offen

/-- Mehr als 2 ECTS aus anderen Gesetzen ändern an der anrechenbaren Summe nichts. -/
theorem fremde_fortbildung_hoechstens_zwei (f : Fortbildung) (n : Nat) (h : 20 ≤ f.andereGesetze) (hn : 20 ≤ n) :
    anrechenbar { f with andereGesetze := n } = anrechenbar f := by
  simp [anrechenbar, Nat.min_eq_right h, Nat.min_eq_right hn]

/-- In den ersten fünf Jahren ersetzt Intervision die Supervision nicht. -/
theorem intervision_ersetzt_supervision_nicht (d : Datum) (f : Fortbildung) (e : Wertung) (h1 : f.ersteFuenfJahre = true)
    (h2 : f.supervision < 20) (h : fortbildungErfuellt d f = some e) : e = .nein := by
  unfold fortbildungErfuellt at h
  split at h
  · simp at h
  · have h3 : (f.ersteFuenfJahre && decide (f.supervision < 20)) = true := by simp [h1, h2]
    simp only [h3, Bool.or_true, Bool.true_or, ite_true] at h
    exact (Option.some.inj h).symm

/-- Beispiel: 4 ECTS Veranstaltungen, 2 ECTS Supervision, erste fünf Jahre: erfüllt. -/
def beispielFortbildung : Fortbildung :=
  { veranstaltungen := 40, supervision := 20, intervision := 0, andereGesetze := 0, ersteFuenfJahre := true, lehrend := false,
    ethikRechtDidaktik := 0, berechtigt := true }

example : fortbildungErfuellt ⟨2025, 1, 1⟩ beispielFortbildung = some .ja := by decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with veranstaltungen := 39 } = some .nein := by decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with supervision := 19, veranstaltungen := 41 } = some .nein := by
  decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with veranstaltungen := 10, andereGesetze := 30 } = some .nein := by
  decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with veranstaltungen := 60, supervision := 0, ersteFuenfJahre := false }
    = some .offen := by decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with lehrend := true, ethikRechtDidaktik := 9 } = some .nein := by
  decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with berechtigt := false } = none := by decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ { beispielFortbildung with ethikRechtDidaktik := 41 } = none := by decide +kernel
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
  -- Wer mit der Obsorge betraut ist, ist gesetzliche Vertretung, auch wenn `durchVertretung` nicht gesetzt ist.
  if (f.durchVertretung || f.obsorgeBeiFaehigerMinderjaehriger) && f.geheimnis then .nein
  else f.vertrauenGefaehrdet.nicht.und
    (Wertung.ofBool (!f.obsorgeBeiFaehigerMinderjaehriger || f.minderjaehrigeWilligtEin))

/-- Der gesetzlichen Vertretung wird zu Geheimnissen nie Einsicht gegeben, auch wenn das Vertrauensverhältnis offen ist. -/
theorem geheimnisse_nie_an_vertreter (f : Einsichtsfall) (h1 : f.durchVertretung = true) (h2 : f.geheimnis = true) :
    einsicht f = .nein := by
  simp [einsicht, h1, h2]

/-- Beispiel: Vertretung einer fähigen Minderjährigen ohne deren Einwilligung. -/
example : einsicht ⟨true, false, .nein, true, false⟩ = .nein := by decide
example : einsicht ⟨false, false, .nein, true, false⟩ = .nein := by decide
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

/-- § 45 Abs 5 und 6: die Pflicht. Ohne Verdacht ‚in Ausübung ihrer beruflichen Tätigkeit‘ verpflichtet Abs 5 nicht. `volljaehrig` spielt in Z 1 keine Rolle, Z 2 hat keinen Gefahrenvorbehalt.
@key 20012578/p45/abs5 -/
def anzeigepflicht (l : Anzeigelage) : Wertung :=
  let z1 := (Wertung.ofBool (l.entscheidungsfaehig && l.widerspricht)).und l.gefahr.nicht
  let z2 := l.vertrauenBeeintraechtigt
  let z3 := Wertung.ofBool l.dienstgeberHatAngezeigt
  (l.inBerufsausuebung.und l.begruendet).und ((z1.oder (z2.oder z3)).oder (darfUnterbleiben l)).nicht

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
  cases ha : l.inBerufsausuebung <;> cases hb : l.begruendet <;> cases hd : darfUnterbleiben l <;> cases hg : l.gefahr <;>
    cases hw : (l.entscheidungsfaehig && l.widerspricht) <;> cases hm : l.dienstgeberHatAngezeigt <;>
    simp [anzeigepflicht, ha, h, hb, hd, hg, hw, hm, Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool]

example : anzeigepflicht { HebG.Pflichten.beispielWille with widerspricht := false } = .ja := by decide
example : anzeigepflicht { HebG.Pflichten.beispielWille with gefahr := .ja } = .ja := by decide
example : anzeigepflicht { HebG.Pflichten.beispielWille with widerspricht := false, begruendet := .nein } = .nein := by decide

/-! ## § 47 und § 52 Abs 1: Meldepflichten -/

/-- § 47 Abs 1: jede Änderung binnen eines Monats. Ob das Monatsende an einem freien Tag auf den nächsten Werktag rückt, bleibt
offen (*Lesart*). Dasselbe gilt nach § 52 Abs 1 für die Beendigung der Berufstätigkeit. `none`: Änderung vor dem 1. Jänner 2025.
@key 20012578/p47/abs1
@key 20012578/p52/abs1 -/
def meldungRechtzeitig (aenderung meldung : Datum) : Option Wertung :=
  if Datum.lt aenderung inkraft then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (aenderung.plusMonate 1) meldung)

/-- § 47 Abs 1 Z 5: die Meldung binnen eines Monats trifft eine Unterbrechung, die voraussichtlich mehr als drei Monate dauert.
`false` heißt nur: nicht nach § 47; schriftlich zu melden ist nach § 53 Abs 2 jeder Verzicht (`verzichtWirksam`; Verhältnis der
beiden Vorschriften als *Lesart*). `none`: Beginn vor dem 1. Jänner 2025.
@key 20012578/p47/abs1 -/
def unterbrechungNach47Meldepflichtig (beginn voraussichtlichesEnde : Datum) : Option Bool :=
  if Datum.lt beginn inkraft then none else some (Datum.lt (beginn.plusMonate 3) voraussichtlichesEnde)

example : meldungRechtzeitig ⟨2026, 1, 16⟩ ⟨2026, 2, 16⟩ = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2026, 1, 16⟩ ⟨2026, 2, 17⟩ = some .nein := by decide +kernel
example : meldungRechtzeitig ⟨2026, 1, 7⟩ ⟨2026, 2, 9⟩ = some .offen := by decide +kernel
example : meldungRechtzeitig ⟨2024, 12, 31⟩ ⟨2025, 1, 2⟩ = none := by decide +kernel
example : unterbrechungNach47Meldepflichtig ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = some false := by decide +kernel
example : unterbrechungNach47Meldepflichtig ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some true := by decide +kernel

/-! ## § 53 Abs 2: Verzicht -/

/-- § 53 Abs 2: Jeder Verzicht ist schriftlich zu melden und wird erst mit dem Eintreffen der Meldung wirksam. `eingetroffen` ist der
Tag des Eintreffens (`none`: keine Meldung). Rücknahme und Ablauf eines befristeten Verzichts (Abs 3) prüft die Funktion nicht.
`none` als Ergebnis: Tag vor dem 1. Jänner 2025.
@key 20012578/p53/abs2 -/
def verzichtWirksam (eingetroffen : Option Datum) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (match eingetroffen with
    | none => false
    | some e => Datum.le e tag)

example : verzichtWirksam none ⟨2026, 3, 1⟩ = some false := by decide +kernel
example : verzichtWirksam (some ⟨2026, 3, 2⟩) ⟨2026, 3, 1⟩ = some false := by decide +kernel
example : verzichtWirksam (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ = some true := by decide +kernel
example : verzichtWirksam (some ⟨2024, 3, 2⟩) ⟨2024, 4, 1⟩ = none := by decide +kernel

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
Arbeitsverhältnis. `verzicht24`: mit dem Antrag auf Eintragung wurde die Nichtausübung gemeldet und der Beginn noch nicht; dann
„kann“ nach § 24 Abs 2 auf den Abschluss verzichtet werden, das Ergebnis ist `offen`. `none`: vor dem 1. Jänner 2025.
@key 20012578/p50/abs1
@key 20012578/p24/abs2/satz2 -/
def versicherungspflichtig (berufsangehoerig inFachausbildung anpassungslehrgang verzicht24 : Bool) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else if berufsangehoerig && verzicht24 && !inFachausbildung && !anpassungslehrgang then some .offen
  else some (Wertung.ofBool (berufsangehoerig || inFachausbildung || anpassungslehrgang))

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
example : versicherungspflichtig false false true false ⟨2026, 1, 1⟩ = some .ja := by decide +kernel
example : versicherungspflichtig false false false false ⟨2026, 1, 1⟩ = some .nein := by decide +kernel
example : versicherungspflichtig true false false true ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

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

/-- § 54 Abs 1, 4 und 8: ist zu entziehen? Die Argumente sind die Voraussetzungen des § 22 Abs 1 Z 1 bis 5; `versicherung` ist Z 5.
Fehlt eine außer Z 2, wird entzogen; bei Z 2 entscheidet der Stand der Maßnahmen. `verzicht24` wie bei `versicherungspflichtig`:
dann ist eine fehlende Versicherung nur `offen`.
@key 20012578/p54/abs1
@key 20012578/p54/abs4
@key 20012578/p54/abs8 -/
def zuEntziehen (handlungsfaehig eignungUndVertrauen qualifikation sprache versicherung : Wertung) (verzicht24 : Bool) (m : Massnahmen) : Wertung :=
  let z5 := if verzicht24 then versicherung.oder .offen else versicherung
  let andere := (handlungsfaehig.und (qualifikation.und (sprache.und z5))).nicht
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
    zuEntziehen .ja .nein .ja .ja .ja false .wiederhergestellt = .nein ∧ zuEntziehen .ja .nein .ja .ja .ja false .fristVersaeumt = .ja := by
  decide

/-- Ohne Versicherung und ohne Verzicht nach § 24 Abs 2 hilft keine Maßnahme. -/
theorem ohne_versicherung_entzogen (h e q s : Wertung) (m : Massnahmen) : zuEntziehen h e q s .nein false m = .ja := by
  cases h <;> cases e <;> cases q <;> cases s <;> cases m <;> rfl

example : zuEntziehen .ja .ja .ja .ja .nein true .laufend = .offen := by decide
example : zuEntziehen .ja .ja .ja .ja .ja false .laufend = .nein := by decide
example : zuEntziehen .ja .nein .ja .ja .ja false .laufend = .offen := by decide

/-- § 54 Abs 11: Wiedereintragung nach Entziehung mangels Vertrauenswürdigkeit frühestens ‚nach Ablauf von fünf Jahren‘; der Tag
fünf Jahre nach Rechtskraft zählt noch zur Frist (*Lesart*). Danach kommt es auf die Nachweise nach Satz 2 an (Maßnahmen zur
Aufarbeitung und wiederhergestellte Vertrauenswürdigkeit, `nachweise`). `none`: anderer Entziehungsgrund (keine Frist genannt) oder
Entziehung vor dem 1. Jänner 2025. `ja` heißt nur, dass § 54 Abs 11 nicht entgegensteht; die übrigen Voraussetzungen der Eintragung
(§ 22 Abs 1, § 24) prüft die Funktion nicht. `altesVerfahren`: Die Entziehung stammt aus einem am 31. Dezember 2024 beim Ministerium
anhängigen Verfahren (§ 63 Abs 1): `offen`.
@key 20012578/p54/abs11 -/
def wiedereintragungNach54Abs11 (mangelsVertrauen altesVerfahren : Bool) (rechtskraft tag : Datum) (nachweise : Wertung) :
    Option Wertung :=
  if mangelsVertrauen = false || Datum.lt rechtskraft inkraft then none
  else some (if altesVerfahren then .offen else if Datum.lt (rechtskraft.plusJahre 5) tag then nachweise else .nein)

example : wiedereintragungNach54Abs11 true false ⟨2026, 3, 3⟩ ⟨2031, 3, 3⟩ .ja = some .nein := by decide +kernel
example : wiedereintragungNach54Abs11 true false ⟨2026, 3, 3⟩ ⟨2031, 3, 4⟩ .ja = some .ja := by decide +kernel
example : wiedereintragungNach54Abs11 true false ⟨2026, 3, 3⟩ ⟨2031, 3, 4⟩ .offen = some .offen := by decide +kernel
example : wiedereintragungNach54Abs11 true true ⟨2026, 3, 3⟩ ⟨2027, 1, 1⟩ .ja = some .offen := by decide +kernel
example : wiedereintragungNach54Abs11 false false ⟨2026, 3, 3⟩ ⟨2027, 1, 1⟩ .ja = none := by decide +kernel
example : wiedereintragungNach54Abs11 true false ⟨2025, 1, 1⟩ ⟨2027, 1, 1⟩ .ja = some .nein := by decide +kernel

/-! ## Antworten für einen Stichtag (seit 1. Jänner 2025) -/

/-- § 46 Abs 5 am Tag des Verlangens. -/
def einsichtAm (stichtag : Datum) (f : Einsichtsfall) : Option Wertung :=
  abStichtag inkraft stichtag (einsicht f)

/-- § 45 am Tag des Verdachts. -/
def anzeigepflichtAm (stichtag : Datum) (l : Anzeigelage) : Option Wertung :=
  abStichtag inkraft stichtag (anzeigepflicht l)

/-- § 50 Abs 2: genügt der Vertrag am Tag `stichtag`? -/
def vertragGenuegtAm (stichtag : Datum) (v : MTDG.Pflichten.Vertrag) : Option Bool :=
  abStichtag inkraft stichtag (vertragGenuegt v)

/-- § 54 am Tag der Entscheidung. `altesVerfahren`: Das Entziehungsverfahren war am 31. Dezember 2024 beim Ministerium anhängig; dann
gilt nach § 63 Abs 1 altes Recht, das das Modul nicht rechnet: `none`. -/
def zuEntziehenAm (altesVerfahren : Bool) (stichtag : Datum)
    (handlungsfaehig eignungUndVertrauen qualifikation sprache versicherung : Wertung) (verzicht24 : Bool) (m : Massnahmen) :
    Option Wertung :=
  if altesVerfahren then none
  else abStichtag inkraft stichtag (zuEntziehen handlungsfaehig eignungUndVertrauen qualifikation sprache versicherung verzicht24 m)

example : zuEntziehenAm true ⟨2026, 6, 1⟩ .ja .nein .ja .ja .ja false .fristVersaeumt = none := by decide +kernel
example : zuEntziehenAm false ⟨2026, 6, 1⟩ .ja .nein .ja .ja .ja false .fristVersaeumt = some .ja := by decide +kernel
example : zuEntziehenAm false ⟨2026, 6, 1⟩ .ja .ja .ja .ja .nein true .laufend = some .offen := by decide +kernel
example : zuEntziehenAm false ⟨2024, 12, 31⟩ .ja .ja .ja .ja .ja false .laufend = none := by decide +kernel

example : einsichtAm ⟨2024, 12, 31⟩ ⟨true, false, .nein, true, false⟩ = none := by decide +kernel
example : einsichtAm ⟨2025, 1, 1⟩ ⟨true, false, .nein, true, false⟩ = some .nein := by decide +kernel
example : vertragGenuegtAm ⟨2024, 12, 31⟩ ⟨100000000, none, false⟩ = none := by decide +kernel

end AustrianLawLean.PsychThG.Pflichten
