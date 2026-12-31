import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WG.Wehrpflicht

/-!
# Wehrdienstreform 2027: Zeitsoldat nach dem Grundwehrdienst, Milizübungen, Dienstfreistellung (§§ 21, 23, 45, 61 Abs 38 WG 2001)

Fassung: RIS, Fassung ab 1. Jänner 2027 (BGBl. I Nr. 127/2026, Wehrdienstreformgesetz), CC BY 4.0, gelesen am 30. Dezember 2026. WG 2001
§ 21 (`NOR40282379`), § 23 (`NOR40282380`), § 45 (`NOR40282385`), § 61 (`NOR40282388`). Zum Vergleich: die bis 31. Dezember 2026 geltenden
Fassungen § 21 (`NOR40262471`), § 23 (`NOR40218186`), § 45 (`NOR40262475`).

Zitate:
* **§ 23 Abs 1 WG 2001:** „Alle Wehrpflichtigen, die den Grundwehrdienst vollständig geleistet haben, sind unmittelbar im Anschluss an diesen
  zur Leistung eines Wehrdienstes als Zeitsoldat verpflichtet. Sie gelten mit Beginn des Tages, der dem Tag der Entlassung aus dem
  Grundwehrdienst folgt, als zum Wehrdienst als Zeitsoldat einberufen.“
* **§ 23 Abs 2 WG 2001:** „Die Dauer des Wehrdienstes als Zeitsoldat beträgt 1. einen Monat für alle Wehrpflichtige, die auf Grund ihrer
  Eignung für die Heranbildung zu einer Funktion in der Einsatzorganisation in Betracht kommen, 2. drei Monate für jene Wehrpflichtige, bei
  denen die Voraussetzungen nach Z 1 nicht vorliegen. Über die Dauer des Wehrdienstes als Zeitsoldat sind die Wehrpflichtigen spätestens bis
  zum Ablauf des dritten Monats des Grundwehrdienstes zu benachrichtigen.“
* **§ 23 Abs 3 WG 2001:** „Wehrpflichtige, bei denen die Voraussetzungen nach Abs. 2 Z 1 vorliegen, sind zur Leistung von Milizübungen im
  Ausmaß von 60 Tagen verpflichtet.“
* **§ 23 Abs 4 WG 2001:** „Sofern militärische Rücksichten nicht entgegenstehen, sind Wehrpflichtige mit Verpflichtung zur Leistung von
  Milizübungen nach Abs. 3 1. bis zum Ablauf des dritten Monats des Grundwehrdienstes über den voraussichtlichen Zeitpunkt ihrer erstmaligen
  Heranziehung zu diesen zu informieren und 2. frühestens zwölf Monate nach vollständiger Leistung des Grundwehrdienstes erstmalig zu diesen
  einzuberufen.“
* **§ 23 Abs 6 WG 2001:** „Die Dauer von Wehrdienstleistungen in einem Dienstverhältnis nach § 1 Abs. 3 Z 2 und einem Auslandseinsatzpräsenzdienst
  nach § 19 Abs. 1 Z 8 sind auf die Dauer des Wehrdienstes als Zeitsoldat anzurechnen.“
* **§ 21 Abs 1 letzter Satz WG 2001:** „Zu Milizübungen dürfen unselbständig Erwerbstätige ohne Zustimmung ihres Arbeitgebers, selbständig
  Erwerbstätige nach Maßgabe ihrer wirtschaftlichen Interessen, jeweils nur für insgesamt höchstens 30 Tage innerhalb von zwei Kalenderjahren
  herangezogen werden, sofern nicht aus zwingenden militärischen Erfordernissen eine längere Heranziehung erforderlich ist.“
* **§ 45 Abs 1a WG 2001:** „Wehrpflichtige im Grundwehrdienst haben, sofern zwingende militärische Interessen dem nicht entgegenstehen,
  Anspruch auf sieben Tage Dienstfreistellung.“
* **§ 61 Abs 38 WG 2001:** „Auf Wehrpflichtige, deren Eignung zum Wehrdienst durch Beschluss der Stellungskommission vor dem 1. Jänner 2027
  erstmalig mit „Tauglich“ festgestellt wurde, sind § 20, § 21 Abs. 3 und Abs. 4, § 23, § 24 Abs. 1, § 28 Abs. 5, § 38 Abs. 3, § 38b Abs. 3
  bis Abs. 6, § 45 und § 61 Abs. 3 in der bis zum Ablauf des 31. Dezember 2026 geltenden Fassung anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Wer zum ersten Mal vor dem 1. Jänner 2027 für „Tauglich“ befunden wurde, bleibt beim alten Recht (§ 61 Abs 38): kein verpflichtender
