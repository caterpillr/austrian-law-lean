import AustrianLawLean.BAG.Aufloesung
import AustrianLawLean.LAG.Betriebsuebergang
import AustrianLawLean.LAG.Entgeltfortzahlung

/-!
# Landarbeitsgesetz 2021: Auflösung, Kündigung und Ausbildungsübertritt im Lehrverhältnis (§§ 272 bis 275 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 272 (`NOR40232891`), § 273 (`NOR40232892`), § 274 (`NOR40232893`), § 275 (`NOR40232894`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1); frühere Tage ergeben `offen`.

Zitate:
* **§ 272 Abs 1 Satz 1:** „Das Lehrverhältnis kann vor Ablauf der Lehrzeit rechtswirksam nur aus wichtigen Gründen gelöst werden.“
* **§ 272 Abs 2 Satz 1:** „Die vorzeitige Auflösung des Lehrverhältnisses nach Abs. 1 kann rechtswirksam nur schriftlich erfolgen.“
* **§ 274:** „Das Lehrverhältnis kann vom Lehrling, bei Minderjährigkeit von seiner gesetzlichen Vertreterin bzw. seinem gesetzlichen Vertreter, vierzehntägig zum Monatsende gekündigt werden, …“
* **§ 275 Abs 1 Satz 2:** „Die Auflösung ist seitens der bzw. des Lehrberechtigten ausgeschlossen, wenn sie nicht durch Umstände, die in der Person des Lehrlings gelegen sind, gerechtfertigt ist.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 272 bis 275; VwGH und VfGH nicht abgefragt. Rechtsprechung zu § 15 BAG ist nicht übertragen.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 272 Abs 1 Satz 1: „nur aus wichtigen Gründen“; § 271 Abs 1 nennt daneben Probezeit, Einvernehmen (§ 273), Kündigung (§ 274) und den Ausbildungsübertritt (§ 275). **Modell:** § 272 Abs 1 gilt für die einseitige Auflösung außerhalb dieser Wege.

## Vergleich mit dem Berufsausbildungsgesetz

Gleich: Ausbildungsübertritt mit Terminen, Monatsfrist, Mitteilung, Mediation und deren Ende (§ 15a Abs 1 bis 7 BAG); Schriftform und Zustimmung Minderjähriger bei der Auflösung aus wichtigem Grund (§ 15 Abs 2 BAG).
Abweichend: Haft erst bei mehr als drei Monaten (§ 15 Abs 3 lit a BAG: mehr als ein Monat); das bloße Verlassen des Arbeitsplatzes genügt nicht, nur wiederholtes (§ 15 Abs 3 lit e BAG: unbefugtes Verlassen); Auflösung in der Probezeit ohne Formvorschrift (§ 15 Abs 2 BAG verlangt Schriftform auch dort); die Amtsbestätigung bei einvernehmlicher Auflösung ist nicht auf die Zeit nach der Probezeit beschränkt (§ 15 Abs 5 BAG); Heimlehre ohne Form und Bestätigung; eine Kündigung durch den Lehrling nach § 274, während das BAG den Berufswechsel und den Bedarf der Eltern als Auflösungsgrund führt (§ 15 Abs 4 lit f und g BAG); die Auflösung durch die Lehrberechtigten braucht einen in der Person des Lehrlings liegenden Grund und darf nicht wegen des Bestehens auf Arbeitnehmerschutz oder Ausbildungszielen erfolgen (§ 15a BAG hat keine solche Schranke); für die Auflösung durch Minderjährige nach § 275 nennt das LAG keine Zustimmung der gesetzlichen Vertretung (§ 15 Abs 2 BAG verlangt sie auch dort); der 24. Monat steht bei mindestens drei Jahren offen (BAG: drei, dreieinhalb oder vier Jahre).

## Annahmen

* Zur Kündigung nach § 274 muss die Erklärung spätestens am 14. Tag vor dem Monatsletzten zugehen; ein freier Tag verschiebt nichts (Rückwärtsfrist).
* Die Monatsfrist des § 275 Abs 1 wird wie im BAG-Modell nach Lehrmonaten gezählt.

