import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# NÖ Landes-Vertragsbedienstetengesetz (NÖ LVBG): Kündigung, Kündigungsfrist, Entlassung, Austritt

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667 (LGBl. 2300-52),
Abruf vom 24. Dezember 2026 (Fassung vom 2026-12-24). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
Dokumentnummern je Bestimmung in Klammern.

Zitate:
* **§ 61 Abs 1** (`LNO40078206`): „Der Dienstgeber kann ein Dienstverhältnis, das ununterbrochen ein Jahr gedauert hat, nur schriftlich
  und mit Angabe des Grundes kündigen. Der einjährige Zeitraum verlängert sich auf zwei Jahre, wenn das Ausmaß der Wochenarbeitszeit
  weniger als die Hälfte der für einen vollbeschäftigten Vertragsbediensteten vorgeschriebenen Arbeitszeit beträgt. Zeiten eines
  Karenzurlaubes, Präsenz- und Zivildienstes sind bei Berechnung dieser Fristen nicht zu berücksichtigen.“
* **§ 61 Abs 2** (Auszug, `LNO40078206`): „Ein Grund, der den Dienstgeber nach Ablauf der im Abs. 1 genannten Frist zur Kündigung
  berechtigt, liegt insbesondere vor, […]“ (Aufzählung a bis i; die Aufzählung ist nicht erschöpfend).
* **§ 62 Abs 1** (`LNO40006166`): „Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als
  6 Monaten 1 Woche, 6 Monaten 2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate.
  Sie hat, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Woche, wenn sie nach Monaten bemessen ist, mit dem Ablauf eines
  Kalendermonates zu enden. Bei der Berechnung der Kündigungsfrist ist § 40 Abs. 10 sinngemäß anzuwenden.“
* **§ 40 Abs 10** (`LNO40071281`): „Dienstzeiten in Dienstverhältnissen zu einer Gebietskörperschaft sind, wenn zwischen Beendigung eines
  solchen Dienstverhältnisses und der Aufnahme jeweils nicht mehr als sechs Wochen verstrichen sind und das jeweilige Dienstverhältnis
  durch Kündigung seitens des Dienstgebers oder durch Zeitablauf aufgelöst wurde, der Dauer des Dienstverhältnisses im Sinne der Abs. 1
  und 7 anzurechnen.“
* **§ 60 Abs 4** (`LNO40084240`): „Eine entgegen den Vorschriften des § 61 ausgesprochene Kündigung ist rechtsunwirksam.“
* **§ 63 Abs 1** (`LNO40058432`): „Das Dienstverhältnis kann, wenn es für bestimmte Zeit eingegangen wurde, vor Ablauf dieser Zeit, sonst
  aber ohne Einhaltung einer Kündigungsfrist von jedem Teil aus wichtigen Gründen aufgelöst werden.“
* **§ 63 Abs 2** (`LNO40058432`), Eingang: „Ein wichtiger Grund, der den Dienstgeber zur vorzeitigen Auflösung des Dienstverhältnisses
  (Entlassung) berechtigt, liegt insbesondere vor, […]“ (Buchstaben a bis f).
* **§ 63 Abs 2** (`LNO40058432`), Satz 2: „Der Ausspruch einer Entlassung gilt jedenfalls als unverzüglich, wenn er binnen 5 Werktagen
  ab Kenntnis der jeweiligen Dienststellenleitung vom Entlassungsgrund erfolgt.“
* **§ 63 Abs 5** (`LNO40058432`): „Ein wichtiger Grund, der den Dienstnehmer zur vorzeitigen Auflösung des Dienstverhältnisses (Austritt)
  berechtigt, liegt insbesondere vor, wenn der Vertragsbedienstete zur Dienstleistung unfähig wird oder die Dienstleistung ohne Schaden
  für seine Gesundheit nicht mehr fortsetzen kann.“

* **§ 57 Abs 1** (`LNO40006160`, Auszug): „Der Vertragsbedienstete ist in ein unkündbares Dienstverhältnis zu übernehmen, wenn a) die
  Dienstzeit zehn Jahre gedauert hat, […]“ (Voraussetzungen b bis d: Dienstprüfung, Dienstbeschreibung, Gesundheit; nicht modelliert).

Nicht im Wortlaut dieses Moduls, aber in der Fassung gelesen: § 61 Abs 3 (Anfechtung binnen eines Monats nach Zugang bei Gericht),
§ 63 Abs 6 (dasselbe für die Entlassung), § 63 Abs 3 (strafgerichtliches Urteil), § 60 Abs 1 lit a bis g (weitere Beendigungsgründe).

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

