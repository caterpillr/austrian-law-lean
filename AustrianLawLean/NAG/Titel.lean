import AustrianLawLean.Grundlagen.Datum
/-!
# Aufenthaltstitel, Gültigkeitsdauer und Verlängerung (§§ 8, 20, 24 NAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. NAG (Niederlassungs- und
Aufenthaltsgesetz, Gesetzesnummer 20004242) § 8 (`NOR40277972`), § 20 (`NOR40277977`), § 24
(`NOR40277983`). § 19 (`NOR40277976`) und § 21a (`NOR40277981`): Fassung am 26. Dezember 2026.

Zitate:
* **§ 8 Abs 1 Z 1 NAG:** „Aufenthaltstitel „Rot-Weiß-Rot – Karte“, der zur befristeten Niederlassung und
  zur Ausübung einer Erwerbstätigkeit, für die eine schriftliche Mitteilung oder ein Gutachten gemäß
  § 20d Abs. 1 Z 1 bis 4 oder 6 oder § 24 AuslBG erstellt wurde, berechtigt“
* **§ 8 Abs 1 Z 2 NAG:** „Aufenthaltstitel „Rot-Weiß-Rot – Karte plus“, der zur befristeten Niederlassung
  und zur Ausübung einer selbständigen Erwerbstätigkeit und einer unselbständigen Erwerbstätigkeit
  gemäß § 17 AuslBG berechtigt“
* **§ 8 Abs 1 Z 3 bis 6 NAG:** „Aufenthaltstitel „Blaue Karte EU“, der zur befristeten Niederlassung und
  zur Ausübung einer Erwerbstätigkeit, für die eine schriftliche Mitteilung gemäß § 20d Abs. 1 Z 5 AuslBG
  erstellt wurde, berechtigt; 4. „Niederlassungsbewilligung“, die zur befristeten Niederlassung und zur
  Ausübung einer selbständigen Erwerbstätigkeit berechtigt; 5. „Niederlassungsbewilligung – ausgenommen
  Erwerbstätigkeit“, die zur befristeten Niederlassung ohne Ausübung einer Erwerbstätigkeit berechtigt;
  6. „Niederlassungsbewilligung – Angehöriger“, die zur befristeten Niederlassung ohne Ausübung einer
  Erwerbstätigkeit berechtigt; die Ausübung einer Erwerbstätigkeit ist nur auf Grund einer nachträglichen
  quotenpflichtigen Zweckänderung erlaubt“
* **§ 8 Abs 1 Z 7 und 8 NAG:** „Aufenthaltstitel „Daueraufenthalt – EU“ für die Dokumentation des
  unbefristeten Niederlassungsrechts, unbeschadet der Gültigkeitsdauer des Dokuments; 8. Aufenthaltstitel
  „Familienangehöriger“ für die befristete Niederlassung mit der Möglichkeit, anschließend einen
  Aufenthaltstitel „Daueraufenthalt – EU“ (Z 7) zu erhalten“
* **§ 8 Abs 1 Z 9 bis 13 NAG** (sinngemäß, Auszug): Niederlassungsbewilligung – Künstler (unselbständig mit
  Mitteilung nach § 20d Abs. 1 Z 8 AuslBG oder selbständig), Sonderfälle unselbständiger Erwerbstätigkeit
  (Z 10), Forscher (Z 11), „Aufenthaltsbewilligung“ „für einen vorübergehenden befristeten Aufenthalt im
  Bundesgebiet zu einem bestimmten Zweck (§§ 58 bis 69)“ (Z 12) und „Artikel 50 EUV“, der „zur befristeten
  oder unbefristeten Niederlassung und zur Ausübung einer selbständigen sowie unselbständigen
  Erwerbstätigkeit berechtigt“ (Z 13).
* **§ 20 Abs 1 NAG:** „Befristete Aufenthaltstitel sind für die Dauer von zwölf Monaten oder für die in
  diesem Bundesgesetz bestimmte längere Dauer auszustellen, es sei denn, es wurde jeweils eine kürzere
  Dauer des Aufenthaltstitels beantragt oder das Reisedokument weist nicht die entsprechende
  Gültigkeitsdauer auf.“
