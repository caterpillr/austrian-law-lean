import AustrianLawLean.AMG.Gebrauchsinformation

/-!
# Kennzeichnung der Verpackung (§§ 17, 17a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 17 (`NOR40256808`), § 17a (`NOR40071229`).

* **Grundsatz:** Zugelassene und apothekeneigene Arzneispezialitäten, die nicht radioaktiv sind, dürfen „nur in Verkehr gebracht werden, wenn auf der Außenverpackung und der Primärverpackung“ die Angaben des Abs 1 in deutscher Sprache stehen.
* **Blindenschrift:** „Die Außenverpackung der Arzneispezialität muss zusätzlich zu den in den Abs. 1 bis 3 genannten Angaben den Namen der Arzneispezialität und die Stärke in Braille-Schrift enthalten.“ (Abs 4).
* **Blister und kleine Packungen:** Abs 7 und 8 verlangen auf der Primärverpackung weniger.
* **Radioaktive:** „Die Abs. 1, 2, 4 und 5 gelten vorbehaltlich der Z 1 dieses Absatzes nicht für radioaktive Arzneispezialitäten.“ (Abs 6).
* **Registrierte homöopathische:** § 17a verlangt eigene Angaben.

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

* **OGH 4 Ob 61/17z, 27. 7. 2017** (RS0131557): »§ 17 Abs 1 AMG regelt nur die Kennzeichnung einer allenfalls vorhandenen Außenverpackung, ohne eine solche für jedes Arzneimittel zwingend vorzuschreiben.« Entspricht dem Parameter `aussenVorhanden`.

## Spannungen

### Traditionelle pflanzliche Arzneispezialität in § 17 Abs 1

* **Art:** Wortlaut.
* **Wortlaut:** § 17 Abs 1 nennt die Zulassung nach § 7 und die Registrierung nach § 11a, § 17 Abs 3 verlangt Zusatzhinweise auf „traditioneller pflanzlicher Arzneispezialitäten“ (§ 12).
* **Rechtsprechung:** keine gefunden.
* **Modell:** Ob die Angaben des Abs 1 dort gelten, ist `offen`. Die Blindenschrift gilt: Abs 4 nennt auch die Angaben des Abs 3, der nur traditionelle pflanzliche Arzneispezialitäten betrifft.

### § 94c Abs 5 bis 7 nennt § 17 Abs 5

* **Art:** Wortlaut.
* **Wortlaut:** Die Übergangsregel zur Novelle 2005 verweist auf die Kennzeichnung nach § 17 Abs 5; der heutige Abs 5 betrifft Sicherheitsmerkmale, die Blindenschrift steht in Abs 4.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Die Übergangsfrist (1. Jänner 2011) ist abgelaufen und wird nicht gerechnet.

## Annahmen

* **Blister (Abs 7):** „zumindest“ wird als Mindestinhalt gelesen, der für Blister genügt: Weitere Angaben nach Abs 1 verlangt das Gesetz dort nicht (Lesart).
  Ohne Außenverpackung bleiben die übrigen Angaben des Abs 1 `offen`, weil sie dann nirgends stünden.
