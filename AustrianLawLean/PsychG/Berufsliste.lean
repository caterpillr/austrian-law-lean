import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.PsychG.Ausbildung

/-!
# Berufsberechtigung, Berufsliste, Ruhen, Entziehung und Berufsbezeichnung (§§ 16 bis 21b, 25 bis 31 PlG 2013)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. BGBl. I Nr. 182/2013 (PlG 2013), Gesetzesnummer 20008552.
Dokumentnummern: § 16 `NOR40261869`, § 18 `NOR40261870`, § 19 `NOR40155205`, § 20 `NOR40261871`, § 21
`NOR40261872`, § 21a `NOR40261893`, § 21b `NOR40261894`, § 25 `NOR40261873`, § 27 `NOR40261874`, § 28
`NOR40155214`, § 29 `NOR40261875`, § 30 `NOR40261876`, § 30a `NOR40261895`, § 30b `NOR40261896`, § 31 `NOR40261877`,
§ 49a `NOR40261898`.
Historisch: § 21 bis 31. 12. 2024 `NOR40179778`.

## Geltungsbeginn

Die Module rechnen die Fassung des BGBl. I Nr. 49/2024, in Kraft seit 1. 1. 2025 (§ 50 Abs 9); für frühere Tage
ist das Ergebnis `offen`. Bei der Entstehung der Berechtigung galt bis 31. 12. 2024 eine andere Fassung (Erlöschen
statt Entziehung und Ruhen, § 21 alt). Verfahren, die beim Bundesminister anhängig waren, führt dieser weiter
(§ 49a, nicht modelliert).

## Wortlaut (Auszug)

* **§ 18 Abs 3 Satz 2:** „Das ärztliche Zeugnis darf im Zeitpunkt des Antrags zur Eintragung nicht älter als drei
  Monate sein.“
* **§ 19 Abs 1 Satz 1:** „Wer die Voraussetzungen für die Eintragung in die Berufsliste gemäß § 16 Abs. 1 erfüllt,
  ist vom Bundesminister (von der Bundesministerin) für Gesundheit in die Berufsliste als Gesundheitspsychologin
  oder als Gesundheitspsychologe einzutragen.“
* **§ 19 Abs 3 (Auszug):** „Wird die Berufsausübung nach einer länger als fünf Jahre dauernden Unterbrechung wieder
  oder erstmals aufgenommen, sind Nachweise über den innerhalb des letzten Jahres vor Aufnahme der Berufsausübung
  erfolgreich absolvierten Besuch von insgesamt zumindest 60 Ausbildungseinheiten“
* **§ 20 Abs 2 Z 1:** „deren Berufsberechtigung gemäß § 21 Abs. 1 Z 3 erloschen ist oder“
* **§ 21b Abs 11 Satz 1:** „Im Falle der Entziehung der gesundheitspsychologischen Berufsberechtigung mangels
  Vertrauenswürdigkeit ist eine Wiedereintragung in die Liste der Gesundheitspsychologinnen und
  Gesundheitspsychologen frühestens nach Ablauf von fünf Jahren nach rechtkräftiger Entziehung der
  Berufsberechtigung möglich.“
* **§ 31 Abs 1 (Auszug):** „haben dem Bundesministerium für Gesundheit binnen einem Monat jede Änderung der
  eingetragenen Daten“

Die §§ 25 bis 30b wiederholen die §§ 16 bis 21b für die Klinische Psychologie mit denselben Zahlen; die Funktionen
hier sind vom Fach unabhängig.

## Rechtsprechung

* VwGH 23. 4. 2024, Ra 2023/11/0042, `ECLI:AT:VWGH:2024:RA2023110042.L01`: »Aus dieser Rechtsprechung ist
  hervorzuheben, dass Vertrauensunwürdigkeit nicht nur durch strafbare Handlungen, sondern auch durch (sonstige)
  Berufspflichtverletzungen begründet werden kann.« Die Vertrauenswürdigkeit ist im Modell eine Wertung: Sie wird
  nicht aus einer Verurteilung abgelesen.