* **§ 20 Abs 1a NAG:** „Aufenthaltstitel gemäß § 8 Abs. 1 Z 2, 4, 5, 6, 8, 9 oder 10 sind für die Dauer
  von drei Jahren auszustellen, wenn der Fremde 1. das Modul 1 der Integrationsvereinbarung (§ 9 IntG)
  erfüllt hat und 2. in den letzten zwei Jahren durchgehend rechtmäßig im Bundesgebiet niedergelassen
  war, es sei denn, es wurde eine kürzere Dauer des Aufenthaltstitels beantragt oder das Reisedokument
  weist nicht die entsprechende Gültigkeitsdauer auf.“
* **§ 20 Abs 2 Satz 1 NAG:** „Die Gültigkeitsdauer eines Aufenthaltstitels beginnt mit dem
  Ausstellungsdatum, die Gültigkeitsdauer eines verlängerten Aufenthaltstitels mit dem auf den letzten
  Tag des letzten Aufenthaltstitels folgenden Tag, wenn seither nicht mehr als sechs Monate vergangen
  sind.“
* **§ 20 Abs 3 Satz 2 NAG:** „Dieses Dokument ist für einen Zeitraum von fünf Jahren auszustellen und,
  soweit keine Maßnahmen nach dem Fremdenpolizeigesetz 2005 durchsetzbar sind, abweichend von § 24 auch
  nach Ablauf auf Antrag zu verlängern.“
* **§ 20 Abs 4 Satz 1 und 2 NAG:** „Ein Aufenthaltstitel nach Abs. 3 erlischt, wenn sich der Fremde
  länger als zwölf aufeinander folgende Monate außerhalb des EWR-Gebietes aufhält. Aus besonders
  berücksichtigungswürdigen Gründen, wie einer schwerwiegenden Erkrankung, der Erfüllung einer sozialen
  Verpflichtung oder der Leistung eines der allgemeinen Wehrpflicht oder dem Zivildienst vergleichbaren
  Dienstes, kann sich der Fremde bis zu 24 Monate außerhalb des EWR-Gebietes aufhalten, wenn er dies der
  Behörde vorher mitgeteilt hat.“
* **§ 20 Abs 4a NAG:** „Abweichend von Abs. 4 erster Satz erlischt der Aufenthaltstitel „Daueraufenthalt –
  EU“, der einem Inhaber eines Aufenthaltstitels „Blaue Karte EU“ oder dessen Familienangehörigen erteilt
  wurde erst, wenn sich der Fremde länger als 24 aufeinander folgende Monate außerhalb des EWR-Gebietes
  aufhält.“
* **§ 24 Abs 1 Satz 1 bis 3 NAG:** „Verlängerungsanträge (§ 2 Abs. 1 Z 11) sind vor Ablauf der
  Gültigkeitsdauer des Aufenthaltstitels, frühestens jedoch drei Monate vor diesem Zeitpunkt, bei der
  örtlich zuständigen Behörde im Inland einzubringen; § 23 gilt. Danach gelten Anträge als Erstanträge.
  Nach Stellung eines Verlängerungsantrages ist der Antragsteller, unbeschadet der Bestimmungen nach dem
  FPG, bis zur rechtskräftigen Entscheidung über den Antrag weiterhin rechtmäßig im Bundesgebiet
  aufhältig.“
* **§ 24 Abs 2 NAG:** „Anträge, die nach Ablauf der Gültigkeitsdauer des Aufenthaltstitels gestellt
  werden, gelten nur dann als Verlängerungsanträge, wenn 1. der Antragsteller gleichzeitig mit dem Antrag
  glaubhaft macht, dass er durch ein unvorhergesehenes oder unabwendbares Ereignis gehindert war,
  rechtzeitig den Verlängerungsantrag zu stellen, und ihn kein Verschulden oder nur ein minderer Grad des
  Versehens trifft, und 2. der Antrag binnen zwei Wochen nach dem Wegfall des Hindernisses gestellt wird;
  § 71 Abs. 5 AVG gilt.“
