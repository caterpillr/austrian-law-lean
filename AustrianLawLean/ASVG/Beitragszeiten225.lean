import AustrianLawLean.ASVG.Verjaehrung68
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Beitragszeiten in der Pensionsversicherung (§§ 224 bis 226 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 224 (`NOR12115889`), § 225
(`NOR40264352`), § 226 (`NOR40070985`).

Zitate:
* **§ 225 Abs 1 Z 1 lit a ASVG:** „von jenem Tag einer die Pflichtversicherung begründenden Beschäftigung oder eines Lehr- oder
  Ausbildungsverhältnisses an, ab dem für diese Zeiten das Recht auf Feststellung der Verpflichtung zur Zahlung von Beiträgen noch
  nicht verjährt war (§ 68 Abs. 1),“
* **§ 225 Abs 1 Z 1 lit b ASVG:** „sonst von jenem Tag einer die Pflichtversicherung begründenden Beschäftigung oder eines
  Lehr- oder Ausbildungsverhältnisses an, ab dem für diese Zeiten verjährte Beiträge wirksam (§ 230) nachentrichtet worden sind
  (§ 68a);“
* **§ 225 Abs 1 Z 2 ASVG:** „Zeiten einer Pflichtversicherung in der Pensionsversicherung auf Grund einer selbständigen
  Erwerbstätigkeit (§ 4 Abs. 3 in der am 31. Dezember 1999 geltenden Fassung), sofern die Beiträge wirksam (§ 230) entrichtet
  worden sind;“
* **§ 225 Abs 1 Z 3 ASVG:** „Zeiten einer freiwilligen Versicherung, wenn die Beiträge innerhalb von zwölf Monaten nach Ablauf
  des Beitragszeitraumes, für den sie gelten sollen, oder auf Grund einer nachträglichen Selbstversicherung nach § 18 oder § 18a
  in Verbindung mit § 669 Abs. 3 wirksam (§ 230) entrichtet worden sind;“
* **§ 225 Abs 1 Z 8 ASVG:** „Zeiten einer Familienhospizkarenz, in denen ein Beitrag auf Grund des § 29 Abs. 2 AlVG oder des
  § 32 Abs. 1 AlVG entrichtet wurde.“
* **§ 225 Abs 2 Satz 1 ASVG:** „Die im Abs. 1 für die Entrichtung von Beiträgen gesetzten Fristen verlängern sich um die Zeit
  eines Verfahrens, das zur Entscheidung über die Versicherungspflicht oder über die Versicherungsberechtigung für den Zeitraum,
  für den die Beiträge entrichtet werden, eingeleitet worden ist.“
* **§ 225 Abs 5 Satz 1 ASVG:** „Abweichend von Abs. 1 Z 1 lit. a sind in den Fällen der Pflichtversicherung gemäß § 4 Abs. 4,
  wenn Beiträge für volle Kalendermonate gezahlt wurden, und in den Fällen der Pflichtversicherung jener Personen, die gemäß § 5
  Abs. 1 Z 2 nicht von der Vollversicherung ausgenommen und auf die die Sonderbestimmungen über die Pflichtversicherung bei
  doppelter oder mehrfacher geringfügiger Beschäftigung anzuwenden sind, Zeiten der Pflichtversicherung in einem Kalendermonat
  als Beitragszeiten vom Beginn bis zum Ende dieses Kalendermonates im Ausmaß von 30 Tagen anzusehen.“
* **§ 225 Abs 5 Satz 2 ASVG:** „Das Gleiche gilt für Zeiten der Selbstversicherung nach § 19a.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §225‘: 9 Treffer). VwGH und VfGH nicht abgefragt.
* **OGH RS0083640** (`ECLI:AT:OGH0002:1992:RS0083640`): »Durch die Bezugnahme des § 225 Abs 1 ASVG auf § 68 ASVG wird bewirkt,
  dass für den fünfjährigen Zeitraum, für den die Kassen maximal die Zahlungsverpflichtung feststellen können, im Fall der
  tatsächlichen nachträglichen Beitragszahlung auch Beitragszeiten erworben werden können.« Er nennt die Nachzahlung; der geltende
  Wortlaut der lit a verlangt sie nicht.
* **OGH RS0126289** (`ECLI:AT:OGH0002:2010:RS0126289`): »Nach der nunmehrigen Fassung des § 225 Abs 1 ASVG trägt der Versicherte
  das Eintreibungsrisiko nicht mehr.« Die Entscheidungen betreffen den Schadenersatz gegen den Arbeitgeber.