Die Fassungen der geprüften Bestimmungen (RIS-Angaben „ab“ in der Liste der Bestimmungen, Abruf 24. 12. 2026):
§ 61 seit 17. 6. 2025 (am 16. 6. 2025 galt noch die Fassung davor; Abs 1 ist gleich), § 62 seit 1. 1. 2015, § 63 seit 17. 8. 2021, § 60 seit 6. 1. 2026, § 40 seit 30. 1. 2024, § 57 seit 1. 1. 2015.
Verglichen wurde der Wortlaut mit den Fassungen davor: § 61 Abs 1 ist gleich geblieben (§ 61: nur Abs 2 lit i neu,
seit 17. 6. 2025); § 63 Abs 2 Satz 2 und Abs 5 gleich seit 16. 8. 2021 (Vergleich mit 16. 8. 2021); § 40 Abs 10 gleich seit 29. 1. 2024.
Eine Fassung vor 2015 gibt es unter dieser Gesetzesnummer nicht (Abfrage zum 31. 12. 2014: nichts gefunden); für § 62 gibt es deshalb
keinen Vergleich. § 60 (Fassung vom 16. 6. 2025) stimmt in Abs 1 und 4 mit der heutigen überein; in Abs 2 ist heute nur ein
Verweis auf § 139 ASVG dazugekommen. Für Kündigungen vor dem 16. 6. 2025 sagt das Modell nichts (`kuendigungsErgebnisAm` liefert `none`).

## Lesarten

* **Zählweise.** Die Dauer des Dienstverhältnisses ist eine Zahl **voller Monate** (Eingabe). Das Modell rechnet nicht mit Tagen
  und Jahren (nur `vollendeteMonate` leitet die Monate aus zwei Daten ab); die Grenzen „6 Monate“, „1 Jahr“ und „2 Jahre“ liegen bei 6, 12 und 24 vollen Monaten (Lesart: „1 Jahr“ = 12 Monate). Ein Monat ist mit Ablauf des
  Vortags des Monatstages vollendet (wie in `VBG.Beendigung`): Beginn am 15. Jänner, sechs Monate also ab dem 15. Juli; am
  14. Juli gilt noch die kürzere Frist. Gegenlesart: Der letzte Tag zählt schon mit.
* **Anrechnung (§ 62 Abs 1 mit § 40 Abs 10).** Die Verweisung „sinngemäß“ übernimmt die Anrechnung vorheriger Dienstzeiten zur Kündigungsfrist.
  Die Staffel zählt die Dauer des jetzigen Dienstverhältnisses; die frühere Dienstzeit kommt nur dazu, wenn die Voraussetzungen des § 40
  Abs 10 erfüllt sind. Sonst gilt die eigene Dauer. Das Modell nimmt **eine** frühere Dienstzeit an (Eingabe) und liest „nicht mehr als
  sechs Wochen“ als höchstens 42 Kalendertage.
* **Befristung.** § 60 Abs 1 lässt ein befristetes Verhältnis mit Zeitablauf enden; ob und wie eine Kündigung befristeter Verhältnisse
  wirkt, sagt der Text in § 61 nicht. Das Modell gibt `offen`, aber erst nach den feststehenden Mängeln: § 61 Abs 1 ist nicht auf
  unbefristete Verhältnisse beschränkt, ein Formmangel steht also auch dort fest (Lesart). Gegenlesart: § 60 Abs 1 letzter Satz nennt die
  Kündigung nur beim unbefristeten Verhältnis („ein auf unbestimmte Zeit eingegangenes Dienstverhältnis endet ferner durch Kündigung mit Ablauf
  der Kündigungsfrist“).
* **Schutzfrist des § 61 Abs 1.** Nur die **ununterbrochene** Dauer zählt. Die Eingabe ist ohne Karenz-, Präsenz- und Zivildienst.
  Schweigt § 61 über eine kürzere Dauer, ist das Ergebnis `nichtGeregelt`, nicht ‚erlaubt‘.
* **Unwirksamkeit (§ 60 Abs 4).** Fehlt die Schriftform oder die Grundangabe, ist die Kündigung nach § 60 Abs 4 rechtsunwirksam. Liegt der
  Grund (§ 61 Abs 2, nicht erschöpfend) nicht vor, sieht das Modell das ebenfalls als Verstoß gegen ‚die Vorschriften des § 61‘ an (Lesart).
* **Unkündbare Dienstverhältnisse (§ 57, § 60 Abs 2, § 61 Abs 2 lit f und g).** Lit f und g nennen ‚(unkündbar)‘ ausdrücklich, die
  übrigen Gründe nicht. Das Modell nimmt keine Lesart dazu vor: ist das Dienstverhältnis unkündbar, ist das Ergebnis `offen`.
* **Unverzüglichkeit (§ 63 Abs 2 Satz 2).** Der Satz sagt, wann eine Entlassung „jedenfalls“ unverzüglich ist. Dass eine spätere Entlassung
  unwirksam ist, sagt der Text nicht; das Modell behandelt die Unverzüglichkeit als Voraussetzung nur als Lesart und gibt bei späterem
  Ausspruch `offen`, nie „nein“.
* **Wichtiger Grund.** „insbesondere“ leitet Beispiele ein; die Aufzählung in § 63 Abs 2 lit a bis f und § 63 Abs 5 ist nicht erschöpfend.
  Ob ein sonst nicht genannter Umstand ein wichtiger Grund ist, ist eine Wertung.

