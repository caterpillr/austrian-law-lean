import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Probe, Kündigung, Kündigungsfrist, Austritt, Enden

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer 10000420, Abruf vom 24. Dezember 2026 (Fassung vom 2026-12-24).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Dokumentnummern in Klammern.

Zitate:
* **§ 4 Abs 2** (`LOO40024128`): „Das Dienstverhältnis wird für die Dauer eines Monats auf Probe eingegangen, wenn nicht ein Absehen
  von der Probezeit schriftlich vereinbart wird. Im Fall der Verlängerung des Dienstverhältnisses für dieselbe Verwendung ist die
  Vereinbarung einer weiteren Probezeit unzulässig.“
* **§ 51 Abs 2** (`LOO40022570`): „Ein Dienstverhältnis auf Probe kann von jedem Vertragsteil jederzeit aufgelöst werden.“
* **§ 51 Abs 3** (`LOO40022570`), Sätze 1 und 3: „Eine entgegen § 53 ausgesprochene Kündigung ist rechtsunwirksam. […] Bis zur Feststellung
  der Rechtsunwirksamkeit durch das Gericht ist die ausgesprochene Kündigung oder Entlassung jedenfalls rechtswirksam.“
* **§ 51 Abs 5** (`LOO40022570`), Satz 1: „Das Dienstverhältnis der oder des Vertragsbediensteten endet mit Vollendung ihres oder seines
  780. Lebensmonats, es sei denn, dass spätestens sechs Monate vor diesem Zeitpunkt eine Fortsetzung aus wichtigem dienstlichem Interesse
  auf eine bestimmte, zwölf Monate nicht übersteigende Zeit vereinbart wurde.“
* **§ 53 Abs 1** (`LOO40022571`): „Der Dienstgeber kann ein auf unbestimmte Zeit abgeschlossenes Dienstverhältnis, das ununterbrochen ein
  Jahr gedauert hat, nur schriftlich und mit Angabe des Grundes kündigen.“ (Satz 2: die elektronische Kündigung mit Amtssignatur erfüllt
  das Schriftlichkeitsgebot.)
* **§ 53 Abs 2** (`LOO40022571`), Eingang: „Ein Grund, der den Dienstgeber nach Ablauf der im Abs. 1 genannten Frist zur Kündigung berechtigt,
  liegt insbesondere vor, wenn […]“ (Ziffern 1 bis 8; die Aufzählung ist nicht erschöpfend).
* **§ 54 Abs 1** (`LOO40015981`): „Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6
  Monaten 1 Woche, 6 Monaten 2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate. Die
  Kündigungsfrist endet, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Woche, wenn sie nach Monaten bemessen ist, mit dem Ablauf
  eines Kalendermonats.“
* **§ 55 Abs 2** (`LOO40015982`), Eingang: „Ein wichtiger Grund, der den Dienstgeber zur vorzeitigen Auflösung des Dienstverhältnisses
  (Entlassung) berechtigt, liegt insbesondere vor, wenn […]“ (Ziffern 1 bis 6).
* **§ 55 Abs 5** (`LOO40015982`): „Ein wichtiger Grund, der den Vertragsbediensteten zur vorzeitigen Auflösung des Dienstverhältnisses
  (Austritt) berechtigt, liegt insbesondere vor, wenn der Vertragsbedienstete zur Dienstleistung unfähig wird oder die Dienstleistung ohne
  Schaden für seine Gesundheit nicht mehr fortsetzen kann.“

Gelesen, nicht im Wortlaut zitiert: § 53 Abs 4 (befristete Dienstverhältnisse: Kündigungsgründe können vereinbart werden, dann auch
ohne Angabe von Gründen kündigen), § 55 Abs 3 und 4 (strafgerichtliches Urteil, Staatsbürgerschaft), § 25a Abs 9 (Teilzeit und
Kündigungsschutz für Eltern, verweist auf das MSchG), § 55 Abs 1 (Entlassung bei bestimmter Zeit).

## Geltungsbeginn