* **§ 19 Abs 7 Satz 1 NAG** (`NOR40277976`): „Aufenthaltstitel und Dokumentationen des unionsrechtlichen Aufenthaltsrechts dürfen
  Fremden, die das 14. Lebensjahr vollendet haben, nur persönlich ausgefolgt werden.“ Satz 4 erlaubt unter Voraussetzungen die
  Zustellung zu eigenen Handen.
* **§ 21a Abs 4 Z 1 NAG** (`NOR40277981`, Auszug): „Abs. 1 gilt nicht für Drittstaatsangehörige, 1. die zum Zeitpunkt der
  Antragstellung unmündig sind“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NAG §11" --gericht Vwgh` (für die Kernbestimmung des Pakets, § 11, siehe
`NAG/Voraussetzungen.lean`). Zu §§ 8, 20 und 24 keine eigene Abfrage. Zu § 19 Abs 7 (2 Treffer) und § 21a mit
Suchwort `unmündig*` (3 Treffer) abgefragt (VwGH):
* **VwGH 2009/22/0197** (`ECLI:AT:VWGH:2010:2009220197.X01`): »Nach dem eindeutigen Gesetzeswortlaut wird nur hinsichtlich der Fremden
  selbst die "persönliche" Ausfolgung gefordert.« (`persoenlicheAusfolgung`: beim gesetzlichen Vertreter ist sie nicht persönlich.)
* **VwGH Ra 2020/22/0018** (`ECLI:AT:VWGH:2021:RA2020220018.L01`): »Eine Verpflichtung zum Nachweis von Sprachkenntnissen für Unmündige
  (§ 21a Abs. 4 Z 1 NAG 2005)« … »liegt nicht vor« (`unmuendigVomDeutschnachweisBefreit`).

## Befunde

* **Zu spät ist zu spät (`nach_ablauf_nur_mit_hindernis`):** Ein Antrag nach Ablauf der Gültigkeit ist
  nur dann ein Verlängerungsantrag, wenn ein unvorhergesehenes oder unabwendbares Ereignis glaubhaft
  gemacht und der Antrag binnen zwei Wochen nach Wegfall gestellt wird; sonst ist er ein Erstantrag.
* **Rechtmäßig im Verfahren nur nach Verlängerungsantrag (`rechtmaessig_nur_nach_verlaengerung`):** Die
  Sonderregel des § 24 Abs 1 Satz 3 (weiterhin rechtmäßiger Aufenthalt bis zur Entscheidung) knüpft an
  den Verlängerungsantrag an; für den Erstantrag trifft § 24 keine Aussage (Modell: `none`).
* **Freier Arbeitsmarktzugang nur mit zwei Titeln (`rwr_plus_hat_freien_arbeitsmarktzugang`):** Nach
  § 8 Abs 1 dürfen nur die „Rot-Weiß-Rot – Karte plus“ (Z 2) und der Titel nach Art 50 EUV (Z 13) frei
  unselbständig arbeiten (soweit der Wortlaut des § 8 Abs 1 eine Erwerbsberechtigung nennt); die „Rot-Weiß-Rot – Karte“
  bleibt an die Mitteilung des AMS gebunden.
* **Drei Jahre brauchen zwei Bedingungen (`drei_jahre_braucht_beides`):** Die Dreijahresdauer nach
  § 20 Abs 1a gibt es nur mit Modul 1 der Integrationsvereinbarung und zwei Jahren durchgehender
  rechtmäßiger Niederlassung; fehlt eines, bleibt es bei zwölf Monaten (soweit nicht eine längere Dauer
  bestimmt ist).
* **Blaue Karte verlängert die Abwesenheitsfrist (`blaue_karte_laengere_abwesenheit`):** Der
  Daueraufenthalt erlischt nach mehr als zwölf, bei Herkunft von der Blauen Karte EU erst nach mehr als
  24 aufeinander folgenden Monaten außerhalb des EWR; mehr Abwesenheit hilft nie
  (`abwesenheit_nie_besser`).