* **OGH RS0120159** (`ECLI:AT:OGH0002:2005:RS0120159`): »Die vom Kläger nachträglich erworbenen Beitragszeiten (§ 225 Abs 3 ASVG)
  gelten erst in dem Zeitpunkt des Einlangens des entrichteten Beitrages als „erworben",« (zum inzwischen aufgehobenen Abs 3).

## Befunde

* Fehlt die Anmeldung, beginnt die Feststellungsverjährung nach § 68 Abs 1 nicht zu laufen; dann zählt die versicherte
  Beschäftigung als Beitragszeit, auch wenn niemand gezahlt hat (`asvg_beitragszeit_ohne_meldung`).

## Annahmen

* Die Fassung gilt ab dem 20. Juli 2024; für einen früheren Prüfungs- oder Zahltag ist die Antwort `offen`.
* Z 1: Ob die Verpflichtung noch festgestellt werden konnte, rechnet `ASVG.Verjaehrung68` für den Prüfungstag, den die Aufruferin
  bestimmt. Die Wirksamkeit der Zahlung nach § 230 ist eine Eingabe (`ASVG.VersicherungsmonatPension231`).
* Z 3: Die zwölf Monate laufen nach dem Zivilrecht mit offener Verschiebung des Endes (wie bei § 68). Ein Verfahren nach Abs 2
  verlängert, wenn es vor dem rechnerischen Ende eingeleitet wurde; für später eingeleitete Verfahren ist die Antwort `offen`.

## Nicht modelliert

@nicht-modelliert p224/t1: Begriffsbestimmung der Versicherungszeiten als Verweis auf §§ 225 bis 229
@nicht-modelliert p225/abs1/z4: reine Anknüpfung an einen geleisteten Überweisungsbetrag
@nicht-modelliert p225/abs1/z5: Rückzahlung von Überweisungsbeträgen und erstatteten Beiträgen früherer Dienstverhältnisse, Übergang zwischen Systemen
@nicht-modelliert p225/abs1/z6: reine Anknüpfung an einen geleisteten Überweisungsbetrag nach §§ 314, 314a
@nicht-modelliert p225/abs1/z7: reine Anknüpfung an einen Anrechnungs- oder Überweisungsbetrag nach Bezügerecht
@nicht-modelliert p225/abs2/satz2: Anmerkung über den aufgehobenen Abs 3
@nicht-modelliert p225/abs4: Zuordnung zu den Zweigen der Pensionsversicherung
@nicht-modelliert p226/abs1: Beitragszeiten vor 1956 nach dem damaligen Recht (alte Zeiten, Katalog-Regel)
@nicht-modelliert p226/abs2: Beitragszeiten vor 1956 (alte Zeiten, Katalog-Regel)
@nicht-modelliert p226/abs4: Zuordnung alter Zeiten zu den Zweigen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 224 bis 226 ASVG (Beitragszeiten), OGH RS0083640, RS0126289 | `asvg_beitragszeit_ohne_meldung`, `asvg_freiwillig_zwoelf_monate`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Beitragszeiten225

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.ASVG.Verjaehrung68 (Lauf feststellungNochMoeglich mitHemmung)

/-- Ab diesem Tag gilt die gelesene Fassung des § 225. -/
def fassungAb : Datum := ⟨2024, 7, 20⟩

/-- Die modellierten Gründe des § 225 Abs 1, warum Zeiten nach 1955 Beitragszeiten sind. -/
inductive Grund where
  /-- Z 1: Pflichtversicherung als Dienstnehmer (auch Lehre oder Ausbildung): lit a, ob die Verpflichtung festgestellt werden kann,
  sonst lit b, ob die verjährten Beiträge wirksam nachentrichtet sind. -/
  | pflicht (feststellungMoeglich verjaehrtWirksamNachentrichtet : Wertung)
  /-- Z 2: Pflichtversicherung aus selbständiger Erwerbstätigkeit (§ 4 Abs 3 in der Fassung vom 31. 12. 1999). -/
  | selbstaendig (beitraegeWirksamEntrichtet : Wertung)
  /-- Z 2a: Teilversicherung nach § 8 Abs 1 Z 2 lit a bis g, j, k oder AlVG, für die Bund, Ministerium, AMS oder Fonds zahlen. -/
  | teilversicherung (beitraegeZuZahlenVonOeffentlichen : Bool)
  /-- Z 3: freiwillige Versicherung. -/
  | freiwillig (binnenFrist : Wertung) (nachtraeglicheSelbstversicherung : Bool) (wirksam : Wertung)
  /-- Z 8: Familienhospizkarenz. -/
  | familienhospiz (beitragNachAlVGEntrichtet : Wertung)
  deriving DecidableEq