Die Fassungen (RIS-Angaben „ab“ in der Liste der Bestimmungen, Abruf 24. 12. 2026): § 4 seit 1. 8. 2022, § 51 und § 53 seit 1. 8. 2021,
§ 54 und § 55 seit 1. 1. 2015, § 59 seit 1. 10. 2024. Verglichen wurde § 53 Abs 1 bis 3 mit der Fassung vom 1. 1. 2021: gleich. Abs 4
ist später hinzugekommen (Anmerkung LGBl. Nr. 76/2021) und hier nicht modelliert. § 51, § 54 und § 55 sind nicht mit früheren Fassungen
verglichen; für Fälle davor sagt das Modell nichts (`kuendigungsErgebnisAm` und `endetOhneFortsetzung` liefern `none`).

## Lesarten

* **Probe.** § 4 Abs 2 gibt die Probezeit als einen Monat an („für die Dauer eines Monats“). Ob ein Tag noch in der Probe liegt, rechnet das
  Modell nicht; die Eingabe `aufProbe` ist Pflicht.
* **Schutzfrist.** § 53 Abs 1 nennt nur ein Jahr (keine Verlängerung auf zwei Jahre wie im NÖ Gesetz). Die Schutzfrist ist ein Jahr.
* **Befristung.** § 53 Abs 1 gilt für Dienstverhältnisse „auf unbestimmte Zeit“; § 53 Abs 4 regelt befristete nur bei vereinbarten
  Gründen. Ist das Dienstverhältnis befristet, gibt das Modell `offen`, vor allen anderen Prüfungen (§ 51 Abs 1 Z 7 bleibt ungeprüft).
* **Wirksamkeit bis zur Feststellung (§ 51 Abs 3).** Eine Kündigung ohne Schriftform, ohne Grundangabe oder ohne Grund ist nach dem Wortlaut
  rechtsunwirksam, aber bis zur gerichtlichen Feststellung wirksam. Das Modell nennt das Ergebnis `wirksamBisFeststellung`, nicht `unwirksam`.
  Ob eine Kündigung ohne Grund in diesem Sinn „entgegen § 53“ ausgesprochen ist, folgt aus § 53 Abs 1 und 2 (Lesart).
* **Grund.** Die Ziffern 1 bis 8 sind Beispiele („insbesondere“); ob ein sonst nicht genannter Umstand ein Grund ist, ist eine Wertung.
* **Zählweise.** Die Dauer ist eine Zahl voller Monate, wie im NÖ Modell (Lesart). Ein Monat ist mit Ablauf des
  Vortags des Monatstages vollendet (wie in `VBG.Beendigung`): Beginn am 15. Jänner, sechs Monate also ab dem 15. Juli; am
  14. Juli gilt noch die kürzere Frist. Gegenlesart: Der letzte Tag zählt schon mit.
* **Stichtag.** `kuendigungsErgebnisAm` nimmt den Tag des Ausspruchs als maßgeblich (Lesart).
* **Unverzüglichkeit der Kündigung.** `wirksam` setzt voraus, dass der Dienstgeber nicht unbegründet zugewartet hat; sonst kann das
  Kündigungsrecht verwirkt sein. Zum Vertragsbedienstetengesetz 1948 sagt der OGH (RS0028543): »Eine Kündigung nach dem VBG ist vom
  Arbeitgeber unverzüglich auszusprechen, nachdem ihm der Kündigungsgrund bekannt geworden ist.« Das OLG Linz wendet das auf eine Kündigung nach dem Oö. LVBG an (1. 7. 2026, 12 Ra 29/26k; tragend
  zum Kündigungsverzicht, ordentliche Revision nicht zugelassen). Bei Dauertatbeständen gilt das nur
  eingeschränkt. Das Modell prüft das nicht (kein Eingabefeld); ebenso wenig `VBG.Beendigung`.
* **Besonderer Kündigungsschutz** (Eingabe `besondererSchutz`): `ja` heißt, dass ein zusätzlicher Schutz greift. Dann gibt das Modell eine
  sonst wirksame Kündigung als `offen` aus, weil es dessen Voraussetzungen nicht prüft; ebenso bei `offen`. Die Gesetze stehen unter
  ‚Nicht modelliert‘.
* **Unter der Schutzfrist.** `VBG.Beendigung` antwortet vor einem Jahr `zulaessig` (kein Verbot, Form und Grund noch nicht erforderlich).
  Dieses Modell antwortet bei gleichem Wortlaut der Regel `nichtGeregelt`: Es prüft nur die Bindung an Form und Grund und sagt über andere
  Schranken nichts.

## Rechtsprechung