**Annahmen:** (1) Regeldauern sind ganze Monate, Abwesenheiten vom EWR-Gebiet rechnen auf den Tag (`daueraufenthaltErloschen`); die sechs Monate des § 20 Abs 2 werden aus Daten
gerechnet; bei Anträgen zählt die Lage des Antrags (`Lage`); die tagesgenaue Berechnung von „drei Monate vor Ablauf“ und „zwei Wochen nach Wegfall“ ist
nicht modelliert. (2) Die Regeldauer nach § 20 Abs 1 und 1a wird nur für Titel angegeben, für die dieses
Modul keine eigene Dauerregel kennt; Titel mit Sonderdauer (Blaue Karte EU, Forscher, Aufenthaltsbewilligung,
Art 50 EUV) liefern `none`. Die Dauer der „Rot-Weiß-Rot – Karte“ (zwei Jahre, § 41 Abs 5) steht in
`NAG/RWRKarte.lean`. (3) Für den Daueraufenthalt gilt das Dokument fünf Jahre (§ 20 Abs 3), der Titel
selbst ist unbefristet.

* **Ab 14 (`ausfolgung_ab_14`, `deutschnachweis_unmuendige`):** Der Titel wird nur dem Fremden selbst ausgefolgt (§ 19 Abs 7;
  Zustellung zu eigenen Handen bleibt unter Voraussetzungen möglich), und die Befreiung der Unmündigen vom Deutschnachweis vor
  dem Zuzug endet (§ 21a Abs 4 Z 1; die übrigen Ausnahmen bleiben).

## Nicht modelliert

* Die „kürzere Dauer“ auf Antrag und die Gültigkeit des Reisedokuments (§ 20 Abs 1 und 1a), die Dauer
  einzelner Titel in den §§ 42 bis 50a, das Visum C (§ 20 Abs 2a), die Feststellung des rechtmäßigen
  Aufenthalts zwischen den Titeln (§ 20 Abs 2 Satz 2), die Ausnahmen nach § 20 Abs 5 (Auslandsdienst
  eines österreichischen Angehörigen, hier nur als Parameter), Verlängerungsverfahren im Einzelnen (§ 24
  Abs 3 bis 5: gleicher Zweck, Zweckänderung, Integrationsvereinbarung).
* Der Berechtigungsumfang der Titel im Einzelnen (§§ 32, 33, 2. Teil), insbesondere Z 7 und 8 (der Text
  von § 8 nennt dort keine Erwerbsberechtigung; das Modell sagt `none`), Z 12 (Aufenthaltsbewilligung,
  Zweck nach §§ 58 bis 69).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 19 Abs 7, 20, 21a Abs 4, 24 NAG | `rwr_plus_hat_freien_arbeitsmarktzugang`, `drei_jahre_braucht_beides`, `nach_ablauf_nur_mit_hindernis`, `abwesenheit_nie_besser`

namespace AustrianLawLean.NAG.Titel

open AustrianLawLean.Grundlagen (Datum)

/-- Die Aufenthaltstitel des § 8 Abs 1 NAG, Z 1 bis 13. -/
inductive Titel where
  /-- Z 1: „Rot-Weiß-Rot – Karte“. -/
  | rwrKarte
  /-- Z 2: „Rot-Weiß-Rot – Karte plus“. -/
  | rwrKartePlus
  /-- Z 3: „Blaue Karte EU“. -/
  | blaueKarteEU
  /-- Z 4: „Niederlassungsbewilligung“. -/
  | niederlassungsbewilligung
  /-- Z 5: „Niederlassungsbewilligung – ausgenommen Erwerbstätigkeit“. -/
  | nbAusgenommenErwerb
  /-- Z 6: „Niederlassungsbewilligung – Angehöriger“. -/
  | nbAngehoeriger
  /-- Z 7: „Daueraufenthalt – EU“. -/
  | daueraufenthaltEU
  /-- Z 8: „Familienangehöriger“. -/
  | familienangehoeriger
  /-- Z 9: „Niederlassungsbewilligung – Künstler“. -/
  | nbKuenstler
  /-- Z 10: „Niederlassungsbewilligung – Sonderfälle unselbständiger Erwerbstätigkeit“. -/
  | nbSonderfaelle
  /-- Z 11: „Niederlassungsbewilligung – Forscher“. -/
  | nbForscher
  /-- Z 12: „Aufenthaltsbewilligung“ (vorübergehender Aufenthalt zu einem bestimmten Zweck). -/
  | aufenthaltsbewilligung
  /-- Z 13: „Artikel 50 EUV“. -/
  | artikel50EUV
  deriving DecidableEq, Repr

