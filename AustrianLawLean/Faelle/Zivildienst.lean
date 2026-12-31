import AustrianLawLean.WG.Wehrpflicht
import AustrianLawLean.WG.Stellung
import AustrianLawLean.WG.Aufschub
import AustrianLawLean.ZDG.Zivildiensterklaerung
import AustrianLawLean.ZDG.Dauer
import AustrianLawLean.APSG.Kuendigungsschutz
import AustrianLawLean.APSG.Fristen
import AustrianLawLean.ArbVG.Kuendigungsanfechtung

/-!
# Fall 7.9: Grundwehrdienst oder Zivildienst, und was der Chef dazu sagt

## Sachverhalt

Jonas, österreichischer Staatsbürger, ist am 20. August 2007 geboren und Elektriker bei einer privaten
GmbH (30 Monate im Betrieb, Betriebsrat vorhanden). Bei der Stellung am 15. Jänner 2026 stimmen der
Vorsitzende, der Arzt und die Psychologin der Stellungskommission für „tauglich“. Die Behörde teilt ihm am
20. Jänner 2027 mit, dass ihm der Einberufungsbefehl zum Grundwehrdienst am 10. Februar 2027 zugestellt
wird; einberufen ist er für den 5. Juli 2027. Jonas überlegt, lieber Zivildienst zu leisten. Er könnte die
Zivildiensterklärung am 5. Februar abgeben, spätestens aber am 7. Februar; am 9. Februar wäre es zu
spät. Dann fragt er sich, wie lang beide Dienste dauern, ob er seine Meisterklasse (abends, schon
begonnen) vorher abschließen darf und ob sein Chef ihm kündigen darf, wenn er den Einberufungsbefehl
am 12. Februar 2027 mitteilt.

## Was der Fall zeigt

Drei Gesetze arbeiten Hand in Hand, ein viertes (ArbVG) springt danach ein:
* **Wehrpflicht und Stellung (WG 2001 §§ 10, 17, 18):** Jonas ist seit dem 17. Geburtstag wehrpflichtig
  (20. August 2024) und stellungspflichtig; die Stellungskommission stellt „tauglich“ fest, weil der
  Arzt zustimmt (`jonas_stellung`).
* **Das Recht auf Zivildienst ruht zwei Tage vor der Zustellung (ZDG § 1 Abs 2):** Am 7. Februar 2027
  wirkt die Erklärung, am 8. und 9. Februar ruht das Recht und die Erklärung wäre mangelhaft (§ 5a Abs 1
  Z 3 ZDG); die Zivildienstpflicht tritt am Tag der mängelfreien Erklärung ein (`jonas_erklaerung`).
* **Dauer:** Der Grundwehrdienst dauert sechs Monate (WG 2001 § 20), der ordentliche Zivildienst bei
  Antritt im Oktober 2027 neun Monate (ZDG § 1 Abs 5 Z 1) (`jonas_dauer`).
* **Aufschub (WG 2001 § 26 Abs 3):** Jonas hat die Meisterklasse vor der Einberufung begonnen; eine
  Unterbrechung wäre eine außerordentliche Härte (Annahme). Der Aufschub reicht bis zum Abschluss, nie über
  den 15. September 2035 (das Jahr, in dem er 28 wird, `jonas_aufschub`).