/-- § 225 Abs 1: Sind die Zeiten am Tag `zeit` Beitragszeiten? `tag`: Prüfungstag. Vor der gelesenen Fassung `offen`, ebenso für
Zeiten vor 1956 (dort gilt § 226). Die Ziffern 4 bis 7 (Überweisungsbeträge) und
Zeiten vor 1956 rechnet das Modell nicht; für sie steht nichts hier.

    @key p225/abs1/satz1
    @key p225/abs1/z1
    @key p225/abs1/z2
    @key p225/abs1/z2a
    @key p225/abs1/z3
    @key p225/abs1/z8 -/
def istBeitragszeit (tag zeit : Datum) (g : Grund) : Wertung :=
  seit fassungAb tag (if zeit.lt ⟨1956, 1, 1⟩ then offen else match g with
    | .pflicht festgestellt nachentrichtet => oder festgestellt nachentrichtet
    | .selbstaendig w => w
    | .teilversicherung oeffentlich => if oeffentlich then ja else offen
    | .freiwillig frist nach18 wirksam => und (oder frist (ofBool nach18)) wirksam
    | .familienhospiz w => w)

/-- § 225 Abs 1 Z 3 mit Abs 2: Wurde binnen zwölf Monaten nach Ablauf des Beitragszeitraums gezahlt? `verfahren`: Beginn und Ende
eines Verfahrens über Versicherungspflicht oder -berechtigung für diesen Zeitraum (Ende `none`: es läuft noch).

    @key p225/abs1/z3
    @key p225/abs2/satz1 -/
def binnenZwoelfMonaten (k : Fristkalender) (zeitraumEnde zahlung : Datum) (verfahren : Option (Datum × Option Datum)) : Wertung :=
  let rechnerisch := zeitraumEnde.plusMonate 12
  match mitHemmung zeitraumEnde rechnerisch verfahren with
  | none => ja
  | some ende =>
    let ergebnis := inFristVerschiebungOffen k ende zahlung
    match verfahren with
    | some (beginn, _) => if rechnerisch.lt beginn && ergebnis != ja then offen else ergebnis
    | none => ergebnis

/-- § 225 Abs 5: Die Gruppe, die Zeiten eines Kalendermonats auf 30 Tage hebt. -/
inductive MonatsGruppe where
  /-- Freie Dienstnehmer (§ 4 Abs 4), deren Beiträge für volle Kalendermonate gezahlt wurden. -/
  | freierDienstnehmer (volleKalendermonateBezahlt : Bool)
  /-- Mehrfach geringfügig Beschäftigte, die deshalb vollversichert sind (§ 5 Abs 1 Z 2). -/
  | mehrfachGeringfuegig
  /-- Selbstversicherung nach § 19a. -/
  | selbstversicherung19a
  | sonstige
  deriving DecidableEq

/-- § 225 Abs 5: Beitragstage eines Monats bei `tage` Tagen Pflicht- oder Selbstversicherung in diesem Monat.

    @key p225/abs5/satz1
    @key p225/abs5/satz2 -/
def beitragstageImMonat (g : MonatsGruppe) (tage : Nat) : Nat :=
  if tage = 0 then 0
  else match g with
    | .freierDienstnehmer true => 30
    | .mehrfachGeringfuegig => 30
    | .selbstversicherung19a => 30
    | _ => tage

/-- Ohne Meldung des Dienstgebers ist die Feststellung noch nach Jahren möglich, und die Zeit zählt. -/
theorem asvg_beitragszeit_ohne_meldung :
    let l : Lauf := { faellig := ⟨2018, 3, 31⟩, meldung := .nie, angabenFehlerhaft := false, erkennbar := .nein,
                      unterbrechung := none, hemmung := none }
    istBeitragszeit ⟨2027, 1, 1⟩ ⟨2020, 1, 1⟩
      (.pflicht (feststellungNochMoeglich (argKalender .offen) l ⟨2027, 1, 1⟩) nein) = ja := by decide

/-- Mit fristgerechter Meldung ist die Feststellung nach drei Jahren verjährt; dann zählt die Zeit nur mit wirksam nachentrichteten
Beiträgen. -/
theorem asvg_beitragszeit_verjaehrt :
    let l : Lauf := { faellig := ⟨2018, 3, 31⟩, meldung := .fristgerecht, angabenFehlerhaft := false, erkennbar := .nein,
                      unterbrechung := none, hemmung := none }
    istBeitragszeit ⟨2027, 1, 1⟩ ⟨2020, 1, 1⟩ (.pflicht (feststellungNochMoeglich (argKalender .offen) l ⟨2027, 1, 1⟩) nein) = nein ∧
    istBeitragszeit ⟨2027, 1, 1⟩ ⟨2020, 1, 1⟩ (.pflicht (feststellungNochMoeglich (argKalender .offen) l ⟨2027, 1, 1⟩) ja) = ja := by decide

