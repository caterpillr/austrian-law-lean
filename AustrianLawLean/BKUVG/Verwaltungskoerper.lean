import AustrianLawLean.ASVG.Vorsitz430

/-!
# Beamten-Kranken- und Unfallversicherung: Verwaltungskörper (§§ 130 bis 145 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 130 (`NOR40211599`), § 131 (`NOR40211600`), § 132 (`NOR40247783`), § 133 (`NOR40269490`), § 134 (`NOR40211603`),
§ 135 (`NOR40247784`), § 136 (`NOR40276458`), § 137 (`NOR40211606`), § 138 (`NOR40223610`), § 139 (`NOR40264454`),
§ 140 (`NOR40264455`), § 141 (`NOR40211610`), § 142 (`NOR40211611`), § 143 (`NOR40211612`), § 144 (`NOR40275118`),
§ 145 (`NOR40211614`), dazu § 292 (`NOR40269492`).

Die Regeln sind denen der §§ 418 bis 435 ASVG nachgebaut und weitgehend importiert (`ASVG.Verwaltungskoerper420`, `ASVG.Vorsitz430`).
Wichtige Abweichung: In § 141 Abs 3 genügt für die aufgezählten Beschlüsse des Verwaltungsrates die Zweidrittelmehrheit, nicht eine Mehrheit
in beiden Gruppen; bis 31. Dezember 2029 braucht es dazu Zustimmung der Vertreter der Verkehrs- und Dienstleistungsgewerkschaft (§ 292 Abs 6).

Zitate:
* **§ 137 Satz 1:** „Die Amtsdauer der Verwaltungskörper währt jeweils fünf Jahre.“
* **§ 141 Abs 3 Satz 1:** „bedürfen Beschlüsse des Verwaltungsrates zu ihrer Wirksamkeit der Zweidrittelmehrheit der gültig abgegebenen Stimmen“
* **§ 144 Abs 3:** „bei Stimmengleichheit gibt seine/ihre Stimme den Ausschlag, wenn dieses Bundesgesetz nichts anderes bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

§ 135 am 1. Jänner 2027 beim OGH und VwGH abgefragt (0 Rechtssätze); die übrigen Paragraphen nicht abgefragt.

## Spannungen

### § 132 Abs 5 Z 1 verweist auf die falsche Ziffer

**Art:** Wortlaut. **Wortlaut:** Die Reisekosten richten sich nach Richtlinien nach § 30a Abs 1 Z 33 ASVG; die Richtlinien über Reisekosten stehen in
Z 31. Z 33 betrifft die einheitliche Vollzugspraxis. **Rechtsprechung:** keine gefunden. **Modell:** Nur, dass Anspruch auf Ersatz nach
Richtlinien besteht; welche Ziffer gemeint ist, bleibt offen.

## Annahmen

1. Die Wahl- und Beschlusszahlen sind Eingabe; ob Stimmen gültig sind, wird nicht geprüft.
2. § 141 Abs 3 liest ‚Zweidrittelmehrheit‘ als mindestens zwei Drittel der gültig abgegebenen Stimmen, wie `ASVG.Vorsitz430`.
3. Für § 292 Abs 6 ist Eingabe, ob die Vertreter der Verkehrs- und Dienstleistungsgewerkschaft zugestimmt haben und ob ehemalige Versicherte der
   früheren Versicherungsanstalt für Eisenbahnen und Bergbau betroffen sind.

## Nicht modelliert

* @nicht-modelliert p136/abs2/satz2: Der Ersatzanspruch gegen Mitglieder richtet sich nach dem Organhaftpflichtgesetz; dessen Voraussetzungen sind
  hier nicht gerechnet, wer nur die Geldstrafe kennt, weiß nicht, ob Regress besteht.
* @nicht-modelliert p292/abs1/satz1: Einleitung der Inkrafttretensliste; ihre Ziffern folgen.
* @nicht-modelliert p292/abs1/z1: Inkrafttreten des § 284 Abs 5; dieses Paket rechnet ihn nicht.
* @nicht-modelliert p292/abs1/z2: Inkrafttreten mit 1. Juni 2025 (§§ 20, 133); gerechnet ist nur der heutige Stand.
* @nicht-modelliert p292/abs1/z3: Inkrafttreten des § 64; betrifft die Rezeptgebühr, nicht die Verwaltungskörper.
* @nicht-modelliert p292/abs1/z4: Rückwirkendes Inkrafttreten des § 144 Abs 1 und 1a; gerechnet ist nur der heutige Stand.
* @nicht-modelliert p292/abs1/z5: Inkrafttreten des § 263; betrifft einen Kostenersatz, nicht die Verwaltungskörper.
* @nicht-modelliert p292/abs2: Außerkrafttreten des § 263; betrifft einen Kostenersatz, nicht die Verwaltungskörper.
* @nicht-modelliert p292/abs3: Ausnahme für die Rezeptgebühr 2026; betrifft die Krankenversicherung, nicht die Verwaltungskörper.
* @nicht-modelliert p292/abs4/satz1: Frist der Neuentsendung bis 30. September 2025 ist abgelaufen.
* @nicht-modelliert p292/abs7/satz1: Abrechnung des Kostenersatzes nach § 263; betrifft den Bund, nicht die Verwaltungskörper.
* @nicht-modelliert p292/abs7/satz2: Fristverlängerung zu derselben Abrechnung.
* @nicht-modelliert p292/abs8/satz1: Beitragsausnahme 2025 für Bezieher einer Ergänzungszulage; abgelaufen und kein Organisationsrecht.
* @nicht-modelliert p292/abs8/satz2: Gehört zu derselben Beitragsausnahme 2025.
* Die Höhe von Funktionsgebühr und Sitzungsgeld steht in Verordnungen; nur die Obergrenze ist gerechnet.
* Die Bedarfsprüfung (§ 141 Abs 4) nach der Verordnung der Bundesministerin: Eingabe ist ihr Ergebnis.

## Mutationsprüfung

`tools/mutiere.py`: Die Überlebenden zu `anhoerung` (Z 6) und `laufendeAmtsdauer` sind durch Beispiele getötet. Gleichwertig sind die Vertauschungen in
`doppelEntsendung`, `neubestellungErlischt`, `ausuebungAb` (Maximum), `aufsichtDarfGeltendMachen`, `hvVorsitzGewaehlt`, `personalFuersBuero` und `aufschieben`
(symmetrisch; `doppelEntsendung`, `ausuebungAb` und `aufschieben` deshalb ohne Killer), die obere Grenze 3 in `anhoerung` (Z 4 wird vorher abgefangen) und
`0 < ja` gegen `0 < nein` in `angenommen` (dort sind beide gleich).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130 bis 145 B-KUVG, § 292 Abs 4 bis 6 | `bkuvg_zwei_drittel_mit_zustimmung`, `bkuvg_vorsitz_entscheidet`, `bkuvg_amtsdauer_2025`

namespace AustrianLawLean.BKUVG.Verwaltungskoerper

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Verwaltungskoerper420 (Land Mandat Angelobte AntragFolge)
open AustrianLawLean.ASVG.Vorsitz430 (Organ Gruppe Wahl Angelegenheit)

/-! ## Organe und Stellen (§§ 130, 131) -/

/-- § 130: Die Verwaltungskörper der Anstalt.
    @key p130/t1
    @key p130/z1
    @key p130/z2
    @key p130/z3 -/
def organe : List String := ["Verwaltungsrat", "Hauptversammlung", "Landesstellenausschüsse"]

/-- § 131 Abs 1, 2 und 5: Hauptstelle am Sitz, Landesstellen und, soweit zweckmäßig eingerichtet (Ermessen), Außenstellen.
    @key p131/abs1
    @key p131/abs2
    @key p131/abs5 -/