* **Arbeitsplatz (APSG §§ 12, 13):** Teilt Jonas dem Chef am 12. Februar 2027 mit, dass er den Grundwehrdienst
  vom 5. Juli 2027 bis 4. Jänner 2028 leistet, ist eine Kündigung am 20. Februar ohne Zustimmung des Gerichts
  rechtsunwirksam. Der Schutz endet am 4. Februar 2028. Danach greift das Arbeitsverfassungsgesetz: Eine
  Kündigung am 1. März 2028 ist vom APSG nicht erfasst; mit Widerspruch des Betriebsrats kann Jonas sie
  wegen Sozialwidrigkeit anfechten (§ 105 Abs 3 Z 2 ArbVG, wenn der Betriebsinhaber nichts nachweist).
  Während des APSG-Schutzes sind die §§ 105 bis 107 ArbVG nach § 12 Abs 7 APSG dagegen nicht anwendbar
  (`jonas_arbeitsplatz`, `APSG.Kuendigungsschutz.apsg_schutz_schliesst_arbvg_aus`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
WG 2001 § 10 (`NOR40218180`), § 17 (`NOR40155277`), § 18 (`NOR40155278`), § 19 (`NOR40155280`), § 20
(`NOR40218184`), § 26 (`NOR40218189`); ZDG § 1 (`NOR40282446`), § 5 (`NOR40282449`), § 5a
(`NOR40211678`), § 7 (`NOR40282451`); APSG § 1 (`NOR40232287`), § 3 (`NOR40065150`), § 5
(`NOR40047443`), § 6 (`NOR40047444`), § 7 (`NOR12115415`), § 12 (`NOR40047448`), § 13
(`NOR40065151`); ArbVG § 105 (siehe `ArbVG.Kuendigungsanfechtung`).

## Nicht modelliert

* Ob die Gewissensgründe echt sind (das Gesetz verlangt keine Prüfung der Erklärung auf Gewissensgründe),
  die Einberufung selbst (Bescheid, Termin), der Zuweisungsbescheid zum Zivildienst und die Wahl der
  Einrichtung; der Arbeitgeber muss beim Zivildienst nicht anders behandelt werden: Der Schutz nach APSG
  gilt gleichermaßen (`Dienstart.zivildienst`), das Beispiel rechnet nur den Grundwehrdienst.
* Familienbeihilfe: Die Verlängerung bis zur Vollendung des 25. Lebensjahres wegen Präsenz-, Ausbildungs-
  oder Zivildienstes (§ 2 Abs 1 lit g FLAG) ist in `FLAG.Familienbeihilfe` nicht modelliert; der Fall
  rechnet sie daher nicht. Genauso Entgelt, Urlaub, Abfertigung im Dienst (AVRAG § 11 Abs 3, BMSVG).
* Dass „außerordentliche Härte“ vorliegt, ist eine Annahme des Falls; ebenso, ob eine Erklärung
  auch nach § 5a Abs 1 Z 1 und 2 ZDG mangelhaft wäre (Verurteilung, Wachkörper): nicht gegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.9: WG 2001, ZDG, APSG, ArbVG § 105 | `jonas_stellung`, `jonas_erklaerung`, `jonas_aufschub`, `jonas_arbeitsplatz`

namespace AustrianLawLean.Faelle.Zivildienst

open Grundlagen
open WG
open ZDG
open APSG

/-- Jonas, geboren am 20. August 2007. -/
def jonas : Wehrpflicht.Person :=
  { geburt := ⟨2007, 8, 20⟩, oesterreicher := true, maennlich := true }

/-- Teil 1: Wehrpflichtig ab dem 17. Geburtstag (20. August 2024), am Tag davor noch nicht. Die Stellung
    endet mit „tauglich“, wenn alle drei Mitglieder da sind und der Arzt zustimmt; stimmt der Arzt nicht
    zu, gibt es keinen gültigen Beschluss „Tauglich“. Als Wehrpflichtiger ist er stellungspflichtig. -/
theorem jonas_stellung :
    Wehrpflicht.wehrpflichtig jonas ⟨2024, 8, 19⟩ = false ∧
    Wehrpflicht.wehrpflichtig jonas ⟨2024, 8, 20⟩ = true ∧
    Stellung.stellungspflichtig (Wehrpflicht.wehrpflichtig jonas ⟨2026, 1, 15⟩) false none = true ∧
    Stellung.beschluss true .tauglich .tauglich .tauglich = some .tauglich ∧
    Stellung.beschluss true .tauglich .untauglich .tauglich = none := by
  decide

/-- Die Lage am 10. Februar 2027: Der Einberufungsbefehl wird zugestellt. -/
def lage : Zivildiensterklaerung.Lage := { zustellung := some ⟨2027, 2, 10⟩ }

/-- Teil 2: Die Information kam am 20. Jänner, genau 21 Tage vor der Zustellung (das genügt: „mindestens 21 Tage“). Am 5. und am
    7. Februar wirkt die Zivildiensterklärung sofort; am 8. und 9. Februar ruht das Recht und sie wäre
    mangelhaft; die Zivildienstpflicht tritt nie für einen Untauglichen ein. -/
theorem jonas_erklaerung :
    Zivildiensterklaerung.informationRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 2, 10⟩ = true ∧
    Zivildiensterklaerung.ausgang lage ⟨2027, 2, 5⟩ = .zivildienstpflichtAb ⟨2027, 2, 5⟩ ∧
    Zivildiensterklaerung.ausgang lage ⟨2027, 2, 7⟩ = .zivildienstpflichtAb ⟨2027, 2, 7⟩ ∧
    Zivildiensterklaerung.ausgang lage ⟨2027, 2, 8⟩ = .nichtEingetreten [.ausschlussRuhen] ∧
    Zivildiensterklaerung.ausgang lage ⟨2027, 2, 9⟩ = .nichtEingetreten [.ausschlussRuhen] ∧
    Zivildiensterklaerung.ausgang { lage with eignung := .untauglich } ⟨2027, 2, 5⟩
      = .nichtEingetreten [.nichtTauglich] := by
  decide

/-- Teil 3: Grundwehrdienst sechs Monate, ordentlicher Zivildienst bei Antritt am 1. Oktober 2027
    neun Monate (drei Monate länger). Hätte Jonas schon drei Monate Präsenzdienst hinter sich, wären es
    noch sechs Monate Zivildienst. Jonas war 2026 tauglich: Für seinen Grundwehrdienst gälte das alte Wehrrecht (§ 61 Abs 38 WG 2001). -/
theorem jonas_dauer :
    Wehrpflicht.grundwehrdienstMonate = 6 ∧
    Dauer.dauerMonate { antritt := ⟨2027, 10, 1⟩ } = 9 ∧
    Dauer.dauerMonate { antritt := ⟨2027, 10, 1⟩ } = Wehrpflicht.grundwehrdienstMonate + 3 ∧
    Dauer.dauerMonate { antritt := ⟨2027, 10, 1⟩, praesenzMonate := 3 } = 6 := by
  decide

/-- Teil 4: Aufschub für die Meisterklasse (Z 2: Ausbildung vor der Einberufung begonnen, Unterbrechung
    wäre eine außerordentliche Härte), obwohl Jonas schon binnen eines Jahres einberufen wurde (kein
    Aufschub nach Z 1). Schließt er sie am 30. Juni 2029 ab, dauert der Aufschub bis dahin; einen
    Abschluss erst 2040 deckt er nur bis 15. September 2035 (Jahr der Vollendung des 28. Lebensjahres).
    Ohne Antrag gibt es keinen Aufschub. -/
theorem jonas_aufschub :
    Aufschub.aufschub .tauglich false true
      { einberufenBinnenJahr := true, bedeutenderNachteil := true,
        ausbildungVorEinberufungBegonnen := true, aussergewoehnlicheHaerte := true } = .zuGewaehren ∧
    Aufschub.aufschub .tauglich false false
      { einberufenBinnenJahr := true, bedeutenderNachteil := true,
        ausbildungVorEinberufungBegonnen := true, aussergewoehnlicheHaerte := true } = .nichtGewaehrt ∧
    Aufschub.aufschubEnde jonas.geburt ⟨2029, 6, 30⟩ = some ⟨2029, 6, 30⟩ ∧
    Aufschub.aufschubEnde jonas.geburt ⟨2040, 6, 30⟩ = some ⟨2035, 9, 15⟩ := by
  decide

/-- Jonas' Grundwehrdienst vom 5. Juli 2027 bis 4. Jänner 2028 (sechs Monate). -/
def dienst : Kuendigungsschutz.Dienst :=
  { art := .praesenz .grundwehrdienst, beginn := ⟨2027, 7, 5⟩, ende := ⟨2028, 1, 4⟩ }

/-- Der Chef kündigt am 20. Februar 2027, nachdem Jonas ihm am 12. Februar den Einberufungsbefehl
    (zugestellt am 10. Februar) mitgeteilt hat. -/
def kuendigung : Kuendigungsschutz.Beendigung :=
  { tag := ⟨2027, 2, 20⟩, erlassung := ⟨2027, 2, 10⟩, mitteilungAnArbeitgeber := some ⟨2027, 2, 12⟩ }

/-- Jonas' Kündigungsanfechtung nach ArbVG: 30 Monate im Betrieb, der Betriebsrat widerspricht, wesentliche
    Interessen sind beeinträchtigt, der Betriebsinhaber weist nichts nach (`personRechtfertigt` und
    `betriebRechtfertigt` `nein`; seit AP 209c Gruppe 7 Wertungen, ohne Angabe `offen`); kein verpöntes Motiv
    behauptet. -/
def anfechtung : ArbVG.Kuendigungsanfechtung.Kuendigung :=
  { monateImBetrieb := 30, brStellung := .widerspruch, wesentlicheInteressenBeeintraechtigt := .ja,
    personRechtfertigt := .nein, betriebRechtfertigt := .nein }

/-- Teil 5: Die Kündigung vom 20. Februar 2027 ist ohne Zustimmung des Gerichts rechtsunwirksam; der
    Schutz endet am 4. Februar 2028 (ein Monat nach der Entlassung am 4. Jänner), die Kündigungsfrist
    einer laufenden Kündigung würde um 184 Tage gestreckt. Am 1. März 2028 liegt die Kündigung
    außerhalb des Schutzes; mit Zustimmung des Gerichts (Abs 3) wäre die Kündigung im Schutzzeitraum
    vom APSG nicht gehindert. Die Anfechtung nach ArbVG führt dann zur Sozialwidrigkeit. -/
theorem jonas_arbeitsplatz :
    Kuendigungsschutz.wirkung .privatrechtlich dienst kuendigung = .rechtsunwirksam ∧
    Kuendigungsschutz.wirkung .privatrechtlich dienst { kuendigung with gerichtlicheZustimmung := true }
      = .nichtGehindertGerichtZugestimmt ∧
    Kuendigungsschutz.schutzEnde dienst = Datum.toTag ⟨2028, 2, 4⟩ ∧
    Kuendigungsschutz.wirkung .privatrechtlich dienst { kuendigung with tag := ⟨2028, 3, 1⟩ }
      = .ausserhalbDesSchutzes ∧
    Fristen.hemmungTage dienst.beginn dienst.ende = 184 ∧
    Kuendigungsschutz.arbvgAusgeschlossen (Kuendigungsschutz.wirkung .privatrechtlich dienst kuendigung)
      = true ∧
    Kuendigungsschutz.arbvgAusgeschlossen
      (Kuendigungsschutz.wirkung .privatrechtlich dienst { kuendigung with tag := ⟨2028, 3, 1⟩ }) = false ∧
    ArbVG.Kuendigungsanfechtung.ausgang anfechtung = .unwirksamWegenSozialwidrigkeit := by
  decide

end AustrianLawLean.Faelle.Zivildienst