* VwGH 23. 4. 2024, Ra 2023/11/0042, `ECLI:AT:VWGH:2024:RA2023110042.L02`: »dass ein unmittelbarer Zusammenhang
  zwischen einem Fehlverhalten und der beruflichen Tätigkeit des Betreffenden nicht bestehen muss«.
* VwGH 25. 2. 2026, Ra 2024/11/0199, `ECLI:AT:VWGH:2026:RA2024110199.L01`: bestätigt die Übertragung der
  Rechtsprechung zur Vertrauenswürdigkeit auf § 16 Abs 1 Z 4 PlG (Ra 2023/11/0042).
* LVwG Wien 15. 11. 2021, `ECLI:AT:LVWGWI:2021:VGW.101.060.9672.2021` (kein Höchstgericht): Fehlt eine
  Voraussetzung des § 25 Abs 1, ist die Eintragung mit Bescheid zu versagen, nicht zurückzuweisen.

## Befunde

* **Wörtlich gelesen verlangt die Eintragung die Eintragung (`woertlich_niemand_neu`):** §§ 19 und 28 Abs 1 nennen alle Ziffern der
  §§ 16 und 25 Abs 1, auch die Eintragung selbst; das Modell liest den Anspruch auf die Z 1 bis 6.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* §§ 19 und 28 Abs 1 verlangen für die Eintragung die Voraussetzungen „gemäß § 16 Abs. 1“ (§ 25 Abs 1), dessen Z 7
  selbst die Eintragung ist. Wörtlich gelesen könnte niemand neu eingetragen werden
  (`woertlich_niemand_neu`); §§ 18 und 27 Abs 1 verlangen Nachweise nur für Z 1 bis 6. Das Modell liest §§ 19, 28
  so.
* §§ 20 und 29 Abs 2 Z 1 verweisen auf „§ 21 Abs. 1 Z 3“ (§ 30 Abs 1 Z 3), den Verzicht. Seit 1. 1. 2025 regelt § 21
  Abs 1 die Beendigung der Berufstätigkeit und hat keine Ziffern; der Verzicht steht in § 21a (§ 30a) und führt zum
  Ruhen. In der Fassung bis 31. 12. 2024 (`NOR40179778`) war § 21 Abs 1 Z 3 der Verzicht. Ob eine Person mit
  ruhender Berechtigung oder nach Beendigung der Berufstätigkeit die Bezeichnung privat mit Zusatz führen darf, ist im
  Modell `offen`.

## Nicht modelliert

* Inhalt der Berufsliste, Öffentlichkeit und Aufbewahrung der Daten (§§ 17, 26), das Verfahren der Entziehung mit
  seinen Maßnahmen (§ 21b Abs 4 bis 10, § 30b Abs 4 bis 10), Streichung wegen Beendigung oder Tod (§§ 21, 30),
  die Übergangsregel zu den Spezialisierungen (§ 48 Abs 6). Die Anerkennung aus dem Ausland (§§ 12a bis 12j) steht in
  `PsychG.Anerkennung` und `PsychG.Dienstleistung`.
* Die inhaltlichen Anforderungen an Arbeitsort (§§ 18, 27 Abs 2) und Zeugnisse; die Sprachnachweise der §§ 18, 27
  Abs 4a sind eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 16, 18 bis 21b, 25, 27 bis 31 Psychologengesetz 2013 | `woertlich_niemand_neu`, `nichtAusuebung_ohne_versicherung`, `wiedereintragung_fortbildung`, `sperre_fuenf_jahre_plg`

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.PsychG.Berufsliste

/-- Tag des Inkrafttretens der Fassung BGBl. I Nr. 49/2024 (§ 50 Abs 9). -/
def inkraft2025 : Datum := ⟨2025, 1, 1⟩