def verwaltungsstellen (aussenstellenEingerichtet : Bool) : List String :=
  ["Hauptstelle am Sitz der Anstalt", "Landesstellen"] ++ (if aussenstellenEingerichtet then ["Außenstellen"] else [])

/-- § 131 Abs 3: Der Sitz der Landesstelle je Land.
    @key p131/abs3 -/
def landesstelle : Land → String
  | .wien | .noe | .bgld => "Wien"
  | .stmk => "Graz"
  | .ooe => "Linz"
  | .ktn => "Klagenfurt"
  | .tirol => "Innsbruck"
  | .sbg => "Salzburg"
  | .vbg => "Bregenz"

/-- § 131 Abs 4: Verantwortlicher nach Art 4 Z 7 DSGVO für die Aufgaben der Landesstellenausschüsse ist die Hauptstelle.
    @key p131/abs4 -/
def dsgvoVerantwortlicher : String := "Hauptstelle"

/-! ## Versicherungsvertreter (§ 132) -/

/-- Wer in einen Verwaltungskörper entsandt werden soll. -/
structure Person where
  oesterreicher : Bool
  wahlrechtAusgeschlossen : Bool
  alterBeiBerufung : Nat
  wohnOderDienstortInland : Bool
  /-- Vorstand oder Bedienstete einer gesetzlichen beruflichen Vertretung oder Organisation der Dienstnehmer, oder Vertreter der Dienstgeber. -/
  funktionaerOderDienstgeberVertreter : Bool
  /-- Versicherte Dienstnehmerin der Anstalt im Zeitpunkt der Entsendung. -/
  versicherterDienstnehmer : Bool
  /-- Abs 6 Z 1: Mitglied von Europäischem Parlament, Nationalrat, Bundesrat, Landtag, Bundes- oder Landesregierung. -/
  abgeordneterOderRegierung : Bool
  /-- Abs 6 Z 2: Bediensteter eines Sozialversicherungsträgers oder des Dachverbandes. -/
  bediensteterDerSozialversicherung : Bool
  /-- Abs 6 Z 3: regelmäßige Geschäftsbeziehung aus einer Erwerbstätigkeit. -/
  geschaeftsbeziehung : Bool
  /-- Abs 6 Z 4: Insolvenzverfahren eröffnet. -/
  insolvenzEroeffnet : Bool

/-- § 132 Abs 6: Ausgeschlossen.
    @key p132/abs6/satz1
    @key p132/abs6/z1
    @key p132/abs6/z2
    @key p132/abs6/z3
    @key p132/abs6/z4 -/
def ausgeschlossen (p : Person) : Bool :=
  p.abgeordneterOderRegierung || p.bediensteterDerSozialversicherung || p.geschaeftsbeziehung || p.insolvenzEroeffnet

/-- § 132 Abs 1 bis 3 und 6: Kann die Person entsandt werden?
    @key p132/abs1
    @key p132/abs2
    @key p132/abs3 -/
def bestellbar (p : Person) : Bool :=
  p.oesterreicher && !p.wahlrechtAusgeschlossen && decide (18 ≤ p.alterBeiBerufung) && p.wohnOderDienstortInland &&
    (p.funktionaerOderDienstgeberVertreter || p.versicherterDienstnehmer) && !ausgeschlossen p

/-- § 132 Abs 4: eine Stimme, zwei bei schriftlicher Betrauung für eine einzelne Sitzung; der Vorsitz ist nicht übertragbar, die vertretene Person
    zählt nicht zur Beschlussfähigkeit.
    @key p132/abs4/satz1
    @key p132/abs4/satz2
    @key p132/abs4/satz3
    @key p132/abs4/satz4 -/
def stimmen (schriftlicheBetrauungFuerDieSitzung : Bool) : Nat := ASVG.Verwaltungskoerper420.stimmen schriftlicheBetrauungFuerDieSitzung

/-- § 132 Abs 4 Satz 3. -/
def vorsitzUebertragbar : Wertung := ASVG.Verwaltungskoerper420.vorsitzUebertragbar

/-- § 132 Abs 5: Ehrenamt ohne Dienstverhältnis; Reise- und Aufenthaltskosten für alle, Funktionsgebühr für Obmann, Vorsitz und Stellvertretung,
    sonst Sitzungsgeld (§ 49 Abs 4 gilt).
    @key p132/abs5/satz1
    @key p132/abs5/satz2
    @key p132/abs5/z1
    @key p132/abs5/z2/satz1
    @key p132/abs5/z3
    @key p132/abs5/s1 -/
def verguetung (obmannOderVorsitzOderStellvertreter : Bool) : List String :=
  ASVG.Verwaltungskoerper420.verguetung obmannOderVorsitzOderStellvertreter

/-- § 132 Abs 5 Z 2 Satz 2: Die Funktionsgebühr eines Jahres darf 40 % des Jahresbezugs eines Nationalratsmitglieds nicht übersteigen.
    @key p132/abs5/z2/satz2 -/
def funktionsgebuehrImRahmen (gebuehrJahr nationalratsBezugJahr : Nat) : Bool :=
  ASVG.Verwaltungskoerper420.funktionsgebuehrImRahmen gebuehrJahr nationalratsBezugJahr

/-! ## Entsendung (§ 133) -/

/-- § 133 Abs 1: Dienstnehmervertreter entsendet der ÖGB im Einvernehmen mit den Gewerkschaften; die Vorschläge folgen den Personalvertretungs-
    und Betriebsratswahlen nach d’Hondt.
    @key p133/abs1/satz1
    @key p133/abs1/satz2 -/
def dienstnehmerEntsender : String := "Österreichischer Gewerkschaftsbund im Einvernehmen mit den Gewerkschaften"

/-- § 133 Abs 2: Die Aufsichtsbehörde verteilt die Mandate nach d’Hondt (Wahlzahl ungerundet, bei Gleichstand Los) nach den am 1. Juli des zweitvorangehenden
    Jahres pflichtversicherten aktiven Dienstnehmern; die Gewerkschaften nehmen vorher Stellung, die Aufteilung gilt für die Amtsdauer.
    @key p133/abs2/satz1
    @key p133/abs2/satz2
    @key p133/abs2/satz3
    @key p133/abs2/z1
    @key p133/abs2/z2
    @key p133/abs2/s1/satz1
    @key p133/abs2/s1/satz2 -/
def verteilung (zahlen : List Nat) (sitze : Nat) : ArbVG.Wahlverfahren51.Verteilung :=
  ASVG.Verwaltungskoerper420.entsendungVerteilung zahlen sitze

/-- § 133 Abs 2 Satz 2. -/
def stichtag (jahrNeubestellung : Nat) : Datum := ASVG.Verwaltungskoerper420.stichtagErhebung jahrNeubestellung

/-- § 133 Abs 3: Wer entsendet die Dienstgebervertreter? Die Landesstellenausschüsse der Bundeskanzler im Einvernehmen mit dem Landeshauptmann,
    Verwaltungsrat und Hauptversammlung je Bundeskanzler, Ministerium für Innovation, Mobilität und Infrastruktur und Wirtschaftskammer.
    @key p133/abs3/satz1
    @key p133/abs3/satz2
    @key p133/abs3/z1
    @key p133/abs3/z2
    @key p133/abs3/z3
    @key p133/abs3/s1 -/
def dienstgeberEntsender : Organ → List String
  | .landesstellenausschuss => ["Bundeskanzler im Einvernehmen mit dem Landeshauptmann"]
  | .verwaltungsrat | .hauptversammlung =>
    ["Bundeskanzler", "Bundesminister für Innovation, Mobilität und Infrastruktur", "Wirtschaftskammer Österreich"]

/-- § 133 Abs 4 Satz 1: Fachliche Eignung und ausgewogenes Geschlechterverhältnis sind zu bedenken; daraus folgt kein Ausschluss.
    @key p133/abs4/satz1 -/
