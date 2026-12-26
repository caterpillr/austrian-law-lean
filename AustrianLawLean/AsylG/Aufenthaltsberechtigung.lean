import AustrianLawLean.AsylG.Schutzstatus
import AustrianLawLean.NAG.Titel
import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.Grundlagen.Fristende

/-!
# Aufenthaltstitel aus berücksichtigungswürdigen Gründen (§§ 54 bis 59 AsylG 2005)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. AsylG 2005 § 54 (`NOR40278135`), § 54a
(`NOR40278139`), § 55 (`NOR40205461`), § 56 (`NOR40278136`), § 57 (`NOR40233261`), § 58
(`NOR40278137`), § 59 (`NOR40278138`).

Zitate:
* **§ 54 Abs 1 AsylG** (gekürzt): „Aufenthaltstitel aus berücksichtigungswürdigen Gründen werden
  Drittstaatsangehörigen erteilt als: 1. „Aufenthaltsberechtigung plus“, die zu einem Aufenthalt im
  Bundesgebiet und zur Ausübung einer selbständigen und unselbständigen Erwerbstätigkeit gemäß § 17
  Ausländerbeschäftigungsgesetz (AuslBG), BGBl. Nr. 218/1975 berechtigt, 2. „Aufenthaltsberechtigung“,
  die zu einem Aufenthalt im Bundesgebiet und zur Ausübung einer selbständigen und einer
  unselbständigen Erwerbstätigkeit, für die eine entsprechende Berechtigung nach dem AuslBG
  Voraussetzung ist, berechtigt, 3. „Aufenthaltsberechtigung besonderer Schutz“, die zu einem Aufenthalt
  im Bundesgebiet und zur Ausübung einer selbständigen und einer unselbständigen Erwerbstätigkeit, für
  die eine entsprechende Berechtigung nach dem AuslBG Voraussetzung ist, berechtigt.“
* **§ 54 Abs 2 AsylG:** „Aufenthaltstitel gemäß Abs. 1 sind für die Dauer von zwölf Monaten beginnend
  mit dem Ausstellungsdatum auszustellen. Aufenthaltstitel gemäß Abs. 1 Z 1 und 2 sind unbeschadet des
  § 59 Abs. 1a nicht verlängerbar.“
* **§ 54a Abs 1 AsylG:** „Einem im Bundesgebiet aufhältigen Drittstaatsangehörigen ist in den Fällen des
  § 58 Abs. 1 eine „Aufenthaltsberechtigung plus“ von Amts wegen zu erteilen, wenn dessen Abschiebung in
  das Herkunftsland gemäß § 50 Abs. 1 FPG nicht bloß vorübergehend unzulässig wäre. Dies gilt nicht,
  wenn der Drittstaatsangehörige gemäß Art. 17 der Statusverordnung von der Zuerkennung subsidiären
  Schutzes ausgeschlossen ist.“
* **§ 55 AsylG:** „(1) Im Bundesgebiet aufhältigen Drittstaatsangehörigen ist von Amts wegen oder auf
  begründeten Antrag eine „Aufenthaltsberechtigung plus“ zu erteilen, wenn 1. dies gemäß § 9 Abs. 2
  BFA-VG zur Aufrechterhaltung des Privat- und Familienlebens im Sinne des Art. 8 EMRK geboten ist und
  2. der Drittstaatsangehörige das Modul 1 der Integrationsvereinbarung gemäß § 9 Integrationsgesetz
  (IntG), BGBl. I Nr. 68/2017, erfüllt hat oder zum Entscheidungszeitpunkt eine erlaubte
  Erwerbstätigkeit ausübt, mit deren Einkommen die monatliche Geringfügigkeitsgrenze (§ 5 Abs. 2
  Allgemeines Sozialversicherungsgesetz (ASVG), BGBl. Nr. 189/1955) erreicht wird. (2) Liegt nur die
  Voraussetzung des Abs. 1 Z 1 vor, ist eine „Aufenthaltsberechtigung“ zu erteilen.“
* **§ 56 Abs 1 AsylG** (Einleitung und Z 1 bis 3): „Im Bundesgebiet aufhältigen Drittstaatsangehörigen
  kann in besonders berücksichtigungswürdigen Fällen auf begründeten Antrag, auch wenn er sich in einem
  Verfahren zur Erlassung einer aufenthaltsbeendenden Maßnahme vor dem Bundesamt befindet, eine
  „Aufenthaltsberechtigung plus“ erteilt werden, wenn der Drittstaatsangehörige jedenfalls 1. zum
  Zeitpunkt der Antragstellung nachweislich seit fünf Jahren durchgängig im Bundesgebiet aufhältig ist,
  2. davon mindestens die Hälfte, jedenfalls aber drei Jahre, seines festgestellten durchgängigen
  Aufenthaltes im Bundesgebiet rechtmäßig aufhältig gewesen ist und 3. das Modul 1 der
  Integrationsvereinbarung gemäß § 9 IntG erfüllt hat oder zum Entscheidungszeitpunkt eine erlaubte
  Erwerbstätigkeit ausübt, mit deren Einkommen die monatliche Geringfügigkeitsgrenze (§ 5 Abs. 2 ASVG)
  erreicht wird.“
* **§ 56 Abs 2 AsylG:** „Liegen nur die Voraussetzungen des Abs. 1 Z 1 und 2 vor, ist eine
  „Aufenthaltsberechtigung“ zu erteilen.“
* **§ 57 Abs 1 AsylG** (Z 1 gekürzt): „Im Bundesgebiet aufhältigen Drittstaatsangehörigen ist von Amts
  wegen oder auf begründeten Antrag eine „Aufenthaltsberechtigung besonderer Schutz“ zu erteilen: 1.
  wenn der Aufenthalt des Drittstaatsangehörigen im Bundesgebiet gemäß § 46a Abs. 1 Z 1 oder Z 3 FPG
  seit mindestens einem Jahr geduldet ist und die Voraussetzungen dafür weiterhin vorliegen, es sei
  denn, der Drittstaatsangehörige stellt eine Gefahr für die Allgemeinheit oder Sicherheit der Republik
  Österreich dar oder wurde von einem inländischen Gericht wegen eines Verbrechens (§ 17 StGB)
  rechtskräftig verurteilt. […] 2. zur Gewährleistung der Strafverfolgung von gerichtlich strafbaren
  Handlungen oder zur Geltendmachung und Durchsetzung von zivilrechtlichen Ansprüchen im Zusammenhang
  mit solchen strafbaren Handlungen, insbesondere an Zeugen oder Opfer von Menschenhandel oder
  grenzüberschreitendem Prostitutionshandel oder 3. wenn der Drittstaatsangehörige, der im Bundesgebiet
  nicht rechtmäßig aufhältig oder nicht niedergelassen ist, Opfer von Gewalt wurde, eine einstweilige
  Verfügung nach §§ 382b oder 382c EO, RGBl. Nr. 79/1896, erlassen wurde oder erlassen hätte werden
  können und der Drittstaatsangehörige glaubhaft macht, dass die Erteilung der „Aufenthaltsberechtigung
  besonderer Schutz“ zum Schutz vor weiterer Gewalt erforderlich ist.“