Abgefragt am 25. 12. 2026 in den Rechtssätzen (`ris.py judikatur`, Justiz und Vwgh) zu § 51, § 53 und § 55: ein Treffer. OGH 8 ObA 148/97s,
12. 6. 1997, RS0107824 (ECLI:AT:OGH0002:1997:RS0107824), zu § 53 Abs 2 Z 6: wiederholte Straftaten im außerdienstlichen Bereich erfüllen diesen
Kündigungsgrund. Die einzelnen Gründe sind hier nicht modelliert (`grundVorliegend` ist eine Eingabe). Zu § 51 und § 55 kein Treffer in den
Rechtssätzen. Abgefragt am 25. 12. 2026 in den Entscheidungstexten (Justiz, Suchworte ‚Oö. LVBG UND Kündigung‘): neun Treffer, gelesen
vor allem: OLG Linz 12 Ra 29/26k (befristetes Dienstverhältnis mit Kündigungsmöglichkeit; Kündigungsverzicht durch Zuwarten); OGH
9 ObA 87/16h (zur Angabe des Grundes genügt nach ständiger Rechtsprechung der Hinweis auf den Tatbestand oder die Gesetzesstelle); OGH
8 ObA 24/22w (Kündigungsgründe des § 53 Abs 2 Z 1 und 6) und OGH 9 ObA 99/13v (Rückversetzung in ein kündbares Dienstverhältnis). Die übrigen
Treffer betreffen andere Ansprüche. Offen bleibt die Wirkung des § 51 Abs 3 Satz 3 vor einer gerichtlichen Feststellung.

## Befunde

* **Probe und Kündigung sind verschieden geregelt.** In der Probe kann jeder Teil jederzeit auflösen (§ 51 Abs 2), das
  Modell gibt dort `wirksam` aus.
* **Rechtsunwirksam heißt nicht sofort unwirksam.** Fehlt die Schriftform, ist die Kündigung bis zur gerichtlichen Feststellung wirksam (`formfehler_bis_feststellung`).
  Das unterscheidet das Oberösterreichische Gesetz vom NÖ LVBG, wo § 60 Abs 4 „rechtsunwirksam“ ohne diesen Zusatz sagt.
* **Lebensmonate.** Das Dienstverhältnis endet mit dem 780. Lebensmonat: das Modell rechnet ihn aus dem Geburtsdatum (Monatsende nach
  `Datum.plusMonate`, Lesart), mit Grenzbeispielen am Tag vor und am Tag des Monats (`endet_780_lebensmonate`).
* **Die Staffel der Kündigungsfrist ist wie in Niederösterreich** (`ooe_frist_grenzen`, `ooe_frist_monoton`).

## Nicht modelliert

* § 53 Abs 2 Ziffern 1 bis 8 (Kündigungsgründe): nur der allgemeine Grund als Wertung.
* § 53 Abs 4 (befristete Dienstverhältnisse, vereinbarte Kündigungsgründe) und § 55 Abs 1 (befristete Dienstverhältnisse).
* Die Entlassung (§ 55 Abs 2) mit ihren Gründen. Ein Zeitpunkt für den Ausspruch ist dort nicht genannt; ihre Unwirksamkeit kann
  nur binnen einem Monat nach Beendigung gerichtlich geltend gemacht werden (§ 51 Abs 7).
* § 54 Abs 1 Satz 2: das Ende der Kündigungsfrist mit dem Ablauf einer Woche oder eines Kalendermonats wird nicht gerechnet.
* § 55 Abs 3 und 4 (strafgerichtliches Urteil, Verlust der Staatsbürgerschaft): Ereignisse mit eigener Feststellung.
* § 51 Abs 3 Satz 2 (Umdeutung einer unwirksamen Entlassung in eine Kündigung, wenn ein Kündigungsgrund vorliegt): eigene Verweisungsfrage.
* § 51 Abs 5 Satz 2 und 3 (wiederholte Verlängerungen bis zum 840. Lebensmonat) und § 51 Abs 6 und 7 (Ausschlussfristen für die gerichtliche Geltendmachung).
* § 54 Abs 1a (Karenzfall mit eigener Frist) und Abs 2 bis 4 (Freistellung zur Stellensuche).
* § 25a Abs 9 (Kündigungsschutz bei Teilzeit für Eltern, Verweis auf das MSchG, acht Wochen bei weiterer Erwerbstätigkeit): ein eigenes Vorhaben.
* § 59 (Ersatz der Ausbildungskosten), § 56 (Abfertigung bei Dienstverhältnissen vor dem 1. 9. 2003).
* Besonderer Kündigungsschutz (zusätzlich zu § 53, § 53 Abs 3; Eingabe `besondererSchutz`): Mutterschutz nach dem MSchG (§ 73 Abs 2
  Oö. LVBG; `MSchG.Mutterschutz`, `MSchG.KarenzSchutz`), Väterkarenz nach dem VKG (`VKG.Karenz`) und Präsenz- und Zivildienst nach dem
  APSG 1991 (§ 73 Abs 3; `APSG.Kuendigungsschutz`), begünstigte Behinderte nach § 8 BEinstG (`BEinstG.Kuendigung`); Personalvertretung ist
  nicht geprüft.