Zeitsoldat, keine Verpflichtung zu 60 Tagen Milizübungen aus § 23 Abs 3, keine sieben Tage nach § 45 Abs 1a. Alle anderen fallen unter die
neue Fassung. Eingabe ist der Tag des ersten Beschlusses „Tauglich“.

## Rechtsprechung

Keine Rechtsprechung zur neuen Fassung abgefragt (sie gilt erst ab 2027).

## Befunde

* **Ein Grundwehrdienst von sechs Monaten genügt nicht mehr (`pflichtmonate_neu`).** Wer ab 2027 erstmals tauglich ist, leistet nach dem
  Grundwehrdienst noch einen oder drei Monate als Zeitsoldat, zusammen also sieben oder neun Monate; wer die Eignung für eine Funktion hat,
  dazu 60 Tage Milizübungen.
* **Stichtag ist die erste Tauglichkeit, nicht die Einberufung (`altes_recht_trotz_spaeterer_einberufung`).** Wer 2026 tauglich war und erst
  2030 einrückt, leistet sechs Monate.

## Annahmen und Lesarten

* „bis zum Ablauf des dritten Monats“: der dritte Monat endet am Tag vor dem Tag, der dem Beginn des Grundwehrdienstes drei Monate später
  entspricht.
* „frühestens zwölf Monate nach vollständiger Leistung“: ab dem Tag, der der Entlassung zwölf Monate später entspricht.

## Nicht modelliert

* Die Gesamtdauer der Milizübungen (§ 21 Abs 1: 150, 120 und 30 Tage) samt der Anrechnung der 60 Pflichttage darauf (§ 23 Abs 5:
  „Die auf Grund einer Verpflichtung zur Leistung von Milizübungen nach Abs. 3 geleisteten Tage sind auf die Gesamtdauer nach § 21 Abs. 1
  Z 1 und 2 jeweils anzurechnen.“), die freiwillige Meldung samt Verständigungsfrist (§ 21 Abs 2) und die Verpflichtung durch
  Auswahlbescheid (§ 21 Abs 3 und 4).
* § 24 Abs 1 (Einberufung spätestens vier Wochen vorher, auch vor der neuerlichen Einberufung zum Wehrdienst als Zeitsoldat),
  § 28 Abs 5, § 38 Abs 3, § 38b Abs 3 bis 6 (Ausbildungsdienst) und § 45 außer Abs 1a.
* Die bis 31. Dezember 2026 geltende Fassung für Wehrpflichtige, die vorher erstmals tauglich waren (§ 61 Abs 38): Das Modul
  sagt nur, dass die neue Pflicht sie nicht trifft. Ihr freiwilliger Wehrdienst als Zeitsoldat (§ 23 alt, bis zu sechs, ausnahmsweise
  weitere vier Monate) ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 23, 45, 61 Abs 38 WG 2001 (Wehrdienstreform 2027) | `pflichtmonate_neu`, `altes_recht_trotz_spaeterer_einberufung`

namespace AustrianLawLean.WG.Grundwehrdienst

open Grundlagen Grundlagen.Wertung

/-- Erster Tag der Fassung nach BGBl. I Nr. 127/2026. -/
def abReform : Datum := ⟨2027, 1, 1⟩

/-- § 61 Abs 38: Gilt das alte Recht? `erstmalsTauglich`: Tag des ersten Beschlusses „Tauglich“ der Stellungskommission. -/
def altesRecht (erstmalsTauglich : Datum) : Bool := Datum.lt erstmalsTauglich abReform

/-- § 23 Abs 1 und 2: Monate verpflichtender Zeitsoldat nach vollständig geleistetem Grundwehrdienst. `eignung`: auf Grund der Eignung für
    eine Funktion in der Einsatzorganisation in Betracht. Nach altem Recht und ohne vollständigen Grundwehrdienst null Monate (keine Pflicht). -/
def zeitsoldatMonate (erstmalsTauglich : Datum) (gwdVollstaendig eignung : Bool) : Nat :=
  if altesRecht erstmalsTauglich || !gwdVollstaendig then 0 else if eignung then 1 else 3

/-- § 23 Abs 6: verbleibende Monate nach Anrechnung von Dienstverhältnis oder Auslandseinsatz. -/
def zeitsoldatRest (pflichtMonate angerechnet : Nat) : Nat := pflichtMonate - angerechnet