* **Kleine Packungen (Abs 8):** Gilt nur, wenn es eine Außenverpackung gibt; sonst gilt Abs 1.
* **Homöopathische (§ 17a):** Ob Abs 7 und 8 des § 17 auch für die Angaben des § 17a gelten, sagt der Text nicht; auf Blistern und kleinen Packungen sind sie `offen`.
* **Radioaktive:** Die Angaben des Abs 1 stehen auf der Abschirmung, jene der Z 2 auf der Phiole. Abs 7 und 8 sind in Abs 6 nicht ausgenommen; für Blister und kleine Packungen radioaktiver Arzneispezialitäten ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert p17/abs5/satz2: Verordnungsermächtigung.
* @nicht-modelliert p17/abs6/z1/satz2: Zusatzangaben auf der Abschirmung (Kodierungen, Radioaktivitätsmenge); Inhalt der Beschriftung.
* @nicht-modelliert p17/abs6/z2/satz1: Einleitung der Angaben auf Phiolen.
* @nicht-modelliert p17/abs6/z2/litc: Inhalt der Phiolenbeschriftung.
* @nicht-modelliert p17/abs6/z2/lite: Inhalt der Phiolenbeschriftung.
* @nicht-modelliert p17/abs6/z3: Verweist auf das Gefahrgutrecht.
* @nicht-modelliert p17/abs9: Verordnungsermächtigung.
* @nicht-modelliert p17/abs10/satz3: Beilagen zum Antrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 17a AMG: Angaben je Verpackungsteil, Blindenschrift, Sicherheitsmerkmale, Blister und kleine Packungen | `amg_blister_nur_kurzangaben`, `amg_radioaktiv_keine_braille`

namespace AustrianLawLean.AMG.Kennzeichnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AMG.Gebrauchsinformation (Art)
open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Verpackungsteile, die § 17 unterscheidet. -/
inductive Teil where
  /-- Außenverpackung. -/
  | aussen
  /-- Primärverpackung, weder Blister noch klein. -/
  | primaer
  /-- Blisterpackung als Primärverpackung (Abs 7). -/
  | blister
  /-- Kleine Primärverpackung (Abs 8). -/
  | klein
  /-- Abschirmung radioaktiver Arzneispezialitäten (Abs 6 Z 1). -/
  | abschirmung
  /-- Phiole radioaktiver Arzneispezialitäten (Abs 6 Z 2). -/
  | phiole
  deriving DecidableEq, Repr

/-- Die Angaben des § 17 Abs 1 Z 1 bis 14 sowie die Kurzangaben der Abs 7 und 8. -/
inductive Angabe where
  | name | inhaberAnschrift | zulassungsnummer | zusammensetzung | darreichungUndInhalt | hilfsstoffe | verabreichung
  | kinderwarnhinweis | warnhinweis | verfalldatum | aufbewahrung | beseitigung | chargennummer | anwendungsgebiete
  /-- Kurzbezeichnung des Namens (Abs 7). -/
  | nameKurz
  /-- Kurzbezeichnung des Zulassungsinhabers (Abs 7 und 8). -/
  | inhaberKurz
  /-- Inhalt nach Gewicht, Volumen oder Dosierungseinheiten (Abs 8); bei § 17a das Fassungsvermögen der Primärverpackung (Z 6). -/
  | inhalt
  /-- Hersteller: § 17 Abs 6 Z 2 lit d (Name), § 17a Abs 1 Z 3 (Name und Anschrift). -/
  | hersteller
  /-- § 17a Abs 1 Z 11: „Homöopathische Arzneispezialität ohne genehmigte therapeutische Anwendungsgebiete“. -/
  | ohneAnwendungsgebiete
  /-- § 17a Abs 1 Z 12: Hinweis auf den Arztbesuch. -/
  | arzthinweis
  deriving DecidableEq, Repr

/-- § 17 Abs 1 Z 1 bis 14: Gehört die Angabe zu den vierzehn des Abs 1? „besondere Warnhinweise“, Aufbewahrung und Beseitigung nur „wenn geboten“ bzw. „gegebenenfalls“: dafür ist `geboten`.
    * @key p17/abs1/z1-14 -/
def abs1Verlangt (angabe : Angabe) (rezeptpflichtigAbgabe : Bool) (geboten : Wertung) : Wertung :=
  match angabe with
  | .name => .ja | .inhaberAnschrift => .ja | .zulassungsnummer => .ja | .zusammensetzung => .ja
  | .darreichungUndInhalt => .ja | .hilfsstoffe => .ja | .verabreichung => .ja | .kinderwarnhinweis => .ja
  | .warnhinweis => geboten
  | .verfalldatum => .ja
  | .aufbewahrung => geboten
  | .beseitigung => geboten
  | .chargennummer => .ja
  | .anwendungsgebiete => ofBool (!rezeptpflichtigAbgabe)
  | .nameKurz => .nein | .inhaberKurz => .nein | .inhalt => .nein
  | .hersteller => .nein | .ohneAnwendungsgebiete => .nein | .arzthinweis => .nein