def bedachtBeiEntsendung : List String := ["fachliche Eignung", "Geschlechterparität"]

/-- § 133 Abs 4 Satz 2: Doppelentsendung; `nein` ist unzulässig, sonst sagt der Absatz nichts (`offen`).
    @key p133/abs4/satz2
    @key p133/abs4/z1
    @key p133/abs4/z2
    @key p133/abs4/z3 -/
def doppelEntsendung (a b : Mandat) : Wertung := ASVG.Verwaltungskoerper420.doppelEntsendung a b

/-- § 133 Abs 5: Die Frist muss mindestens einen Monat betragen. Nach ungenütztem Ablauf bestellt die Aufsichtsbehörde ohne Bindung an einen
    Vorschlag; säumt der ÖGB, nach d’Hondt nach den Wahlergebnissen.
    @key p133/abs5/satz1
    @key p133/abs5/satz2
    @key p133/abs5/satz3 -/
def entsendefristGenuegt (angemessen : Wertung) (monate : Nat) : Wertung := ASVG.Verwaltungskoerper420.entsendefristGenuegt angemessen monate

/-- § 133 Abs 5 Satz 2 und 3: Wer bestellt, wenn die Frist ungenützt verstreicht, und wonach? -/
def ersatzbestellung (fristAbgelaufen entsendet oegbSaeumig : Bool) : Option String :=
  if fristAbgelaufen && !entsendet then
    some (if oegbSaeumig then "Aufsichtsbehörde nach d’Hondt" else "Aufsichtsbehörde ohne Vorschlagsbindung")
  else none

/-- § 133 Abs 6: Nachbestellung für den Rest der Amtsdauer durch dieselbe Stelle; tritt die Enthebung außer Kraft, erlischt die Neubestellung.
    @key p133/abs6/satz1
    @key p133/abs6/satz2 -/
def nachbestellung (dauerndAusgeschieden : Bool) (bestellendeStelle : String) : Option String :=
  ASVG.Verwaltungskoerper420.nachbestellung dauerndAusgeschieden bestellendeStelle

/-- § 133 Abs 6 Satz 2. -/
def neubestellungErlischt (wegenEnthebung enthebungAusserKraft : Bool) : Bool :=
  ASVG.Verwaltungskoerper420.neubestellungErlischt wegenEnthebung enthebungAusserKraft

/-! ## Ablehnung und Enthebung (§§ 134, 135) -/

/-- § 134 Abs 1: Ablehnung nur aus wichtigem Grund; nach zwei Jahren Amtsführung darf die Wiederentsendung abgelehnt werden.
    @key p134/abs1/satz1
    @key p134/abs1/satz2 -/
def ablehnungZulaessig (wichtigerGrund : Wertung) (wiederentsendung : Bool) (monateAmtsfuehrung : Nat) : Wertung :=
  ASVG.Verwaltungskoerper420.ablehnungZulaessig wichtigerGrund wiederentsendung monateAmtsfuehrung

/-- § 134 Abs 2: Das Amt darf erst nach Einlangen der Annahme und ab dem Entsendungstag ausgeübt werden.
    @key p134/abs2 -/
def ausuebungAb (einlangen entsandtAb : Datum) : Datum := ASVG.Verwaltungskoerper420.ausuebungAb einlangen entsandtAb

/-- Die Lage vor einer Enthebung nach § 135 Abs 1. -/
structure Lage where
  tatsachenDieEntsendungAusschliessen : Bool
  pflichtverletzung : Wertung
  /-- Z 3: seit so vielen angefangenen Monaten (drei Monate und ein Tag sind vier) nicht mehr
  in der entsendeten Gruppe, nicht mehr Dienstgeber oder im Ruhestand. -/
  monateGruppeVerloren : Nat
  /-- Z 3 Schlussteil: Vorstand oder Bedienstete einer Vertretung oder Organisation, oder Vertreter der Dienstgeber. -/
  funktionaerOderDienstgeberVertreter : Bool
  wichtigerPersoenlicherGrund : Wertung
  enthebungBeantragt : Bool
  nachtraeglicherAusschluss : Bool
  /-- Z 6: angefangene Monate seit der Entsendung (zwölf Monate und ein Tag sind 13). -/
  monateSeitEntsendung : Nat
  informationsveranstaltungNachgewiesen : Bool

/-- § 135 Abs 1 Z 3: Gruppenzugehörigkeit seit mehr als drei Monaten verloren (oder Ruhestand), außer bei Funktionären und Dienstgebervertretern.
    @key p135/abs1/z3/lita
    @key p135/abs1/z3/litb
    @key p135/abs1/z3/litc
    @key p135/abs1/z3/s1 -/
def gruppeVerloren (l : Lage) : Bool := decide (3 < l.monateGruppeVerloren) && !l.funktionaerOderDienstgeberVertreter

/-- § 135 Abs 1: Muss enthoben werden? Jeder Grund für sich; Z 6: die Informationsveranstaltung ist nicht innerhalb von zwölf Monaten nachgewiesen.
    @key p135/abs1/satz1
    @key p135/abs1/z1
    @key p135/abs1/z2
    @key p135/abs1/z4
    @key p135/abs1/z5
    @key p135/abs1/z6 -/
def enthebungPflicht (l : Lage) : Wertung :=
  oder (ofBool (l.tatsachenDieEntsendungAusschliessen || gruppeVerloren l || l.nachtraeglicherAusschluss ||
      (decide (12 < l.monateSeitEntsendung) && !l.informationsveranstaltungNachgewiesen)))
    (oder l.pflichtverletzung (und l.wichtigerPersoenlicherGrund (ofBool l.enthebungBeantragt)))

/-- § 135 Abs 1 Schlussteil, Abs 4 Satz 1, Abs 5 Satz 2: Wer ist vor der Enthebung zu hören? Bei Z 4 bis 6 die entsendende Stelle, außer die
    Ministerin war zur Entsendung berechtigt; bei Z 1 bis 3 und nach Abs 2 und 3 die Person und die Stelle; beim Antrag nach einer Neuwahl
    (Abs 5) nicht die Person.
    @key p135/abs1/s1
    @key p135/abs4/satz1
    @key p135/abs5/satz2 -/
def anhoerung (ziffer : Nat) (ministerinEntsendeberechtigt antragNachNeuwahl : Bool) : List String :=
  if antragNachNeuwahl then []
  else if decide (4 ≤ ziffer) && decide (ziffer ≤ 6) then (if ministerinEntsendeberechtigt then [] else ["entsendende Stelle anhören"])
  else if decide (1 ≤ ziffer) && decide (ziffer ≤ 3) then ["Gelegenheit zur Äußerung", "entsendende Stelle verständigen"]
  else []

/-- § 135 Abs 2: Obmann, Vorsitzende der Landesstellenausschüsse und Stellvertretung enthebt die Aufsichtsbehörde, die anderen der Obmann bzw
    der Vorsitz des Ausschusses.
    @key p135/abs2 -/
def enthebendeStelle (obmannOderLandesstellenVorsitzOderStellvertreter : Bool) : String :=
  ASVG.Verwaltungskoerper420.enthebendeStelle obmannOderLandesstellenVorsitzOderStellvertreter

/-- § 135 Abs 3 und 5: Auf begründeten Antrag kann die Aufsichtsbehörde entheben; binnen sechs Monaten nach einer Neuwahl in der Vertretung muss sie.
    @key p135/abs3
    @key p135/abs5/satz1 -/
def antragDerStelle (begruendet : Bool) (monateNachNeuwahl : Option Nat) : AntragFolge :=
  ASVG.Verwaltungskoerper420.antragDerStelle begruendet monateNachNeuwahl