/-- § 20 Abs 2 mit § 23 Abs 2: Monate Grundwehrdienst und anschließender Zeitsoldat zusammen. -/
def pflichtdienstMonate (erstmalsTauglich : Datum) (eignung : Bool) : Nat :=
  Wehrpflicht.grundwehrdienstMonate + zeitsoldatMonate erstmalsTauglich true eignung

/-- § 23 Abs 2 letzter Satz und Abs 4 Z 1: Kommt die Benachrichtigung (über die Dauer, bzw. über die erste Milizübung) rechtzeitig, also bis
    zum Ablauf des dritten Monats des Grundwehrdienstes? -/
def benachrichtigungRechtzeitig (gwdBeginn information : Datum) : Bool := Datum.lt information (Datum.plusMonate gwdBeginn 3)

/-- § 23 Abs 3: Tage verpflichtender Milizübungen aus diesem Absatz (nach altem Recht keine aus § 23; die Pflicht nach § 21 Abs 3 über
    Auswahlbescheid bleibt unberührt). -/
def milizPflichtTage (erstmalsTauglich : Datum) (eignung : Bool) : Nat :=
  if altesRecht erstmalsTauglich || !eignung then 0 else 60

/-- § 23 Abs 4 Z 1: Genügt die Information über den voraussichtlichen Zeitpunkt der ersten Milizübung? `ja`, wenn sie bis zum
    Ablauf des dritten Monats kommt; später nur, soweit militärische Rücksichten entgegenstehen (dann gilt die Pflicht nicht). -/
def milizInformationGenuegt (gwdBeginn information : Datum) (ruecksichtenEntgegen : Wertung) : Wertung :=
  (Wertung.ofBool (benachrichtigungRechtzeitig gwdBeginn information)).oder ruecksichtenEntgegen

/-- § 23 Abs 4 Z 2: Darf die erste Milizübung nach Abs 3 an `tag` beginnen? Frühestens zwölf Monate nach vollständig geleistetem
    Grundwehrdienst (`gwdEnde`: Tag der Entlassung), „sofern militärische Rücksichten nicht entgegenstehen“: Stehen sie entgegen,
    gilt die Schranke nicht. -/
def ersteMilizuebungZulaessig (gwdEnde tag : Datum) (ruecksichtenEntgegen : Wertung) : Wertung :=
  (Wertung.ofBool (Datum.le (Datum.plusMonate gwdEnde 12) tag)).oder ruecksichtenEntgegen

/-- § 21 Abs 1 letzter Satz: Wer wird zu Milizübungen herangezogen? -/
inductive Erwerbsstatus where
  | unselbstaendig
  | selbstaendig
  /-- Weder noch (Studierende, Arbeitslose und andere). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 21 Abs 1 letzter Satz: Lässt dieser Satz die Heranziehung im Umfang von `tage` innerhalb von zwei Kalenderjahren zu? `none`:
    Der Satz setzt für diesen Fall keine Grenze (unselbständig mit Zustimmung des Arbeitgebers, sonstige Personen, vor 2027
    Selbständige); ob eine andere Regel greift, sagt das nicht. Bei Unselbständigen ohne Zustimmung gilt die Grenze von 30 Tagen,
    bei Selbständigen ab 2027 dazu „nach Maßgabe ihrer wirtschaftlichen Interessen“ (Wertung `interessenGewahrt`). Darüber nur, wenn
    zwingende militärische Erfordernisse es verlangen. -/
def milizuebungInZweiJahren (stichtag : Datum) (status : Erwerbsstatus) (zustimmungArbeitgeber : Bool) (interessenGewahrt : Wertung)
    (tage : Nat) (zwingendErforderlich : Wertung) : Option Wertung :=
  let grenze : Wertung := if tage ≤ 30 then .ja else zwingendErforderlich
  match status with
  | .unselbstaendig => if zustimmungArbeitgeber then none else some grenze
  | .selbstaendig => if Datum.lt stichtag abReform then none else some (interessenGewahrt.und grenze)
  | .sonstige => none

/-- § 21 Abs 3 Satz 3: Höchstens 12 vH der Stellungspflichtigen eines Jahres dürfen zu weiteren Milizübungen verpflichtet werden (samt
    Freiwilligen). -/
def anteilZulaessig (verpflichtetUndFreiwillige stellungspflichtige : Nat) : Bool :=
  decide (verpflichtetUndFreiwillige * 100 ≤ 12 * stellungspflichtige)

/-- § 21 Abs 3 Satz 2: Letzter Tag, an dem der Auswahlbescheid ergehen darf (zwei Jahre nach der Entlassung). -/
def auswahlBis (gwdEnde : Datum) : Datum := Datum.plusMonate gwdEnde 24