/-- § 17a Abs 1 Z 1 bis 12: Gehört die Angabe zu jenen einer registrierten homöopathischen Arzneispezialität? `name` ist der wissenschaftliche Name der Ursubstanz mit Verdünnung, `inhaberAnschrift` der Registrierungsinhaber, `zulassungsnummer` die Registrierungsnummer. Warnhinweise und Aufbewahrung nur, wenn geboten; der Kinderwarnhinweis ist nicht eigens genannt (`offen`, wenn geboten).
    * @key p17a/abs1/z1-12 -/
def p17aVerlangt (angabe : Angabe) (geboten : Wertung) : Wertung :=
  match angabe with
  | .name | .inhaberAnschrift | .hersteller | .verabreichung | .verfalldatum | .inhalt => .ja
  | .zulassungsnummer | .chargennummer | .ohneAnwendungsgebiete | .arzthinweis => .ja
  | .aufbewahrung | .warnhinweis => geboten
  | .kinderwarnhinweis => if geboten == .nein then .nein else .offen
  | .zusammensetzung | .darreichungUndInhalt | .hilfsstoffe | .beseitigung | .anwendungsgebiete | .nameKurz | .inhaberKurz => .nein

/-- § 17 Abs 6 Z 2: Gehört die Angabe auf die Phiole einer radioaktiven Arzneispezialität? „Name oder Code“: Der Name kann durch einen Code ersetzt werden, daher `offen`. Strahlenzeichen und Radioaktivitätsmenge (lit c und e) führt das Modell nicht.
    * @key p17/abs6/z2/lita
    * @key p17/abs6/z2/litb
    * @key p17/abs6/z2/litd -/
def phioleVerlangt (angabe : Angabe) : Wertung :=
  if angabe = .name then .offen
  else ofBool (angabe = .chargennummer || angabe = .verfalldatum || angabe = .hersteller)

/-- § 17 Abs 1, 6, 7 und 8: Muss die Angabe auf diesem Verpackungsteil stehen? `rezeptpflichtigAbgabe`: die Arzneispezialität ist verschreibungspflichtig; `aussenVorhanden`: es gibt eine Außenverpackung; `radioaktiv`: dann gelten Abs 1 und 4 nicht (Abs 6 Satz 1); die Abschirmung trägt die Angaben des Abs 1 (Z 1 Satz 1), die Phiole jene der Z 2, die Außenverpackung ist nach Gefahrgutrecht gekennzeichnet (Z 3). Homöopathische richten sich nach § 17a. Alles vorbehaltlich einer Befreiung (§ 17 Abs 9 und 10, § 17a Abs 2).
    * @key p17/abs1/satz1
    * @key p17/abs6/satz1
    * @key p17/abs6/satz2
    * @key p17/abs6/z1/satz1
    * @key p17/abs7/satz1
    * @key p17/abs8/satz1
    * @key p17a/abs1/satz1 -/