/-- § 135 Abs 4 Satz 2 und 3: Gegen die Enthebung durch Obmann oder Ausschussvorsitz Beschwerde binnen zwei Wochen bei der Aufsichtsbehörde.
    @key p135/abs4/satz2
    @key p135/abs4/satz3 -/
def beschwerdeBis (durchObmannOderVorsitz : Bool) (zustellung : Datum) : Option Datum :=
  ASVG.Verwaltungskoerper420.beschwerdeBis durchObmannOderVorsitz zustellung

/-- § 135 Abs 6 und 7: Die Enthebung wirkt für alle Ämter bei der Anstalt; die Aufsichtsbehörde wird informiert und fordert zur Neuentsendung auf.
    @key p135/abs6
    @key p135/abs7 -/
def nachEnthebung : List String := ASVG.Verwaltungskoerper420.nachEnthebung

/-- § 135 Abs 8: Keine aufschiebende Wirkung, und die Aufhebung wirkt nicht zurück.
    @key p135/abs8/satz1
    @key p135/abs8/satz2 -/
def enthobenAm (enthebung : Datum) (aufhebung : Option Datum) (tag : Datum) : Bool :=
  ASVG.Verwaltungskoerper420.enthobenAm enthebung aufhebung tag

/-! ## Pflichten und Haftung (§ 136) -/

/-- § 136 Abs 1 Satz 1 bis 3: Rechtsvorschriften beachten, Geheimhaltung, Gewissenhaftigkeit; Haftung für jeden aus der Vernachlässigung
    erwachsenen Schaden, Amts- und Organhaftung unberührt.
    @key p136/abs1/satz1
    @key p136/abs1/satz2
    @key p136/abs1/satz3 -/
def haftet (pflichtVernachlaessigt schadenDerAnstalt ursaechlich : Bool) : Bool :=
  ASVG.Verwaltungskoerper420.haftet pflichtVernachlaessigt schadenDerAnstalt ursaechlich

/-- § 136 Abs 1 Satz 4: Ein Verzicht ohne Genehmigung der Aufsicht ist unwirksam; mit Genehmigung sagt der Satz nur, dass er möglich ist (`offen`).
    @key p136/abs1/satz4 -/
def verzichtWirksam (genehmigt : Bool) : Wertung := ASVG.Verwaltungskoerper420.verzichtWirksam genehmigt

/-- § 136 Abs 1 Satz 5: Macht die Anstalt ohne Genehmigung des Verzichts die Haftung nicht geltend, kann die Aufsicht es an ihrer Stelle.
    @key p136/abs1/satz5 -/
def aufsichtDarfGeltendMachen (anstaltMachtGeltend verzichtGenehmigt : Bool) : Bool :=
  ASVG.Verwaltungskoerper420.aufsichtDarfGeltendMachen anstaltMachtGeltend verzichtGenehmigt

/-- § 136 Abs 2 Satz 1 (§ 297 Abs 3: für nach dem 1. Jänner 2026 rechtskräftige Strafen; davor offen): Die Anstalt trägt die Geldstrafe aus
    Verstößen in Ausübung des Amtes.
    @key p136/abs2/satz1 -/
def strafeTraegtDieAnstalt (inAusuebungDesAmtes : Bool) (rechtskraft : Datum) : Wertung :=
  ASVG.Verwaltungskoerper420.strafeTraegtDerTraeger inAusuebungDesAmtes rechtskraft

/-- § 136 Abs 3 und 4: Bei der Zuverlässigkeit nach Bundesrecht zählen Übertretungen ausschließlich als Vertreter nur, soweit sie Rückschlüsse auf den
    Beruf zulassen; abweichende Bundesgesetze treten zurück.
    @key p136/abs3
    @key p136/abs4 -/
def uebertretungBeiZuverlaessigkeit (bundesgesetzlich ausschliesslichAlsVertreter : Bool) (rueckschluss : Wertung) : Wertung :=
  ASVG.Verwaltungskoerper420.uebertretungBeiZuverlaessigkeit bundesgesetzlich ausschliesslichAlsVertreter rueckschluss

/-! ## Amtsdauer (§ 137, § 292 Abs 4) -/

/-- § 137: fünf Jahre; der alte Körper führt bis zum Zusammentritt des neuen weiter, diese Zeit zählt auf die neue Amtsdauer.
    @key p137/t1/satz1
    @key p137/t1/satz3 -/
def amtsdauerEnde (endeAlt : Datum) : Datum := ASVG.Verwaltungskoerper420.amtsdauerEndeNeu endeAlt

/-- @key p137/t1/satz2 -/
def alterFuehrtWeiter (endeAlt : Datum) (neuerZusammengetreten : Option Datum) (tag : Datum) : Bool :=
  ASVG.Verwaltungskoerper420.alterFuehrtWeiter endeAlt neuerZusammengetreten tag

/-- § 292 Abs 4: Die laufende Amtsdauer beginnt am 1. Oktober 2025 und endet abweichend von § 137 mit 31. Dezember 2029.
    @key p292/abs4/satz2 -/
def laufendeAmtsdauer : Datum × Datum := (⟨2025, 10, 1⟩, ⟨2029, 12, 31⟩)

/-! ## Zusammensetzung (§ 138, § 292 Abs 5) -/

/-- § 138 Abs 1: Verwaltungsrat mit sieben Dienstnehmer- und drei Dienstgebervertretern.
    @key p138/abs1 -/
def verwaltungsrat : Nat × Nat := (7, 3)

/-- § 138 Abs 2 Z 1 und 2: stimmberechtigt in der Hauptversammlung 14 Dienstnehmer- und sechs Dienstgebervertreter (davon die Verwaltungsratsmitglieder)
    und die Vorsitzenden der sieben Landesstellenausschüsse samt Stellvertretung.
    @key p138/abs2/satz1
    @key p138/abs2/z1
    @key p138/abs2/z2 -/
def hauptversammlungStimmberechtigt : Nat := 14 + 6 + 2 * 7

/-- § 138 Abs 2 Z 3 und 4 (§ 144 Abs 4): drei Seniorenvertreter vom Seniorenrat und je ein Behindertenvertreter von ÖZIV, Behindertenrat und KOBV,
    mit beratender Stimme.
    @key p138/abs2/z3
    @key p138/abs2/z4
    @key p144/abs4 -/
def hauptversammlungBeratend : Nat × Nat := (3, 3)

/-- § 138 Abs 3: Landesstellenausschuss Wien, Niederösterreich, Burgenland 6 und 2, die anderen 3 und 1.
    @key p138/abs3 -/
def landesstellenausschuss : Land → Nat × Nat
  | .wien | .noe | .bgld => (6, 2)
  | _ => (3, 1)

/-- § 292 Abs 5: Bis 31. Dezember 2029 ein zusätzlicher, beratender Dienstnehmervertreter der Verkehrs- und Dienstleistungsgewerkschaft im
    Verwaltungsrat, zugleich Mitglied der Hauptversammlung.
    @key p292/abs5/satz1
    @key p292/abs5/satz2 -/
def zusaetzlicherVertreterVdg (tag : Datum) : Bool := tag.le ⟨2029, 12, 31⟩

/-! ## Vorsitz (§ 139) -/

/-- § 139 Abs 2: Obmann aus der Dienstnehmergruppe mit einfacher Mehrheit aller Mitglieder des Verwaltungsrates und der Gruppe; bei Stimmengleichheit
    entscheidet die Mehrheit der Gruppe.
    @key p139/abs1/satz1
    @key p139/abs2/satz1
    @key p139/abs2/satz2
    @key p139/abs2/satz3
    @key p139/abs2/satz4
    @key p139/abs2/satz5 -/
def obmannGewaehlt (kandidat : Gruppe) (ja mitglieder jaDn dn : Nat) (stimmengleich : Bool) : Bool :=
  decide (kandidat = .dienstnehmer) && ASVG.Vorsitz430.gewaehlt .obmann ja mitglieder jaDn dn stimmengleich