/-- Wie weit ein Titel zur unselbständigen Erwerbstätigkeit berechtigt (§ 8 Abs 1). -/
inductive Unselbstaendig where
  /-- Keine unselbständige Erwerbstätigkeit („ohne Ausübung einer Erwerbstätigkeit“). -/
  | nein
  /-- Nur die Tätigkeit, für die eine Mitteilung, ein Gutachten oder eine Ausnahme vom AuslBG
      vorliegt, oder (Forscher) bei einer Forschungseinrichtung. -/
  | gebunden
  /-- Frei: § 8 Abs 1 Z 2 („gemäß § 17 AuslBG“) und Z 13 („selbständigen sowie unselbständigen Erwerbstätigkeit“). -/
  | frei
  deriving DecidableEq, Repr

/-- Erwerbsberechtigung nach dem Wortlaut des § 8 Abs 1. -/
structure Erwerb where
  /-- Berechtigung zur selbständigen Erwerbstätigkeit. -/
  selbstaendig : Bool
  /-- Umfang der Berechtigung zur unselbständigen Erwerbstätigkeit. -/
  unselbstaendig : Unselbstaendig
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Erwerbsberechtigung des Titels. `none`, wenn der Wortlaut des § 8 Abs 1 dazu nichts
    sagt (Z 7 Daueraufenthalt, Z 8 Familienangehöriger, Z 12 Aufenthaltsbewilligung); das ist
    ausdrücklich nicht „keine Berechtigung“. Bei Z 10 nennt der Wortlaut nur eine Erwerbstätigkeit, die nach
    § 1 Abs 2 lit b, c, d, f, g oder i AuslBG vom Anwendungsbereich ausgenommen ist (ohne den Zusatz
    selbständig oder unselbständig); das Modell liest sie nach der Überschrift („Sonderfälle unselbständiger
    Erwerbstätigkeit“) als unselbständig und `gebunden` (Lesart, nicht Wortlaut). -/
def Titel.erwerb : Titel → Option Erwerb
  | .rwrKarte => some { selbstaendig := false, unselbstaendig := .gebunden }
  | .rwrKartePlus => some { selbstaendig := true, unselbstaendig := .frei }
  | .blaueKarteEU => some { selbstaendig := false, unselbstaendig := .gebunden }
  | .niederlassungsbewilligung => some { selbstaendig := true, unselbstaendig := .nein }
  | .nbAusgenommenErwerb => some { selbstaendig := false, unselbstaendig := .nein }
  | .nbAngehoeriger => some { selbstaendig := false, unselbstaendig := .nein }
  | .daueraufenthaltEU => none
  | .familienangehoeriger => none
  | .nbKuenstler => some { selbstaendig := true, unselbstaendig := .gebunden }
  | .nbSonderfaelle => some { selbstaendig := false, unselbstaendig := .gebunden }
  | .nbForscher => some { selbstaendig := false, unselbstaendig := .gebunden }
  | .aufenthaltsbewilligung => none
  | .artikel50EUV => some { selbstaendig := true, unselbstaendig := .frei }

/-- Befund: Frei unselbständig arbeiten dürfen nur die „Rot-Weiß-Rot – Karte plus“ und der Titel nach
    Art 50 EUV; die „Rot-Weiß-Rot – Karte“ und die „Blaue Karte EU“ sind gebunden. -/
theorem rwr_plus_hat_freien_arbeitsmarktzugang (t : Titel) (e : Erwerb)
    (h : t.erwerb = some e) (hf : e.unselbstaendig = .frei) :
    t = .rwrKartePlus ∨ t = .artikel50EUV := by
  cases t <;> simp [Titel.erwerb] at h <;> subst h <;> simp_all