/-- § 16 Abs 1 Z 1 bis 7 und Abs 2 (§ 25 für die Klinische Psychologie). -/
structure Person where
  /-- Z 1: darf den Titel Psychologin oder Psychologe führen. -/
  darfTitel : Wertung
  /-- Z 2: fachliche Kompetenz nachgewiesen (Abschlusszertifikat). -/
  kompetenzNachweis : Bool
  /-- Z 3: handlungsfähig in allen Belangen der Berufsausübung. -/
  handlungsfaehig : Wertung := .offen
  /-- Z 4 lit a: gesundheitliche Eignung. -/
  eignung : Wertung := .offen
  /-- Z 4 lit b: Vertrauenswürdigkeit (Wertung; auch ohne Straftat zu verneinen, VwGH Ra 2023/11/0042). -/
  vertrauenswuerdig : Wertung := .offen
  /-- Z 4 lit c: erforderliche Deutschkenntnisse nachgewiesen. -/
  deutsch : Bool
  /-- Z 5: Berufshaftpflichtversicherung nach § 39 abgeschlossen. -/
  versicherung : Bool
  /-- Z 6: Arbeitsort bekanntgegeben. -/
  arbeitsort : Bool
  /-- Z 7: in der Liste eingetragen. -/
  eingetragen : Bool
  /-- Der Beruf wird in Österreich ausgeübt (Abs 2: sonst entfallen Arbeitsort und Versicherungsnachweis). -/
  uebtInOesterreichAus : Bool

/-- §§ 16, 25 Abs 1 Z 1 bis 4: die persönlichen Voraussetzungen. -/
def persoenlich (p : Person) : Wertung :=
  Wertung.und p.darfTitel (Wertung.und (Wertung.ofBool (p.kompetenzNachweis && p.deutsch))
    (Wertung.und p.handlungsfaehig (Wertung.und p.eignung p.vertrauenswuerdig)))

/-- §§ 16, 25 Abs 1 Z 5 und 6 mit Abs 2: Versicherung und Arbeitsort, außer der Beruf wird in Österreich nicht
ausgeübt. -/
def praxisangaben (p : Person) : Bool :=
  !p.uebtInOesterreichAus || (p.versicherung && p.arbeitsort)

/-- §§ 19, 28 Abs 1 (Lesart Z 1 bis 6): Anspruch auf Eintragung. Nicht mitgeprüft sind die Nachweise bei
Wiedereintragung (Abs 2, `rueckkehrNachweise`) und die Sperre (`sperreAbgelaufen`). -/
def eintragungsfaehig (stichtag : Datum) (p : Person) : Wertung :=
  if Datum.lt stichtag inkraft2025 then .offen
  else Wertung.und (persoenlich p) (Wertung.ofBool (praxisangaben p))

/-- §§ 16, 25 Abs 1: zur selbständigen Berufsausübung berechtigt (alle sieben Ziffern, mit der Ausnahme des Abs 2). -/
def berechtigtSelbstaendig (stichtag : Datum) (p : Person) : Wertung :=
  if Datum.lt stichtag inkraft2025 then .offen
  else Wertung.und (persoenlich p) (Wertung.ofBool (praxisangaben p && p.eingetragen))

/-- Verlangte man für die Eintragung alle Ziffern einschließlich Z 7, wäre keine noch nicht eingetragene Person
berechtigt: Die wörtliche Lesung der §§ 19 und 28 Abs 1 läuft im Kreis. -/
theorem woertlich_niemand_neu (s : Datum) (p : Person) (hs : Datum.lt s inkraft2025 = false)
    (h : p.eingetragen = false) : berechtigtSelbstaendig s p = .nein := by
  unfold berechtigtSelbstaendig
  rw [hs, h]
  cases hp : persoenlich p <;> simp [Wertung.und, Wertung.ofBool]

/-- Wer den Beruf in Österreich nicht ausübt, braucht für die Eintragung weder Versicherung noch Arbeitsort. -/
theorem nichtAusuebung_ohne_versicherung (s : Datum) (p : Person) (h : p.uebtInOesterreichAus = false) (v a : Bool) :
    eintragungsfaehig s { p with versicherung := v, arbeitsort := a } = eintragungsfaehig s p := by
  simp [eintragungsfaehig, persoenlich, praxisangaben, h]