/-- § 139 Abs 2a: Vorsitz der Hauptversammlung aus der Dienstnehmergruppe mit Mehrheit aller Mitglieder, nicht aus Verwaltungsrat oder
    Landesstellenausschuss; bei Stimmengleichheit Mehrheit der Dienstnehmergruppe.
    @key p139/abs1/satz2
    @key p139/abs2a/satz1
    @key p139/abs2a/satz2
    @key p139/abs2a/satz3
    @key p139/abs2a/satz4
    @key p139/abs2a/satz6 -/
def hvVorsitzGewaehlt (kandidat : Gruppe) (imVerwaltungsrat imLandesstellenausschuss : Bool) (ja mitglieder jaDn dn : Nat)
    (stimmengleich : Bool) : Bool :=
  decide (kandidat = .dienstnehmer) && ASVG.Vorsitz430.hvVorsitzWaehlbar imVerwaltungsrat imLandesstellenausschuss &&
    ASVG.Vorsitz430.gewaehlt .vorsitz ja mitglieder jaDn dn stimmengleich

/-- § 139 Abs 3 Satz 1 bis 3 und 5: Vorsitz eines Landesstellenausschusses (Dienstnehmergruppe) und Stellvertretung (Dienstgebergruppe) mit Mehrheit
    aller Mitglieder; bei Stimmengleichheit entscheidet die Gruppe der zu wählenden Person.
    @key p139/abs3/satz1
    @key p139/abs3/satz2
    @key p139/abs3/satz3
    @key p139/abs3/satz4
    @key p139/abs3/satz5 -/
def lstVorsitzGewaehlt (stellvertretung : Bool) (kandidat : Gruppe) (ja mitglieder jaEigene eigene : Nat) (stimmengleich : Bool) : Bool :=
  decide (kandidat = if stellvertretung then Gruppe.dienstgeber else .dienstnehmer) &&
    ASVG.Vorsitz430.gewaehlt .vorsitz ja mitglieder jaEigene eigene stimmengleich

/-- § 139 Abs 2 Satz 5 und Abs 2a Satz 5: Die Stellvertretung von Obmann und Vorsitz der Hauptversammlung kommt aus der Dienstgebergruppe.
    @key p139/abs2a/satz5
    @key p139/abs3/satz6 -/
def stellvertretungGruppe : Gruppe := .dienstgeber

/-- § 139 Abs 4: Nach Annahmeerklärung sofort oder ab dem festgelegten Zeitpunkt.
    @key p139/abs4 -/
def funktionAb (annahmeErklaert : Bool) (festgelegt : Option Datum) (annahme : Datum) : Option Datum :=
  ASVG.Vorsitz430.funktionAb annahmeErklaert festgelegt annahme

/-- § 139 Abs 5: Neuwahl, wenn die Enthebung außer Kraft tritt, nachdem ein Nachfolger gewählt war.
    @key p139/abs5 -/
def neuwahlNoetig (ausgeschiedenDurchEnthebung enthebungAusserKraft nachfolgerGewaehlt : Bool) : Bool :=
  ASVG.Vorsitz430.neuwahlNoetig ausgeschiedenDurchEnthebung enthebungAusserKraft nachfolgerGewaehlt

/-! ## Angelobung (§ 140) -/

/-- § 140: Obmann, Vorsitzende und Stellvertretungen gelobt die Aufsichtsbehörde an, die übrigen der jeweilige Vorsitz oder der vorläufige Verwalter;
    mit Hinweis auf § 136.
    @key p140/abs1
    @key p140/abs2/satz1
    @key p140/abs2/z1
    @key p140/abs2/z2
    @key p140/abs2/z3
    @key p140/abs2/s1 -/
def angelobendeStelle (a : Angelobte) (vorlaeufigerVerwalter : Bool) : String :=
  ASVG.Verwaltungskoerper420.angelobendeStelle a vorlaeufigerVerwalter

/-! ## Aufgaben (§§ 141 bis 143) -/

/-- § 141 Abs 1: Wer ist zuständig? Hauptversammlung und Landesstellenausschüsse nur in den gesetzlich zugewiesenen Angelegenheiten, sonst der
    Verwaltungsrat.
    @key p141/abs1/satz1
    @key p141/abs1/satz2
    @key p142/abs1/satz3
    @key p142/abs1/z1
    @key p142/abs1/z2
    @key p142/abs1/z3
    @key p142/abs1/z4 -/
def zustaendigesOrgan (a : Angelegenheit) : Organ := ASVG.Vorsitz430.zustaendigesOrgan a

/-- § 141 Abs 1 Z 1: Laufende Verwaltungsgeschäfte bis zum Eineinhalbfachen des Schwellenwerts für Dienstleistungen (§ 12 Abs 1 Z 1 BVergG 2018)
    sind tunlichst dem Büro zu übertragen.
    @key p141/abs1/satz3
    @key p141/abs1/z1 -/
def laufendesGeschaeft (betrag schwellenwert : Nat) : Bool := ASVG.Vorsitz430.laufendesGeschaeft betrag schwellenwert

/-- § 141 Abs 1 Z 2: Personalangelegenheiten außer bereichsleitendem und leitendem Dienst und Leitern des höheren Dienstes und des ärztlichen Dienstes.
    @key p141/abs1/z2/satz1
    @key p141/abs1/z2/satz2
    @key p141/abs1/z2/satz3 -/
def personalFuersBuero (bereichsleitendOderLeitend leiterHoehererOderAerztlicherDienst : Bool) : Bool :=
  ASVG.Vorsitz430.personalFuersBuero bereichsleitendOderLeitend leiterHoehererOderAerztlicherDienst

/-- § 141 Abs 1 Z 3 und 4: Leistungssachen nach den Richtlinien; Vertretung nach außen, soweit kein Beschluss des Verwaltungsrates oder der
    Hauptversammlung nötig ist.
    @key p141/abs1/z3
    @key p141/abs1/z4 -/
def vertretungFuersBuero (brauchtBeschluss : Bool) : Wertung := ASVG.Vorsitz430.vertretungFuersBuero brauchtBeschluss

/-- § 141 Abs 1 Schlussteil: Über die laufenden Geschäfte wird mindestens halbjährlich berichtet.
    @key p141/abs1/s1 -/
def berichtspflichtErfuellt (monateSeitBericht : Nat) : Bool := ASVG.Vorsitz430.berichtspflichtErfuellt monateSeitBericht

/-- § 141 Abs 2: Die Vertretungsbefugnis wird durch Bescheinigung der Aufsichtsbehörde oder Auszug aus dem Ergänzungsregister nachgewiesen.
    @key p141/abs2 -/
def vertretungsNachweis : List String := ["Bescheinigung der Aufsichtsbehörde", "Auszug aus dem Ergänzungsregister"]

/-- Die Angelegenheiten des § 141 Abs 3 und die der Beschlussfassung unterliegenden nach § 292 Abs 6. -/
inductive Gegenstand141 where
  | dauerndeVeranlagung
  | wesentlichBelastenderVertrag
  | unterstuetzungsfondsRichtlinien
  | landesZielsteuerung
  | gesamtvertrag
  | satzungKrankenordnung
  | einrichtungenVaeb
  | sonstiger
  deriving DecidableEq, Repr

/-- § 141 Abs 3 Z 1 bis 4: Brauchen Beschlüsse zwei Drittel? Z 3 verweist auf die Richtlinien nach § 28 Abs 2 (Unterstützungsfonds).
    @key p141/abs3/satz1
    @key p141/abs3/z1
    @key p141/abs3/z2
    @key p141/abs3/z3
    @key p141/abs3/z4 -/