-/

-- Modultabelle: §§ 4 Abs 2, 51, 53, 54, 55 Abs 5 Oö. LVBG (Probe, Kündigung, Frist, Enden, Austritt) | `ooe_frist_grenzen`, `formfehler_bis_feststellung`, `endet_780_lebensmonate`

namespace AustrianLawLean.OoeLVBG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Kündigungsfrist nach § 54 Abs 1: in Wochen (endet mit dem Ablauf einer Woche) oder in Monaten (endet mit dem Ablauf eines
Kalendermonats). -/
inductive Frist where
  /-- Frist in Wochen. -/
  | wochen (n : Nat)
  /-- Frist in Monaten. -/
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 54 Abs 1 Satz 1: Kündigungsfrist nach der Dauer des Dienstverhältnisses in vollen Monaten (Lesart, siehe Kopf). -/
def kuendigungsfrist (monate : Nat) : Frist :=
  if monate < 6 then .wochen 1
  else if monate < 12 then .wochen 2
  else if monate < 24 then .monate 1
  else if monate < 60 then .monate 2
  else if monate < 120 then .monate 3
  else if monate < 180 then .monate 4
  else .monate 5

/-- Volle Kalendermonate vom `beginn` an, die am Tag `ende` schon abgelaufen sind (Lesart, siehe Kopf): Gibt es im
Zielmonat den Tag mit der Zahl des `beginn`, endet der Monat am Tag davor (15. Jänner bis 14. Juli); fehlt dieser Tag, endet er
mit dem letzten Tag des Monats (31. Jänner 2020 bis 29. Februar 2020). Voll ist er erst mit dem Ablauf dieses Tages, er zählt also
ab dem Tag danach. Die Suche reicht bis 400 Monate. -/
def vollendeteMonate (beginn ende : AustrianLawLean.Grundlagen.Datum) : Nat :=
  ((List.range 400).filter (fun n =>
    let t := AustrianLawLean.Grundlagen.Datum.plusMonate beginn (n + 1)
    AustrianLawLean.Grundlagen.Datum.lt (if t.tag = beginn.tag then AustrianLawLean.Grundlagen.Datum.vortag t else t) ende)).length

/-- Kündigungsfrist zum Tag des Ausspruchs: die Monate, die an diesem Tag schon abgelaufen sind, dann die Staffel (§ 54 Abs 1). -/
def kuendigungsfristZum (beginn ende : AustrianLawLean.Grundlagen.Datum) : Frist :=
  kuendigungsfrist (vollendeteMonate beginn ende)

/-- Grenzen der Monatszählung mit Datum: der Monat vom 15. Jänner endet mit Ablauf des 14. Juli; am 14. Juli sind es fünf, am 15. Juli sechs volle Monate. -/
theorem ooe_monate_grenze_datum :
    vollendeteMonate ⟨2020, 1, 15⟩ ⟨2020, 7, 14⟩ = 5 ∧ vollendeteMonate ⟨2020, 1, 15⟩ ⟨2020, 7, 15⟩ = 6 := by
  decide

/-- Monatsende (Lesart, siehe `vollendeteMonate`): fehlt der Tag im Zielmonat, ist der Monat erst mit Ablauf des Monatsletzten voll. -/
theorem ooe_monatsende_datum :
    vollendeteMonate ⟨2020, 1, 31⟩ ⟨2020, 2, 29⟩ = 0 ∧ vollendeteMonate ⟨2020, 1, 31⟩ ⟨2020, 3, 1⟩ = 1 ∧
    vollendeteMonate ⟨2020, 8, 31⟩ ⟨2021, 2, 28⟩ = 5 ∧ vollendeteMonate ⟨2020, 8, 31⟩ ⟨2021, 3, 1⟩ = 6 := by
  decide