/-- Eine Person, die alles nachgewiesen hat und noch nicht eingetragen ist. -/
def musterNeu : Person :=
  { darfTitel := .ja, kompetenzNachweis := true, handlungsfaehig := .ja, eignung := .ja, vertrauenswuerdig := .ja,
    deutsch := true, versicherung := true, arbeitsort := true, eingetragen := false, uebtInOesterreichAus := true }

/-- Sie hat Anspruch auf Eintragung, ist aber noch nicht berechtigt; ohne Versicherung kein Anspruch; vor 2025
`offen`; mit offener Vertrauenswürdigkeit `offen`. -/
example :
    eintragungsfaehig ⟨2026, 3, 1⟩ musterNeu = .ja ∧
    berechtigtSelbstaendig ⟨2026, 3, 1⟩ musterNeu = .nein ∧
    berechtigtSelbstaendig ⟨2026, 3, 1⟩ { musterNeu with eingetragen := true } = .ja ∧
    eintragungsfaehig ⟨2026, 3, 1⟩ { musterNeu with versicherung := false } = .nein ∧
    eintragungsfaehig ⟨2026, 3, 1⟩ { musterNeu with vertrauenswuerdig := .offen } = .offen ∧
    eintragungsfaehig ⟨2024, 12, 31⟩ musterNeu = .offen := by decide

/-- §§ 18, 27 Abs 3 und 4: Ein ärztliches Zeugnis oder ein Vertrauenswürdigkeitsnachweis darf beim Antrag nicht
älter als drei Monate sein. Fällt der rechnerisch letzte Tag auf ein Wochenende oder einen Feiertag, ist ein Antrag
am nächsten Werktag `offen` (ob § 33 Abs 2 AVG ein Höchstalter verschiebt, sagt der Text nicht). `offen` auch, wenn der
Nachweis erst nach dem Antrag ausgestellt ist. -/
def nachweisFrischGenug (stichtag ausgestellt antrag : Datum) : Wertung :=
  if Datum.lt stichtag inkraft2025 || Datum.lt antrag ausgestellt then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (ausgestellt.plusMonate 3) antrag

/-- Ausgestellt am 10. 3. 2026: am 10. 6. 2026 (Mittwoch) frisch, am 11. nicht. Ausgestellt am 6. 3. 2026: der
6. 6. ist ein Samstag, der Montag danach `offen`, der Dienstag zu spät. -/
example :
    nachweisFrischGenug ⟨2026, 6, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = .ja ∧
    nachweisFrischGenug ⟨2026, 6, 11⟩ ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = .nein ∧
    nachweisFrischGenug ⟨2026, 6, 6⟩ ⟨2026, 3, 6⟩ ⟨2026, 6, 6⟩ = .ja ∧
    nachweisFrischGenug ⟨2026, 6, 8⟩ ⟨2026, 3, 6⟩ ⟨2026, 6, 8⟩ = .offen ∧
    nachweisFrischGenug ⟨2026, 6, 9⟩ ⟨2026, 3, 6⟩ ⟨2026, 6, 9⟩ = .nein ∧
    nachweisFrischGenug ⟨2026, 6, 10⟩ ⟨2026, 3, 11⟩ ⟨2026, 3, 10⟩ = .offen ∧
    nachweisFrischGenug ⟨2026, 6, 10⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja := by decide +kernel

/-- §§ 19, 28 Abs 2 und 3: Fortbildung bei Wiedereintragung oder nach langer Unterbrechung. -/
structure Rueckkehr where
  /-- Es ist ein Antrag auf Wiedereintragung (nach Streichung). -/
  wiedereintragung : Bool
  /-- Seit der Austragung ist zumindest ein Jahr verstrichen. -/
  austragungEinJahr : Bool
  /-- Die Unterbrechung hat länger als fünf Jahre gedauert. -/
  unterbrechungUeberFuenfJahre : Bool
  /-- Fortbildungseinheiten im letzten Jahr. -/
  fortbildung : Nat
  /-- Ausbildungseinheiten nach §§ 14 bzw. 23 Abs 3 im letzten Jahr. -/
  ausbildungseinheiten : Nat