* **Stichtag.** `kuendigungsErgebnisAm` nimmt den Tag des Ausspruchs als maßgeblich (Lesart).
* **Unverzüglichkeit der Kündigung.** `wirksam` setzt voraus, dass der Dienstgeber nicht unbegründet zugewartet hat; sonst kann das
  Kündigungsrecht verwirkt sein. Zum Vertragsbedienstetengesetz 1948 sagt der OGH (RS0028543): »Eine Kündigung nach dem VBG ist vom
  Arbeitgeber unverzüglich auszusprechen, nachdem ihm der Kündigungsgrund bekannt geworden ist.« Für das NÖ Gesetz ist das eine Analogie. Bei Dauertatbeständen gilt das nur
  eingeschränkt. Das Modell prüft das nicht (kein Eingabefeld); ebenso wenig `VBG.Beendigung`.
* **Besonderer Kündigungsschutz** (Eingabe `besondererSchutz`): `ja` heißt, dass ein zusätzlicher Schutz greift. Dann gibt das Modell eine
  sonst wirksame Kündigung als `offen` aus, weil es dessen Voraussetzungen nicht prüft; ebenso bei `offen`. Die Gesetze stehen unter
  ‚Nicht modelliert‘.
* **Unter der Schutzfrist.** `VBG.Beendigung` antwortet vor einem Jahr `zulaessig` (kein Verbot, Form und Grund noch nicht erforderlich).
  Dieses Modell antwortet bei gleichem Wortlaut der Regel `nichtGeregelt`: Es prüft nur die Bindung an Form und Grund und sagt über andere
  Schranken nichts.

## Rechtsprechung

Abgefragt am 24. 12. 2026 mit ‚Vertragsbedienstetengesetz‘ in den Entscheidungstexten: OGH (Justiz) zehn Treffer, Vwgh und Vfgh je null;
die Treffer betreffen das Vertragsbedienstetengesetz 1948 des Bundes. Zu § 61 und § 62 NÖ LVBG in den Rechtssätzen kein Treffer (Justiz und
Vwgh). Abgefragt am 25. 12. 2026 in den Entscheidungstexten (Justiz, Suchworte ‚Landes-Vertragsbedienstetengesetz UND Niederösterreich UND
Kündigung‘): drei Treffer (OLG Wien 7 Ra 86/24d; OGH 8 ObA 55/18y zum Tiroler Gesetz; OGH 8 ObA 31/11h zu §§ 20 und 36 NÖ LVBG), keiner zur
Kündigung nach §§ 61 oder 62. Außerdem gelesen: OGH 9 ObA 34/18t, 30. 8. 2018 (§ 63 Abs 2 lit d): Die Entlassung wegen beharrlicher
Arbeitsverweigerung war berechtigt und bei diesem Dauertatbestand nicht verspätet. Offen bleibt, wie Gerichte die Anrechnung nach § 40
Abs 10 für die Kündigungsfrist auslegen.

## Befunde

* **Die Staffel ist monoton** (`noe_frist_monoton`): Eine längere Dauer verkürzt die Kündigungsfrist nie.
* **Anrechnung nur bei den drei Voraussetzungen** (`luecke_grenze`, `austritt_vordienst_nicht_angerechnet`): Lücke bis 42 Kalendertage,
  Gebietskörperschaft, Auflösung durch Kündigung oder Zeitablauf. Sonst zählt nur die eigene Dauer.
* **Schweigen ist nicht erlaubt.** Liegt der Fall außerhalb des § 61 Abs 1, sagt das Modell `nichtGeregelt`, nie `wirksam`
  (`nichtGeregelt_ist_nicht_wirksam`).
* **Schriftform und Grund sind getrennte Voraussetzungen.** Eine Kündigung ohne Schriftform ist rechtsunwirksam, auch wenn der Grund
  feststeht, und wirkt nur, wenn sie nicht binnen eines Monats angefochten wird (§ 61 Abs 3, `ohneSchriftform_anfechtbar`).
* **Anfechtung.** Die Frist von einem Monat nach Zugang (§ 61 Abs 3, § 63 Abs 6) ist kalendergebunden und hier nicht gerechnet; das
  Ergebnis `anfechtbar` sagt, dass die Wirkung von der Anfechtung abhängt.
* **Entlassung: der Grund ist eine Wertung, die Unverzüglichkeit eine Lesart.** Bei fünf Werktagen oder weniger ist die Unverzüglichkeit
  `ja`, danach `offen`; sie wird nie `nein`, nur weil die Frist überschritten ist (`spaet_ist_offen`).
* **Austritt.** Dienstunfähigkeit ist ein Beispiel für einen wichtigen Grund; ohne sie bleibt der Austritt `offen`, nicht `nein`
  (`noe_austritt_ohne_beispiel_offen`).

## Nicht modelliert