def brauchtZweiDrittel : Gegenstand141 → Bool
  | .dauerndeVeranlagung | .wesentlichBelastenderVertrag | .unterstuetzungsfondsRichtlinien | .landesZielsteuerung => true
  | _ => false

/-- § 292 Abs 6: Braucht es bis 31. Dezember 2029 die Zustimmung der stimmberechtigten Vertreter der Verkehrs- und Dienstleistungsgewerkschaft?
    Gesamtverträge, Satzung und Krankenordnung, Fondsrichtlinien nur, soweit frühere Versicherte der Eisenbahn-Anstalt betroffen sind; Einrichtungen
    der früheren Anstalt stets.
    @key p292/abs6/satz1
    @key p292/abs6/z1
    @key p292/abs6/z2
    @key p292/abs6/z3
    @key p292/abs6/z4
    @key p292/abs6/s1 -/
def zustimmungVdgNoetig (g : Gegenstand141) (tag : Datum) (fruehereVaebBetroffen : Bool) : Bool :=
  tag.le ⟨2029, 12, 31⟩ &&
    match g with
    | .gesamtvertrag | .satzungKrankenordnung | .unterstuetzungsfondsRichtlinien => fruehereVaebBetroffen
    | .einrichtungenVaeb => true
    | _ => false

/-- § 141 Abs 3 mit § 292 Abs 6: Ist der Beschluss wirksam? (Nur die Mehrheiten dieser beiden Regeln; andere Erfordernisse offen.) -/
def beschlussWirksam (g : Gegenstand141) (tag : Datum) (ja abgegeben : Nat) (vdgStimmtZu fruehereVaebBetroffen : Bool) : Wertung :=
  if zustimmungVdgNoetig g tag fruehereVaebBetroffen && !vdgStimmtZu then nein
  else if brauchtZweiDrittel g then ofBool (ASVG.Vorsitz430.zweiDrittel ja abgegeben)
  else offen

/-- § 141 Abs 4: Bauvorhaben nur bei Bedarf (Prüfung über die gesamte Sozialversicherung); nachher gebilligte Schlussabrechnung.
    @key p141/abs4/satz1
    @key p141/abs4/z1
    @key p141/abs4/z2
    @key p141/abs4/s1/satz1
    @key p141/abs4/s1/satz2
    @key p141/abs4/s1/satz3 -/
def bauBeschlussZulaessig (errichtungOderErwerb umbauMitZweckaenderung : Bool) (bedarf : Wertung) : Wertung :=
  ASVG.Vorsitz430.bauBeschlussZulaessig errichtungOderErwerb umbauMitZweckaenderung bedarf

/-- @key p141/abs4/s1/satz4 -/
def schlussabrechnungOffen (abgeschlossen vorgelegt : Bool) : Bool := ASVG.Vorsitz430.schlussabrechnungOffen abgeschlossen vorgelegt

/-- § 141 Abs 5: Dienstpostenpläne für die Gehaltsgruppen F und G brauchen die Genehmigung der Aufsicht im Einvernehmen mit dem Finanzminister.
    @key p141/abs5/satz1
    @key p141/abs5/satz2 -/
def dienstpostenplanGenehmigungNoetig (gruppeFOderG : Bool) : Wertung := ASVG.Vorsitz430.dienstpostenplanGenehmigungNoetig gruppeFOderG

/-- § 142 Abs 1 Satz 1 und 2, Abs 2: mindestens zwei Sitzungen im Jahr, Einberufung durch den Verwaltungsrat, Auftrag an den Wirtschaftsprüfer durch die
    Hauptversammlung.
    @key p142/abs1/satz1
    @key p142/abs1/satz2
    @key p142/abs2 -/
def sitzungenGenuegen (imJahr : Nat) : Bool := ASVG.Vorsitz430.sitzungenGenuegen imJahr

/-- Die Aufgaben der Landesstellenausschüsse nach § 143 Abs 2. -/
inductive LstAufgabe where
  | nachsichtBehandlungsbeitraege
  | unterstuetzung (betrag : Nat) (wertgrenze : Nat)
  | einzelvertragArztZahnarzt
  | einzelvertragSonstige
  deriving DecidableEq, Repr

/-- § 143 Abs 1 und 2: Ist der Landesstellenausschuss zuständig? Unterstützungen nur bis zur Wertgrenze der Geschäftsordnung.
    @key p143/abs1/satz1
    @key p143/abs1/satz2
    @key p143/abs2/satz1
    @key p143/abs2/z1
    @key p143/abs2/z2
    @key p143/abs2/z3
    @key p143/abs2/z4 -/
def lstZustaendig : LstAufgabe → Bool
  | .unterstuetzung b g => decide (b ≤ g)
  | _ => true

/-- § 143 Abs 3: Örtlich nach dem Wohnsitz, ohne Wohnsitz im Inland Wien.
    @key p143/abs3/satz1
    @key p143/abs3/satz2 -/
def lstOertlich (wohnsitz : Option Land) : String := landesstelle (wohnsitz.getD .wien)

/-- § 143 Abs 4: Weisungsgebunden; der Verwaltungsrat kann Beschlüsse aufheben oder ändern.
    @key p143/abs4 -/
def verwaltungsratKannAendern (beschlussDesLandesstellenausschusses : Bool) : Wertung :=
  ASVG.Vorsitz430.verwaltungsratKannAendern beschlussDesLandesstellenausschusses

/-! ## Sitzungen (§§ 144, 145) -/

/-- § 144 Abs 1 und 1a: nicht öffentlich, grundsätzlich in Präsenz, Videoteilnahme zulässig; leitende Angestellte beratend, Bedienstete auf Verfügung
    des Obmanns.
    @key p144/abs1/satz1
    @key p144/abs1/satz2
    @key p144/abs1/satz3
    @key p144/abs1a -/
def sitzungOeffentlich : Wertung := nein

/-- § 144 Abs 2 Satz 1 und 2: ordnungsgemäß einberufen, Vorsitz anwesend, mindestens die Hälfte (mit Vorsitz).
    @key p144/abs2/satz1
    @key p144/abs2/satz2 -/
def beschlussfaehig (einberufen vorsitzAnwesend : Bool) (anwesend mitglieder : Nat) : Bool :=
  ASVG.Vorsitz430.beschlussfaehig einberufen vorsitzAnwesend anwesend mitglieder

/-- § 144 Abs 2 Satz 3 und Abs 3: Mehrheit der gültig abgegebenen Stimmen, bei Gleichstand gibt der Vorsitz den Ausschlag (soweit nichts anderes
    bestimmt ist; §§ 139 und 141 Abs 3 bestimmen anderes).
    @key p144/abs2/satz3
    @key p144/abs3 -/
def angenommen (ja nein : Nat) (vorsitzStimmtJa : Bool) : Bool :=
  if nein < ja then true else if ja < nein then false else vorsitzStimmtJa && decide (0 < ja)

/-- § 144 Abs 5: Bei Rechtswidrigkeit oder in wichtiger Frage unzweckmäßiger Gebarung schiebt der Obmann oder Ausschussvorsitz auf und holt die
    Aufsichtsentscheidung ein.
    @key p144/abs5 -/
def aufschieben (rechtswidrig zweckwidrigInWichtigerFrage : Wertung) : Wertung :=
  ASVG.Vorsitz430.aufschieben rechtswidrig zweckwidrigInWichtigerFrage

/-- § 145: Zwei Vertreter der Betriebsvertretung beratend, dem Obmann namhaft zu machen; sie werden verständigt und erhalten alle Behelfe.
    @key p145/abs1
    @key p145/abs2/satz1
    @key p145/abs2/satz2 -/
def betriebsvertreterUnterlagen (mitgliederHaben : List String) : List String :=
  ASVG.Vorsitz430.betriebsvertreterUnterlagen mitgliederHaben