/-- § 19 Abs 2 (§ 28 Abs 2): 30 Fortbildungseinheiten; § 19 Abs 3 (§ 28 Abs 3): 60 Ausbildungseinheiten. Beide
Pflichten stehen nebeneinander (Lesart: Ausbildungseinheiten ersetzen die Fortbildungseinheiten nicht). -/
def rueckkehrNachweise (r : Rueckkehr) : Bool :=
  (!(r.wiedereintragung && r.austragungEinJahr) || decide (30 ≤ r.fortbildung)) &&
  (!r.unterbrechungUeberFuenfJahre || decide (60 ≤ r.ausbildungseinheiten))

/-- Grenzen 30 und 60: 29 und 59 reichen nicht; ohne ein Jahr Austragung sind keine 30 nötig. -/
theorem wiedereintragung_fortbildung :
    rueckkehrNachweise ⟨true, true, false, 30, 0⟩ = true ∧ rueckkehrNachweise ⟨true, true, false, 29, 0⟩ = false ∧
    rueckkehrNachweise ⟨true, false, false, 0, 0⟩ = true ∧ rueckkehrNachweise ⟨false, false, true, 0, 60⟩ = true ∧
    rueckkehrNachweise ⟨false, false, true, 0, 59⟩ = false ∧ rueckkehrNachweise ⟨true, true, true, 30, 60⟩ = true ∧
    rueckkehrNachweise ⟨true, true, true, 0, 60⟩ = false := by decide

/-- § 21b Abs 1, 4 und 8 (§ 30b): Entzug. Fehlt Titel, Kompetenz, Deutsch, Handlungsfähigkeit oder (bei Ausübung in
Österreich) die Versicherung, ist zu entziehen. Sind nur die gesundheitliche Eignung oder die Vertrauenswürdigkeit
beeinträchtigt, wird zuerst geprüft, ob Maßnahmen nach Abs 6 sie erhalten oder wiederherstellen (Abs 4); entzogen wird,
wenn das nicht gelingt (Abs 8, Wertung `massnahmenErfolglos`). Der Arbeitsort (Z 6) und die Eintragung (Z 7)
gehören nicht dazu. -/
def zuEntziehen (stichtag : Datum) (p : Person) (massnahmenErfolglos : Wertung) : Wertung :=
  if Datum.lt stichtag inkraft2025 then .offen
  else
    let uebrige := Wertung.und p.darfTitel (Wertung.und p.handlungsfaehig
      (Wertung.ofBool (p.kompetenzNachweis && p.deutsch && (!p.uebtInOesterreichAus || p.versicherung))))
    let eignungVertrauen := Wertung.und p.eignung p.vertrauenswuerdig
    Wertung.oder (Wertung.nicht uebrige) (Wertung.und (Wertung.nicht eignungVertrauen) massnahmenErfolglos)

/-- Ein fehlender Arbeitsort führt nie zum Entzug. -/
theorem arbeitsort_kein_entzug_plg (s : Datum) (p : Person) (a : Bool) (m : Wertung) :
    zuEntziehen s { p with arbeitsort := a } m = zuEntziehen s p m := rfl

/-- Fehlende Versicherung bei Ausübung führt zum Entzug, bei Nichtausübung nicht; fehlende Vertrauenswürdigkeit
erst, wenn Maßnahmen erfolglos sind. -/
example :
    zuEntziehen ⟨2026, 1, 1⟩ { musterNeu with versicherung := false } .offen = .ja ∧
    zuEntziehen ⟨2026, 1, 1⟩ { musterNeu with versicherung := false, uebtInOesterreichAus := false } .offen = .nein ∧
    zuEntziehen ⟨2026, 1, 1⟩ { musterNeu with vertrauenswuerdig := .nein } .offen = .offen ∧
    zuEntziehen ⟨2026, 1, 1⟩ { musterNeu with vertrauenswuerdig := .nein } .ja = .ja ∧
    zuEntziehen ⟨2026, 1, 1⟩ { musterNeu with vertrauenswuerdig := .nein } .nein = .nein := by
  decide