/-- Rangzahl zur Ordnung der Fristen: jede Wochenfrist liegt unter jeder Monatsfrist (ausgewiesen). -/
def Frist.rang : Frist → Nat
  | .wochen n => n
  | .monate m => 100 + m

/-- Ergebnis für eine Kündigung des Dienstgebers. `nichtGeregelt`: § 53 Abs 1 erfasst die Kündigung noch nicht (kein Jahr).
`wirksamBisFeststellung`: rechtsunwirksam nach § 51 Abs 3, aber bis zur gerichtlichen Feststellung wirksam. Das ist nur die Folge nach diesem Gesetz;
greift `besondererSchutz`, kann die Kündigung aus jenem Grund schon vorher unwirksam sein. -/
inductive Ergebnis where
  /-- § 53 Abs 1 erfasst den Fall nicht (Dauer unter einem Jahr). -/
  | nichtGeregelt
  /-- Rechtsunwirksam nach § 51 Abs 3, bis zur gerichtlichen Feststellung wirksam. -/
  | wirksamBisFeststellung
  /-- Die Kündigung wirkt, weil Form, Angabe und Grund vorliegen und kein besonderer Kündigungsschutz greift. Annahme: Der Dienstgeber hat
  nicht unbegründet zugewartet (Verwirkung, siehe Kopf). -/
  | wirksam
  /-- Der Grund, der besondere Kündigungsschutz oder die Befristung ist eine offene Frage. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Schnittstelle: `offen` ist der einzige nicht entschiedene Ausgang. -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- Schutzfrist des § 53 Abs 1: ein Jahr (keine Verlängerung wie im NÖ Gesetz). -/
def schutzfristMonate : Nat := 12

/-- Eine Kündigung des Dienstgebers. Ohne Voreinstellung: jede Angabe ist Pflicht. -/
structure Kuendigung where
  /-- Ununterbrochene Dauer des Dienstverhältnisses in vollen Monaten. -/
  dauerMonate : Nat
  /-- Das Dienstverhältnis ist befristet (§ 4 Abs 3). -/
  befristet : Bool
  /-- Schriftlich; die elektronische Kündigung mit Amtssignatur zählt dazu (§ 53 Abs 1 Satz 2). -/
  schriftlich : Bool
  /-- Mit Angabe des Grundes. -/
  grundAngegeben : Bool
  /-- Ob der Kündigungsgrund vorliegt (§ 53 Abs 2, nicht erschöpfend): eine Wertung. -/
  grundVorliegend : Wertung
  /-- Ein zusätzlicher besonderer Kündigungsschutz greift (Mutterschaft, Karenz, Präsenzdienst, Behinderung und weitere, siehe Kopf). -/
  besondererSchutz : Wertung

/-- Kündigung des Dienstgebers. Reihenfolge: die Befristung (`offen`, § 53 Abs 1 gilt für unbestimmte Zeit), dann die Schutzfrist, dann Form und Angabe
(feststehend, vor der Wertung), dann Grund und besonderer Kündigungsschutz. -/
def kuendigungsErgebnis (k : Kuendigung) : Ergebnis :=
  if k.befristet then .offen
  else if k.dauerMonate < schutzfristMonate then .nichtGeregelt
  else if !k.schriftlich || !k.grundAngegeben then .wirksamBisFeststellung
  else if k.grundVorliegend = .nein then .wirksamBisFeststellung
  else if k.grundVorliegend = .ja ∧ k.besondererSchutz = .nein then .wirksam
  else .offen

/-- Probe (§ 4 Abs 2, § 51 Abs 2): Im Probemonat kann jeder Teil jederzeit auflösen; ohne Probe (`none`) gilt der übrige Wortlaut. -/
def probeAufloesung (aufProbe : Bool) : Option Ergebnis :=
  if aufProbe then some .wirksam else none