/-- Zeitraum bis 31. Jänner 2026: Zahlung bis 31. Jänner 2027 (Sonntag, darum offen bis zum Montag), danach nein; ein
laufendes Verfahren lässt die Frist nicht enden. -/
theorem asvg_freiwillig_zwoelf_monate :
    binnenZwoelfMonaten (argKalender .offen) ⟨2026, 1, 31⟩ ⟨2027, 1, 31⟩ none = ja ∧
    binnenZwoelfMonaten (argKalender .offen) ⟨2026, 1, 31⟩ ⟨2027, 2, 1⟩ none = offen ∧
    binnenZwoelfMonaten (argKalender .offen) ⟨2026, 1, 31⟩ ⟨2027, 2, 2⟩ none = nein ∧
    binnenZwoelfMonaten (argKalender .offen) ⟨2026, 1, 31⟩ ⟨2028, 6, 1⟩ (some (⟨2026, 6, 1⟩, none)) = ja := by decide +kernel

/-- Ein Verfahren von 100 Tagen verlängert um 100 Tage; ein nach dem Fristende begonnenes entscheidet nichts. -/
theorem asvg_verfahren_verlaengert :
    binnenZwoelfMonaten (argKalender .offen) ⟨2026, 1, 31⟩ ⟨2027, 5, 10⟩ (some (⟨2026, 3, 1⟩, some ⟨2026, 6, 9⟩)) = ja ∧
    binnenZwoelfMonaten (argKalender .offen) ⟨2026, 1, 31⟩ ⟨2027, 5, 12⟩ (some (⟨2026, 3, 1⟩, some ⟨2026, 6, 9⟩)) = nein ∧
    binnenZwoelfMonaten (argKalender .offen) ⟨2026, 1, 31⟩ ⟨2027, 6, 1⟩ (some (⟨2027, 3, 1⟩, some ⟨2027, 4, 1⟩)) = offen := by
  decide +kernel

/-- Freiwillige Zeiten brauchen Frist (oder nachträgliche Selbstversicherung) und Wirksamkeit; selbständige nur die Wirksamkeit. -/
theorem asvg_beitragszeit_freiwillig :
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.freiwillig nein false ja) = nein ∧
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.freiwillig nein true ja) = ja ∧
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.freiwillig ja false ja) = ja ∧
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.freiwillig ja false nein) = nein ∧
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.selbstaendig nein) = nein ∧
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.teilversicherung true) = ja ∧
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.teilversicherung false) = offen ∧
    istBeitragszeit ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ (.familienhospiz ja) = ja ∧
    istBeitragszeit ⟨2024, 7, 19⟩ ⟨2020, 1, 1⟩ (.selbstaendig ja) = offen := by decide

/-- Freie Dienstnehmer mit voll bezahlten Monaten, mehrfach Geringfügige und § 19a zählen 30 Tage, andere die Tage der Versicherung. -/
theorem asvg_beitragstage_dreissig :
    beitragstageImMonat (.freierDienstnehmer true) 3 = 30 ∧ beitragstageImMonat (.freierDienstnehmer false) 3 = 3 ∧
    beitragstageImMonat .mehrfachGeringfuegig 1 = 30 ∧ beitragstageImMonat .selbstversicherung19a 14 = 30 ∧
    beitragstageImMonat .sonstige 14 = 14 ∧ beitragstageImMonat .mehrfachGeringfuegig 0 = 0 := by decide

/-- Die gelesene Fassung des § 225 gilt ab 20. Juli 2024, davor bleibt die Antwort offen. -/
theorem asvg_beitragszeit_fassung :
    istBeitragszeit ⟨2024, 7, 20⟩ ⟨2020, 1, 1⟩ (.teilversicherung true) = ja ∧
    istBeitragszeit ⟨2024, 7, 19⟩ ⟨2020, 1, 1⟩ (.teilversicherung true) = offen := by decide

/-- § 225 Abs 1: nur Zeiten nach dem 31. Dezember 1955; für frühere gibt diese Funktion keine Antwort. -/
theorem asvg_beitragszeit_ab_1956 :
    istBeitragszeit ⟨2027, 1, 1⟩ ⟨1955, 12, 31⟩ (.teilversicherung true) = offen ∧
    istBeitragszeit ⟨2027, 1, 1⟩ ⟨1956, 1, 1⟩ (.teilversicherung true) = ja := by decide

end AustrianLawLean.ASVG.Beitragszeiten225