/-- §§ 21b, 30b Abs 11 (bis 31. 12. 2024 § 21 Abs 8 alt): Wiedereintragung nach Entzug mangels
Vertrauenswürdigkeit frühestens fünf Jahre nach rechtskräftiger Entziehung (nach § 21 Abs 8 alt: nach der Streichung,
deren Tag dann einzugeben ist). Das ist nur die Zeitschranke; der
Nachweis der Aufarbeitung kommt dazu. § 21b Abs 11 nennt die Wiedereintragung; das Modell stellt auf den Tag des
Antrags ab und sagt damit nichts über eine spätere Entscheidung über einen verfrühten Antrag. Für Anträge vor dem 1. 1. 2025 `offen`. -/
def sperreAbgelaufen (rechtskraft antrag : Datum) : Wertung :=
  if Datum.lt antrag inkraft2025 then .offen
  else Wertung.ofBool (Datum.lt (rechtskraft.plusJahre 5) antrag)

/-- Rechtskraft am 30. 4. 2025: Die fünf Jahre laufen am 30. 4. 2030 ab, „nach Ablauf“ ist also frühestens der
1. 5. 2030. -/
theorem sperre_fuenf_jahre_plg :
    sperreAbgelaufen ⟨2025, 4, 30⟩ ⟨2030, 4, 30⟩ = .nein ∧ sperreAbgelaufen ⟨2025, 4, 30⟩ ⟨2030, 5, 1⟩ = .ja := by
  decide

/-- §§ 21a, 30a Abs 1 bis 3: Ruhen durch Verzicht (wirksam mit Eintreffen der Anzeige) oder durch eine Maßnahme nach
§§ 21b, 30b Abs 6 Z 11 oder 12. -/
structure Ruhensstand where
  /-- Tag des Eintreffens der Verzichtsanzeige. -/
  verzichtEingetroffen : Option Datum
  /-- Tag, ab dem der Beruf wieder ausgeübt werden darf (Rücknahme abgegeben oder Verzicht abgelaufen). -/
  verzichtEnde : Option Datum
  /-- Eine Maßnahme nach Abs 6 Z 11 oder 12 gilt an dem Tag. -/
  massnahme : Bool

/-- §§ 21a, 30a: Die Berechtigung ruht am Tag `t`. Ein vor dem 1. 1. 2025 eingetroffener Verzicht ist `offen`: Er
führte damals zum Erlöschen (§ 21 Abs 1 Z 3 alt), nicht zum Ruhen. Eine geltende Maßnahme führt jedenfalls zum
Ruhen. -/
def ruht (t : Datum) (r : Ruhensstand) : Wertung :=
  if Datum.lt t inkraft2025 then .offen
  else if r.massnahme then .ja
  else if (match r.verzichtEingetroffen with | some a => Datum.lt a inkraft2025 | none => false) then .offen
  else
    let verzicht : Bool :=
      match r.verzichtEingetroffen with
      | none => false
      | some a =>
        Datum.le a t && (match r.verzichtEnde with | none => true | some e => Datum.lt t e)
    Wertung.ofBool verzicht

/-- Verzicht eingetroffen am 1. 3., zurückgenommen am 1. 9.: ruht vom 1. 3. bis 31. 8. -/
example :
    ruht ⟨2026, 2, 28⟩ ⟨some ⟨2026, 3, 1⟩, some ⟨2026, 9, 1⟩, false⟩ = .nein ∧
    ruht ⟨2026, 3, 1⟩ ⟨some ⟨2026, 3, 1⟩, some ⟨2026, 9, 1⟩, false⟩ = .ja ∧
    ruht ⟨2026, 8, 31⟩ ⟨some ⟨2026, 3, 1⟩, some ⟨2026, 9, 1⟩, false⟩ = .ja ∧
    ruht ⟨2026, 9, 1⟩ ⟨some ⟨2026, 3, 1⟩, some ⟨2026, 9, 1⟩, false⟩ = .nein ∧
    ruht ⟨2026, 9, 1⟩ ⟨none, none, true⟩ = .ja ∧
    ruht ⟨2026, 9, 1⟩ ⟨some ⟨2020, 3, 1⟩, none, true⟩ = .ja := by decide