/-! ## Sätze -/

/-- § 141 Abs 3: Anders als beim ASVG genügen zwei Drittel (auch wenn eine Gruppe dagegen stimmt); bis 2029 sperrt die fehlende Zustimmung der VdG-Vertreter
    Fondsrichtlinien, soweit frühere Eisenbahn-Versicherte betroffen sind. -/
theorem bkuvg_zwei_drittel_mit_zustimmung :
    beschlussWirksam .dauerndeVeranlagung ⟨2027, 1, 1⟩ 7 10 false false = ja ∧
    beschlussWirksam .unterstuetzungsfondsRichtlinien ⟨2029, 12, 31⟩ 10 10 false true = nein ∧
    beschlussWirksam .unterstuetzungsfondsRichtlinien ⟨2030, 1, 1⟩ 10 10 false true = ja := by decide

/-- § 144 Abs 3: Bei Stimmengleichheit entscheidet der Vorsitz. -/
theorem bkuvg_vorsitz_entscheidet (n : Nat) (h : 0 < n) : angenommen n n true = true ∧ angenommen n n false = false := by
  simp [angenommen, h]

/-- § 292 Abs 4 mit § 137: Die laufende Amtsdauer endet 2029, nicht fünf Jahre nach dem 30. September 2025. -/
theorem bkuvg_amtsdauer_2025 : laufendeAmtsdauer.2 = ⟨2029, 12, 31⟩ ∧ amtsdauerEnde ⟨2025, 9, 30⟩ = ⟨2030, 9, 30⟩ := by decide

/-! ## Beispiele -/

/-- § 292 Abs 4 Satz 2: Beginn und Ende der laufenden Amtsdauer. -/
example : laufendeAmtsdauer = (⟨2025, 10, 1⟩, ⟨2029, 12, 31⟩) := by decide

example : organe.length = 3 ∧ verwaltungsstellen true = ["Hauptstelle am Sitz der Anstalt", "Landesstellen", "Außenstellen"] ∧
    (verwaltungsstellen false).length = 2 ∧ landesstelle .wien = "Wien" ∧ landesstelle .noe = "Wien" ∧ landesstelle .bgld = "Wien" ∧
    landesstelle .stmk = "Graz" ∧ landesstelle .ooe = "Linz" ∧ landesstelle .ktn = "Klagenfurt" ∧ landesstelle .tirol = "Innsbruck" ∧
    landesstelle .sbg = "Salzburg" ∧ landesstelle .vbg = "Bregenz" ∧ dsgvoVerantwortlicher = "Hauptstelle" := by decide

/-- Eine wählbare Person und je eine Abweichung. -/
def beispielPerson : Person :=
  ⟨true, false, 18, true, false, true, false, false, false, false⟩

example : bestellbar beispielPerson = true ∧ bestellbar { beispielPerson with oesterreicher := false } = false ∧
    bestellbar { beispielPerson with wahlrechtAusgeschlossen := true } = false ∧ bestellbar { beispielPerson with alterBeiBerufung := 17 } = false ∧
    bestellbar { beispielPerson with wohnOderDienstortInland := false } = false ∧
    bestellbar { beispielPerson with versicherterDienstnehmer := false } = false ∧
    bestellbar { beispielPerson with versicherterDienstnehmer := false, funktionaerOderDienstgeberVertreter := true } = true ∧
    bestellbar { beispielPerson with abgeordneterOderRegierung := true } = false ∧
    bestellbar { beispielPerson with bediensteterDerSozialversicherung := true } = false ∧
    bestellbar { beispielPerson with geschaeftsbeziehung := true } = false ∧
    bestellbar { beispielPerson with insolvenzEroeffnet := true } = false := by decide

example : stimmen true = 2 ∧ stimmen false = 1 ∧ vorsitzUebertragbar = nein ∧ verguetung true = ["Reise- und Aufenthaltskosten", "Funktionsgebühr"] ∧
    verguetung false = ["Reise- und Aufenthaltskosten", "Sitzungsgeld"] ∧ funktionsgebuehrImRahmen 40 100 = true ∧
    funktionsgebuehrImRahmen 41 100 = false := by decide

example : dienstnehmerEntsender.length > 0 ∧ verteilung [300, 100] 6 = .eindeutig [5, 1] ∧ stichtag 2025 = ⟨2023, 7, 1⟩ ∧
    (dienstgeberEntsender .verwaltungsrat).length = 3 ∧ dienstgeberEntsender .hauptversammlung = dienstgeberEntsender .verwaltungsrat ∧
    (dienstgeberEntsender .landesstellenausschuss).length = 1 ∧ bedachtBeiEntsendung.length = 2 := by decide

example : doppelEntsendung (.verwaltungsrat .anderer) (.landesstellenausschuss .anderer) = nein ∧
    doppelEntsendung (.verwaltungsrat .anderer) (.verwaltungsrat .oegk) = nein ∧ entsendefristGenuegt ja 0 = nein ∧ entsendefristGenuegt ja 1 = ja ∧
    ersatzbestellung true false true = some "Aufsichtsbehörde nach d’Hondt" ∧
    ersatzbestellung true false false = some "Aufsichtsbehörde ohne Vorschlagsbindung" ∧ ersatzbestellung false false true = none ∧
    ersatzbestellung true true false = none ∧ nachbestellung true "BK" = some "BK" ∧ nachbestellung false "BK" = none ∧
    neubestellungErlischt true true = true ∧ neubestellungErlischt true false = false := by decide

example : ablehnungZulaessig nein true 24 = ja ∧ ablehnungZulaessig nein true 23 = nein ∧ ablehnungZulaessig ja false 0 = ja ∧
    ausuebungAb ⟨2027, 1, 5⟩ ⟨2027, 1, 10⟩ = ⟨2027, 1, 10⟩ ∧ ausuebungAb ⟨2027, 1, 12⟩ ⟨2027, 1, 10⟩ = ⟨2027, 1, 12⟩ := by decide

/-- Eine Person ohne jeden Enthebungsgrund. -/
def beispielLage : Lage :=
  ⟨false, nein, 0, false, nein, false, false, 3, false⟩

example : enthebungPflicht beispielLage = nein ∧ enthebungPflicht { beispielLage with tatsachenDieEntsendungAusschliessen := true } = ja ∧
    enthebungPflicht { beispielLage with pflichtverletzung := ja } = ja ∧ enthebungPflicht { beispielLage with pflichtverletzung := offen } = offen ∧
    enthebungPflicht { beispielLage with monateGruppeVerloren := 4 } = ja ∧ enthebungPflicht { beispielLage with monateGruppeVerloren := 3 } = nein ∧
    enthebungPflicht { beispielLage with monateGruppeVerloren := 4, funktionaerOderDienstgeberVertreter := true } = nein ∧
    enthebungPflicht { beispielLage with wichtigerPersoenlicherGrund := ja, enthebungBeantragt := true } = ja ∧
    enthebungPflicht { beispielLage with wichtigerPersoenlicherGrund := ja } = nein ∧
    enthebungPflicht { beispielLage with nachtraeglicherAusschluss := true } = ja ∧
    enthebungPflicht { beispielLage with monateSeitEntsendung := 13 } = ja ∧ enthebungPflicht { beispielLage with monateSeitEntsendung := 12 } = nein ∧
    enthebungPflicht { beispielLage with monateSeitEntsendung := 13, informationsveranstaltungNachgewiesen := true } = nein := by decide