## Nicht modelliert

* `@nicht-modelliert 20011524/p275/abs3/satz4: Inhalt der Mitteilung`
* `@nicht-modelliert 20011524/p275/abs3/satz6: Verständigung der zuständigen Stellen durch die Lehrlingsstelle`
* `@nicht-modelliert 20011524/p275/abs3/satz5: Information der Interessenvertretung durch die Lehrlingsstelle`
* `@nicht-modelliert 20011524/p275/abs4: Verweis auf das Zivilrechts-Mediations-Gesetz`
* `@nicht-modelliert 20011524/p275/abs5/satz6: Einbeziehung der Beteiligten`
* `@nicht-modelliert 20011524/p275/abs5/satz7: Zweck der Mediation`
* `@nicht-modelliert 20011524/p275/abs5/satz8: Kosten trägt die Lehrberechtigte, ohne Bedingung`
* `@nicht-modelliert 20011524/p275/abs7: Mitteilung der Erklärung an die Stelle und das Arbeitsmarktservice`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 272 bis 275 LAG (Lehre: Auflösungsgründe, Einvernehmen, Kündigung, Ausbildungsübertritt) | `lag_haft_erst_ueber_drei_monate`, `lag_kuendigung_zum_monatsende`, `lag_uebertritt_durch_lehrberechtigte`

namespace AustrianLawLean.LAG.LehreEnde

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Gründe auf Seite der Lehrberechtigten (§ 272 Abs 1 Z 1). -/
inductive GrundLehrberechtigte where
  /-- lit a: strafbare Handlung, die des Vertrauens unwürdig erscheinen lässt. -/
  | strafbareHandlung (vertrauensunwuerdig : Wertung)
  /-- lit b: wiederholt unbefugt die Arbeit verlassen. -/
  | arbeitWiederholtVerlassen (wiederholt : Bool)
  /-- lit b: beharrliche Pflichtvernachlässigung. -/
  | pflichtenBeharrlichVernachlaessigt (beharrlich : Wertung)
  /-- lit c: unfähig, den Beruf zu erlernen, Wiedererlangung in der Lehrzeit nicht zu erwarten. -/
  | unfaehig (wiedererlangungZuErwarten : Wertung)
  /-- lit d: Haft durch mehr als drei Monate, Untersuchungshaft zählt nicht. -/
  | haft (mehrAlsDreiMonate untersuchungshaft : Bool)
  | andererGrund (wichtig : Wertung)
  deriving DecidableEq, Repr

/-- § 272 Abs 1 Z 1: Liegt ein wichtiger Grund für die Lehrberechtigten vor? Die genannten Beispiele sind erfüllt oder nicht; ist ein Beispiel nicht erfüllt, ist ein anderer wichtiger Grund nicht ausgeschlossen (`offen`).
    @key 20011524/p272/abs1/satz2
    @key 20011524/p272/abs1/z1/satz1
    @key 20011524/p272/abs1/z1/lita
    @key 20011524/p272/abs1/z1/litb
    @key 20011524/p272/abs1/z1/litc
    @key 20011524/p272/abs1/z1/litd -/
def lag_grundDerLehrberechtigten : GrundLehrberechtigte → Wertung
  | .strafbareHandlung w => match w with | .ja => .ja | _ => .offen
  | .arbeitWiederholtVerlassen b => if b then .ja else .offen
  | .pflichtenBeharrlichVernachlaessigt w => match w with | .ja => .ja | _ => .offen
  | .unfaehig w => match w with | .nein => .ja | _ => .offen
  | .haft lange untersuchung => if lange && !untersuchung then .ja else .offen
  | .andererGrund w => w