* § 61 Abs 2 lit a bis i: die einzelnen Kündigungsgründe, außer dem allgemeinen Grund (Wertung).
* Besonderer Kündigungsschutz (zusätzlich zu § 61; Eingabe `besondererSchutz`): Mutterschutz nach § 9 des NÖ Mutterschutz-Landesgesetzes
  (das MSchG gilt für Landesbedienstete außerhalb von Betrieben nicht, § 1 Abs 2 Z 2 MSchG; sonst `MSchG.Mutterschutz`); Väterkarenz nach dem
  NÖ Vater-Karenzurlaubsgesetz 2000 (das VKG gilt nicht, § 1 Abs 2 Z 2 VKG; dessen Kündigungsschutz ist nicht geprüft); begünstigte
  Behinderte nach § 8 BEinstG (`BEinstG.Kuendigung`); Präsenz- und Zivildienst: § 1 Abs 2 APSG nimmt Landesbedienstete aus, ein Landesgesetz
  dazu ist nicht geprüft; Personalvertretung ist nicht geprüft.
* § 63 Abs 2 letzter Satz (Unterbrechung der Fünf-Werktage-Frist durch Ermittlungen und Verhandlungen) und § 63 Abs 6 (Anfechtung der Entlassung).
* § 60 Abs 4 Satz 2 (Umdeutung einer unwirksamen Entlassung in eine Kündigung) und § 60 Abs 5 (Anerkennung durch Entschädigung).
* § 61 Abs 3 und § 63 Abs 6 (Anfechtung binnen eines Monats nach Zugang): Fristberechnung mit dem Kalender (`Grundlagen/Fristende`),
  nicht in diesem Modul; das Ergebnis `anfechtbar` steht dafür.
* § 62 Abs 1 Satz 2: das Ende der Kündigungsfrist mit dem Ablauf einer Woche oder eines Kalendermonates und eine Verschiebung an
  freien Tagen werden nicht gerechnet.
* § 62 Abs 2 (Sonderurlaub während der Kündigungsfrist, mindestens ein Fünftel der Wochenarbeitszeit): ein Anspruch in Stunden, nicht hier.
* § 63 Abs 3 (strafgerichtliches Urteil, Rechtskraft) und § 63 Abs 4 (Verlust der Staatsbürgerschaft): Ereignisse mit eigener Feststellung.
* § 60 Abs 1 lit a bis g (einverständliche Lösung, Pensionsalter, Tod): nur die Kündigung ist hier modelliert.
* § 57 (Übernahme in das unkündbare Dienstverhältnis): in `NOeLVBG.Laufbahn`; hier nimmt das Modell die Lage als Eingabe (`unkuendbar`).
* § 60a (Ersatz der Aus- und Weiterbildungskosten): in `NOeLVBG.Ausbildungskosten`.
* § 40 Abs 1 bis 9 (Entgelt bei Dienstverhinderung): in `NOeLVBG.Dienstverhinderung`. § 25 Abs 3 (Entschädigung nach unwirksamer
  Kündigung): nicht Gegenstand dieses Moduls.
-/

-- Modultabelle: §§ 61, 62, 40 Abs 10, 60 Abs 4, 63 NÖ LVBG (Kündigung, Frist, Entlassung, Austritt) | `noe_frist_grenzen`, `noe_frist_monoton`, `noe_beispiel_anrechnung`, `ohneSchriftform_anfechtbar`

namespace AustrianLawLean.NOeLVBG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Kündigungsfrist nach § 62 Abs 1: in Wochen (endet mit dem Ablauf einer Woche) oder in Monaten (endet mit dem Ablauf eines
Kalendermonates). -/
inductive Frist where
  /-- Frist in Wochen. -/
  | wochen (n : Nat)
  /-- Frist in Monaten. -/
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 62 Abs 1 Satz 1: Kündigungsfrist nach der Dauer des Dienstverhältnisses in vollen Monaten (Lesart, siehe Kopf). -/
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

/-- Kündigungsfrist zum Tag des Ausspruchs: die Monate, die an diesem Tag schon abgelaufen sind, dann die Staffel (§ 62 Abs 1). -/
def kuendigungsfristZum (beginn ende : AustrianLawLean.Grundlagen.Datum) : Frist :=
  kuendigungsfrist (vollendeteMonate beginn ende)

/-- Grenzen der Monatszählung mit Datum: der Monat vom 15. Jänner endet mit Ablauf des 14. Juli; am 14. Juli sind es fünf, am 15. Juli sechs volle Monate. -/
theorem noe_monate_grenze_datum :
    vollendeteMonate ⟨2020, 1, 15⟩ ⟨2020, 7, 14⟩ = 5 ∧ vollendeteMonate ⟨2020, 1, 15⟩ ⟨2020, 7, 15⟩ = 6 := by
  decide

/-- Monatsende (Lesart, siehe `vollendeteMonate`): fehlt der Tag im Zielmonat, ist der Monat erst mit Ablauf des Monatsletzten voll. -/
theorem noe_monatsende_datum :
    vollendeteMonate ⟨2020, 1, 31⟩ ⟨2020, 2, 29⟩ = 0 ∧ vollendeteMonate ⟨2020, 1, 31⟩ ⟨2020, 3, 1⟩ = 1 ∧
    vollendeteMonate ⟨2020, 8, 31⟩ ⟨2021, 2, 28⟩ = 5 ∧ vollendeteMonate ⟨2020, 8, 31⟩ ⟨2021, 3, 1⟩ = 6 := by
  decide