def angabeNoetig (art : Art) (teil : Teil) (angabe : Angabe) (rezeptpflichtigAbgabe aussenVorhanden radioaktiv : Bool) (geboten : Wertung) : Wertung :=
  match art with
  | .homoeopathisch => match teil with
    | .aussen | .primaer => p17aVerlangt angabe geboten
    | .blister | .klein => if p17aVerlangt angabe geboten == .nein then .nein else .offen
    | .abschirmung | .phiole => .offen
  | .traditionellPflanzlich => .offen
  | .zugelassen | .apothekeneigen =>
    if radioaktiv then match teil with
      | .abschirmung => abs1Verlangt angabe rezeptpflichtigAbgabe geboten
      | .phiole => phioleVerlangt angabe
      | .aussen | .primaer => .nein
      | .blister | .klein => .offen
    else match teil with
      | .aussen => abs1Verlangt angabe rezeptpflichtigAbgabe geboten
      | .primaer => abs1Verlangt angabe rezeptpflichtigAbgabe geboten
      | .blister =>
        if angabe = .nameKurz || angabe = .inhaberKurz || angabe = .chargennummer || angabe = .verfalldatum then .ja
        else if aussenVorhanden || abs1Verlangt angabe rezeptpflichtigAbgabe geboten == .nein then .nein else .offen
      | .klein =>
        if aussenVorhanden then ofBool (angabe = .name || angabe = .verabreichung || angabe = .verfalldatum || angabe = .chargennummer || angabe = .inhalt || angabe = .inhaberKurz)
        else abs1Verlangt angabe rezeptpflichtigAbgabe geboten
      | .abschirmung | .phiole => .nein

/-- § 17 Abs 8 Satz 2: Darf der Name auf dieser Verpackung ohne die Darreichungsform stehen? Nur auf kleinen Primärverpackungen.
    * @key p17/abs8/satz2 -/
def ohneDarreichungsform (teil : Teil) (sicherheitBeeintraechtigt : Wertung) : Wertung := und (ofBool (teil = .klein)) sicherheitBeeintraechtigt.nicht

/-- § 17 Abs 7 Satz 2: Ist eine Blisterpackung so, dass der Name bis zur Entnahme der letzten Einheit lesbar bleibt?
    * @key p17/abs7/satz2 -/
def blisterZulaessig (kurzangabenVorhanden nameBisZuletztLesbar : Bool) : Wertung :=
  if kurzangabenVorhanden && nameBisZuletztLesbar then .offen else .nein

/-- § 17 Abs 4 Satz 1: Muss die Außenverpackung Name und Stärke in Braille-Schrift tragen? Ohne Außenverpackung trifft die Pflicht nicht zu (vgl. RS0131557). Radioaktive nicht (Abs 6). Für § 17a enthält das Gesetz keine Braille-Regel (`offen`).
    * @key p17/abs4/satz1
    * @key p17/abs4/satz2 -/
def brailleNoetig (art : Art) (aussenVorhanden radioaktiv : Bool) : Wertung :=
  if !aussenVorhanden || radioaktiv then .nein
  else match art with
  | .zugelassen | .apothekeneigen | .traditionellPflanzlich => .ja
  | .homoeopathisch => .offen

/-- § 17 Abs 5 Satz 1: Sicherheitsmerkmale und Manipulationsschutz, soweit Art 54a der Richtlinie 2001/83/EG oder ein Rechtsakt darauf sie vorschreibt. Radioaktive nicht (Abs 6).
    * @key p17/abs5/satz1 -/
def sicherheitsmerkmaleNoetig (unionsrechtVorgeschrieben : Wertung) (radioaktiv : Bool) : Wertung :=
  if radioaktiv then .nein else unionsrechtVorgeschrieben

/-- Zusätzliche Hinweise nach § 17 Abs 2 Z 1 bis 8. -/
inductive Zusatzhinweis where
  | rezept | nurApotheke | apothekeOderGewerbe | reaktionsfaehigkeit | spendertier | homoeopathisch | chargenfreigabe | dental
  deriving DecidableEq, Repr