/-- § 51 Abs 5: Das Dienstverhältnis endet mit Vollendung des 780. Lebensmonats, das heißt mit dem Tag, an dem die Person
780 Monate nach ihrer Geburt erreicht (Monatsende nach `Datum.plusMonate`, Lesart), außer eine Fortsetzung wurde rechtzeitig
vereinbart. Bei Geburt am 29. Februar nimmt `plusMonate` im Nicht-Schaltjahr den 28. Februar (Lesart, Klemmregel).
`none`, wenn der 780. Lebensmonat vor dem 1. August 2021 vollendet war: Die Fassung davor ist nicht verglichen. -/
def endetOhneFortsetzung (geburt stichtag : AustrianLawLean.Grundlagen.Datum) : Option Bool :=
  let ende := AustrianLawLean.Grundlagen.Datum.plusMonate geburt 780
  if AustrianLawLean.Grundlagen.Datum.lt ende ⟨2021, 8, 1⟩ then none else some (AustrianLawLean.Grundlagen.Datum.le ende stichtag)


/-- Austritt (§ 55 Abs 5): Dienstunfähigkeit ist ein ausdrücklich genannter Fall; ohne ihn bleibt es `offen`. -/
def austrittBegruendet (dienstunfaehig gesundheitUnmoeglich : Bool) : Wertung :=
  if dienstunfaehig || gesundheitUnmoeglich then .ja else .offen

/-- Der Stichtag `JJJJMMTT`, bis zu dem die Fassungen verglichen sind (Geltungsbeginn im Kopf). -/
def geprueftAb : Nat := 20210801

/-- Ergebnis zu einem Stichtag: vor dem geprüften Zeitraum `none`, sonst das Ergebnis des Wortlauts. -/
def kuendigungsErgebnisAm (stichtag : Nat) (k : Kuendigung) : Option Ergebnis :=
  if stichtag < geprueftAb then none else some (kuendigungsErgebnis k)

/-! ## Sätze -/

/-- Die Grenzen der Staffel beidseitig (§ 54 Abs 1). -/
theorem ooe_frist_grenzen :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧
    kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 23 = .monate 1 ∧ kuendigungsfrist 24 = .monate 2 ∧
    kuendigungsfrist 59 = .monate 2 ∧ kuendigungsfrist 60 = .monate 3 ∧
    kuendigungsfrist 119 = .monate 3 ∧ kuendigungsfrist 120 = .monate 4 ∧
    kuendigungsfrist 179 = .monate 4 ∧ kuendigungsfrist 180 = .monate 5 := by
  decide

/-- Monotonie: eine längere Dauer verkürzt die Kündigungsfrist nie (Rangordnung `Frist.rang`). -/
theorem ooe_frist_monoton (a b : Nat) (h : a ≤ b) :
    (kuendigungsfrist a).rang ≤ (kuendigungsfrist b).rang := by
  unfold kuendigungsfrist
  repeat' split
  all_goals simp only [Frist.rang]
  all_goals omega

/-- Schutzfrist: vor einem Jahr schweigt § 53 Abs 1 (`nichtGeregelt`), nie `wirksam`. -/
theorem schutzfrist_grenze :
    kuendigungsErgebnis { dauerMonate := 11, befristet := false, schriftlich := false, grundAngegeben := false, grundVorliegend := .nein, besondererSchutz := .nein } = .nichtGeregelt ∧
    kuendigungsErgebnis { dauerMonate := 12, befristet := false, schriftlich := false, grundAngegeben := false, grundVorliegend := .nein, besondererSchutz := .nein } = .wirksamBisFeststellung := by
  decide

/-- Formfehler: die Kündigung ist rechtsunwirksam, aber bis zur Feststellung wirksam (§ 51 Abs 3), auch wenn der Grund feststeht. -/
theorem formfehler_bis_feststellung :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, schriftlich := false, grundAngegeben := true, grundVorliegend := .ja, besondererSchutz := .nein } = .wirksamBisFeststellung := by
  decide

/-- Beispiel, das alle Annahmen erfüllt: 14 Monate, unbefristet, schriftlich mit Grund, Grund liegt vor: wirksam. -/
theorem ooe_beispiel_wirksam :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, schriftlich := true, grundAngegeben := true, grundVorliegend := .ja, besondererSchutz := .nein } = .wirksam := by
  decide

/-- Der Grund ist eine offene Wertung: `offen`, nicht `nein`. -/
theorem ooe_beispiel_offen :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, schriftlich := true, grundAngegeben := true, grundVorliegend := .offen, besondererSchutz := .nein } = .offen := by
  decide