/-- Rangzahl zur Ordnung der Fristen: jede Wochenfrist liegt unter jeder Monatsfrist (ausgewiesen). -/
def Frist.rang : Frist → Nat
  | .wochen n => n
  | .monate m => 100 + m

/-- § 40 Abs 10 („Dienstzeiten … anzurechnen“): eine frühere Dienstzeit bei einer Gebietskörperschaft. Alle Angaben sind Eingaben. -/
structure Vordienst where
  /-- Volle Monate des früheren Dienstverhältnisses. -/
  monate : Nat
  /-- Kalendertage zwischen Beendigung des früheren und Aufnahme des jetzigen Dienstverhältnisses. -/
  luecke : Nat
  /-- Das frühere Dienstverhältnis stand bei einer Gebietskörperschaft. -/
  gebietskoerperschaft : Bool
  /-- Das frühere Dienstverhältnis wurde durch Kündigung des Dienstgebers oder durch Zeitablauf aufgelöst. -/
  kuendigungOderZeitablauf : Bool

/-- ‚nicht mehr als sechs Wochen‘: höchstens 42 Kalendertage (Lesart). -/
def Vordienst.anrechenbar (v : Vordienst) : Bool :=
  v.gebietskoerperschaft && v.kuendigungOderZeitablauf && decide (v.luecke ≤ 42)

/-- Kündigungsfrist mit Anrechnung nach § 62 Abs 1 mit § 40 Abs 10. Die Staffel zählt das jetzige Dienstverhältnis; die frühere Dienstzeit
kommt nur dazu, wenn sie anrechenbar ist. -/
def fristMitAnrechnung (eigene : Nat) : Option Vordienst → Frist
  | none => kuendigungsfrist eigene
  | some v => if v.anrechenbar then kuendigungsfrist (eigene + v.monate) else kuendigungsfrist eigene

/-- Dauer, ab der § 61 Abs 1 eine Kündigung an Schriftform und Grund bindet: ein Jahr, bei weniger als halber Arbeitszeit zwei Jahre. -/
def schutzfristMonate (teilzeitUnterHaelfte : Bool) : Nat :=
  if teilzeitUnterHaelfte then 24 else 12

/-- Eine Kündigung des Dienstgebers (§ 61 Abs 1 mit § 60 Abs 4). Ohne Voreinstellung: jede Angabe ist Pflicht. -/
structure Kuendigung where
  /-- Ununterbrochene Dauer des Dienstverhältnisses in vollen Monaten, ohne Karenz-, Präsenz- und Zivildienst. -/
  dauerMonate : Nat
  /-- Wochenarbeitszeit weniger als die Hälfte der Vollbeschäftigung. -/
  teilzeitUnterHaelfte : Bool
  /-- Schriftlich ausgesprochen. -/
  schriftlich : Bool
  /-- Mit Angabe des Grundes. -/
  grundAngegeben : Bool
  /-- Das Dienstverhältnis ist befristet; der Text regelt die Kündigung befristeter Verhältnisse nicht (Lesart: `offen`). -/
  befristet : Bool
  /-- In ein unkündbares Dienstverhältnis übernommen (§ 57; die Übernahme selbst ist nicht modelliert). -/
  unkuendbar : Bool
  /-- Ob der Kündigungsgrund vorliegt (§ 61 Abs 2, nicht erschöpfend): eine Wertung. -/
  grundVorliegend : Wertung
  /-- Ein zusätzlicher besonderer Kündigungsschutz greift (Mutterschaft, Karenz, Behinderung und weitere, siehe Kopf). -/
  besondererSchutz : Wertung

/-- Ergebnis für eine Kündigung des Dienstgebers. `nichtGeregelt` heißt: § 61 Abs 1 erfasst die Kündigung noch nicht
(weniger als die Schutzfrist); es heißt nicht ‚erlaubt‘. -/
inductive Ergebnis where
  /-- § 61 Abs 1 erfasst den Fall nicht (Dauer unter der Schutzfrist). -/
  | nichtGeregelt
  /-- Rechtsunwirksam nach § 60 Abs 4 (fehlende Schriftform, fehlende Grundangabe, oder der Grund liegt nicht vor), aber
  nach § 61 Abs 3 wirksam, wenn sie nicht binnen eines Monats nach Zugang bei Gericht angefochten wird. Das ist nur
  die Folge nach diesem Gesetz; greift `besondererSchutz`, kann die Kündigung aus jenem Grund auch ohne Anfechtung unwirksam sein. -/
  | anfechtbar
  /-- Die Kündigung wirkt, weil Form, Angabe und Grund vorliegen und kein besonderer Kündigungsschutz greift. Annahme: Der Dienstgeber hat
  nicht unbegründet zugewartet (Verwirkung, siehe Kopf). -/
  | wirksam
  /-- Der Grund ist eine offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Schnittstelle: `offen` ist der einzige nicht entschiedene Ausgang. -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- § 61 Abs 1 mit § 60 Abs 4. Reihenfolge: erst die Schutzfrist (sonst `nichtGeregelt`), dann die feststehenden Mängel (Form,
Angabe, fehlender Grund), dann die offenen Lagen befristet (Lesart) und unkündbar (Lesart, § 61 Abs 2 lit f und g), dann Grund und
besonderer Kündigungsschutz. -/
def kuendigungsErgebnis (k : Kuendigung) : Ergebnis :=
  if k.dauerMonate < schutzfristMonate k.teilzeitUnterHaelfte then .nichtGeregelt
  else if !k.schriftlich || !k.grundAngegeben then .anfechtbar
  else if k.grundVorliegend = .nein then .anfechtbar
  else if k.befristet || k.unkuendbar then .offen
  else if k.grundVorliegend = .ja ∧ k.besondererSchutz = .nein then .wirksam
  else .offen