/-- Eigenschaften, an die § 17 Abs 2 die Hinweise knüpft. -/
structure Eigenschaften where
  /-- Nur auf Rezept nach dem Rezeptpflichtgesetz. -/
  rezeptpflichtig : Bool
  /-- Im Kleinen nur in Apotheken. -/
  nurApotheke : Bool
  /-- Im Kleinen nur in Apotheken und von den Gewerbetreibenden des § 59 Abs 3. -/
  apothekeOderGewerbe : Bool
  /-- Kann Reaktionsfähigkeit oder Verkehrstüchtigkeit beeinträchtigen. -/
  reaktion : Bool
  /-- Serum. -/
  serum : Bool
  /-- Homöopathisch. -/
  homoeopathisch : Bool
  /-- Unterliegt § 26. -/
  chargenfreigabe : Bool
  /-- Dentalarzneimittel. -/
  dental : Bool

/-- § 17 Abs 2: Welche Hinweise muss die Kennzeichnung zusätzlich tragen? Radioaktive keine (Abs 6 Satz 1).
    * @key p17/abs2/satz1
    * @key p17/abs2/z1-8 -/
def zusatzhinweise (e : Eigenschaften) (radioaktiv : Bool) : List Zusatzhinweis :=
  if radioaktiv then []
  else (if e.rezeptpflichtig then [.rezept] else []) ++ (if e.nurApotheke then [.nurApotheke] else []) ++
    (if e.apothekeOderGewerbe then [.apothekeOderGewerbe] else []) ++ (if e.reaktion then [.reaktionsfaehigkeit] else []) ++
    (if e.serum then [.spendertier] else []) ++ (if e.homoeopathisch then [.homoeopathisch] else []) ++
    (if e.chargenfreigabe then [.chargenfreigabe] else []) ++ (if e.dental then [.dental] else [])

/-- § 17 Abs 3: Muss die Kennzeichnung den Hinweis auf die Registrierung allein auf Grund langjähriger Anwendung und auf den Arztbesuch tragen?
    * @key p17/abs3 -/
def traditionshinweis (art : Art) : Wertung := ofBool (art = .traditionellPflanzlich)

/-- § 17 Abs 10: Kann das Bundesamt von Angaben oder von der deutschen Sprache auf der Kennzeichnung absehen? Dieselben Voraussetzungen wie § 16 Abs 6.
    * @key p17/abs10/satz1
    * @key p17/abs10/satz2 -/
def absehenKennzeichnung (antragInhaber : Bool) (nichtDirektAnPatienten verfuegbarkeitsprobleme : Wertung) : Wertung :=
  AMG.Gebrauchsinformation.absehenMoeglich antragInhaber nichtDirektAnPatienten verfuegbarkeitsprobleme

/-- § 17 Abs 10 Satz 4: Letzter Tag der Entscheidung des Bundesamts, wie bei § 16 Abs 6 Satz 4 45 Tage nach Einlangen.
    * @key p17/abs10/satz4 -/
def kennzeichnungEntscheidungBis (k : AVG.Fristen.Kalender) (einlangen : Datum) : AVG.Fristen.Tag := AMG.Gebrauchsinformation.absehenEntscheidungBis k einlangen

/-- Die Angabe, von der § 17a Abs 2 absehen kann. -/
inductive Erfordernis17a where
  /-- Z 3: Name und Anschrift des Herstellers. -/
  | hersteller
  /-- Z 11: Hinweis „ohne genehmigte therapeutische Anwendungsgebiete“. -/
  | ohneAnwendungsgebiete
  /-- Z 12: Hinweis auf den Arztbesuch. -/
  | arzthinweis
  /-- Jedes andere Erfordernis der Z 1, 2 und 4 bis 10. -/
  | andere
  deriving DecidableEq, Repr

/-- § 17a Abs 1 und 2: Darf eine registrierte homöopathische Arzneispezialität ohne dieses Erfordernis in Verkehr gebracht werden? Nur Z 3, 11 und 12 kann das Bundesamt auf Antrag erlassen (‚kann‘).
    * @key p17a/abs1/satz1
    * @key p17a/abs2 -/
def erlassbar17a (e : Erfordernis17a) (antrag : Bool) : Wertung :=
  if !antrag then .nein else if e = .andere then .nein else .offen