/-- Zur selbständigen Ausübung am Tag `t`: die Voraussetzungen der §§ 16, 25 Abs 1 und kein Ruhen (§§ 21a, 30a).
Eine frühere Entziehung ist hier nicht geprüft; für die Wiedereintragung siehe `sperreAbgelaufen`. -/
def darfAusueben (t : Datum) (p : Person) (r : Ruhensstand) : Wertung :=
  Wertung.und (berechtigtSelbstaendig t p) (Wertung.nicht (ruht t r))

/-- Eingetragen und alles erfüllt: ja; bei ruhender Berechtigung nein. -/
example :
    darfAusueben ⟨2026, 3, 1⟩ { musterNeu with eingetragen := true } ⟨none, none, false⟩ = .ja ∧
    darfAusueben ⟨2026, 3, 1⟩ { musterNeu with eingetragen := true } ⟨some ⟨2026, 2, 1⟩, none, false⟩ = .nein := by
  decide

/-- §§ 31 Abs 1: meldepflichtige Änderungen; eine Unterbrechung nur, wenn sie voraussichtlich mehr als drei Monate
dauert (Z 4). -/
inductive Aenderung where
  | name
  | arbeitsort
  | zustelladresse
  | unterbrechung (beginn voraussichtlichesEnde : Datum)
  | wiederaufnahme
  | beendigung
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Z 4: Die Meldepflicht entsteht. Die Aufzählung ist mit ‚insbesondere‘ offen; die hier genannten sind
jedenfalls zu melden. `voraussichtlichesEnde` ist der Tag der geplanten Wiederaufnahme (erster Tag nach der
Unterbrechung). -/
def meldepflichtig : Aenderung → Bool
  | .unterbrechung b e => Datum.lt (b.plusMonate 3) e
  | _ => true

/-- Genau drei Monate Unterbrechung sind nicht zu melden, ein Tag mehr schon. -/
example : meldepflichtig (.unterbrechung ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩) = false ∧
    meldepflichtig (.unterbrechung ⟨2026, 1, 10⟩ ⟨2026, 4, 11⟩) = true ∧ meldepflichtig .name = true := by decide

/-- § 31 Abs 1: Die Meldung ist binnen einem Monat (materielle Frist oder Verfahrensfrist: beide Regeln
gerechnet). Für Änderungen vor dem 1. 1. 2025 `offen`. -/
def meldungRechtzeitig (aenderung meldung : Datum) : Wertung :=
  if Datum.lt aenderung inkraft2025 then .offen
  else Fristende.rechtzeitigAvgOderArt5 (aenderung.plusMonate 1) meldung

/-- Änderung am 10. 3. 2026: bis 10. 4. rechtzeitig, am 13. 4. (Montag) nicht. -/
example :
    meldungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .ja ∧
    meldungRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 13⟩ = .nein := by decide +kernel

/-- §§ 20, 29: Lage für die Berufsbezeichnung. -/
structure Titellage where
  /-- In die Liste eingetragen und zur selbständigen Ausübung berechtigt. -/
  eingetragenUndBerechtigt : Bool
  /-- Berechtigung ruht wegen Verzichts (§§ 21a, 30a), oder die Berufstätigkeit ist seit 2025 beendet (§§ 21, 30 Abs 1);
  für beide Fälle ist offen, wohin der Verweis der §§ 20, 29 Abs 2 Z 1 heute führt. -/
  verzichtet : Bool
  /-- Berechtigung ist bis 31. 12. 2024 durch Verzicht erloschen (§ 21 Abs 1 Z 3 alt, § 30 Abs 1 Z 3 alt). -/
  altverzicht : Bool
  /-- Eingetragen, übt aber nach §§ 16, 25 Abs 2 in Österreich nicht aus. -/
  uebtNichtInOesterreichAus : Bool
  /-- Führung im privaten Bereich ohne Bezug zu einer Berufsausübung. -/
  privat : Bool
  /-- Mit Zusatz als Hinweis auf die Nichtausübung. -/
  mitZusatz : Bool