/-- Entlassung (§ 63 Abs 2 Satz 2): binnen fünf Werktagen ab Kenntnis gilt der Ausspruch `jedenfalls als unverzüglich`. Eingabe ist
die Zahl der Werktage, die der Aufrufer selbst aus dem Kalender zählt; das Modell rechnet sie nicht nach (eine Gegenrechnung wäre mit dem
Kalender in `Grundlagen/Fristende` zu machen). Danach bleibt die Frage `offen` (Lesart, nicht „nein“). -/
def unverzueglich (werktage : Nat) : Wertung :=
  if werktage ≤ 5 then .ja else .offen

/-- Entlassung: der wichtige Grund (Wertung) und die Unverzüglichkeit (Lesart) zusammen. -/
def entlassungsErgebnis (grund : Wertung) (werktage : Nat) : Wertung :=
  Wertung.und grund (unverzueglich werktage)

/-- Austritt (§ 63 Abs 5): Dienstunfähigkeit ist ein ausdrücklich genannter Fall (`insbesondere`); ohne ihn schweigt der Text
über andere Gründe, und das Ergebnis ist `offen`. -/
def austrittBegruendet (dienstunfaehig gesundheitUnmoeglich : Bool) : Wertung :=
  if dienstunfaehig || gesundheitUnmoeglich then .ja else .offen

/-- Der Stichtag `JJJJMMTT`, bis zu dem die Fassungen verglichen sind (Geltungsbeginn im Kopf): vor dem 16. 6. 2025 sagt das Modell nichts. -/
def geprueftAb : Nat := 20250616

/-- Ergebnis zu einem Stichtag: vor dem geprüften Zeitraum `none` (nicht geprüft), sonst das Ergebnis des Wortlauts. -/
def kuendigungsErgebnisAm (stichtag : Nat) (k : Kuendigung) : Option Ergebnis :=
  if stichtag < geprueftAb then none else some (kuendigungsErgebnis k)

/-! ## Sätze -/

/-- Die Grenzen der Staffel beidseitig: der letzte Wert noch in der kürzeren Frist, der erste in der nächsten (§ 62 Abs 1). -/
theorem noe_frist_grenzen :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧
    kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 23 = .monate 1 ∧ kuendigungsfrist 24 = .monate 2 ∧
    kuendigungsfrist 59 = .monate 2 ∧ kuendigungsfrist 60 = .monate 3 ∧
    kuendigungsfrist 119 = .monate 3 ∧ kuendigungsfrist 120 = .monate 4 ∧
    kuendigungsfrist 179 = .monate 4 ∧ kuendigungsfrist 180 = .monate 5 := by
  decide

/-- Monotonie: eine längere Dauer verkürzt die Kündigungsfrist nie (Rangordnung `Frist.rang`). -/
theorem noe_frist_monoton (a b : Nat) (h : a ≤ b) :
    (kuendigungsfrist a).rang ≤ (kuendigungsfrist b).rang := by
  unfold kuendigungsfrist
  repeat' split
  all_goals simp only [Frist.rang]
  all_goals omega

/-- Ausgewiesen: Ohne die frühere Dienstzeit gilt die eigene Dauer, und das Ergebnis ist die Staffel (Definition). -/
theorem frist_ohne_vordienst (n : Nat) : fristMitAnrechnung n none = kuendigungsfrist n := rfl

/-- Gleichung der Anrechnung: eine anrechenbare frühere Dienstzeit wird zu den vollen Monaten der eigenen Dauer addiert (§ 40 Abs 10). -/
theorem anrechnung_gleichung (n : Nat) (v : Vordienst) (h : v.anrechenbar = true) :
    fristMitAnrechnung n (some v) = kuendigungsfrist (n + v.monate) := by
  unfold fristMitAnrechnung
  simp [h]

/-- Grenze der Lücke: 42 Kalendertage sind noch anrechenbar, 43 nicht mehr. -/
theorem luecke_grenze :
    (Vordienst.anrechenbar { monate := 12, luecke := 42, gebietskoerperschaft := true, kuendigungOderZeitablauf := true } = true) ∧
    (Vordienst.anrechenbar { monate := 12, luecke := 43, gebietskoerperschaft := true, kuendigungOderZeitablauf := true } = false) := by
  decide

/-- Nicht anrechenbar, weil die Auflösung durch Austritt erfolgte: Es zählt nur die eigene Dauer (20 Monate, nicht 32). -/
theorem austritt_vordienst_nicht_angerechnet :
    fristMitAnrechnung 20 (some { monate := 12, luecke := 0, gebietskoerperschaft := true, kuendigungOderZeitablauf := false }) = .monate 1 := by
  decide