/-! ## Sätze -/

/-- **Blister:** Auf dem Blister genügen Kurzbezeichnung des Namens und des Inhabers, Chargennummer und Verfalldatum. -/
theorem amg_blister_nur_kurzangaben :
    angabeNoetig .zugelassen .blister .nameKurz true true false .nein = .ja ∧ angabeNoetig .zugelassen .blister .inhaberKurz true true false .nein = .ja ∧
    angabeNoetig .zugelassen .blister .chargennummer true true false .nein = .ja ∧ angabeNoetig .zugelassen .blister .verfalldatum true true false .nein = .ja ∧
    angabeNoetig .zugelassen .blister .zusammensetzung true true false .nein = .nein ∧ angabeNoetig .zugelassen .aussen .zusammensetzung true true false .nein = .ja ∧
    angabeNoetig .zugelassen .primaer .zusammensetzung true true false .nein = .ja ∧
    angabeNoetig .zugelassen .klein .zusammensetzung true true false .nein = .nein ∧ angabeNoetig .zugelassen .klein .zusammensetzung true false false .nein = .ja ∧
    angabeNoetig .zugelassen .klein .verfalldatum true true false .nein = .ja ∧ angabeNoetig .zugelassen .klein .name true true false .nein = .ja ∧
    angabeNoetig .zugelassen .klein .verabreichung true true false .nein = .ja ∧ angabeNoetig .zugelassen .klein .chargennummer true true false .nein = .ja ∧
    angabeNoetig .zugelassen .klein .inhalt true true false .nein = .ja ∧ angabeNoetig .zugelassen .klein .inhaberKurz true true false .nein = .ja := by
  decide

/-- **Radioaktive:** Keine Braille-Schrift, keine Sicherheitsmerkmale, die Angaben des Abs 1 nur auf der Abschirmung. -/
theorem amg_radioaktiv_keine_braille :
    brailleNoetig .zugelassen true true = .nein ∧ brailleNoetig .zugelassen true false = .ja ∧ brailleNoetig .apothekeneigen true false = .ja ∧
    brailleNoetig .zugelassen false false = .nein ∧ brailleNoetig .homoeopathisch true false = .offen ∧ brailleNoetig .traditionellPflanzlich true false = .ja ∧
    sicherheitsmerkmaleNoetig .ja true = .nein ∧ sicherheitsmerkmaleNoetig .ja false = .ja ∧ sicherheitsmerkmaleNoetig .nein false = .nein ∧
    angabeNoetig .zugelassen .primaer .name true true true .nein = .nein ∧ angabeNoetig .apothekeneigen .abschirmung .name true true true .nein = .ja ∧
    angabeNoetig .zugelassen .aussen .name true true true .nein = .nein ∧ angabeNoetig .zugelassen .klein .name true true true .nein = .offen ∧ angabeNoetig .zugelassen .blister .name true true true .nein = .offen ∧
    angabeNoetig .zugelassen .phiole .name true true true .nein = .offen ∧ angabeNoetig .zugelassen .phiole .chargennummer true true true .nein = .ja ∧
    angabeNoetig .zugelassen .phiole .verfalldatum true true true .nein = .ja ∧ angabeNoetig .zugelassen .phiole .hersteller true true true .nein = .ja ∧
    angabeNoetig .zugelassen .phiole .hilfsstoffe true true true .nein = .nein ∧
    angabeNoetig .zugelassen .phiole .name true true false .nein = .nein ∧ angabeNoetig .zugelassen .abschirmung .name true true false .nein = .nein := by
  decide