/-- Dauer der Niederlassung nach § 8 Abs 1: befristet, unbefristet oder beides. -/
inductive Befristung where
  /-- „befristete Niederlassung“. -/
  | befristet
  /-- Z 7: „unbefristeten Niederlassungsrechts“. -/
  | unbefristet
  /-- Z 13: „zur befristeten oder unbefristeten Niederlassung“. -/
  | beides
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Befristung des Titels (Z 12 ist ein vorübergehender befristeter Aufenthalt, keine
    Niederlassung, aber ebenfalls befristet). -/
def Titel.befristung : Titel → Befristung
  | .daueraufenthaltEU => .unbefristet
  | .artikel50EUV => .beides
  | _ => .befristet

/-- § 20 Abs 1 und 1a: Regeldauer eines befristeten Titels in Monaten. `none` für Titel mit eigener
    Dauerregel außerhalb dieses Moduls (Blaue Karte EU, Forscher, Aufenthaltsbewilligung, Art 50 EUV);
    die „Rot-Weiß-Rot – Karte“ hat zwei Jahre (§ 41 Abs 5, `NAG/RWRKarte.lean`, hier 24), der
    Daueraufenthalt ein fünfjähriges Dokument (§ 20 Abs 3 Satz 2, hier 60). Abs 1a: Drei Jahre (36)
    für Z 2, 4, 5, 6, 8, 9 und 10, wenn Modul 1 erfüllt und zwei Jahre durchgehend rechtmäßig
    niedergelassen; sonst Abs 1 (12). -/
def regeldauerMonate (t : Titel) (modul1 : Bool) (zweiJahreNiedergelassen : Bool) : Option Nat :=
  match t with
  | .rwrKarte => some 24
  | .daueraufenthaltEU => some 60
  | .blaueKarteEU | .nbForscher | .aufenthaltsbewilligung | .artikel50EUV => none
  | _ => if modul1 && zweiJahreNiedergelassen then some 36 else some 12

/-- Beispiele: zwölf Monate ohne die Bedingungen des Abs 1a, drei Jahre mit beiden; RWR-Karte zwei
    Jahre; Dauerdokument fünf Jahre; Sonderdauer nicht modelliert. -/
example :
    regeldauerMonate .niederlassungsbewilligung false true = some 12 ∧
    regeldauerMonate .niederlassungsbewilligung true true = some 36 ∧
    regeldauerMonate .rwrKartePlus true true = some 36 ∧
    regeldauerMonate .rwrKarte true true = some 24 ∧
    regeldauerMonate .daueraufenthaltEU false false = some 60 ∧
    regeldauerMonate .blaueKarteEU true true = none := by
  decide

/-- Befund: Die Dreijahresdauer nach § 20 Abs 1a gibt es nur mit Modul 1 der Integrationsvereinbarung
    und zwei Jahren durchgehender rechtmäßiger Niederlassung. -/
theorem drei_jahre_braucht_beides (t : Titel) (m z : Bool)
    (h : regeldauerMonate t m z = some 36) : m = true ∧ z = true := by
  cases t <;> cases m <;> cases z <;> simp_all [regeldauerMonate]

/-- Wann beginnt die Gültigkeit eines verlängerten Titels (§ 20 Abs 2 Satz 1)? -/
inductive Beginn where
  /-- Am Tag nach dem letzten Tag des letzten Titels (lückenlos). -/
  | anschluss
  /-- Mit dem Ausstellungsdatum. -/
  | ausstellung
  deriving DecidableEq, Repr

/-- § 20 Abs 2 Satz 1: Anschluss an den letzten Titel, wenn seit dessen letztem Tag (`letzterTag`) am Tag `stichtag`
    „nicht mehr als sechs Monate vergangen sind“: bis zum Tag, der dem letzten Tag sechs Monate später entspricht,
    einschließlich (keine Handlung, keine Verschiebung an freien Tagen; welcher Tag der maßgebliche Stichtag ist,
    etwa die Ausstellung, sagt der Satz nicht ausdrücklich: Lesart). -/
def beginnVerlaengert (letzterTag stichtag : Datum) : Beginn :=
  if Datum.le stichtag (letzterTag.plusMonate 6) then .anschluss else .ausstellung

/-- § 20 Abs 2, Grenztage: letzter Tag des Titels 31. August 2027; am 29. Februar 2028 (sechs Monate später) noch Anschluss,
    am 1. März 2028 nicht mehr. -/