/-- Beispiel mit Anrechnung, das alle Annahmen erfüllt: 10 Monate eigene Dauer, 14 Monate früher bei einem Land, Lücke 30 Tage,
durch Kündigung beendet, ergeben 24 Monate und damit zwei Monate Frist (nicht 1 Monat). -/
theorem noe_beispiel_anrechnung :
    fristMitAnrechnung 10 (some { monate := 14, luecke := 30, gebietskoerperschaft := true, kuendigungOderZeitablauf := true })
      = .monate 2 := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Schutzfrist: ein Jahr (12 Monate) bei voller, zwei Jahre (24 Monate) bei halber Arbeitszeit. -/
theorem schutzfrist_grenzen :
    schutzfristMonate false = 12 ∧ schutzfristMonate true = 24 := by
  decide

/-- Vor der Schutzfrist schweigt § 61 Abs 1: `nichtGeregelt`, nie `wirksam` oder `anfechtbar`. -/
theorem nichtGeregelt_ist_nicht_wirksam (k : Kuendigung) (h : k.dauerMonate < schutzfristMonate k.teilzeitUnterHaelfte) :
    kuendigungsErgebnis k = .nichtGeregelt := by
  unfold kuendigungsErgebnis
  simp [h]

/-- Ohne Schriftform ist die Kündigung rechtsunwirksam (§ 60 Abs 4) und wirkt nur, wenn niemand anficht (§ 61 Abs 3). -/
theorem ohneSchriftform_anfechtbar (k : Kuendigung) (h : k.schriftlich = false)
    (hd : schutzfristMonate k.teilzeitUnterHaelfte ≤ k.dauerMonate) :
    kuendigungsErgebnis { k with grundVorliegend := .ja } = .anfechtbar := by
  unfold kuendigungsErgebnis
  have : ¬ (k.dauerMonate < schutzfristMonate k.teilzeitUnterHaelfte) := by omega
  simp [this, h]

/-- Beispiel, das alle Annahmen erfüllt: 14 Monate, Vollzeit, schriftlich mit Grund, Grund liegt vor: wirksam. -/
theorem noe_beispiel_wirksam :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := false, grundVorliegend := .ja, besondererSchutz := .nein } = .wirksam := by
  decide

/-- Beispiel für `anfechtbar` durch fehlenden Grund: 14 Monate, schriftlich, Grund nicht vorliegend (§ 60 Abs 4 mit § 61 Abs 2). -/
theorem beispiel_anfechtbar_grund :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := false, grundVorliegend := .nein, besondererSchutz := .nein } = .anfechtbar := by
  decide

/-- Beispiel für `offen`: 14 Monate, schriftlich mit Grund, Grund ist eine offene Wertung. -/
theorem noe_beispiel_offen :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := false, grundVorliegend := .offen, besondererSchutz := .nein } = .offen := by
  decide

/-- Greift besonderer Kündigungsschutz oder ist das offen, gibt das Modell die Kündigung nicht als wirksam aus. -/
theorem noe_schutz_nie_wirksam (k : Kuendigung) (h : k.besondererSchutz ≠ .nein) : kuendigungsErgebnis k ≠ .wirksam := by
  unfold kuendigungsErgebnis
  repeat' split
  all_goals simp_all

/-- Mit feststehendem Schutz bleibt eine sonst wirksame Kündigung `offen`. -/
theorem noe_schutz_offen :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := false, grundVorliegend := .ja, besondererSchutz := .ja } = .offen ∧
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := false, grundVorliegend := .ja, besondererSchutz := .offen } = .offen := by
  decide

/-- Befristet oder unkündbar: Jede der beiden Lagen für sich lässt eine sonst wirksame Kündigung `offen`. -/
theorem noe_befristet_oder_unkuendbar_offen :
    kuendigungsErgebnis { dauerMonate := 14, befristet := true, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := false, grundVorliegend := .ja, besondererSchutz := .nein } = .offen ∧
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := true, grundVorliegend := .ja, besondererSchutz := .nein } = .offen := by
  decide

/-- Halbe Arbeitszeit verlängert die Schutzfrist: 14 Monate reichen dann noch nicht (`nichtGeregelt`). -/
theorem teilzeit_verlaengert :
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := true, schriftlich := false, grundAngegeben := false, unkuendbar := false, grundVorliegend := .nein, besondererSchutz := .nein } = .nichtGeregelt := by
  decide

/-- Entlassung: am fünften Werktag ist die Unverzüglichkeit `ja`, am sechsten bleibt sie `offen` (nicht `nein`). -/
theorem unverzueglich_grenze : unverzueglich 5 = .ja ∧ unverzueglich 6 = .offen := by
  decide

/-- Nach dem fünften Werktag bleibt die Unverzüglichkeit `offen`, und mit einem feststehenden Grund ergibt das `offen`, nicht `nein` (Lesart). -/
theorem spaet_ist_offen (grund : Wertung) (h : grund = .ja) (w : Nat) (hw : 5 < w) :
    entlassungsErgebnis grund w = .offen := by
  subst h
  have : ¬ w ≤ 5 := by omega
  simp [entlassungsErgebnis, unverzueglich, this, Wertung.und]