/-- Die Angaben des Abs 1: Anwendungsgebiete nur ohne Rezeptpflicht, Warnhinweise nur, wenn geboten; Kurzangaben sind keine Angaben des Abs 1. -/
theorem amg_angaben_beispiele :
    abs1Verlangt .anwendungsgebiete true .nein = .nein ∧ abs1Verlangt .anwendungsgebiete false .nein = .ja ∧
    abs1Verlangt .warnhinweis false .nein = .nein ∧ abs1Verlangt .warnhinweis false .offen = .offen ∧
    abs1Verlangt .aufbewahrung false .ja = .ja ∧ abs1Verlangt .beseitigung false .nein = .nein ∧
    abs1Verlangt .name false .nein = .ja ∧ abs1Verlangt .inhaberAnschrift false .nein = .ja ∧ abs1Verlangt .zulassungsnummer false .nein = .ja ∧
    abs1Verlangt .zusammensetzung false .nein = .ja ∧ abs1Verlangt .darreichungUndInhalt false .nein = .ja ∧ abs1Verlangt .hilfsstoffe false .nein = .ja ∧
    abs1Verlangt .verabreichung false .nein = .ja ∧ abs1Verlangt .kinderwarnhinweis false .nein = .ja ∧ abs1Verlangt .verfalldatum false .nein = .ja ∧
    abs1Verlangt .chargennummer false .nein = .ja ∧ abs1Verlangt .nameKurz false .ja = .nein ∧ abs1Verlangt .inhaberKurz false .ja = .nein ∧
    abs1Verlangt .inhalt false .ja = .nein ∧
    abs1Verlangt .hersteller false .ja = .nein ∧ abs1Verlangt .ohneAnwendungsgebiete false .ja = .nein ∧ abs1Verlangt .arzthinweis false .ja = .nein ∧
    angabeNoetig .zugelassen .blister .zusammensetzung true false false .nein = .offen ∧ angabeNoetig .zugelassen .blister .hersteller true false false .nein = .nein ∧
    angabeNoetig .zugelassen .blister .anwendungsgebiete true false false .nein = .nein ∧ angabeNoetig .zugelassen .blister .anwendungsgebiete false false false .nein = .offen ∧
    angabeNoetig .zugelassen .blister .warnhinweis true false false .nein = .nein ∧ angabeNoetig .zugelassen .blister .warnhinweis true false false .ja = .offen ∧ angabeNoetig .traditionellPflanzlich .aussen .name true true false .ja = .offen := by
  decide

/-- **Homöopathische (§ 17a):** Eigene Liste mit Hersteller, Fassungsvermögen und zwei Hinweisen, ohne Zusammensetzung und Anwendungsgebiete; auf Blistern und kleinen Packungen offen. -/
theorem amg_homoeopathische_kennzeichnung :
    p17aVerlangt .name .nein = .ja ∧ p17aVerlangt .inhaberAnschrift .nein = .ja ∧ p17aVerlangt .hersteller .nein = .ja ∧ p17aVerlangt .verabreichung .nein = .ja ∧
    p17aVerlangt .verfalldatum .nein = .ja ∧ p17aVerlangt .inhalt .nein = .ja ∧ p17aVerlangt .zulassungsnummer .nein = .ja ∧ p17aVerlangt .chargennummer .nein = .ja ∧
    p17aVerlangt .ohneAnwendungsgebiete .nein = .ja ∧ p17aVerlangt .arzthinweis .nein = .ja ∧
    p17aVerlangt .aufbewahrung .nein = .nein ∧ p17aVerlangt .aufbewahrung .ja = .ja ∧ p17aVerlangt .warnhinweis .offen = .offen ∧ p17aVerlangt .warnhinweis .ja = .ja ∧
    p17aVerlangt .kinderwarnhinweis .nein = .nein ∧ p17aVerlangt .kinderwarnhinweis .ja = .offen ∧
    p17aVerlangt .zusammensetzung .ja = .nein ∧ p17aVerlangt .darreichungUndInhalt .ja = .nein ∧ p17aVerlangt .hilfsstoffe .ja = .nein ∧ p17aVerlangt .beseitigung .ja = .nein ∧
    p17aVerlangt .anwendungsgebiete .ja = .nein ∧ p17aVerlangt .nameKurz .ja = .nein ∧ p17aVerlangt .inhaberKurz .ja = .nein ∧
    angabeNoetig .homoeopathisch .aussen .name true true false .nein = .ja ∧ angabeNoetig .homoeopathisch .primaer .arzthinweis true true false .nein = .ja ∧
    angabeNoetig .homoeopathisch .aussen .zusammensetzung true true false .nein = .nein ∧ angabeNoetig .homoeopathisch .blister .name true true false .nein = .offen ∧
    angabeNoetig .homoeopathisch .klein .arzthinweis true true false .nein = .offen ∧ angabeNoetig .homoeopathisch .klein .hilfsstoffe true true false .nein = .nein ∧
    angabeNoetig .homoeopathisch .phiole .name true true false .nein = .offen ∧ angabeNoetig .homoeopathisch .abschirmung .name true true false .nein = .offen := by
  decide