/-- Gründe auf Seite des Lehrlings oder seiner Vertretung (§ 272 Abs 1 Z 2). -/
inductive GrundLehrling where
  | ausbildungspflichtNichtErfuellt (nichtErfuellt : Bool)
  | gesundheitsschaden (ohneSchadenNichtMoeglich : Wertung)
  /-- lit c: Verleiten, Misshandeln, Beleidigen oder unterlassener Schutz davor. -/
  | misshandlungOderVerleiten (verwirklicht : Wertung)
  /-- lit d: wiederholte Verstöße gegen §§ 182 bis 184 (Jugendschutz). -/
  | verstossJugendschutz (wiederholt : Bool)
  | andererGrund (wichtig : Wertung)
  deriving DecidableEq, Repr

/-- § 272 Abs 1 Z 2: Liegt ein wichtiger Grund für den Lehrling vor?
    @key 20011524/p272/abs1/z2/satz1
    @key 20011524/p272/abs1/z2/lita
    @key 20011524/p272/abs1/z2/litb
    @key 20011524/p272/abs1/z2/litc
    @key 20011524/p272/abs1/z2/litd -/
def lag_grundDesLehrlings : GrundLehrling → Wertung
  | .ausbildungspflichtNichtErfuellt b => if b then .ja else .offen
  | .gesundheitsschaden w => match w with | .ja => .ja | _ => .offen
  | .misshandlungOderVerleiten w => match w with | .ja => .ja | _ => .offen
  | .verstossJugendschutz b => if b then .ja else .offen
  | .andererGrund w => w

/-- Wer die Auflösung erklärt. -/
inductive Erklaerende where
  | lehrberechtigte
  | lehrling
  | gesetzlicheVertretung
  deriving DecidableEq, Repr

/-- § 272 Abs 1 Satz 1 und Abs 2: Ist die vorzeitige Auflösung aus wichtigem Grund wirksam? `grund` ist das Ergebnis der Gründeprüfung. Schriftform und, beim minderjährigen Lehrling selbst mit Grund nach Z 2, die Zustimmung der Vertretung; beides nicht bei der Heimlehre. Besonderer Schutz (etwa Mutterschutz, Betriebsrat) ist nicht geprüft.
    @key 20011524/p272/abs1/satz1
    @key 20011524/p272/abs2/satz1
    @key 20011524/p272/abs2/satz2
    @key 20011524/p272/abs2/satz3 -/
def lag_aufloesungAusGrundWirksam (wer : Erklaerende) (grund : Wertung) (heimlehre schriftlich minderjaehrig zustimmung : Bool) : Wertung :=
  if !heimlehre && !schriftlich then .nein
  else if !heimlehre && decide (wer = .lehrling) && minderjaehrig && !zustimmung then .nein
  else grund

/-- § 273: Ist die einvernehmliche Auflösung wirksam? Schriftlich, bei Minderjährigen mit Zustimmung der Vertretung, mit Amtsbestätigung eines Gerichts oder der Arbeitnehmer-Interessenvertretung über die Belehrung; bei der Heimlehre gelten Abs 2 und 3 nicht. Dass sich beide einig sind, ist vorausgesetzt.
    @key 20011524/p273/abs1
    @key 20011524/p273/abs2
    @key 20011524/p273/abs3
    @key 20011524/p273/abs4 -/
def lag_einvernehmlichWirksam (heimlehre schriftlich minderjaehrig zustimmung amtsbestaetigung : Bool) : Wertung :=
  if heimlehre then .ja
  else if schriftlich && (!minderjaehrig || zustimmung) && amtsbestaetigung then .ja else .nein

/-- Kündigungsgründe nach § 274. -/
inductive KuendigungsGrund where
  /-- Berufswechsel aus nachgewiesenen stichhaltigen Gründen. -/
  | berufswechsel (stichhaltigNachgewiesen : Wertung)
  /-- Die Eltern brauchen den Lehrling wegen veränderter Verhältnisse zur Pflege oder Wirtschaftsführung. -/
  | elternBeduerfen (veraenderteVerhaeltnisse : Wertung)
  | keiner
  deriving DecidableEq, Repr

/-- § 274: Wirkt die Kündigung nach § 274? Nur vom Lehrling (bei Minderjährigkeit von der gesetzlichen Vertretung), zum Monatsletzten, mit 14 Tagen Frist und einem der beiden Gründe. `nein` betrifft nur § 274.
    @key 20011524/p274 -/