/-- Greift besonderer Kündigungsschutz oder ist das offen, gibt das Modell die Kündigung nicht als wirksam aus. -/
theorem ooe_schutz_nie_wirksam (k : Kuendigung) (h : k.besondererSchutz ≠ .nein) : kuendigungsErgebnis k ≠ .wirksam := by
  unfold kuendigungsErgebnis
  repeat' split
  all_goals simp_all

/-- Mit feststehendem Schutz bleibt eine sonst wirksame Kündigung `offen`. -/
theorem ooe_schutz_offen :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, schriftlich := true, grundAngegeben := true, grundVorliegend := .ja, besondererSchutz := .ja } = .offen ∧
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, schriftlich := true, grundAngegeben := true, grundVorliegend := .ja, besondererSchutz := .offen } = .offen := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Probe: jederzeit auflösbar, ohne Schriftform und ohne Grund (§ 51 Abs 2). -/
theorem ooe_probe_jederzeit : probeAufloesung true = some .wirksam ∧ probeAufloesung false = none := by
  decide

/-- Lebensmonate ohne Fortsetzung: am Tag vor dem 780. Monat nach der Geburt noch nicht, am Tag selbst schon (§ 51 Abs 5 Satz 1).
Die Fortsetzung nach Satz 1 und die Verlängerungen bis zum 840. Lebensmonat sind nicht modelliert. Die Geburt am 31. März 1960 (Monatsende) gibt den 31. März 2025.
Wer die 780 Monate schon am 31. Juli 2021 vollendet hatte, fällt nicht unter die geprüfte Fassung (`none`). -/
theorem endet_780_lebensmonate :
    endetOhneFortsetzung ⟨1960, 3, 31⟩ ⟨2025, 3, 30⟩ = some false ∧ endetOhneFortsetzung ⟨1960, 3, 31⟩ ⟨2025, 3, 31⟩ = some true ∧
    endetOhneFortsetzung ⟨1956, 7, 31⟩ ⟨2025, 3, 31⟩ = none ∧ endetOhneFortsetzung ⟨1956, 8, 1⟩ ⟨2025, 3, 31⟩ = some true := by
  decide


/-- Ausgewiesen (entfaltet die Definition). Zweiter Fall des § 55 Abs 5: die Dienstleistung ohne Schaden für die Gesundheit nicht mehr fortsetzen: `ja`. -/
theorem ooe_austritt_gesundheit : austrittBegruendet false true = .ja := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Ohne einen der beiden genannten Fälle bleibt der Austritt `offen`, nicht `nein`. -/
theorem ooe_austritt_ohne_beispiel_offen : austrittBegruendet false false = .offen := by
  decide

/-- Vor dem geprüften Zeitraum sagt das Modell nichts (`none`). -/
theorem ooe_vor_pruefzeitraum_none (k : Kuendigung) : kuendigungsErgebnisAm 20200101 k = none := by
  simp [kuendigungsErgebnisAm, geprueftAb]

/-- Am Stichtag: der 31. 7. 2021 liegt noch davor, der 1. 8. 2021 ist der erste geprüfte Tag. -/
theorem ooe_stichtag_grenze :
    kuendigungsErgebnisAm 20210731 { dauerMonate := 13, befristet := true, schriftlich := false, grundAngegeben := false, grundVorliegend := .nein, besondererSchutz := .nein } = none ∧ kuendigungsErgebnisAm 20210801 { dauerMonate := 13, befristet := true, schriftlich := false, grundAngegeben := false, grundVorliegend := .nein, besondererSchutz := .nein } = some .offen := by
  decide

/-- Monotonie im Grund: eine entschiedene Wertung ändert ein schon entschiedenes Ergebnis nicht und macht kein entschiedenes offen. -/
theorem ooe_grund_monoton (k : Kuendigung) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => kuendigungsErgebnis { k with grundVorliegend := w }) := by
  intro a b h
  rcases h with rfl | rfl
  · cases b <;> simp only [kuendigungsErgebnis] <;> repeat' split
    all_goals first | exact Or.inl rfl | exact Or.inr rfl | simp_all
  · exact Or.inr rfl

end AustrianLawLean.OoeLVBG.Kuendigung