/-- Zusatzhinweise, Blister-Lesbarkeit, Ausnahmen. -/
theorem amg_zusatzhinweise_beispiele :
    zusatzhinweise ⟨true, true, true, true, true, true, true, true⟩ false =
      [.rezept, .nurApotheke, .apothekeOderGewerbe, .reaktionsfaehigkeit, .spendertier, .homoeopathisch, .chargenfreigabe, .dental] ∧
    zusatzhinweise ⟨false, false, false, false, false, false, false, false⟩ false = [] ∧
    zusatzhinweise ⟨true, false, false, false, false, false, false, false⟩ true = [] ∧
    traditionshinweis .traditionellPflanzlich = .ja ∧ traditionshinweis .zugelassen = .nein ∧
    ohneDarreichungsform .klein .nein = .ja ∧ ohneDarreichungsform .klein .ja = .nein ∧ ohneDarreichungsform .klein .offen = .offen ∧ ohneDarreichungsform .primaer .nein = .nein ∧
    blisterZulaessig true true = .offen ∧ blisterZulaessig true false = .nein ∧ blisterZulaessig false true = .nein ∧
    erlassbar17a .hersteller true = .offen ∧ erlassbar17a .ohneAnwendungsgebiete true = .offen ∧ erlassbar17a .arzthinweis true = .offen ∧
    erlassbar17a .andere true = .nein ∧ erlassbar17a .hersteller false = .nein ∧
    absehenKennzeichnung true .ja .nein = .offen ∧ absehenKennzeichnung true .nein .nein = .nein ∧
    kennzeichnungEntscheidungBis AVG.Fristen.kalender2026 ⟨2026, 12, 2⟩ = AVG.Fristen.tagNr 2027 1 18 := by
  decide

/-- **Anwendungsgebiete:** Nur auf rezeptfreien Packungen Pflicht (Z 14), auf allen Teilen, die Abs 1 folgen. -/
theorem amg_anwendungsgebiete_nur_rezeptfrei :
    angabeNoetig .zugelassen .aussen .anwendungsgebiete true true false .nein = .nein ∧ angabeNoetig .zugelassen .aussen .anwendungsgebiete false true false .nein = .ja ∧
    angabeNoetig .zugelassen .primaer .anwendungsgebiete true true false .nein = .nein ∧ angabeNoetig .zugelassen .primaer .anwendungsgebiete false true false .nein = .ja ∧
    angabeNoetig .zugelassen .klein .anwendungsgebiete true false false .nein = .nein ∧ angabeNoetig .zugelassen .klein .anwendungsgebiete false false false .nein = .ja ∧
    angabeNoetig .zugelassen .abschirmung .anwendungsgebiete true true true .nein = .nein ∧ angabeNoetig .zugelassen .abschirmung .anwendungsgebiete false true true .nein = .ja := by
  decide

end AustrianLawLean.AMG.Kennzeichnung