def lag_kuendigungNachP274 (wer : Erklaerende) (minderjaehrig : Bool) (grund : KuendigungsGrund) (zugang termin : Datum) : Wertung :=
  if Datum.lt zugang ⟨2021, 7, 1⟩ then .offen
  else if !((decide (wer = .lehrling) && !minderjaehrig) || (decide (wer = .gesetzlicheVertretung) && minderjaehrig)) then .nein
  else if !((termin.plusTage 1).tag == 1 && Datum.le (zugang.plusTage 14) termin) then .nein
  else match grund with
    | .berufswechsel w => w
    | .elternBeduerfen w => w
    | .keiner => .nein

/-! ### § 275: Ausbildungsübertritt -/

/-- § 275 Abs 1 Satz 1: Ist der Termin zulässig? Ablauf des 12. Lehrmonats, bei Lehrzeit von mindestens drei Jahren auch des 24. (BAG nennt nur drei, dreieinhalb und vier Jahre).
    @key 20011524/p275/abs1/satz1 -/
def lag_uebertrittTermin (terminMonat lehrzeitMonate : Nat) : Bool :=
  decide (terminMonat = 12) || (decide (terminMonat = 24) && decide (36 ≤ lehrzeitMonate))

/-- Lage eines Ausbildungsübertritts (keine Voreinstellungen). -/
structure Uebertritt where
  vonLehrberechtigten : Bool
  /-- § 275 Abs 2: Ausbildungsvertrag zur Teilqualifikation. -/
  teilqualifikation : Bool
  schriftlich : Bool
  terminMonat : Nat
  lehrzeitMonate : Nat
  /-- Lehrmonat, in dem die Erklärung zugeht. -/
  erklaerungLehrmonat : Nat
  /-- Abs 1 Satz 2: Umstände in der Person des Lehrlings rechtfertigen die Auflösung. -/
  grundInDerPerson : Wertung
  /-- Abs 1 Satz 3: Erfolgt sie wegen des Bestehens auf Arbeitnehmerschutz oder Ausbildungszielen? -/
  wegenEinmahnens : Wertung
  mitteilungLehrmonat : Nat
  mediationBeendet : Bool
  /-- Abs 3 Satz 2: schriftliche Ablehnung des Lehrlings, nicht fristgerecht widerrufen. -/
  ablehnungMediation : Bool
  /-- Abs 8: Besteht für die Auflösung durch die Lehrberechtigten ein besonderer Kündigungsschutz (Ergebnis von `lag_besondererSchutzGilt`)? -/
  besondererSchutz : Wertung
  /-- Der minderjährige Lehrling erklärt die Auflösung ohne Zustimmung der gesetzlichen Vertretung. -/
  minderjaehrigOhneZustimmung : Bool
  deriving DecidableEq, Repr

/-- Prüfung der Mitteilung und der Mediation wie im BAG-Modell (`BAG.Aufloesung.mediationErfuellt`). -/
def bagLage (u : Uebertritt) : BAG.Aufloesung.Lage :=
  { art := .ausserordentlich u.terminMonat, vom := .lehrberechtigter, mitteilungLehrmonat := u.mitteilungLehrmonat,
    mediationBeendet := u.mediationBeendet, lehrlingLehntMediationAb := u.ablehnungMediation }

/-- § 275 Abs 1 bis 3: Ist die außerordentliche Auflösung wirksam? Termin, Monatsfrist, Schriftform und keine Teilqualifikation; bei den Lehrberechtigten zusätzlich Grund in der Person, kein Einmahnen als Anlass, Mitteilung und Mediation; besteht besonderer Schutz nach Abs 8, kommt es auf die Schutzbestimmung an (`offen`). Erklärt ein Minderjähriger ohne Zustimmung, sagt § 275 nichts (`offen`).
    @key 20011524/p275/abs1/satz1
    @key 20011524/p275/abs1/satz2
    @key 20011524/p275/abs1/satz3
    @key 20011524/p275/abs2
    @key 20011524/p275/abs3/satz1
    @key 20011524/p275/abs3/satz2 -/