/-- §§ 20, 29 Abs 1 bis 3: darf die Bezeichnung führen. Wer bis 2024 durch Verzicht die Berechtigung verlor, ist vom
Wortlaut der Z 1 erfasst (privat, mit Zusatz). Beim Ruhen durch Verzicht und bei der Beendigung der Berufstätigkeit
seit 2025 geht der Verweis ins Leere: `offen`. Wer eingetragen ist, in Österreich nicht ausübt und die Bezeichnung nicht privat mit Zusatz führt: `offen`
(Abs 2 sagt nur, was er jedenfalls darf). Für Tage vor 2025 `offen`. -/
def darfBezeichnung (stichtag : Datum) (l : Titellage) : Wertung :=
  if Datum.lt stichtag inkraft2025 then .offen
  else if l.eingetragenUndBerechtigt && !l.verzichtet && !l.uebtNichtInOesterreichAus then .ja
  else if l.privat && l.mitZusatz then
    (if l.uebtNichtInOesterreichAus || l.altverzicht then .ja else if l.verzichtet then .offen else .nein)
  else if l.uebtNichtInOesterreichAus && !l.verzichtet then .offen
  else .nein

/-- Nichtausübung in Österreich: privat mit Zusatz ja, ohne Zusatz offen; Verzicht seit 2025 offen, Verzicht bis
2024 ja. -/
example :
    darfBezeichnung ⟨2026, 1, 1⟩ ⟨false, false, false, true, true, true⟩ = .ja ∧
    darfBezeichnung ⟨2026, 1, 1⟩ ⟨false, false, false, true, true, false⟩ = .offen ∧
    darfBezeichnung ⟨2026, 1, 1⟩ ⟨false, true, false, false, true, true⟩ = .offen ∧
    darfBezeichnung ⟨2026, 1, 1⟩ ⟨false, false, true, false, true, true⟩ = .ja ∧
    darfBezeichnung ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, false⟩ = .ja ∧
    darfBezeichnung ⟨2026, 1, 1⟩ ⟨false, false, false, false, true, true⟩ = .nein := by decide

/-- §§ 20, 29 Abs 5: höchstens vier Hinweise auf Spezialisierungen in Klammern. Die Kenntnisse müssen nach der
Berufsberechtigung erworben sein, ‚insbesondere‘ durch mehrjährige Tätigkeit und ein Curriculum von mindestens
120 Einheiten; die Methode braucht ein Mindestmaß an Rationalität und das Wissen des Psychologiestudiums. Weil
‚insbesondere‘ andere Wege nicht ausschließt, ist ein kürzeres Curriculum `offen` (fehlen die Kenntnisse: `nein`), ebenso der Altfall des § 48 Abs 6
(am 1. 7. 2014 eingetragen, eigene Voraussetzungen, nicht modelliert). -/
def spezialisierungenZulaessig (anzahl : Nat) (kenntnisseNachBerechtigung methodeGeeignet : Wertung)
    (curriculumEinheiten : List Nat) (altfall : Bool) : Wertung :=
  if decide (4 < anzahl) then .nein
  else if anzahl == 0 then .ja
  else
    let weg : Wertung :=
      if altfall then .offen
      else if curriculumEinheiten.length != anzahl || curriculumEinheiten.any (fun e => decide (e < 120))
      then Wertung.und kenntnisseNachBerechtigung .offen else kenntnisseNachBerechtigung
    Wertung.und weg methodeGeeignet

/-- Vier Hinweise gehen, fünf nicht; unter 120 Einheiten und im Altfall ist es offen. -/
example :
    spezialisierungenZulaessig 4 .ja .ja [120, 120, 130, 200] false = .ja ∧
    spezialisierungenZulaessig 5 .ja .ja [120, 120, 120, 120, 120] false = .nein ∧
    spezialisierungenZulaessig 1 .ja .ja [119] false = .offen ∧
    spezialisierungenZulaessig 1 .nein .ja [119] false = .nein ∧
    spezialisierungenZulaessig 1 .ja .ja [] true = .offen ∧
    spezialisierungenZulaessig 1 .ja .nein [120] false = .nein := by decide

end AustrianLawLean.PsychG.Berufsliste