theorem beginnVerlaengert_grenztage :
    beginnVerlaengert ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ = .anschluss ∧
    beginnVerlaengert ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ = .ausstellung := by decide

/-- Lage eines Antrags zum Ablauf des Titels (§ 24 Abs 1). -/
inductive Lage where
  /-- Mehr als drei Monate vor Ablauf. -/
  | zuFrueh
  /-- Höchstens drei Monate vor Ablauf, aber vor dem Ablauf. -/
  | rechtzeitig
  /-- Nach Ablauf der Gültigkeitsdauer. -/
  | nachAblauf
  deriving DecidableEq, Repr

/-- Art des Antrags nach § 24. -/
inductive Antragsart where
  /-- Verlängerungsantrag (§ 24 Abs 1 oder, nach Ablauf, Abs 2). -/
  | verlaengerung
  /-- Erstantrag („Danach gelten Anträge als Erstanträge“). -/
  | erstantrag
  /-- Zu früh gestellt: § 24 sagt dazu nur „frühestens jedoch drei Monate vor diesem Zeitpunkt“; die
      Rechtsfolge ist im Modell offen. -/
  | zuFruehOffen
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 2: Art des Antrags. Nach Ablauf ist es ein Verlängerungsantrag nur, wenn ein
    unvorhergesehenes oder unabwendbares Ereignis glaubhaft gemacht wird (ohne oder mit nur minderem
    Grad des Versehens) und der Antrag binnen zwei Wochen nach Wegfall des Hindernisses gestellt wird. -/
def antragsart (lage : Lage) (hindernisGlaubhaft : Bool) (binnenZweiWochen : Bool) : Antragsart :=
  match lage with
  | .zuFrueh => .zuFruehOffen
  | .rechtzeitig => .verlaengerung
  | .nachAblauf => if hindernisGlaubhaft && binnenZweiWochen then .verlaengerung else .erstantrag

/-- § 24 Abs 1 Satz 3: Rechtmäßiger Aufenthalt bis zur rechtskräftigen Entscheidung nach einem
    Verlängerungsantrag; `none` für alles andere, wozu § 24 nichts sagt. -/
def rechtmaessigImVerfahren : Antragsart → Option Bool
  | .verlaengerung => some true
  | _ => none

/-- Befund: Nach Ablauf ist der Antrag nur mit glaubhaft gemachtem Hindernis und binnen zwei Wochen
    ein Verlängerungsantrag. -/
theorem nach_ablauf_nur_mit_hindernis (h w : Bool) :
    antragsart .nachAblauf h w = .verlaengerung → h = true ∧ w = true := by
  cases h <;> cases w <;> simp [antragsart]

/-- Befund: Der weiterhin rechtmäßige Aufenthalt bis zur Entscheidung ist an den Verlängerungsantrag
    geknüpft. -/
theorem rechtmaessig_nur_nach_verlaengerung (a : Antragsart)
    (h : rechtmaessigImVerfahren a = some true) : a = .verlaengerung := by
  cases a <;> simp_all [rechtmaessigImVerfahren]

/-- Beispiele für alle drei Ausgänge von `antragsart`. -/
example :
    antragsart .rechtzeitig false false = .verlaengerung ∧
    antragsart .nachAblauf true true = .verlaengerung ∧
    antragsart .nachAblauf true false = .erstantrag ∧
    antragsart .zuFrueh true true = .zuFruehOffen ∧
    rechtmaessigImVerfahren .erstantrag = none := by
  decide

/-- § 20 Abs 4, 4a: Erlischt der Titel „Daueraufenthalt – EU“ wegen Abwesenheit vom EWR-Gebiet?
    Grenze zwölf aufeinander folgende Monate; 24 bei Herkunft von der Blauen Karte EU (Abs 4a) oder
    bei besonders berücksichtigungswürdigen Gründen mit vorheriger Mitteilung (Abs 4 Satz 2). Die
    Ausnahme des Abs 5 (Auslandsdienst eines österreichischen Angehörigen) ist ein Parameter. `ausreise`: Beginn der
    ununterbrochenen Abwesenheit, `tag`: der gefragte Tag; „länger als zwölf“ Monate ist erst nach dem Monatstag, der dem
    Ausreisetag entspricht. Ein bloßer Zeitablauf: ein freier Tag verschiebt nichts. -/