def lag_uebertrittWirksam (u : Uebertritt) : Wertung :=
  let form := u.schriftlich && !u.teilqualifikation && lag_uebertrittTermin u.terminMonat u.lehrzeitMonate
    && BAG.Aufloesung.monatsfristEingehalten u.erklaerungLehrmonat u.terminMonat
  if !form then .nein
  else if !u.vonLehrberechtigten then (if u.minderjaehrigOhneZustimmung then .offen else .ja)
  else if !BAG.Aufloesung.mediationErfuellt (bagLage u) u.terminMonat then .nein
  else (u.grundInDerPerson.und u.wegenEinmahnens.nicht).und (if u.besondererSchutz = .nein then .ja else .offen)

/-- § 275 Abs 3 Satz 3: Ist der schriftliche Widerruf der Ablehnung rechtzeitig? Innerhalb von 14 Tagen; vor der Ablehnung offen.
    @key 20011524/p275/abs3/satz3 -/
def lag_widerrufRechtzeitig (ablehnung widerruf : Datum) : Wertung :=
  if Datum.lt widerruf ⟨2021, 7, 1⟩ then .offen else Betriebsuebergang.abBis ablehnung (ablehnung.plusTage 14) widerruf

/-- Welcher Vorschlag einer Mediatorin gilt. -/
inductive Wahl where
  | erster
  | zweiter
  | dritter
  deriving DecidableEq, Repr

/-- § 275 Abs 5 Satz 1 bis 4: Wer führt die Mediation? Ohne Ablehnung der erste Vorschlag; bei Ablehnung wählt der Lehrling aus zwei weiteren, tut er es nicht, gilt der erste.
    @key 20011524/p275/abs5/satz1
    @key 20011524/p275/abs5/satz2
    @key 20011524/p275/abs5/satz3
    @key 20011524/p275/abs5/satz4 -/
def lag_mediatorin (ersterAbgelehnt : Bool) (lehrlingWaehlt : Option Wahl) : Wahl :=
  if !ersterAbgelehnt then .erster else match lehrlingWaehlt with
    | some .zweiter => .zweiter
    | some .dritter => .dritter
    | _ => .erster

/-- § 275 Abs 5 Satz 5: Ist der Auftrag rechtzeitig? Spätestens am Ende des zehnten bzw. 22. Lehrmonats, also zwei Monate vor dem Termin.
    @key 20011524/p275/abs5/satz5 -/
def lag_mediatorRechtzeitig (auftragLehrmonat terminMonat : Nat) : Bool := decide (auftragLehrmonat + 2 ≤ terminMonat)

/-- § 275 Abs 6: Ist das Mediationsverfahren beendet? Durch ein Ergebnis (Bereitschaft zur Fortsetzung oder Verzicht des Lehrlings), durch Beendigung seitens der Mediatorin oder ab Beginn des fünften Werktages vor Ablauf des elften bzw. 23. Lehrmonats, sofern ein Gespräch stattgefunden hat.
    @key 20011524/p275/abs6/satz1
    @key 20011524/p275/abs6/satz2
    @key 20011524/p275/abs6/satz3
    @key 20011524/p275/abs6/satz4
    @key 20011524/p275/abs6/satz5 -/
def lag_mediationBeendet (ergebnis vonMediatorinBeendet stichtagErreicht gespraechStattgefunden : Bool) : Bool :=
  ergebnis || vonMediatorinBeendet || (stichtagErreicht && gespraechStattgefunden)

/-- Besondere Schutzbestimmungen des § 275 Abs 8. -/
inductive Schutz where
  /-- § 40 (Elternkarenz). -/
  | elternkarenz
  /-- § 50 (Elternteilzeit). -/
  | elternteilzeit
  /-- § 177 (Mutterschutz). -/
  | mutterschutz
  /-- § 367 (Betriebsratsmitglied). -/
  | betriebsrat
  | arbeitsplatzSicherung
  | behinderteneinstellung
  | anderer
  deriving DecidableEq, Repr