/-- § 45 Abs 1a: Tage Dienstfreistellung im Grundwehrdienst. `zwingendEntgegen`: Wertung, ob zwingende militärische Interessen
    entgegenstehen. Nach altem Recht kein solcher Anspruch. -/
def dienstfreistellungTage (erstmalsTauglich : Datum) (zwingendEntgegen : Wertung) : Option Nat :=
  if altesRecht erstmalsTauglich then some 0
  else match zwingendEntgegen with
    | .nein => some 7
    | .ja => some 0
    | .offen => none

/-- **Satz:** Ab 2027 erstmals Tauglich: 6 + 1 oder 6 + 3 Monate, 60 Tage Milizübungen nur mit Eignung; vorher 6 Monate. -/
theorem pflichtmonate_neu :
    pflichtdienstMonate ⟨2027, 1, 1⟩ true = 7 ∧ pflichtdienstMonate ⟨2027, 1, 1⟩ false = 9 ∧
    pflichtdienstMonate ⟨2026, 12, 31⟩ false = 6 ∧ milizPflichtTage ⟨2027, 1, 1⟩ true = 60 ∧
    milizPflichtTage ⟨2027, 1, 1⟩ false = 0 ∧ milizPflichtTage ⟨2026, 12, 31⟩ true = 0 := by
  decide +kernel

/-- **Satz:** Stichtag ist die erste Tauglichkeit: Wer 2026 tauglich war, bleibt beim alten Recht, auch wenn er viel später einrückt. -/
theorem altes_recht_trotz_spaeterer_einberufung (gwd eignung : Bool) :
    zeitsoldatMonate ⟨2026, 6, 1⟩ gwd eignung = 0 := by
  cases gwd <;> cases eignung <;> decide

example :
    zeitsoldatMonate ⟨2027, 3, 1⟩ false true = 0 ∧ zeitsoldatRest 3 2 = 1 ∧ zeitsoldatRest 1 3 = 0 ∧
    benachrichtigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = true ∧ benachrichtigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ = false ∧
    ersteMilizuebungZulaessig ⟨2027, 9, 30⟩ ⟨2028, 9, 29⟩ .nein = .nein ∧
    ersteMilizuebungZulaessig ⟨2027, 9, 30⟩ ⟨2028, 9, 30⟩ .nein = .ja ∧
    ersteMilizuebungZulaessig ⟨2027, 9, 30⟩ ⟨2028, 9, 29⟩ .offen = .offen ∧
    ersteMilizuebungZulaessig ⟨2027, 9, 30⟩ ⟨2028, 9, 29⟩ .ja = .ja ∧
    milizInformationGenuegt ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ .nein = .ja ∧ milizInformationGenuegt ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ .nein = .nein ∧
    milizInformationGenuegt ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ .offen = .offen ∧
    milizuebungInZweiJahren ⟨2027, 1, 1⟩ .unselbstaendig false .ja 30 .nein = some .ja ∧
    milizuebungInZweiJahren ⟨2027, 1, 1⟩ .unselbstaendig false .ja 31 .nein = some .nein ∧
    milizuebungInZweiJahren ⟨2027, 1, 1⟩ .unselbstaendig false .ja 31 .offen = some .offen ∧
    milizuebungInZweiJahren ⟨2027, 1, 1⟩ .unselbstaendig true .ja 31 .nein = none ∧
    milizuebungInZweiJahren ⟨2027, 1, 1⟩ .selbstaendig false .ja 30 .nein = some .ja ∧
    milizuebungInZweiJahren ⟨2027, 1, 1⟩ .selbstaendig false .offen 30 .nein = some .offen ∧
    milizuebungInZweiJahren ⟨2026, 12, 31⟩ .selbstaendig false .ja 30 .nein = none ∧
    milizuebungInZweiJahren ⟨2027, 1, 1⟩ .sonstige false .ja 31 .nein = none ∧
    anteilZulaessig 12 100 = true ∧ anteilZulaessig 13 100 = false ∧ auswahlBis ⟨2027, 9, 30⟩ = ⟨2029, 9, 30⟩ ∧
    dienstfreistellungTage ⟨2027, 1, 1⟩ .nein = some 7 ∧ dienstfreistellungTage ⟨2027, 1, 1⟩ .offen = none ∧
    dienstfreistellungTage ⟨2027, 1, 1⟩ .ja = some 0 ∧ dienstfreistellungTage ⟨2026, 12, 31⟩ .nein = some 0 := by
  decide +kernel

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : anteilZulaessig 1200 10000 = true ∧ anteilZulaessig 1201 10000 = false := by decide

end AustrianLawLean.WG.Grundwehrdienst