* **§ 57 Abs 3 Satz 1 AsylG:** „Ein Antrag gemäß Abs. 1 Z 2 ist als unzulässig zurückzuweisen, wenn ein
  Strafverfahren nicht begonnen wurde oder zivilrechtliche Ansprüche nicht geltend gemacht wurden.“
* **§ 58 Abs 1 AsylG** (Z 1 bis 3): „Das Bundesamt hat die Erteilung eines Aufenthaltstitels gemäß § 54a
  von Amts wegen zu prüfen, wenn 1. der Antrag auf internationalen Schutz sowohl bezüglich der
  Zuerkennung der Flüchtlingseigenschaft als auch bezüglich der Zuerkennung des Status subsidiären
  Schutzes als unbegründet abgelehnt wird; 2. die Flüchtlingseigenschaft entzogen wird, ohne dass es zur
  Zuerkennung des Status subsidiären Schutzes kommt; 3. der Status subsidiären Schutzes entzogen
  wird.“
* **§ 58 Abs 9 AsylG:** „Ein Antrag auf einen Aufenthaltstitel nach diesem Hauptstück ist als
  unzulässig zurückzuweisen, wenn der Drittstaatsangehörige 1. sich in einem Verfahren nach dem NAG
  befindet, 2. bereits über ein Aufenthaltsrecht nach diesem Bundesgesetz oder dem NAG verfügt oder 3.
  gemäß § 5 des Amtssitzgesetzes – ASG, BGBl. I Nr. 54/2021, über einen Lichtbildausweis verfügt oder
  gemäß § 24 FPG zur Ausübung einer bloß vorübergehenden Erwerbstätigkeit berechtigt ist soweit dieses
  Bundesgesetz nicht anderes bestimmt.“
* **§ 58 Abs 10 AsylG:** „Anträge gemäß § 55 sind als unzulässig zurückzuweisen, wenn gegen den
  Antragsteller eine Rückkehrentscheidung rechtskräftig erlassen wurde und aus dem begründeten
  Antragsvorbringen im Hinblick auf die Berücksichtigung des Privat- und Familienlebens gemäß § 9
  Abs. 2 BFA-VG ein geänderter Sachverhalt, der eine ergänzende oder neue Abwägung gemäß Art. 8 EMRK
  erforderlich macht, nicht hervorgeht. Anträge gemäß §§ 56 und 57, die einem bereits rechtskräftig
  erledigten Antrag (Folgeantrag) oder einer rechtskräftigen Entscheidung nachfolgen, sind als
  unzulässig zurückzuweisen, wenn aus dem begründeten Antragsvorbringen ein maßgeblich geänderter
  Sachverhalt nicht hervorkommt.“
* **§ 59 Abs 1 AsylG** (Satz 1 bis 3): „Anträge auf Verlängerung eines Aufenthaltstitels gemäß § 57 sind
  vor Ablauf der Gültigkeitsdauer des Aufenthaltstitels, frühestens jedoch drei Monate vor diesem
  Zeitpunkt, beim Bundesamt einzubringen. Danach gelten Anträge als Erstanträge. Nach Stellung eines
  Verlängerungsantrages ist der Antragsteller, unbeschadet der Bestimmung nach dem FPG, bis zur
  rechtskräftigen Entscheidung über den Antrag weiterhin rechtmäßig im Bundesgebiet aufhältig.“
* **§ 59 Abs 1a AsylG:** „Der Aufenthaltstitel gemäß § 54a kann verlängert werden. Abs. 1 mit Ausnahme
  des zweiten Satzes ist sinngemäß anzuwenden. Wird der Verlängerungsantrag erst nach Ablauf der
  Gültigkeitsdauer, längstens aber innerhalb von drei Jahren nach diesem Zeitpunkt gestellt und kommt
  Abs. 3 nicht zur Anwendung, ist der Antrag dennoch als Verlängerungsantrag zu behandeln. Der
  Aufenthalt ist in diesem Fall jedoch erst wieder ab der Verlängerung des Aufenthaltstitels
  rechtmäßig;“
* **§ 59 Abs 2 Satz 1 AsylG:** „Die Gültigkeitsdauer eines verlängerten Aufenthaltstitels beginnt mit
  dem auf den letzten Tag des letzten Aufenthaltstitels folgenden Tag, wenn seither nicht mehr als sechs
  Monate vergangen sind.“
* **§ 59 Abs 3 Satz 1 AsylG:** „Anträge, die nach Ablauf der Gültigkeitsdauer des Aufenthaltstitels
  gestellt werden, gelten nur dann als Verlängerungsanträge, wenn 1. der Antragsteller gleichzeitig mit
  dem Antrag glaubhaft macht, dass er durch ein unvorhergesehenes oder unabwendbares Ereignis gehindert
  war, rechtzeitig den Verlängerungsantrag zu stellen, und ihn kein Verschulden oder nur ein minderer
  Grad des Versehens trifft, und 2. der Antrag binnen zwei Wochen nach dem Wegfall des Hindernisses
  gestellt wird; § 71 Abs. 5 AVG gilt.“
* **§ 59 Abs 4 AsylG:** „Das Bundesamt hat der örtlich zuständigen Behörde nach dem NAG unverzüglich
  mitzuteilen, dass 1. die Voraussetzungen der §§ 54a oder 57 weiterhin vorliegen, 2. der Antragsteller
  das Modul 1 der Integrationsvereinbarung gemäß § 9 IntG erfüllt hat, und 3. die Voraussetzungen des
  § 60 Abs. 2 Z 1 bis 4 erfüllt sind. Liegen die Voraussetzungen der Z 2 oder Z 3 nicht vor, hat das
  Bundesamt den Aufenthaltstitel gemäß §§ 54a oder 57 zu erteilen. Die Entscheidung über den Antrag auf
  Verlängerung des Aufenthaltstitels nach Abs. 1 ist unverzüglich, längstens jedoch binnen 4 Monaten ab
  Einbringung des Antrages zu treffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AsylG 2005 §55" --gericht Vwgh` (423 Treffer, die ersten zehn gesichtet).