/-- § 275 Abs 8 Satz 1 und 2: Gilt der besondere Kündigungsschutz? Für die Auflösung durch die Lehrberechtigten, maßgeblich ist der Tag der Erklärung; für andere Bestimmungen sagt Abs 8 nichts.
    @key 20011524/p275/abs8/satz1
    @key 20011524/p275/abs8/satz2 -/
def lag_besondererSchutzGilt (vonLehrberechtigten : Bool) (s : Schutz) (schutzAmTagDerErklaerung : Wertung) : Wertung :=
  if !vonLehrberechtigten then .offen else match s with
    | .anderer => .offen
    | _ => schutzAmTagDerErklaerung

/-- § 275 Abs 8 Satz 3: § 26 ist auf die Auflösung durch die Lehrberechtigten anzuwenden: Das Entgelt einer laufenden Verhinderung bleibt wie bei der Kündigung durch die Arbeitgeberin.
    @key 20011524/p275/abs8/satz3 -/
def lag_entgeltBeiUebertritt (waehrendVerhinderung : Bool) : EFZG.Krankenstand.Fortzahlung :=
  Entgeltfortzahlung.fortzahlungNachLAG (.kuendigungDurchArbeitgeber waehrendVerhinderung)

/-! ## Sätze -/

/-- Die Gründe sind Beispiele: ein erfülltes Beispiel genügt, ein nicht erfülltes lässt offen. Haft erst bei mehr als drei Monaten. -/
theorem lag_haft_erst_ueber_drei_monate :
    lag_grundDerLehrberechtigten (.haft true false) = .ja ∧ lag_grundDerLehrberechtigten (.haft false false) = .offen ∧
    lag_grundDerLehrberechtigten (.haft true true) = .offen ∧ lag_grundDerLehrberechtigten (.arbeitWiederholtVerlassen true) = .ja ∧
    lag_grundDerLehrberechtigten (.arbeitWiederholtVerlassen false) = .offen ∧
    lag_grundDerLehrberechtigten (.strafbareHandlung .ja) = .ja ∧ lag_grundDerLehrberechtigten (.strafbareHandlung .nein) = .offen ∧
    lag_grundDerLehrberechtigten (.pflichtenBeharrlichVernachlaessigt .ja) = .ja ∧
    lag_grundDerLehrberechtigten (.unfaehig .nein) = .ja ∧ lag_grundDerLehrberechtigten (.unfaehig .ja) = .offen ∧
    lag_grundDerLehrberechtigten (.andererGrund .nein) = .nein := by decide

/-- Gründe des Lehrlings. -/
theorem lag_gruende_des_lehrlings :
    lag_grundDesLehrlings (.ausbildungspflichtNichtErfuellt true) = .ja ∧
    lag_grundDesLehrlings (.ausbildungspflichtNichtErfuellt false) = .offen ∧
    lag_grundDesLehrlings (.gesundheitsschaden .ja) = .ja ∧ lag_grundDesLehrlings (.misshandlungOderVerleiten .offen) = .offen ∧
    lag_grundDesLehrlings (.verstossJugendschutz true) = .ja ∧ lag_grundDesLehrlings (.verstossJugendschutz false) = .offen ∧
    lag_grundDesLehrlings (.andererGrund .nein) = .nein := by decide

/-- Form und Zustimmung; bei der Heimlehre entfallen sie. -/
theorem lag_aufloesung_form :
    lag_aufloesungAusGrundWirksam .lehrberechtigte .ja false false false false = .nein ∧
    lag_aufloesungAusGrundWirksam .lehrberechtigte .ja false true true false = .ja ∧
    lag_aufloesungAusGrundWirksam .lehrling .ja false true true false = .nein ∧
    lag_aufloesungAusGrundWirksam .lehrling .ja false true true true = .ja ∧
    lag_aufloesungAusGrundWirksam .lehrling .ja false true false false = .ja ∧
    lag_aufloesungAusGrundWirksam .gesetzlicheVertretung .ja false true true false = .ja ∧
    lag_aufloesungAusGrundWirksam .lehrling .ja true false true false = .ja ∧
    lag_aufloesungAusGrundWirksam .lehrberechtigte .nein false true false false = .nein ∧
    lag_einvernehmlichWirksam true false true false false = .ja ∧ lag_einvernehmlichWirksam false true false false true = .ja ∧
    lag_einvernehmlichWirksam false false false false true = .nein ∧ lag_einvernehmlichWirksam false true false false false = .nein ∧
    lag_einvernehmlichWirksam false true true false true = .nein ∧ lag_einvernehmlichWirksam false true true true true = .ja := by
  decide