/-- Ausgewiesen (entfaltet die Definition). Zweiter Fall des § 63 Abs 5: die Dienstleistung ohne Schaden für die Gesundheit nicht mehr fortsetzen: `ja`. -/
theorem noe_austritt_gesundheit : austrittBegruendet false true = .ja := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Ohne einen der beiden genannten Fälle bleibt der Austritt `offen`, nicht `nein`. -/
theorem noe_austritt_ohne_beispiel_offen : austrittBegruendet false false = .offen := by
  decide

/-- Vor dem geprüften Zeitraum sagt das Modell nichts: `none`, nie ein Ergebnis aus der heutigen Fassung. -/
theorem noe_vor_pruefzeitraum_none (k : Kuendigung) : kuendigungsErgebnisAm 20240101 k = none := by
  simp [kuendigungsErgebnisAm, geprueftAb]

/-- Ab dem geprüften Zeitraum gilt der Wortlaut: das Ergebnis ist das aus `kuendigungsErgebnis`. -/
theorem ab_pruefzeitraum_wortlaut (k : Kuendigung) : kuendigungsErgebnisAm 20260101 k = some (kuendigungsErgebnis k) := by
  simp [kuendigungsErgebnisAm, geprueftAb]

/-- Die Schutzfrist beidseitig am Ergebnis: 11 und 12 Monate bei voller, 23 und 24 bei weniger als halber Arbeitszeit. -/
theorem noe_schutzfrist_ergebnis_grenzen :
    kuendigungsErgebnis { dauerMonate := 11, befristet := false, teilzeitUnterHaelfte := false, schriftlich := false, grundAngegeben := false, unkuendbar := false, grundVorliegend := .offen, besondererSchutz := .nein } = .nichtGeregelt ∧
    kuendigungsErgebnis { dauerMonate := 12, befristet := false, teilzeitUnterHaelfte := false, schriftlich := false, grundAngegeben := false, unkuendbar := false, grundVorliegend := .offen, besondererSchutz := .nein } = .anfechtbar ∧
    kuendigungsErgebnis { dauerMonate := 23, befristet := false, teilzeitUnterHaelfte := true, schriftlich := false, grundAngegeben := false, unkuendbar := false, grundVorliegend := .offen, besondererSchutz := .nein } = .nichtGeregelt ∧
    kuendigungsErgebnis { dauerMonate := 24, befristet := false, teilzeitUnterHaelfte := true, schriftlich := false, grundAngegeben := false, unkuendbar := false, grundVorliegend := .offen, besondererSchutz := .nein } = .anfechtbar := by
  decide

/-- Am Stichtag: der 15. 6. 2025 liegt noch davor, der 16. 6. 2025 ist der erste geprüfte Tag. -/
theorem noe_stichtag_grenze :
    kuendigungsErgebnisAm 20250615 { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := false, grundAngegeben := false, unkuendbar := false, grundVorliegend := .offen, besondererSchutz := .nein } = none ∧
    (kuendigungsErgebnisAm 20250616 { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := false, grundAngegeben := false, unkuendbar := false, grundVorliegend := .offen, besondererSchutz := .nein }).isSome = true := by
  decide

/-- Feststehende Mängel und ein feststehend fehlender Grund gehen der offenen Lage (befristet, unkündbar) vor. -/
theorem noe_mangel_vor_offen :
    kuendigungsErgebnis { dauerMonate := 14, befristet := true, teilzeitUnterHaelfte := false, schriftlich := false, grundAngegeben := true, unkuendbar := false, grundVorliegend := .ja, besondererSchutz := .nein } = .anfechtbar ∧
    kuendigungsErgebnis { dauerMonate := 14, befristet := false, teilzeitUnterHaelfte := false, schriftlich := true, grundAngegeben := true, unkuendbar := true, grundVorliegend := .nein, besondererSchutz := .nein } = .anfechtbar := by
  decide

/-- Die Kündigungsfrist aus zwei Daten: der sechste Monat ab 15. Jänner ist mit Ablauf des 14. Juli voll. -/
theorem frist_aus_daten :
    kuendigungsfristZum ⟨2020, 1, 15⟩ ⟨2020, 7, 14⟩ = .wochen 1 ∧ kuendigungsfristZum ⟨2020, 1, 15⟩ ⟨2020, 7, 15⟩ = .wochen 2 := by
  decide

/-- Monotonie im Grund: eine entschiedene Wertung ändert ein schon entschiedenes Ergebnis nicht und macht kein entschiedenes offen. -/
theorem noe_grund_monoton (k : Kuendigung) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => kuendigungsErgebnis { k with grundVorliegend := w }) := by
  intro a b h
  rcases h with rfl | rfl
  · cases b <;> simp only [kuendigungsErgebnis] <;> repeat' split
    all_goals first | exact Or.inl rfl | exact Or.inr rfl | simp_all
  · exact Or.inr rfl

end AustrianLawLean.NOeLVBG.Kuendigung