def daueraufenthaltErloschen (ausreise tag : Datum) (ausBlauerKarte grundMitgeteilt
    ausnahmeAbs5 : Bool) : Bool :=
  if ausnahmeAbs5 then false
  else if ausBlauerKarte || grundMitgeteilt then Datum.lt (Datum.plusMonate ausreise 24) tag
  else Datum.lt (Datum.plusMonate ausreise 12) tag

/-- Befund: Mehr Abwesenheit vom EWR-Gebiet macht ein Erlöschen nie unwahrscheinlicher. -/
theorem abwesenheit_nie_besser (ausreise a b : Datum) (blau grund ausn : Bool) (hab : Datum.le a b = true)
    (h : daueraufenthaltErloschen ausreise a blau grund ausn = true) :
    daueraufenthaltErloschen ausreise b blau grund ausn = true := by
  have trans : ∀ x : Datum, Datum.lt x a = true → Datum.lt x b = true := by
    intro x hx
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hab hx ⊢
    omega
  unfold daueraufenthaltErloschen at *
  cases ausn <;> cases blau <;> cases grund <;> simp at h ⊢ <;> exact trans _ h

/-- Befund: Mit Herkunft von der Blauen Karte EU erlischt der Titel später als ohne: Ausreise am 10. 3. 2027. Ohne Blaue
    Karte ist er am 10. 3. 2028 noch nicht, am 11. 3. 2028 (Samstag; der freie Tag verschiebt nichts) erloschen; mit Blauer
    Karte erst nach dem 10. 3. 2029. -/
theorem blaue_karte_laengere_abwesenheit :
    daueraufenthaltErloschen ⟨2027, 3, 10⟩ ⟨2028, 3, 10⟩ false false false = false ∧
    daueraufenthaltErloschen ⟨2027, 3, 10⟩ ⟨2028, 3, 11⟩ false false false = true ∧
    daueraufenthaltErloschen ⟨2027, 3, 10⟩ ⟨2028, 9, 10⟩ true false false = false ∧
    daueraufenthaltErloschen ⟨2027, 3, 10⟩ ⟨2029, 3, 10⟩ true false false = false ∧
    daueraufenthaltErloschen ⟨2027, 3, 10⟩ ⟨2029, 3, 11⟩ true false false = true ∧
    daueraufenthaltErloschen ⟨2027, 3, 10⟩ ⟨2028, 9, 10⟩ false true false = false ∧
    daueraufenthaltErloschen ⟨2027, 3, 10⟩ ⟨2029, 9, 10⟩ false false true = false := by
  decide

/-! ## Altersgrenzen (§ 19 Abs 7, § 21a Abs 4 Z 1) -/

/-- § 19 Abs 7 Satz 1: Wird der Aufenthaltstitel nur dem Fremden selbst persönlich ausgefolgt (ab vollendetem 14. Lebensjahr;
    darunter an den gesetzlichen Vertreter)? Die Zustellung zu eigenen Handen (Satz 4) ist damit nicht ausgeschlossen. -/
def persoenlicheAusfolgung (alter : Nat) : Bool := decide (14 ≤ alter)

theorem ausfolgung_ab_14 : persoenlicheAusfolgung 13 = false ∧ persoenlicheAusfolgung 14 = true := by decide

/-- § 21a Abs 4 Z 1: Befreit die Unmündigkeit (unter 14 bei der Antragstellung) vom Nachweis der Deutschkenntnisse? Ob eine
    der übrigen Ausnahmen der Z 2 bis 5 greift, prüft die Funktion nicht. -/
def unmuendigVomDeutschnachweisBefreit (alterBeiAntrag : Nat) : Bool := decide (alterBeiAntrag < 14)

theorem deutschnachweis_unmuendige :
    unmuendigVomDeutschnachweisBefreit 13 = true ∧ unmuendigVomDeutschnachweisBefreit 14 = false := by decide

end AustrianLawLean.NAG.Titel