* **VwGH Ra 2026/17/0023** (ECLI:AT:VWGH:2026:RA2026170023.L01, 8. Juli 2026), im Wortlaut: »Art. 8 MRK
  gebietet es wegen der Möglichkeit, einen Aufenthaltstitel nach § 55 AsylG 2005 zu beantragen, nicht,
  Aufenthaltstitel in besonders berücksichtigungswürdigen Fällen gemäß § 56 AsylG 2005 trotz des
  Vorliegens des Versagungsgrundes gemäß § 60 Abs. 1 Z 1 AsylG 2005 zu erteilen«. Der Versagungsgrund
  des § 60 ist hier nicht modelliert.
* **VwGH Ra 2026/17/0049** (ECLI:AT:VWGH:2026:RA2026170049.L01, 14. Juli 2026): Bei einer Beschwerde
  gegen die Zurückweisung nach § 58 Abs 10 ist die „Sache“ des Beschwerdeverfahrens auf die
  Rechtmäßigkeit der Zurückweisung beschränkt (nur Hinweis, nicht modelliert).

## Befunde

* **Karte plus wie Rot-Weiß-Rot – Karte plus (`plus_wie_rwr_kartePlus`):** Die „Aufenthaltsberechtigung
  plus“ hat im Modell dieselbe Erwerbsberechtigung wie die „Rot-Weiß-Rot – Karte plus“ des NAG (selbständig
  und unselbständig frei); die beiden anderen Titel binden die unselbständige Erwerbstätigkeit an die
  Berechtigung nach dem AuslBG (`erwerb_frei_nur_plus`).
* **Plus nur mit Modul 1 oder Einkommen (`plus_braucht_modul1_oder_erwerb`):** Weder § 55 noch § 56
  führen zur „Aufenthaltsberechtigung plus“, wenn weder das Modul 1 der Integrationsvereinbarung erfüllt
  noch eine erlaubte Erwerbstätigkeit über der Geringfügigkeitsgrenze ausgeübt wird; dann bleibt die
  „Aufenthaltsberechtigung“ (`titel55`, `titel56`).
* **Fünf und drei Jahre (`titel56_braucht_fuenf_und_drei_jahre`):** § 56 verlangt fünf Jahre
  durchgängigen Aufenthalt und davon mindestens drei Jahre (und mindestens die Hälfte) rechtmäßigen
  Aufenthalt. Das ist eine Kann-Bestimmung: das Modell liefert nur den höchstmöglichen Titel.
* **Nur § 54a und § 57 sind verlängerbar (`verlaengerbar_nur_54a_und_57`):** Die Titel nach §§ 55 und 56
  sind nicht verlängerbar (§ 54 Abs 2 Satz 2, § 58 Abs 12).
* **Verlängerungsantrag wie im NAG (`antragsart_schutz_wie_nag`):** Für den Titel nach § 57 gilt dieselbe
  Dreimonatsfrist und dieselbe Zweiwochenregel nach Ablauf wie in § 24 NAG; nur beim Titel nach § 54a
  zählt ein Antrag bis drei Jahre nach Ablauf noch als Verlängerungsantrag, der Aufenthalt ist dann aber
  nicht rechtmäßig (`nach_ablauf_ohne_rechtmaessigkeit_nur_54a`).
* **Art 8 EMRK (`art8_titel_wenn_unverhaeltnismaessig`):** Anschluss an `EMRK.Eingriff`: ist eine
  Rückkehrentscheidung nach dem Schema des Art 8 EMRK unverhältnismäßig, ist ein Titel nach § 55 geboten. Ist die Prüfung nach Art 8
  EMRK **offen** (eine Wertung nicht entschieden), ist die Gebotenheit offen (`gebotenNachArt8` ist `Wertung.offen`) und der Anspruch nach
  § 55 offen (`Anspruch55.offen`, `titel55_offen`): weder ein Titel noch „kein Titel“. Eine getroffene Entscheidung kippt nicht
  (`gebotenNachArt8_bestimmt_bleibt`). Bei entschiedenen Wertungen liefern `gebotenNachArt8` und `titel55` dasselbe wie die frühere Fassung mit `Bool`.

**Annahmen:** (1) „Geboten“ in § 55 Abs 1 Z 1 wird als so, dass die Rückkehrentscheidung nach dem Schema des
Art 8 EMRK eine Verletzung wäre gelesen. Das ist eine **Anwendung** (siehe § 58 Abs 2: Titel von Amts wegen,
wenn eine Rückkehrentscheidung auf Dauer für unzulässig erklärt wird), nicht der Wortlaut des § 9 Abs 2
BFA-VG, der hier nicht zitiert ist. (2) § 56 Abs 1 Z 2: „mindestens die Hälfte, jedenfalls aber drei
Jahre“ wird so gelesen, dass beides erfüllt sein muss; dazu keine Rechtsprechung gesichtet. (3) Zeiten in
Monaten; die Frist von drei Jahren des § 59 Abs 1a läuft ab dem letzten Tag der Gültigkeit in Kalendertagen. (4) Ob ein
Ende an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG), ist für diese Antragsfrist offen gelassen (`fristOffen`).

## Nicht modelliert

* § 54 Abs 3 bis 5, § 54a Abs 2 (Duldung), § 56 Abs 3 (Integrationsgrad, Patenschaftserklärung), § 57
  Abs 2 und 4 (Stellungnahme der Landespolizeidirektion, Zurückweisung nach Z 3), § 58 Abs 1a bis 8 und
  11 bis 14, § 59 Abs 1 Satz 4 und 5, Abs 1a letzter Satz und Abs 5.
* Versagungsgründe nach § 60 (Straffälligkeit, Gefährdung, fehlende Mittel, Bindungen); sie sind
  Voraussetzung für die Erteilung und fehlen hier.