/-- Kündigung 14 Tage zum Monatsende: Zugang am 17. Jänner reicht für den 31., am 18. nicht. -/
theorem lag_kuendigung_zum_monatsende :
    lag_kuendigungNachP274 .lehrling false (.berufswechsel .ja) ⟨2027, 1, 17⟩ ⟨2027, 1, 31⟩ = .ja ∧
    lag_kuendigungNachP274 .lehrling false (.berufswechsel .ja) ⟨2027, 1, 18⟩ ⟨2027, 1, 31⟩ = .nein ∧
    lag_kuendigungNachP274 .lehrling false (.berufswechsel .ja) ⟨2027, 1, 1⟩ ⟨2027, 1, 30⟩ = .nein ∧
    lag_kuendigungNachP274 .lehrling true (.berufswechsel .ja) ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .nein ∧
    lag_kuendigungNachP274 .gesetzlicheVertretung true (.elternBeduerfen .ja) ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .ja ∧
    lag_kuendigungNachP274 .gesetzlicheVertretung false (.elternBeduerfen .ja) ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .nein ∧
    lag_kuendigungNachP274 .lehrberechtigte false (.berufswechsel .ja) ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .nein ∧
    lag_kuendigungNachP274 .lehrling false .keiner ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .nein ∧
    lag_kuendigungNachP274 .lehrling false (.berufswechsel .offen) ⟨2027, 1, 1⟩ ⟨2027, 1, 31⟩ = .offen ∧
    lag_kuendigungNachP274 .lehrling false (.berufswechsel .ja) ⟨2021, 6, 1⟩ ⟨2021, 6, 30⟩ = .offen ∧
    lag_kuendigungNachP274 .lehrling false (.berufswechsel .ja) ⟨2021, 7, 1⟩ ⟨2021, 7, 31⟩ = .ja := by decide +kernel

def muster : Uebertritt :=
  { vonLehrberechtigten := true, teilqualifikation := false, schriftlich := true, terminMonat := 12, lehrzeitMonate := 36,
    erklaerungLehrmonat := 11, grundInDerPerson := .ja, wegenEinmahnens := .nein, mitteilungLehrmonat := 9,
    mediationBeendet := true, ablehnungMediation := false, besondererSchutz := .nein,
    minderjaehrigOhneZustimmung := false }