example : anhoerung 4 false false = ["entsendende Stelle anhören"] ∧ anhoerung 6 true false = [] ∧ anhoerung 6 false false = ["entsendende Stelle anhören"] ∧ anhoerung 7 false false = [] ∧
    (anhoerung 3 true false).length = 2 ∧ (anhoerung 1 false false).length = 2 ∧ anhoerung 0 false false = [] ∧ anhoerung 2 false true = [] ∧
    enthebendeStelle true = "Aufsichtsbehörde" ∧ enthebendeStelle false = "Obmann oder Vorsitz des Landesstellenausschusses" ∧
    antragDerStelle false (some 6) = .muss ∧ antragDerStelle true (some 7) = .kann ∧ antragDerStelle false none = .nicht := by decide

example : beschwerdeBis true ⟨2027, 1, 4⟩ = some ⟨2027, 1, 18⟩ ∧ beschwerdeBis false ⟨2027, 1, 4⟩ = none ∧ nachEnthebung.length = 2 ∧
    enthobenAm ⟨2027, 2, 1⟩ none ⟨2027, 2, 1⟩ = true ∧ enthobenAm ⟨2027, 2, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = false ∧
    enthobenAm ⟨2027, 2, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = true := by decide +kernel

example : haftet true true true = true ∧ haftet true true false = false ∧
    verzichtWirksam false = nein ∧ verzichtWirksam true = offen ∧ aufsichtDarfGeltendMachen false false = true ∧
    aufsichtDarfGeltendMachen false true = false ∧ strafeTraegtDieAnstalt true ⟨2026, 1, 2⟩ = ja ∧
    strafeTraegtDieAnstalt true ⟨2026, 1, 1⟩ = offen ∧ strafeTraegtDieAnstalt false ⟨2027, 1, 1⟩ = nein ∧
    uebertretungBeiZuverlaessigkeit true true nein = nein ∧ uebertretungBeiZuverlaessigkeit false true nein = offen := by decide +kernel

example : alterFuehrtWeiter ⟨2029, 12, 31⟩ none ⟨2030, 2, 1⟩ = true ∧ alterFuehrtWeiter ⟨2029, 12, 31⟩ (some ⟨2030, 2, 1⟩) ⟨2030, 2, 1⟩ = false ∧
    amtsdauerEnde ⟨2029, 12, 31⟩ = ⟨2034, 12, 31⟩ ∧ verwaltungsrat = (7, 3) ∧ hauptversammlungStimmberechtigt = 34 ∧
    hauptversammlungBeratend = (3, 3) ∧ landesstellenausschuss .noe = (6, 2) ∧ landesstellenausschuss .vbg = (3, 1) ∧
    zusaetzlicherVertreterVdg ⟨2029, 12, 31⟩ = true ∧ zusaetzlicherVertreterVdg ⟨2030, 1, 1⟩ = false := by decide

example : obmannGewaehlt .dienstnehmer 6 10 4 7 false = true ∧ obmannGewaehlt .dienstgeber 6 10 4 7 false = false ∧
    obmannGewaehlt .dienstnehmer 5 10 4 7 false = false ∧ obmannGewaehlt .dienstnehmer 6 10 3 7 false = false ∧
    obmannGewaehlt .dienstnehmer 5 10 4 7 true = true ∧ hvVorsitzGewaehlt .dienstnehmer false false 18 34 5 14 false = true ∧
    hvVorsitzGewaehlt .dienstnehmer true false 18 34 5 14 false = false ∧ hvVorsitzGewaehlt .dienstnehmer false true 18 34 5 14 false = false ∧
    hvVorsitzGewaehlt .dienstgeber false false 18 34 5 14 false = false ∧ hvVorsitzGewaehlt .dienstnehmer false false 17 34 5 14 false = false ∧
    lstVorsitzGewaehlt false .dienstnehmer 3 4 2 3 false = true ∧ lstVorsitzGewaehlt true .dienstgeber 3 4 1 1 false = true ∧
    lstVorsitzGewaehlt true .dienstnehmer 3 4 2 3 false = false ∧ lstVorsitzGewaehlt false .dienstnehmer 2 4 2 3 true = true ∧
    stellvertretungGruppe = .dienstgeber ∧ funktionAb false none ⟨2027, 1, 5⟩ = none ∧
    funktionAb true (some ⟨2027, 2, 1⟩) ⟨2027, 1, 5⟩ = some ⟨2027, 2, 1⟩ ∧ neuwahlNoetig true true true = true ∧
    neuwahlNoetig true false true = false ∧ angelobendeStelle .obmannVorsitzOderStellvertreter false = "Aufsichtsbehörde" ∧
    angelobendeStelle .imVerwaltungsrat true = "vorläufiger Verwalter" := by decide

example : zustaendigesOrgan .voranschlag = .hauptversammlung ∧ zustaendigesOrgan .landesstellenAufgabe = .landesstellenausschuss ∧
    zustaendigesOrgan .sonstigeGeschaeftsfuehrung = .verwaltungsrat ∧ laufendesGeschaeft 150 100 = true ∧ laufendesGeschaeft 151 100 = false ∧
    personalFuersBuero false false = true ∧ personalFuersBuero true false = false ∧ vertretungFuersBuero false = ja ∧
    berichtspflichtErfuellt 6 = true ∧ berichtspflichtErfuellt 7 = false ∧ vertretungsNachweis.length = 2 := by decide

example : brauchtZweiDrittel .dauerndeVeranlagung = true ∧ brauchtZweiDrittel .wesentlichBelastenderVertrag = true ∧
    brauchtZweiDrittel .unterstuetzungsfondsRichtlinien = true ∧ brauchtZweiDrittel .landesZielsteuerung = true ∧
    brauchtZweiDrittel .gesamtvertrag = false ∧ brauchtZweiDrittel .sonstiger = false ∧
    zustimmungVdgNoetig .gesamtvertrag ⟨2027, 1, 1⟩ true = true ∧ zustimmungVdgNoetig .gesamtvertrag ⟨2027, 1, 1⟩ false = false ∧
    zustimmungVdgNoetig .satzungKrankenordnung ⟨2027, 1, 1⟩ true = true ∧ zustimmungVdgNoetig .einrichtungenVaeb ⟨2027, 1, 1⟩ false = true ∧
    zustimmungVdgNoetig .dauerndeVeranlagung ⟨2027, 1, 1⟩ true = false := by decide

example : beschlussWirksam .dauerndeVeranlagung ⟨2027, 1, 1⟩ 6 10 true true = nein ∧ beschlussWirksam .sonstiger ⟨2027, 1, 1⟩ 9 10 true true = offen ∧ beschlussWirksam .gesamtvertrag ⟨2027, 1, 1⟩ 9 10 true true = offen := by
  decide

example : bauBeschlussZulaessig true false nein = nein ∧ bauBeschlussZulaessig false false ja = offen ∧ schlussabrechnungOffen true false = true ∧
    schlussabrechnungOffen true true = false ∧ dienstpostenplanGenehmigungNoetig true = ja ∧ sitzungenGenuegen 2 = true ∧
    sitzungenGenuegen 1 = false ∧ lstZustaendig (.unterstuetzung 100 100) = true ∧ lstZustaendig (.unterstuetzung 101 100) = false ∧
    lstZustaendig .nachsichtBehandlungsbeitraege = true ∧ lstOertlich (some .ooe) = "Linz" ∧ lstOertlich none = "Wien" ∧
    verwaltungsratKannAendern true = ja := by decide

example : sitzungOeffentlich = nein ∧ beschlussfaehig true true 5 10 = true ∧ beschlussfaehig true true 4 10 = false ∧
    beschlussfaehig true false 9 10 = false ∧ beschlussfaehig false true 9 10 = false ∧ angenommen 6 4 false = true ∧ angenommen 4 6 true = false ∧
    angenommen 0 0 true = false ∧ aufschieben ja nein = ja ∧ aufschieben nein nein = nein ∧
    betriebsvertreterUnterlagen ["Tagesordnung"] = ["Verständigung", "Tagesordnung"] := by decide

end AustrianLawLean.BKUVG.Verwaltungskoerper