* Aufenthaltsbeendende Maßnahmen (§ 9 BFA-VG, §§ 52 ff FPG), Duldung (§ 46a FPG), Gebühren, der
  Wechsel in einen Titel nach dem NAG (§ 41a NAG, `NAG.RWRKarte`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54 bis 59 AsylG, VwGH Ra 2026/17/0023 | `plus_wie_rwr_kartePlus`, `plus_braucht_modul1_oder_erwerb`, `titel56_braucht_fuenf_und_drei_jahre`, `antragsart_schutz_wie_nag`, `art8_titel_wenn_unverhaeltnismaessig`

namespace AustrianLawLean.AsylG.Aufenthaltsberechtigung

open Schutzstatus

/-- Die drei Aufenthaltstitel aus berücksichtigungswürdigen Gründen (§ 54 Abs 1 Z 1 bis 3). -/
inductive Titel where
  /-- Z 1: „Aufenthaltsberechtigung plus“. -/
  | plus
  /-- Z 2: „Aufenthaltsberechtigung“. -/
  | normal
  /-- Z 3: „Aufenthaltsberechtigung besonderer Schutz“. -/
  | besondererSchutz
  deriving DecidableEq, Repr

/-- § 54 Abs 1: Erwerbsberechtigung. Alle drei Titel berechtigen zur selbständigen Erwerbstätigkeit; die
    „plus“ zur unselbständigen „gemäß § 17 AuslBG“ (wie die „Rot-Weiß-Rot – Karte plus“ im NAG als
    frei modelliert), die beiden anderen nur für eine Tätigkeit, „für die eine entsprechende
    Berechtigung nach dem AuslBG Voraussetzung ist“ (gebunden). -/
def Titel.erwerb : Titel → NAG.Titel.Erwerb
  | .plus => { selbstaendig := true, unselbstaendig := .frei }
  | .normal => { selbstaendig := true, unselbstaendig := .gebunden }
  | .besondererSchutz => { selbstaendig := true, unselbstaendig := .gebunden }

/-- § 54 Abs 2 Satz 1: Gültigkeitsdauer jedes Titels, zwölf Monate ab dem Ausstellungsdatum. -/
def Titel.dauerMonate (_ : Titel) : Nat := 12

/-- Befund: Frei unselbständig arbeiten darf nur die „Aufenthaltsberechtigung plus“. -/
theorem erwerb_frei_nur_plus (t : Titel) (h : t.erwerb.unselbstaendig = .frei) : t = .plus := by
  cases t <;> simp_all [Titel.erwerb]

/-- Anschluss an das NAG: Die „Aufenthaltsberechtigung plus“ hat dieselbe Erwerbsberechtigung wie die
    „Rot-Weiß-Rot – Karte plus“ (§ 8 Abs 1 Z 2 NAG). -/
theorem plus_wie_rwr_kartePlus :
    NAG.Titel.Titel.rwrKartePlus.erwerb = some Titel.plus.erwerb := by
  decide

/-- Beispiele: die Erwerbsberechtigungen der drei Titel und die Dauer. -/
example : Titel.plus.erwerb.unselbstaendig = .frei ∧ Titel.normal.erwerb.unselbstaendig = .gebunden ∧
    Titel.besondererSchutz.erwerb.unselbstaendig = .gebunden ∧ Titel.plus.dauerMonate = 12 := by
  decide

/-! ## Die Gründe für die Erteilung und ihre Titel (§§ 54a, 55, 56, 57) -/

/-- Die Grundlage, aus der ein Titel erteilt wird. -/
inductive Grundlage where
  /-- § 54a: Gründe des Art 2 oder 3 EMRK (Abschiebung nicht bloß vorübergehend unzulässig). -/
  | art2oder3
  /-- § 55: Gründe des Art 8 EMRK. -/
  | art8
  /-- § 56: besonders berücksichtigungswürdige Fälle. -/
  | besonders
  /-- § 57: „Aufenthaltsberechtigung besonderer Schutz“. -/
  | schutz
  deriving DecidableEq, Repr

/-- Ist der Titel aus dieser Grundlage verlängerbar? § 54 Abs 2 Satz 2: Z 1 und Z 2 sind „unbeschadet
    des § 59 Abs. 1a nicht verlängerbar“, der Titel nach § 54a (immer „plus“) ist nach § 59 Abs 1a
    verlängerbar, der „besondere Schutz“ nach § 59 Abs 1. Die Titel nach §§ 55 und 56 sind nicht
    verlängerbar (§ 58 Abs 12: „Nichtverlängerbarkeit der Aufenthaltstitel gemäß §§ 55 und 56“). -/
def Grundlage.verlaengerbar : Grundlage → Bool
  | .art2oder3 => true
  | .art8 => false
  | .besonders => false
  | .schutz => true

/-- § 54a Abs 1: Die „Aufenthaltsberechtigung plus“ ist von Amts wegen zu erteilen, wenn ein Fall des
    § 58 Abs 1 vorliegt, die Abschiebung nicht bloß vorübergehend unzulässig wäre und kein Ausschluss
    nach Art 17 Statusverordnung besteht. `none`: kein Titel nach § 54a. -/
def titel54a (anlass58Abs1 abschiebungDauerhaftUnzulaessig ausgeschlossenArt17 : Bool) : Option Titel :=
  if anlass58Abs1 && abschiebungDauerhaftUnzulaessig && !ausgeschlossenArt17 then some .plus else none

/-- § 58 Abs 1 Z 1 bis 3: Das Bundesamt hat einen Titel nach § 54a von Amts wegen zu prüfen, wenn beide
    Status abgelehnt, die Flüchtlingseigenschaft ohne subsidiären Schutz entzogen oder der subsidiäre
    Schutz entzogen wird. -/
def amtswegig54a : Ausgang → Bool
  | .asyl => false
  | .subsidiaer => false
  | .beideAbgelehnt => true
  | .asylEntzogenOhneSubsidiaer => true
  | .subsidiaerEntzogen => true

/-- § 55 Abs 1 Z 1: Ist ein Titel zur Aufrechterhaltung des Privat- und Familienlebens geboten?
    **Anwendung:** gelesen so, dass eine Rückkehrentscheidung nach dem Schema des Art 8 EMRK eine
    Verletzung wäre (`EMRK.Eingriff.pruefe`); wer nicht betroffen ist oder nur gerechtfertigt eingegriffen
    wird, hat daraus keinen Titel (`nein`). **Offen** (`Wertung.offen`), wenn die Prüfung nach Art 8 EMRK offen ist (etwa die
    Verhältnismäßigkeit nicht entschieden): Die Gebotenheit ist dann nicht festgestellt und nie „nein“. Das ist **vorsichtig**: Ist der Schutzbereich
    offen und fehlt der Eingriff (oder ist sonst alles `ja`), stünde „nein“ in jeder Verfeinerung fest, das Ergebnis bleibt trotzdem `offen`
    (Review vom 10. 12. 2026, Hinweis; die Prüfung `EMRK.Eingriff.pruefe` selbst ist in diesen Fällen genau). -/
def gebotenNachArt8 (s : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel) : Grundlagen.Wertung.Wertung :=
  match EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s with
  | .verletzt _ => .ja
  | .offen _ => .offen
  | _ => .nein

/-- Was § 55 Abs 1 und 2 ergibt. `offen` heißt: Ob ein Titel geboten ist, ist nicht entschieden; es ist weder ein Titel noch
    „kein Titel“. -/
inductive Anspruch55 where
  /-- Kein Titel nach § 55 (nicht geboten). -/
  | keinTitel
  /-- Der höchstmögliche Titel nach § 55. -/
  | titel (t : Titel)
  /-- Nicht entschieden, ob ein Titel geboten ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 55 Abs 1 und 2: „Aufenthaltsberechtigung plus“, wenn der Titel geboten ist und das Modul 1 der
    Integrationsvereinbarung erfüllt ist oder eine erlaubte Erwerbstätigkeit über der
    Geringfügigkeitsgrenze ausgeübt wird; liegt nur Z 1 vor, die „Aufenthaltsberechtigung“. `keinTitel`: nicht geboten (`nein`);
    `offen`: die Gebotenheit ist offen (`Wertung.offen`). Bei entschiedener Gebotenheit ist das Ergebnis das der früheren Fassung
    mit `Bool` (`some` Titel bzw. `none`). -/
def titel55 (geboten : Grundlagen.Wertung.Wertung) (modul1OderErwerb : Bool) : Anspruch55 :=
  match geboten with
  | .nein => .keinTitel
  | .offen => .offen
  | .ja => if modul1OderErwerb then .titel .plus else .titel .normal

/-- Aufenthaltszeiten für § 56 Abs 1, in Monaten. -/
structure Zeiten56 where
  /-- Z 1: nachweislich durchgängig im Bundesgebiet aufhältig bis zur Antragstellung. -/
  durchgaengigMonate : Nat
  /-- Z 2: davon rechtmäßig aufhältig. -/
  rechtmaessigMonate : Nat
  /-- Z 3: Modul 1 erfüllt oder erlaubte Erwerbstätigkeit über der Geringfügigkeitsgrenze. -/
  modul1OderErwerb : Bool
  deriving DecidableEq, Repr

/-- § 56 Abs 1 Z 1 und 2: fünf Jahre durchgängig, davon mindestens die Hälfte und jedenfalls drei Jahre
    rechtmäßig. -/
def zeitenErfuellt56 (z : Zeiten56) : Bool :=
  decide (60 ≤ z.durchgaengigMonate) && decide (36 ≤ z.rechtmaessigMonate) &&
    decide (z.durchgaengigMonate ≤ 2 * z.rechtmaessigMonate)

/-- § 56 Abs 1 und 2: höchstmöglicher Titel. Die Erteilung steht im Ermessen („kann“), der Grad der
    Integration (Abs 3) und die Versagungsgründe (§ 60) sind nicht modelliert; `none`: die Zeiten der
    Z 1 und 2 fehlen. -/
def titel56 (z : Zeiten56) : Option Titel :=
  if zeitenErfuellt56 z then (if z.modul1OderErwerb then some .plus else some .normal) else none

/-- Die Merkmale eines Falles nach § 57 Abs 1. -/
structure Fall57 where
  /-- Z 1: Monate der Duldung nach § 46a Abs 1 Z 1 oder 3 FPG. -/
  duldungMonate : Nat := 0
  /-- Z 1: Die Voraussetzungen der Duldung liegen weiterhin vor. -/
  duldungBesteht : Bool := false
  /-- Z 1: Gefahr für die Allgemeinheit oder Sicherheit der Republik (Parameter). -/
  gefahr : Bool := false
  /-- Z 1: rechtskräftig wegen eines Verbrechens verurteilt (inländisches oder gleichgehaltenes
      ausländisches Gericht). -/
  verbrechenVerurteilt : Bool := false
  /-- Z 2: Titel zur Gewährleistung der Strafverfolgung oder Durchsetzung zivilrechtlicher Ansprüche
      erforderlich, und ein Strafverfahren wurde begonnen oder Ansprüche wurden geltend gemacht
      (Abs 3 Satz 1: sonst unzulässig). -/
  strafverfolgung : Bool := false
  /-- Z 3: Opfer von Gewalt, nicht rechtmäßig aufhältig oder nicht niedergelassen, einstweilige
      Verfügung (§§ 382b, 382c EO) erlassen oder erlassbar, Titel zum Schutz glaubhaft erforderlich. -/
  gewaltopfer : Bool := false
  deriving DecidableEq, Repr

/-- § 57 Abs 1 Z 1: Duldung seit mindestens einem Jahr, ohne Gefahr und ohne Verurteilung. -/
def duldungsgrund (f : Fall57) : Bool :=
  decide (12 ≤ f.duldungMonate) && f.duldungBesteht && !f.gefahr && !f.verbrechenVerurteilt

/-- § 57 Abs 1: Ist die „Aufenthaltsberechtigung besonderer Schutz“ zu erteilen? Z 1, 2 oder 3. -/
def besondererSchutzZuErteilen (f : Fall57) : Bool :=
  duldungsgrund f || f.strafverfolgung || f.gewaltopfer

/-- Befund: Ohne Strafverfolgungs- oder Gewaltgrund braucht der „besondere Schutz“ aus der Duldung
    mindestens zwölf Monate Duldung. -/
theorem duldung_braucht_ein_jahr (f : Fall57) (h2 : f.strafverfolgung = false)
    (h3 : f.gewaltopfer = false) (hm : f.duldungMonate < 12) : besondererSchutzZuErteilen f = false := by
  simp [besondererSchutzZuErteilen, duldungsgrund, h2, h3]
  omega

/-- Befund: Gefahr oder Verurteilung schließen nur den Duldungsgrund (Z 1) aus, nicht Z 2 und 3. -/
theorem gefahr_sperrt_nur_duldung (f : Fall57) (hg : f.gefahr = true) (hs : f.strafverfolgung = true) :
    duldungsgrund f = false ∧ besondererSchutzZuErteilen f = true := by
  simp [duldungsgrund, besondererSchutzZuErteilen, hg, hs]

/-- Befund: Die „Aufenthaltsberechtigung plus“ kommt aus §§ 55 und 56 nur mit Modul 1 oder
    Erwerbseinkommen über der Geringfügigkeitsgrenze. -/
theorem plus_braucht_modul1_oder_erwerb :
    (∀ g m, titel55 g m = .titel .plus → m = true) ∧
    (∀ z, titel56 z = some .plus → z.modul1OderErwerb = true) := by
  constructor
  · intro g m h
    cases g <;> cases m <;> simp_all [titel55]
  · intro z h
    unfold titel56 at h
    split at h <;> cases hm : z.modul1OderErwerb <;> simp_all

/-- Befund: § 56 führt nur zu einem Titel, wenn fünf Jahre durchgängig und davon drei Jahre rechtmäßig
    (und mindestens die Hälfte) vorliegen. -/
theorem titel56_braucht_fuenf_und_drei_jahre (z : Zeiten56) (t : Titel) (h : titel56 z = some t) :
    60 ≤ z.durchgaengigMonate ∧ 36 ≤ z.rechtmaessigMonate ∧
      z.durchgaengigMonate ≤ 2 * z.rechtmaessigMonate := by
  unfold titel56 zeitenErfuellt56 at h
  split at h
  · rename_i hz
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hz
    omega
  · simp at h

/-- Befund: Ein Titel nach § 55 setzt „geboten“ voraus; ohne Gebotenheit (`nein`) gibt es keinen. Ist die Gebotenheit offen, gibt es
    weder einen Titel noch die Aussage „kein Titel“ (`titel55_offen`). -/
theorem titel55_braucht_gebot (m : Bool) : titel55 .nein m = .keinTitel := by
  cases m <;> rfl

/-- Befund: Ist die Gebotenheit offen, ist der Anspruch offen, für jedes `modul1OderErwerb`; nie ein Titel, nie „kein Titel“. -/
theorem titel55_offen (m : Bool) : titel55 .offen m = .offen := by
  cases m <;> rfl

/-- Ein Titel nach § 55 folgt nur aus einer festgestellten Gebotenheit: `titel55 g m = .titel t` gilt nur für `g = ja`. -/
theorem titel55_titel_nur_bei_ja (g : Grundlagen.Wertung.Wertung) (m : Bool) (t : Titel) (h : titel55 g m = .titel t) :
    g = .ja := by
  cases g <;> cases m <;> simp_all [titel55]

/-- Befund: Die Titel aus §§ 55 und 56 sind nicht verlängerbar, nur die aus §§ 54a und 57. -/
theorem verlaengerbar_nur_54a_und_57 (g : Grundlage) :
    g.verlaengerbar = true ↔ (g = .art2oder3 ∨ g = .schutz) := by
  cases g <;> simp [Grundlage.verlaengerbar]

/-- Hilfsdefinition für die Beispiele: Eingriff in Art 8 EMRK durch eine Rückkehrentscheidung, gesetzlich
    vorgesehen, Ziel öffentliche Ruhe und Ordnung, das auch tatsächlich verfolgt wird (angenommene Wertungen der Beispiele);
    `schutzbereich` (Privat- und Familienleben) und `v` (die Abwägung) sind die Wertungen, die die Beispiele ändern. -/
def rueckkehr (schutzbereich v : Grundlagen.Wertung.Wertung) : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel :=
  { schutzbereich := schutzbereich, eingriff := .ja, gesetzlicheGrundlage := .ja,
    ziel := some .oeffentlicheRuheUndOrdnung, zielVerfolgt := .ja, verhaeltnismaessig := v }

/-- Befund (Anwendung, Anschluss an Art 8 EMRK): Ist die Rückkehrentscheidung nach dem Schema des Art 8
    EMRK unverhältnismäßig, ist ein Titel nach § 55 geboten; ist sie verhältnismäßig oder der Schutzbereich
    nicht eröffnet, folgt daraus kein Titel; ist die Abwägung oder der Schutzbereich nicht entschieden, ist die Gebotenheit offen. -/
theorem art8_titel_wenn_unverhaeltnismaessig :
    gebotenNachArt8 (rueckkehr .ja .nein) = .ja ∧
    gebotenNachArt8 (rueckkehr .ja .ja) = .nein ∧
    gebotenNachArt8 (rueckkehr .nein .nein) = .nein ∧
    gebotenNachArt8 (rueckkehr .ja .offen) = .offen ∧
    gebotenNachArt8 (rueckkehr .offen .nein) = .offen := by
  decide

/-- Die Gebotenheit nach Art 8 EMRK ist `ja` genau dann, wenn das Schema eine Verletzung ergibt. -/
theorem gebotenNachArt8_ja_iff (s : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel) :
    gebotenNachArt8 s = .ja ↔ ∃ m, EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s = .verletzt m := by
  unfold gebotenNachArt8
  split <;> simp_all

/-- **Monotonie (eine getroffene Entscheidung kippt nie):** Ist die Gebotenheit bei offenen Wertungen schon `ja` oder `nein`,
    bleibt sie es bei jeder Verfeinerung der Wertungen. -/
theorem gebotenNachArt8_bestimmt_bleibt {s s' : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel}
    (h : s.Verfeinert s') (hb : gebotenNachArt8 s ≠ .offen) : gebotenNachArt8 s' = gebotenNachArt8 s := by
  have hn : ∀ st, EMRK.Eingriff.pruefe EMRK.Eingriff.art8 s ≠ .offen st := by
    intro st hst
    apply hb
    simp [gebotenNachArt8, hst]
  have := EMRK.Eingriff.pruefe_bestimmt_bleibt EMRK.Eingriff.art8 h hn
  unfold EMRK.Eingriff.Ergebnis.GleichBisAufGrund at this
  unfold gebotenNachArt8
  rcases this with h1 | ⟨m, m', h1, h2⟩
  · rw [← h1]
  · rw [h1, h2]

/-- Beispiele: alle Ausgänge von `titel55`, `titel56` und `titel54a`; § 57 aus den drei Gründen. -/
example :
    titel55 .ja true = .titel .plus ∧ titel55 .ja false = .titel .normal ∧ titel55 .nein true = .keinTitel ∧
    titel55 .offen true = .offen ∧
    titel56 { durchgaengigMonate := 60, rechtmaessigMonate := 36, modul1OderErwerb := true } = some .plus ∧
    titel56 { durchgaengigMonate := 60, rechtmaessigMonate := 36, modul1OderErwerb := false } = some .normal ∧
    titel56 { durchgaengigMonate := 59, rechtmaessigMonate := 36, modul1OderErwerb := true } = none ∧
    titel56 { durchgaengigMonate := 84, rechtmaessigMonate := 36, modul1OderErwerb := true } = none ∧
    titel54a true true false = some .plus ∧ titel54a true true true = none ∧
    titel54a true false false = none ∧
    besondererSchutzZuErteilen { duldungMonate := 12, duldungBesteht := true } = true ∧
    besondererSchutzZuErteilen { duldungMonate := 11, duldungBesteht := true } = false ∧
    besondererSchutzZuErteilen { duldungMonate := 24, duldungBesteht := true, gefahr := true } = false ∧
    besondererSchutzZuErteilen { strafverfolgung := true } = true ∧
    besondererSchutzZuErteilen { gewaltopfer := true } = true ∧
    amtswegig54a .beideAbgelehnt = true ∧ amtswegig54a .asyl = false := by
  decide

/-! ## Zurückweisung von Anträgen (§ 58 Abs 9 und 10) -/

/-- § 58 Abs 9 Z 1 bis 3: Der Antrag ist als unzulässig zurückzuweisen, wenn der Drittstaatsangehörige
    sich in einem NAG-Verfahren befindet, bereits ein Aufenthaltsrecht nach AsylG oder NAG hat oder
    einen Lichtbildausweis nach § 5 ASG hat oder nach § 24 FPG bloß vorübergehend erwerbstätig sein
    darf. „Soweit dieses Bundesgesetz nicht anderes bestimmt“ ist nicht modelliert. -/
def zurueckweisung9 (nagVerfahren aufenthaltsrechtVorhanden ausweisOderVorueb : Bool) : Bool :=
  nagVerfahren || aufenthaltsrechtVorhanden || ausweisOderVorueb

/-- § 58 Abs 10: Wiederholungsanträge. Bei § 55 gibt es eine rechtskräftige Rückkehrentscheidung, bei
    §§ 56 und 57 einen rechtskräftig erledigten Antrag oder eine rechtskräftige Entscheidung
    (`vorentscheidung`); ohne geänderten Sachverhalt ist als unzulässig zurückzuweisen. -/
def zurueckweisung10 (vorentscheidung sachverhaltGeaendert : Bool) : Bool :=
  vorentscheidung && !sachverhaltGeaendert

/-- Befund: Ein geänderter Sachverhalt verhindert die Zurückweisung nach Abs 10 immer. -/
theorem geaenderter_sachverhalt_verhindert_zurueckweisung (v : Bool) :
    zurueckweisung10 v true = false := by
  cases v <;> rfl

/-- Beispiele: beide Ausgänge beider Zurückweisungen. -/
example : zurueckweisung9 true false false = true ∧ zurueckweisung9 false false false = false ∧
    zurueckweisung10 true false = true ∧ zurueckweisung10 false false = false := by
  decide

/-! ## Verlängerung (§ 59) -/

/-- Art des Antrags auf Verlängerung. -/
inductive Antragsart where
  /-- Verlängerungsantrag: rechtmäßiger Aufenthalt bis zur rechtskräftigen Entscheidung (Abs 1 Satz 3). -/
  | verlaengerung
  /-- § 59 Abs 1a: nach Ablauf, aber binnen drei Jahren, beim Titel nach § 54a: als Verlängerungsantrag
      zu behandeln, der Aufenthalt ist aber erst ab der Verlängerung wieder rechtmäßig. -/
  | verlaengerungOhneRechtmaessigkeit
  /-- Erstantrag („Danach gelten Anträge als Erstanträge“). -/
  | erstantrag
  /-- Mehr als drei Monate vor Ablauf: das Gesetz sagt nur „frühestens“, die Rechtsfolge ist offen. -/
  | zuFruehOffen
  /-- Der Titel ist nicht verlängerbar (§§ 55, 56). -/
  | nichtVerlaengerbar
  /-- § 59 Abs 1a: Der letzte Tag der drei Jahre ist frei und der Antrag kommt danach, aber noch am nächsten Werktag: Ob die
      Frist verschoben ist, ist offen. -/
  | fristOffen
  deriving DecidableEq, Repr

/-- § 59 Abs 1, 1a und 3: Art des Antrags. Vor Ablauf (höchstens drei Monate): Verlängerung. Nach Ablauf:
    Verlängerung nur mit glaubhaft gemachtem unvorhergesehenem Ereignis und Antrag binnen zwei Wochen
    nach Wegfall des Hindernisses (Abs 3); sonst beim Titel nach § 54a bis drei Jahre nach Ablauf
    Verlängerung ohne rechtmäßigen Aufenthalt (Abs 1a), im Übrigen Erstantrag. `ablauf` ist der letzte Tag
    der Gültigkeit, `antrag` der Tag der Antragstellung; beide zählen nur in der Lage `nachAblauf`. -/
def antragsart (g : Grundlage) (lage : NAG.Titel.Lage) (ablauf antrag : Grundlagen.Datum)
    (hindernisGlaubhaft binnenZweiWochen : Bool) : Antragsart :=
  if g.verlaengerbar = false then .nichtVerlaengerbar
  else match lage with
    | .zuFrueh => .zuFruehOffen
    | .rechtzeitig => .verlaengerung
    | .nachAblauf =>
      if hindernisGlaubhaft && binnenZweiWochen then .verlaengerung
      else if g == .art2oder3 then
        match AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Grundlagen.Datum.plusJahre ablauf 3) antrag with
        | .ja => .verlaengerungOhneRechtmaessigkeit
        | .offen => .fristOffen
        | .nein => .erstantrag
      else .erstantrag

/-- § 59 Abs 1 Satz 3 und Abs 1a Satz 4: Ist der Aufenthalt während des Verfahrens rechtmäßig? `none`,
    wo § 59 dazu nichts sagt. -/
def rechtmaessigImVerfahren : Antragsart → Option Bool
  | .verlaengerung => some true
  | .verlaengerungOhneRechtmaessigkeit => some false
  | _ => none

/-- Übersetzung der NAG-Antragsart (§ 24 NAG) in die des § 59, für Titel, die nur nach Abs 1
    verlängerbar sind. -/
def ofNAG : NAG.Titel.Antragsart → Antragsart
  | .verlaengerung => .verlaengerung
  | .erstantrag => .erstantrag
  | .zuFruehOffen => .zuFruehOffen

/-- Befund (Anschluss an das NAG): Für die „Aufenthaltsberechtigung besonderer Schutz“ (§ 57) gilt dieselbe
    Antragsart wie bei den Titeln nach NAG (§ 24 NAG, `NAG.Titel.antragsart`). -/
theorem antragsart_schutz_wie_nag (lage : NAG.Titel.Lage) (a t : Grundlagen.Datum) (h w : Bool) :
    antragsart .schutz lage a t h w = ofNAG (NAG.Titel.antragsart lage h w) := by
  cases lage <;> cases h <;> cases w <;> simp [antragsart, NAG.Titel.antragsart, ofNAG,
    Grundlage.verlaengerbar]

/-- Befund: Eine Verlängerung ohne rechtmäßigen Aufenthalt gibt es nur beim Titel nach § 54a und nur
    bis drei Jahre nach Ablauf. -/
theorem nach_ablauf_ohne_rechtmaessigkeit_nur_54a (g : Grundlage) (lage : NAG.Titel.Lage) (a t : Grundlagen.Datum)
    (h w : Bool) (ha : antragsart g lage a t h w = .verlaengerungOhneRechtmaessigkeit) :
    g = .art2oder3 ∧ AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Grundlagen.Datum.plusJahre a 3) t = .ja := by
  cases g <;> cases lage <;> cases h <;> cases w <;> simp_all [antragsart, Grundlage.verlaengerbar] <;>
    split at ha <;> simp_all

/-- Befund: Nach Ablauf ist ein Antrag nur dann ein Verlängerungsantrag mit rechtmäßigem Aufenthalt,
    wenn das Hindernis glaubhaft gemacht und die Zweiwochenfrist gewahrt ist. -/
theorem nach_ablauf_nur_mit_hindernis (g : Grundlage) (a t : Grundlagen.Datum) (h w : Bool)
    (ha : antragsart g .nachAblauf a t h w = .verlaengerung) : h = true ∧ w = true := by
  cases g <;> cases h <;> cases w <;> simp_all [antragsart, Grundlage.verlaengerbar] <;>
    repeat (split at ha <;> simp_all)

/-- Beginn der Gültigkeit des verlängerten Titels: wie im NAG (§ 59 Abs 2 Satz 1 und § 20 Abs 2 NAG):
    lückenlos, wenn seit Ablauf nicht mehr als sechs Monate vergangen sind. -/
abbrev beginnVerlaengert := NAG.Titel.beginnVerlaengert

/-- § 59 Abs 4 letzter Satz: Entscheidung längstens binnen vier Monaten ab Einbringung. -/
def entscheidungsfristMonate : Nat := 4

/-- Wie wird ein Titel nach §§ 54a oder 57 verlängert? -/
inductive Weg where
  /-- Die Voraussetzungen der §§ 54a oder 57 liegen nicht mehr vor (Abs 4 Z 1): nicht geregelt. -/
  | voraussetzungenFehlen
  /-- Abs 4 Satz 2: Das Bundesamt erteilt den Titel selbst. -/
  | bundesamtErteilt
  /-- Abs 4 Satz 1: Mitteilung an die Behörde nach dem NAG (Wechsel in einen Titel nach dem NAG). -/
  | mitteilungAnNAGBehoerde
  deriving DecidableEq, Repr

/-- § 59 Abs 4: Liegen die Voraussetzungen der §§ 54a oder 57 weiter vor und sind Modul 1 und die
    Erteilungsvoraussetzungen des § 60 Abs 2 Z 1 bis 4 erfüllt, geht die Mitteilung an die NAG-Behörde;
    fehlt Modul 1 (Z 2) oder fehlen die Voraussetzungen des § 60 Abs 2 (Z 3), erteilt das Bundesamt den
    Titel. -/
def verlaengerungsweg (voraussetzungenBestehen modul1 abs60Erfuellt : Bool) : Weg :=
  if !voraussetzungenBestehen then .voraussetzungenFehlen
  else if modul1 && abs60Erfuellt then .mitteilungAnNAGBehoerde
  else .bundesamtErteilt

/-- Befund: Ohne Modul 1 bleibt der Titel beim Bundesamt, es gibt nie eine Mitteilung an die
    NAG-Behörde. -/
theorem ohne_modul1_erteilt_bundesamt (v a : Bool) (h : v = true) :
    verlaengerungsweg v false a = .bundesamtErteilt := by
  simp [verlaengerungsweg, h]

/-- Beispiele: alle Antragsarten und Wege, die Frist und der Beginn. -/
example :
    antragsart .schutz .rechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 1⟩ false false = .verlaengerung ∧
    antragsart .schutz .zuFrueh ⟨2027, 3, 10⟩ ⟨2026, 3, 1⟩ false false = .zuFruehOffen ∧
    antragsart .schutz .nachAblauf ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ true true = .verlaengerung ∧
    antragsart .schutz .nachAblauf ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩ false false = .erstantrag ∧
    antragsart .art2oder3 .nachAblauf ⟨2023, 3, 10⟩ ⟨2026, 3, 10⟩ false false = .verlaengerungOhneRechtmaessigkeit ∧
    antragsart .art2oder3 .nachAblauf ⟨2023, 3, 10⟩ ⟨2026, 3, 11⟩ false false = .erstantrag ∧
    antragsart .art2oder3 .nachAblauf ⟨2023, 3, 7⟩ ⟨2026, 3, 9⟩ false false = .fristOffen ∧
    antragsart .art2oder3 .nachAblauf ⟨2023, 3, 7⟩ ⟨2026, 3, 10⟩ false false = .erstantrag ∧
    antragsart .art8 .rechtzeitig ⟨2027, 3, 10⟩ ⟨2027, 3, 1⟩ false false = .nichtVerlaengerbar ∧
    rechtmaessigImVerfahren .verlaengerung = some true ∧
    rechtmaessigImVerfahren .verlaengerungOhneRechtmaessigkeit = some false ∧
    rechtmaessigImVerfahren .erstantrag = none ∧
    verlaengerungsweg false true true = .voraussetzungenFehlen ∧
    verlaengerungsweg true true true = .mitteilungAnNAGBehoerde ∧
    verlaengerungsweg true false true = .bundesamtErteilt ∧
    beginnVerlaengert ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ = .anschluss ∧ beginnVerlaengert ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ = .ausstellung ∧
    entscheidungsfristMonate = 4 := by
  decide

end AustrianLawLean.AsylG.Aufenthaltsberechtigung