/-- Die Lehrberechtigten brauchen mehr als der Lehrling: Grund in der Person, Mitteilung und Mediation. -/
theorem lag_uebertritt_durch_lehrberechtigte :
    lag_uebertrittWirksam muster = .ja ∧ lag_uebertrittWirksam { muster with grundInDerPerson := .nein } = .nein ∧
    lag_uebertrittWirksam { muster with wegenEinmahnens := .ja } = .nein ∧
    lag_uebertrittWirksam { muster with grundInDerPerson := .offen } = .offen ∧
    lag_uebertrittWirksam { muster with mitteilungLehrmonat := 10 } = .nein ∧
    lag_uebertrittWirksam { muster with mediationBeendet := false } = .nein ∧
    lag_uebertrittWirksam { muster with mediationBeendet := false, ablehnungMediation := true } = .ja ∧
    lag_uebertrittWirksam { muster with erklaerungLehrmonat := 12 } = .nein ∧
    lag_uebertrittWirksam { muster with schriftlich := false } = .nein ∧
    lag_uebertrittWirksam { muster with teilqualifikation := true } = .nein ∧
    lag_uebertrittWirksam { muster with vonLehrberechtigten := false, grundInDerPerson := .nein, mediationBeendet := false } = .ja ∧
    lag_uebertrittWirksam { muster with besondererSchutz := .ja } = .offen ∧
    lag_uebertrittWirksam { muster with besondererSchutz := .ja, grundInDerPerson := .nein } = .nein ∧
    lag_uebertrittWirksam { muster with vonLehrberechtigten := false, besondererSchutz := .ja } = .ja ∧
    lag_uebertrittWirksam { muster with vonLehrberechtigten := false, minderjaehrigOhneZustimmung := true } = .offen ∧
    lag_uebertrittWirksam { muster with minderjaehrigOhneZustimmung := true } = .ja ∧
    lag_uebertrittWirksam { muster with terminMonat := 24, erklaerungLehrmonat := 23, mitteilungLehrmonat := 21 } = .ja ∧
    lag_uebertrittWirksam { muster with terminMonat := 24, lehrzeitMonate := 30, erklaerungLehrmonat := 23, mitteilungLehrmonat := 21 } = .nein ∧
    lag_uebertrittTermin 24 35 = false ∧ lag_uebertrittTermin 24 36 = true ∧ lag_uebertrittTermin 24 54 = true ∧
    lag_uebertrittTermin 18 36 = false := by decide

/-- Widerruf, Auswahl der Mediatorin, Ende der Mediation, Schutz und Entgelt. -/
theorem lag_mediation_und_schutz :
    lag_widerrufRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja ∧ lag_widerrufRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ = .nein ∧
    lag_widerrufRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = .offen ∧ lag_widerrufRechtzeitig ⟨2021, 6, 1⟩ ⟨2021, 6, 10⟩ = .offen ∧
    lag_mediatorin false (some .dritter) = .erster ∧ lag_mediatorin true (some .zweiter) = .zweiter ∧
    lag_mediatorin true (some .dritter) = .dritter ∧ lag_mediatorin true none = .erster ∧
    lag_mediatorRechtzeitig 10 12 = true ∧ lag_mediatorRechtzeitig 11 12 = false ∧ lag_mediatorRechtzeitig 22 24 = true ∧
    lag_mediationBeendet false false true false = false ∧ lag_mediationBeendet false false true true = true ∧
    lag_mediationBeendet false false false true = false ∧ lag_mediationBeendet true false false false = true ∧
    lag_mediationBeendet false true false false = true ∧ lag_besondererSchutzGilt true .betriebsrat .ja = .ja ∧
    lag_besondererSchutzGilt true .mutterschutz .nein = .nein ∧ lag_besondererSchutzGilt false .betriebsrat .ja = .offen ∧
    lag_besondererSchutzGilt true .anderer .ja = .offen ∧ lag_entgeltBeiUebertritt true = .bleibtBestehen ∧
    lag_entgeltBeiUebertritt false = .nichtGeregelt := by decide +kernel

/-- Verneinte Gründe bleiben offen, nicht ausgeschlossen; Tage vor dem 1. Juli 2021. -/
theorem lag_grenzen_gruende :
    lag_grundDerLehrberechtigten (.pflichtenBeharrlichVernachlaessigt .nein) = .offen ∧
    lag_grundDesLehrlings (.gesundheitsschaden .nein) = .offen ∧
    lag_grundDesLehrlings (.misshandlungOderVerleiten .ja) = .ja ∧
    lag_grundDesLehrlings (.misshandlungOderVerleiten .nein) = .offen ∧
    lag_kuendigungNachP274 .lehrling false (.berufswechsel .ja) ⟨2021, 6, 30⟩ ⟨2021, 7, 31⟩ = .offen ∧
    lag_widerrufRechtzeitig ⟨2021, 6, 25⟩ ⟨2021, 6, 30⟩ = .offen ∧
    lag_widerrufRechtzeitig ⟨2021, 7, 1⟩ ⟨2021, 7, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.LAG.LehreEnde
