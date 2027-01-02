import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Jagdgesetz 2004: Jagdleiter, Jagderlaubnis, Pirschführung und Jagdhunde (§§ 11a, 12, 12a, 47)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 2. Jänner 2027, Gesetzesnummer 10000088. Dokumentnummern: § 11a
`LTI40047296` (seit 1. April 2022), § 12 `LTI40047298` (seit 1. April 2022), § 12a `LTI40039529` (seit 31. März 2017), § 47
`LTI40037583` (seit 1. Oktober 2015).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 11a Abs 2:** „Jagdleiter dürfen nur Personen sein, die a) im Besitz einer gültigen Tiroler Jagdkarte sind, b) volljährig und
  im Hinblick auf die Ausübung der Jagd entscheidungsfähig sind, c) in einem solchen räumlichen Naheverhältnis zum Jagdgebiet
  stehen, dass sie dieses innerhalb angemessener Zeit erreichen können und d) die für die Ausübung der Jagdleitung erforderliche
  Verlässlichkeit besitzen.“
* **§ 11a Abs 3:** „Als nicht verlässlich gelten insbesondere Personen, a) die sich in den letzten drei Jahren rechtskräftig wegen
  einer schwerwiegenden Übertretung oder wiederholter Übertretungen jagdrechtlicher Vorschriften bestraft wurden oder b) denen
  gegenüber in den letzten drei Jahren eine Auflösung des Jagdpachtvertrages nach § 20 rechtskräftig ausgesprochen wurde.“
* **§ 11a Abs 4:** „Eine Person darf gleichzeitig höchstens zwei Jagdleitungen innehaben. […] Die Genehmigung ist zu erteilen,
  wenn der Jagdleiter insbesondere unter Bedachtnahme auf Abs. 2 lit. b seinen Aufgaben voraussichtlich nachkommen kann.“
* **§ 11a Abs 5:** „[…] ist der Bezirksverwaltungsbehörde binnen einer Woche schriftlich anzuzeigen. […] Erfolgt bis zum Ablauf
  von vier Wochen nach dem Einlangen der vollständigen Unterlagen bei der Bezirksverwaltungsbehörde keine Versagung, so gilt die
  Übertragung der Ausübung des Jagdrechtes bzw. die Bestellung des Jagdleiters als bestätigt.“
* **§ 12 Abs 2:** „Die Jagderlaubnis darf nur Inhabern einer gültigen Tiroler Jagdkarte erteilt und nur für jagdbare Tiere
  ausgestellt werden, die vom Jagdausübungsberechtigten nach den jagdrechtlichen Vorschriften selbst bejagt werden dürfen.“
* **§ 12 Abs 3:** „Der Berechtigte hat den Jagderlaubnisschein bis zum Ablauf des der Jagderlaubnis folgenden Jagdjahres
  aufzubewahren und ihn auf Verlangen der Bezirksverwaltungsbehörde vorzulegen.“
* **§ 12a Abs 1:** „Einer Person, die die Jagd auf Schalenwild, Murmeltiere oder Hühnervögel aufgrund einer für das jeweilige
  Jagdgebiet gültigen Jagdgastkarte ausübt, hat der Jagdausübungsberechtigte bei der Ausgabe der Jagdgastkarte die Begleitung
  durch einen Pirschführer vorzuschreiben.“
* **§ 47 Abs 1:** „Für Jagdgebiete von mehr als 1.000 Hektar sowie für Jagdgebiete, für die nach § 31 ein Berufsjäger zu
  bestellen ist, ist ein geprüfter Schweißhund oder ein auf Schweißfährte geprüfter Gebrauchshund zu halten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Das Jagdjahr läuft vom 1. April bis 31. März
(§ 2 Abs 9 des Gesetzes).

Dazu § 21 Abs 2 (`LTI40028241`): „Im Fall einer Beschränkung nach Abs. 1 darf auch eine Jagderlaubnis nur an zur Anbotstellung berechtigte Personen erteilt werden, unbeschadet einer an Jagdschutzorgane erteilten Jagderlaubnis.“

## Geltungsbeginn

Die Funktionen mit einem Tag und `Option`-Ergebnis geben `none` vor dem Beginn der modellierten Fassung; `verlaesslich`,
`versagungZulaessig`, `widerrufPflicht` und `pirschfuehrerZulaessig` prüfen keinen Geltungsbeginn. Frühere Fassungen: § 11a in der Fassung vom 1. Jänner 2020 (`LTI40043384`) verlangte zusätzlich die ‚geistige und körperliche Eignung‘
und ein ärztliches Gutachten zur Anzeige; § 12 in der Fassung vom 1. Jänner 2019 (`LTI40042041`) kannte weder die Beschränkung
auf Wildarten oder Wildstücke noch die gemeinsame Jagderlaubnis. § 12a in der Fassung vom
1. Oktober 2015 (`LTI40037540`) unterscheidet sich nur durch einen Schreibfehler; § 47 (`LTI40028270`) hatte bis 30. September
2015 nur den heutigen Abs 1.

## Rechtsprechung

* LVwG Tirol, RS LVwG-2015/23/2581-2 vom 6. November 2015 (`ECLI:AT:LVWGTI:2015:LVwG.2015.23.2581.2`): Die unbeschränkte
  Bestellung eines Jagdleiters für natürliche Personen als Pächter gibt es erst seit 1. Oktober 2015 und nur unter den
  Voraussetzungen des § 11a; ohne Bestellung ist ein Bescheid an den Jagdleiter an den falschen Adressaten gerichtet.
* LVwG Tirol, RS LVwG-2017/34/2377-24 vom 30. November 2017 (`ECLI:AT:LVWGTI:2017:LVwG.2017.34.2377.24`): Wird ein
  Jagdgebiet in Teilen verpachtet, hat ein ‚Jagdleiter‘ eines Teils nicht die Rechte für das ganze Gebiet.
* Abgefragt am 2. Jänner 2027: Verwaltungsgerichtshof zu `JagdG Tir 2004` §§ 11a, 12, 12a und 47 ohne Rechtssatz;
  Landesverwaltungsgericht zu § 11a acht Treffer, zu § 12 einer (Strafsache nach § 12 Abs 3), zu §§ 12a und 47 keiner.

## Befunde

* **Ein Verlässlichkeitsmangel endet nicht mit einer Wertung (`bestraft_im_fenster_nein`):** Eine schwerwiegende oder wiederholte
  rechtskräftige Bestrafung oder eine rechtskräftige Auflösung des Pachtvertrags in den letzten drei Jahren heißt, dass die Person
  nicht als verlässlich gilt, auch wenn man sie sonst dafür hielte. Ob die Bestätigung deshalb versagt werden darf, hängt noch an der
  Verhältnismäßigkeit (§ 11a Abs 5 Satz 4). „insbesondere“ heißt: Auch ohne diese Fälle kann die Verlässlichkeit
  fehlen (Wertung `sonst`).
* **Genau am dritten Jahrestag ist das Fenster offen (`jahrestag_offen`):** Der Text zählt nicht vor, ob der Jahrestag der
  Rechtskraft noch ‚in den letzten drei Jahren‘ liegt; das Modell gibt dort `offen` (Lesart).
* **Die Bestätigung kommt von selbst (`bestaetigt_ohne_versagung`):** Ohne Versagung gilt die Übertragung nach vier Wochen ab dem
  Einlangen der vollständigen Unterlagen als bestätigt. Stehen sie als unvollständig fest, ist es `nein`; ist das offen, bleibt es
  `offen`, soweit nicht schon der Fristlauf `nein` ergibt.

## Nicht modelliert

* Die Unterfertigung der gemeinsamen Jagderlaubnis (§ 12 Abs 4 letzter Satz).
* § 11a Abs 1 (Rechte und Pflichten des Jagdleiters), die Versagungsgründe als Bescheid, die Zustellung; ob eine Übertretung
  ‚schwerwiegend‘ ist und ob mehrere ‚wiederholt‘ sind (Eingabe), die Verhältnismäßigkeit nach Abs 6 Schlussteil als Wertung.
* § 11a Abs 6 lit a: ‚trotz Aufforderung durch die Behörde unter Hinweis auf den Widerruf nicht verlängert‘ ist eine Eingabe.
* Die Jagdbarkeit (Anlage und Verordnungen), die Beschränkung nach § 11 Abs 8 (`TirJagdG.Pacht`), die Pflichten des
  Pirschführers aus § 12a Abs 2 und 3, die Strafbestimmungen (§ 70 Abs 1 Z 6 und 8, Abs 2 Z 6 bis 8).
* Die Erste Durchführungsverordnung (Gesetzesnummer 20000620) regelt Jagdkarte, Prüfungen und Abzeichen; für die §§ 11a bis 12a
  und 47 ist sie nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11a, 12, 12a, 47 Tiroler Jagdgesetz 2004: Jagdleiter (Karte, Volljährigkeit, Nähe, Verlässlichkeit mit Dreijahresfenster, höchstens zwei Leitungen, Anzeige in einer Woche, Bestätigung nach vier Wochen), Jagderlaubnis, Pirschführung, Schweißhund ab mehr als 1000 ha | `bestraft_im_fenster_nein`, `bestaetigt_ohne_versagung`, `gast_braucht_pirschfuehrer`, `hund_grenze`

namespace AustrianLawLean.TirJagdG.Leitung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassung der §§ 11a und 12.

    @nicht-modelliert 10000088/p11a/abs1: Rechte und Pflichten des Jagdleiters verweisen auf alle jagdrechtlichen Vorschriften, hier nicht modelliert.
    @nicht-modelliert 10000088/p12a/abs2: Informationspflicht, Mitverantwortung und Nachsuche des Pirschführers, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p12a/abs3: Mitführen und Vorweisen der schriftlichen Beauftragung, in diesem Paket nicht modelliert. -/
def giltAb : Datum := ⟨2022, 4, 1⟩

/-! ## Verlässlichkeit (§ 11a Abs 3) -/

/-- Liegt `heute` in den drei Jahren nach der Rechtskraft am Tag `rk`? Vor dem Jahrestag `ja`, am Jahrestag `offen`
    (**Lesart**), danach und bei einer erst künftigen Rechtskraft `nein`. -/
def imDreiJahresFenster (rk heute : Datum) : Wertung :=
  if Datum.lt heute rk then .nein
  else if Datum.lt heute (rk.plusJahre 3) then .ja
  else if heute = rk.plusJahre 3 then .offen
  else .nein

/-- Ist ein Regelfall der lit a oder b erfüllt? `none` als Datum: kein solcher Ausspruch. -/
def regelfall (ausspruch : Option Datum) (heute : Datum) : Wertung :=
  match ausspruch with
  | none => .nein
  | some rk => imDreiJahresFenster rk heute

/-- @key 10000088/p11a/abs3 Besitzt die Person die erforderliche Verlässlichkeit? `bestraft`: Rechtskraft der letzten
    Bestrafung wegen einer schwerwiegenden oder wiederholter jagdrechtlicher Übertretungen; `aufgeloest`: Rechtskraft einer
    Auflösung des Jagdpachtvertrages nach § 20 ihr gegenüber; `sonst`: Wertung über alle übrigen Umstände („insbesondere“).
    Ein Regelfall schließt aus, auch bei günstiger Wertung. -/
def verlaesslich (bestraft aufgeloest : Option Datum) (sonst : Wertung) (heute : Datum) : Wertung :=
  ((regelfall bestraft heute).oder (regelfall aufgeloest heute)).nicht.und sonst

/-! ## Voraussetzungen (§ 11a Abs 2 und 4) -/

/-- Angaben zu einer Person, die Jagdleiter werden soll. Alle Felder sind Pflicht. -/
structure Anwaerter where
  /-- lit a: gültige Tiroler Jagdkarte. -/
  jagdkarte : Bool
  /-- lit b: volljährig. -/
  volljaehrig : Bool
  /-- lit b: im Hinblick auf die Ausübung der Jagd entscheidungsfähig. -/
  entscheidungsfaehig : Wertung
  /-- lit c: erreicht das Jagdgebiet innerhalb angemessener Zeit. -/
  nahe : Wertung
  /-- lit d: Verlässlichkeit, etwa aus `verlaesslich`. -/
  verlaesslich : Wertung

/-- @key 10000088/p11a/abs2 Erfüllt die Person die Voraussetzungen der lit a bis d? `none` vor dem 1. April 2022. -/
def voraussetzungen (am : Datum) (a : Anwaerter) : Option Wertung :=
  if Datum.lt am giltAb then none
  else some <| (ofBool a.jagdkarte).und <| (ofBool a.volljaehrig).und <| a.entscheidungsfaehig.und <|
    a.nahe.und a.verlaesslich

/-- Ergebnis der Frage nach einer weiteren Jagdleitung. -/
inductive Zahl where
  /-- Im Rahmen der höchstens zwei Leitungen. -/
  | ohneGenehmigung
  /-- Weitere Leitung nur mit Genehmigung; die Behörde hat sie zu erteilen. -/
  | genehmigungZuErteilen
  /-- Weitere Leitung nur mit Genehmigung; ob sie zu erteilen ist, ist offen. -/
  | genehmigungOffen
  /-- Weitere Leitung nur mit Genehmigung; die Voraussetzung fehlt. -/
  | genehmigungNichtZuErteilen
  deriving DecidableEq, Repr

/-- @key 10000088/p11a/abs4 Darf eine Person, die schon `innehat` Jagdleitungen hat, eine weitere übernehmen?
    `kannNachkommen`: ob sie den Aufgaben voraussichtlich nachkommen kann. `none` vor dem 1. April 2022. -/
def weitereLeitung (am : Datum) (innehat : Nat) (kannNachkommen : Wertung) : Option Zahl :=
  if Datum.lt am giltAb then none
  else if innehat < 2 then some .ohneGenehmigung
  else some <| match kannNachkommen with
    | .ja => .genehmigungZuErteilen
    | .offen => .genehmigungOffen
    | .nein => .genehmigungNichtZuErteilen

/-! ## Anzeige und Bestätigung (§ 11a Abs 5) -/

/-- @key 10000088/p11a/abs5/satz1 Ist die Anzeige der Übertragung oder Bestellung vom Tag `bestellt` am Tag `angezeigt`
    noch binnen einer Woche erfolgt? Ein Ende an einem freien Tag rückt je nach Regel (`offen`). `none` vor dem 1. April
    2022 oder bei einer Anzeige vor der Bestellung. -/
def anzeigeRechtzeitig (bestellt angezeigt : Datum) : Option Wertung :=
  if Datum.lt bestellt giltAb || Datum.lt angezeigt bestellt then none
  else some <| rechtzeitigAvgOderArt5 (bestellt.plusTage 7) angezeigt

/-- @key 10000088/p11a/abs5/satz3
    @key 10000088/p11a/abs5/satz4 Darf die Behörde die Bestätigung versagen? Nur wenn eine Voraussetzung nach Abs 2 oder 4
    nicht gegeben ist (`fehlt`). Fehlt allein die Verlässlichkeit (`nurVerlaesslichkeit`), ist die Versagung unzulässig,
    wenn sie außer Verhältnis stünde (`unverhaeltnismaessig`). -/
def versagungZulaessig (fehlt : Wertung) (nurVerlaesslichkeit : Bool) (unverhaeltnismaessig : Wertung) : Wertung :=
  if nurVerlaesslichkeit then fehlt.und unverhaeltnismaessig.nicht else fehlt

/-- @key 10000088/p11a/abs5/satz2
    @key 10000088/p11a/abs5/satz5 Gilt die Übertragung oder Bestellung am Tag `heute` als bestätigt, ohne dass die Behörde
    etwas getan hat? `unterlagen`: Tag des Einlangens der vollständigen Unterlagen; `versagtAm`: Tag einer Versagung.
    Eine Versagung innerhalb von vier Wochen (Tag 28) schließt die Fiktion aus; am Ende an einem freien Tag ist offen, ob die
    Frist der Behörde rückt. Stehen sie als unvollständig fest, ist es `nein`; ist das offen, bleibt es `offen`, soweit nicht schon der
    Fristlauf `nein` ergibt. `none` vor dem 1. April
    2022. -/
def alsBestaetigt (unterlagen heute : Datum) (versagtAm : Option Datum) (vollstaendig : Wertung) : Option Wertung :=
  if Datum.lt unterlagen giltAb then none
  else
    let ende := unterlagen.plusTage 28
    some <| match vollstaendig with
      | .nein => .nein
      | v =>
        let versagt : Wertung := match versagtAm with
          | none => .nein
          | some t => rechtzeitigMitOderOhneVerschiebung ende t
        let abgelaufen : Wertung := (rechtzeitigMitOderOhneVerschiebung ende heute).nicht
        v.und (abgelaufen.und versagt.nicht)

/-! ## Widerruf (§ 11a Abs 6) -/

/-- @key 10000088/p11a/abs6 Hat die Behörde die Bestätigung zu widerrufen? lit a: Karte für ungültig erklärt oder trotz
    Aufforderung nicht verlängert (`karteWeg`); lit b: ein Umstand, der die Bestätigung ausgeschlossen hätte
    (`umstand`, mit der Verhältnismäßigkeit nach dem Schlussteil, der nur lit b betrifft); lit c: Widerruf der Übertragung
    oder Bestellung oder Zurücklegung (`beendet`). -/
def widerrufPflicht (karteWeg beendet : Bool) (umstand unverhaeltnismaessig : Wertung) : Wertung :=
  (ofBool (karteWeg || beendet)).oder (umstand.und unverhaeltnismaessig.nicht)

/-! ## Jagderlaubnis (§ 12) -/

/-- Wer eine Jagderlaubnis erteilt. -/
inductive Erteiler where
  /-- Der Jagdausübungsberechtigte selbst. -/
  | berechtigter
  /-- Ein Jagdleiter, dem die Befugnis schriftlich eingeräumt wurde (`eingeraeumt`). -/
  | jagdleiter (eingeraeumt : Bool)
  /-- Jemand anderes. -/
  | anderer
  deriving DecidableEq, Repr

/-- Eine Jagderlaubnis. Alle Felder sind Pflicht. -/
structure Erlaubnis where
  /-- Wer sie erteilt. -/
  erteiler : Erteiler
  /-- Schriftlich erteilt. -/
  schriftlich : Bool
  /-- Angabe, ob Hegeabschüsse (§ 39 Abs 1) umfasst sind. -/
  hegeabschussAngabe : Bool
  /-- Inhaber einer gültigen Tiroler Jagdkarte. -/
  karte : Bool
  /-- Nur für jagdbare Tiere, die der Jagdausübungsberechtigte selbst bejagen darf. -/
  nurEigeneJagdbare : Wertung
  /-- Beschränkungen nach § 11 Abs 8 eingehalten. -/
  zahlEingehalten : Wertung
  /-- Der Kreis der Anbotsteller ist nach § 21 Abs 1 beschränkt (Genossenschaftsjagd). -/
  anbotBeschraenkt : Bool
  /-- Der Empfänger ist zur Anbotstellung berechtigt oder Jagdschutzorgan (§ 21 Abs 2). -/
  anbotberechtigtOderSchutzorgan : Bool

/-- @key 10000088/p12/abs1
    @key 10000088/p12/abs2
    @key 10000088/p12/abs4
    @nicht-modelliert 10000088/p21/abs1: Verpachtung durch Versteigerung und Beschränkung der Anbotsteller; hier nur Eingabe `anbotBeschraenkt`.
    @key 10000088/p21/abs2 Ist diese Erlaubnis zulässig? Bei beschränktem Anbotstellerkreis darf sie nur an Anbotberechtigte gehen,
    außer an Jagdschutzorgane (§ 21 Abs 2). Fehlt die Angabe zu den Hegeabschüssen, ist es `offen` (der Text
    nennt keine Rechtsfolge). `none` vor dem 1. April 2022. -/
def erlaubnisZulaessig (am : Datum) (e : Erlaubnis) : Option Wertung :=
  if Datum.lt am giltAb then none
  else some <|
    let befugt := match e.erteiler with
      | .berechtigter => true
      | .jagdleiter b => b
      | .anderer => false
    (ofBool (befugt && e.schriftlich && e.karte && (!e.anbotBeschraenkt || e.anbotberechtigtOderSchutzorgan))).und <|
      (if e.hegeabschussAngabe then Wertung.ja else Wertung.offen).und (e.nurEigeneJagdbare.und e.zahlEingehalten)

/-- Angaben, die ein Jagderlaubnisschein jedenfalls enthalten muss (§ 12 Abs 3). -/
inductive Angabe where
  /-- Vor- und Familienname. -/
  | name
  /-- Jagdkartennummer des Berechtigten. -/
  | kartennummer
  /-- Das betreffende Jagdgebiet. -/
  | jagdgebiet
  /-- Die Gültigkeitsdauer. -/
  | gueltigkeit
  /-- Das Wild, das erlegt werden darf. -/
  | wild
  deriving DecidableEq, Repr

/-- Alle Pflichtangaben. -/
def pflichtangaben : List Angabe := [.name, .kartennummer, .jagdgebiet, .gueltigkeit, .wild]

/-- Die fehlenden Pflichtangaben eines Scheins. -/
def fehlendeAngaben (enthalten : List Angabe) : List Angabe :=
  pflichtangaben.filter (fun a => !enthalten.contains a)

/-- Das Ende des Jagdjahres (31. März), in dem `d` liegt. -/
def endeJagdjahr (d : Datum) : Datum :=
  if d.monat < 4 then ⟨d.jahr, 3, 31⟩ else ⟨d.jahr + 1, 3, 31⟩

/-- @key 10000088/p12/abs3 Muss der Jagderlaubnisschein am Tag `heute` noch aufbewahrt werden? Bis zum Ablauf des der
    Jagderlaubnis folgenden Jagdjahres. `gueltig`: ein Tag des Jagdjahres, für das die Erlaubnis gilt. Ob vom Jagdjahr der
    Erteilung oder der Geltung zu zählen ist, sagt der Text nicht: dazwischen `offen`. `none` vor dem 1. April 2022 oder wenn
    die Geltung vor dem Jagdjahr der Erteilung liegt. Vorlage- und Mitführpflicht sind Pflichten, nicht gerechnet. -/
def aufbewahren (erteilt gueltig heute : Datum) : Option Wertung :=
  if Datum.lt erteilt giltAb || Datum.lt (endeJagdjahr gueltig) (endeJagdjahr erteilt) then none
  else
    let a := endeJagdjahr erteilt
    let b := endeJagdjahr gueltig
    some <|
      if Datum.le heute ⟨a.jahr + 1, 3, 31⟩ then .ja
      else if Datum.le heute ⟨b.jahr + 1, 3, 31⟩ then .offen
      else .nein

/-! ## Pirschführung (§ 12a) -/

/-- Wild, auf das gejagt wird. -/
inductive Wildart where
  /-- Schalenwild. -/
  | schalenwild
  /-- Murmeltiere. -/
  | murmeltier
  /-- Hühnervögel. -/
  | huehnervogel
  /-- Anderes Wild. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ergebnis, ob ein Pirschführer dabei sein muss. -/
inductive Fuehrung where
  /-- Kraft Gesetzes vorzuschreiben (Jagdgastkarte). -/
  | gesetzlich
  /-- Vom Jagdausübungsberechtigten vorgeschrieben. -/
  | vorgeschrieben
  /-- Der Text verlangt sie nicht. -/
  | nichtVerlangt
  deriving DecidableEq, Repr

/-- @key 10000088/p12a/abs1 Muss die Person in Begleitung eines Pirschführers jagen? `gastkarte`: sie jagt aufgrund einer für das
    Gebiet gültigen Jagdgastkarte; `vorgeschrieben`: der Berechtigte (oder ein dazu befugter Jagdleiter) hat sie
    vorgeschrieben. `none` vor dem 31. März 2017. -/
def pirschfuehrung (am : Datum) (gastkarte vorgeschrieben : Bool) (w : Wildart) : Option Fuehrung :=
  if Datum.lt am ⟨2017, 3, 31⟩ then none
  else if gastkarte && w != .anderes then some .gesetzlich
  else if vorgeschrieben then some .vorgeschrieben
  else some .nichtVerlangt

/-- @key 10000088/p12a/abs1/satz1 Darf diese Person Pirschführer sein? Der Berechtigte selbst oder der dazu befugte
    Jagdleiter (`selbst`), sonst ortskundig, schriftlich beauftragt und mit gültiger Tiroler Jagdkarte. -/
def pirschfuehrerZulaessig (selbst ortskundig schriftlich karte : Bool) : Bool :=
  selbst || (ortskundig && schriftlich && karte)

/-! ## Schweißhund (§ 47) -/

/-- @key 10000088/p47/abs1
    @key 10000088/p47/abs2 Muss für das Jagdgebiet ein geprüfter Schweißhund oder ein auf Schweißfährte geprüfter
    Gebrauchshund gehalten werden? `hektar`: Größe, `berufsjaeger`: nach § 31 ist ein Berufsjäger zu bestellen,
    `station`: im Bezirk (für Innsbruck-Land und Innsbruck-Stadt: in einem der beiden) besteht eine Nachsuchestation.
    Genau 1000 ha sind nicht „mehr als“. `none` vor dem 1. Oktober 2015. -/
def hundPflicht (am : Datum) (hektar : Nat) (berufsjaeger station : Bool) : Option Bool :=
  if Datum.lt am ⟨2015, 10, 1⟩ then none
  else some (berufsjaeger || (1000 < hektar && !station))

/-- @key 10000088/p47/abs3 Gilt eine Person, die für eine Nachsuchestation im Auftrag des Schützen nachsucht, als
    Berechtigte im Sinn des § 12? `none` vor dem 1. Oktober 2015. -/
def nachsucheAlsBerechtigt (am : Datum) (fuerStation imAuftrag : Bool) : Option Bool :=
  if Datum.lt am ⟨2015, 10, 1⟩ then none else some (fuerStation && imAuftrag)

/-! ## Sätze -/

/-- **Regelfall schlägt Wertung:** Ist die Rechtskraft einer schweren Bestrafung im Dreijahresfenster, fehlt die
    Verlässlichkeit, gleich wie die übrige Wertung ausfällt. -/
theorem bestraft_im_fenster_nein (rk heute : Datum) (a : Option Datum) (s : Wertung)
    (h : imDreiJahresFenster rk heute = .ja) : verlaesslich (some rk) a s heute = .nein := by
  unfold verlaesslich regelfall
  simp only [h]
  cases a with
  | none => cases s <;> rfl
  | some b => cases h2 : imDreiJahresFenster b heute <;> cases s <;> simp [Wertung.oder, Wertung.nicht, Wertung.und]

example : verlaesslich (some ⟨2026, 1, 1⟩) none .ja ⟨2027, 1, 2⟩ = .nein :=
  bestraft_im_fenster_nein _ _ _ _ (by decide)

example : verlaesslich (some ⟨2025, 5, 10⟩) none .ja ⟨2027, 1, 2⟩ = .nein := by decide +kernel

/-- Dasselbe für die rechtskräftige Auflösung des Pachtvertrags im Dreijahresfenster. -/
theorem aufloesung_im_fenster_nein (rk : Option Datum) (auf heute : Datum) (s : Wertung)
    (h : imDreiJahresFenster auf heute = .ja) : verlaesslich rk (some auf) s heute = .nein := by
  unfold verlaesslich
  have ha : regelfall (some auf) heute = .ja := h
  rw [ha]
  cases regelfall rk heute <;> cases s <;> rfl

example : verlaesslich none (some ⟨2026, 1, 1⟩) .ja ⟨2027, 1, 2⟩ = .nein :=
  aufloesung_im_fenster_nein _ _ _ _ (by decide)

example : verlaesslich none (some ⟨2025, 5, 10⟩) .ja ⟨2027, 1, 2⟩ = .nein := by decide +kernel

/-- **Genau am dritten Jahrestag offen**, davor aus, danach nicht mehr. -/
theorem jahrestag_offen :
    verlaesslich (some ⟨2024, 1, 2⟩) none .ja ⟨2027, 1, 2⟩ = .offen ∧
      verlaesslich (some ⟨2024, 1, 3⟩) none .ja ⟨2027, 1, 2⟩ = .nein ∧
      verlaesslich (some ⟨2024, 1, 1⟩) none .ja ⟨2027, 1, 2⟩ = .ja ∧
      verlaesslich none (some ⟨2024, 1, 2⟩) .ja ⟨2027, 1, 2⟩ = .offen ∧
      verlaesslich none (some ⟨2026, 1, 2⟩) .ja ⟨2027, 1, 2⟩ = .nein := by
  decide +kernel

/-- Ausgewiesen (entfaltet `verlaesslich`). **„insbesondere“:** Ohne Regelfall entscheidet die übrige Wertung. -/
theorem ohne_regelfall (s : Wertung) (heute : Datum) : verlaesslich none none s heute = s := by
  cases s <;> rfl

example : verlaesslich none none .offen ⟨2027, 1, 2⟩ = .offen := ohne_regelfall _ _

/-- Musterfall für die Beispiele: eine Person, die alle Voraussetzungen erfüllt. -/
def musterAnwaerter : Anwaerter := ⟨true, true, .ja, .ja, .ja⟩

/-- **Ohne gültige Karte, unvolljährig oder unverlässlich geht es nicht:** jeder Mangel allein genügt. -/
theorem tirjagdg_voraussetzungen_beispiele :
    voraussetzungen ⟨2027, 1, 2⟩ musterAnwaerter = some .ja ∧
      voraussetzungen ⟨2027, 1, 2⟩ { musterAnwaerter with jagdkarte := false } = some .nein ∧
      voraussetzungen ⟨2027, 1, 2⟩ { musterAnwaerter with volljaehrig := false } = some .nein ∧
      voraussetzungen ⟨2027, 1, 2⟩ { musterAnwaerter with entscheidungsfaehig := .nein } = some .nein ∧
      voraussetzungen ⟨2027, 1, 2⟩ { musterAnwaerter with nahe := .offen } = some .offen ∧
      voraussetzungen ⟨2027, 1, 2⟩ { musterAnwaerter with nahe := .nein } = some .nein ∧
      voraussetzungen ⟨2027, 1, 2⟩ { musterAnwaerter with verlaesslich := .nein, nahe := .offen } = some .nein ∧
      voraussetzungen ⟨2022, 3, 31⟩ musterAnwaerter = none ∧
      voraussetzungen ⟨2022, 4, 1⟩ musterAnwaerter = some .ja := by
  decide +kernel

/-- **Höchstens zwei:** Die zweite Leitung braucht keine Genehmigung, die dritte schon. -/
theorem zwei_grenze :
    weitereLeitung ⟨2027, 1, 2⟩ 1 .nein = some .ohneGenehmigung ∧
      weitereLeitung ⟨2027, 1, 2⟩ 2 .ja = some .genehmigungZuErteilen ∧
      weitereLeitung ⟨2027, 1, 2⟩ 2 .offen = some .genehmigungOffen ∧
      weitereLeitung ⟨2027, 1, 2⟩ 3 .nein = some .genehmigungNichtZuErteilen ∧
      weitereLeitung ⟨2021, 1, 2⟩ 0 .ja = none := by
  decide +kernel

/-- **Eine Woche:** am siebten Tag rechtzeitig, danach nicht; Beispiel von Montag, dem 4. Jänner 2027. -/
theorem tirjagdg_anzeige_grenze :
    anzeigeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = some .ja ∧
      anzeigeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = some .nein ∧
      anzeigeRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = none ∧
      anzeigeRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 11⟩ = some .ja ∧
      anzeigeRechtzeitig ⟨2027, 12, 17⟩ ⟨2027, 12, 27⟩ = some .offen := by
  decide +kernel

/-- **Bestätigt ohne Zutun:** nach vier Wochen ab vollständigen Unterlagen und ohne Versagung. Einlangen am Montag, dem
    4. Jänner 2027: Am 1. Februar ist die Frist noch offen, am 2. Februar gilt die Bestätigung. -/
theorem bestaetigt_ohne_versagung :
    alsBestaetigt ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ none .ja = some .nein ∧
      alsBestaetigt ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ none .ja = some .ja ∧
      alsBestaetigt ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 2, 1⟩) .ja = some .nein ∧
      alsBestaetigt ⟨2027, 1, 4⟩ ⟨2027, 3, 2⟩ (some ⟨2027, 2, 2⟩) .ja = some .ja ∧
      alsBestaetigt ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ none .offen = some .offen ∧
      alsBestaetigt ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ none .nein = some .nein ∧
      alsBestaetigt ⟨2022, 3, 31⟩ ⟨2027, 2, 2⟩ none .ja = none := by
  decide +kernel

/-- **Versagung und Widerruf:** Die Unverhältnismäßigkeit hilft nur, wenn allein die Verlässlichkeit fehlt; beim Widerruf
    nur bei lit b. -/
theorem versagung_widerruf :
    versagungZulaessig .ja true .ja = .nein ∧ versagungZulaessig .ja false .ja = .ja ∧
      versagungZulaessig .ja true .nein = .ja ∧ widerrufPflicht true false .nein .ja = .ja ∧
      widerrufPflicht false true .nein .ja = .ja ∧ widerrufPflicht false false .ja .ja = .nein ∧
      widerrufPflicht false false .ja .nein = .ja ∧ widerrufPflicht false false .nein .nein = .nein := by
  decide

/-- Musterfall für die Beispiele: eine zulässige Erlaubnis. -/
def musterErlaubnis : Erlaubnis := ⟨.berechtigter, true, true, true, .ja, .ja, false, false⟩

/-- **Nur an Inhaber der Tiroler Karte, schriftlich:** ohne Karte, Schriftform oder Befugnis ist die Erlaubnis unzulässig. -/
theorem tirjagdg_erlaubnis_beispiele :
    erlaubnisZulaessig ⟨2027, 1, 2⟩ musterErlaubnis = some .ja ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with karte := false } = some .nein ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with schriftlich := false } = some .nein ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with hegeabschussAngabe := false } = some .offen ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with erteiler := .jagdleiter true } = some .ja ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with erteiler := .jagdleiter false } = some .nein ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with erteiler := .anderer } = some .nein ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with zahlEingehalten := .offen } = some .offen ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with anbotBeschraenkt := true } = some .nein ∧
      erlaubnisZulaessig ⟨2027, 1, 2⟩ { musterErlaubnis with anbotBeschraenkt := true, anbotberechtigtOderSchutzorgan := true } = some .ja ∧
      erlaubnisZulaessig ⟨2021, 1, 2⟩ musterErlaubnis = none := by
  decide +kernel

/-- **Fünf Pflichtangaben:** Fehlt die Kartennummer, wird genau sie gemeldet. -/
theorem schein_angaben :
    fehlendeAngaben pflichtangaben = [] ∧ fehlendeAngaben [.name, .jagdgebiet, .gueltigkeit, .wild] = [.kartennummer] ∧
      (fehlendeAngaben []).length = 5 := by
  decide

/-- **Aufbewahren bis zum 31. März nach dem folgenden Jagdjahr:** Eine im Mai 2026 für 2026/27 erteilte Erlaubnis bis
    31. März 2028. Eine im März 2027 für 2027/28 erteilte sicher bis dahin, ein Jahr länger ist offen. -/
theorem schein_aufbewahren :
    aufbewahren ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ ⟨2028, 3, 31⟩ = some .ja ∧
      aufbewahren ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ ⟨2028, 4, 1⟩ = some .nein ∧
      aufbewahren ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2028, 3, 31⟩ = some .ja ∧
      aufbewahren ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2028, 4, 1⟩ = some .offen ∧
      aufbewahren ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2029, 4, 1⟩ = some .nein ∧
      aufbewahren ⟨2027, 5, 1⟩ ⟨2026, 5, 1⟩ ⟨2028, 4, 1⟩ = none ∧
      aufbewahren ⟨2022, 3, 31⟩ ⟨2022, 4, 1⟩ ⟨2022, 4, 1⟩ = none := by
  decide +kernel

/-- **Gast auf Schalenwild, Murmeltier oder Hühnervogel:** am 2. Jänner 2027 mit Pirschführer, mit und ohne Vorschreibung. -/
theorem gast_braucht_pirschfuehrer (v : Bool) :
    pirschfuehrung ⟨2027, 1, 2⟩ true v .schalenwild = some .gesetzlich ∧
      pirschfuehrung ⟨2027, 1, 2⟩ true v .murmeltier = some .gesetzlich ∧
      pirschfuehrung ⟨2027, 1, 2⟩ true v .huehnervogel = some .gesetzlich := by
  cases v <;> decide +kernel

example : pirschfuehrung ⟨2027, 1, 2⟩ true false .murmeltier = some .gesetzlich :=
  (gast_braucht_pirschfuehrer false).2.1

/-- **Sonst nur auf Vorschreibung.** -/
theorem sonst_auf_vorschreibung :
    pirschfuehrung ⟨2027, 1, 2⟩ true false .anderes = some .nichtVerlangt ∧
      pirschfuehrung ⟨2027, 1, 2⟩ false true .schalenwild = some .vorgeschrieben ∧
      pirschfuehrung ⟨2027, 1, 2⟩ false false .schalenwild = some .nichtVerlangt ∧
      pirschfuehrung ⟨2017, 3, 30⟩ true true .schalenwild = none := by
  decide +kernel

example : pirschfuehrerZulaessig false true true true = true ∧ pirschfuehrerZulaessig false true true false = false ∧
    pirschfuehrerZulaessig false true false true = false ∧ pirschfuehrerZulaessig false false true true = false ∧
    pirschfuehrerZulaessig true false false false = true := by decide

/-- **Genau 1000 Hektar sind nicht genug**; die Nachsuchestation befreit nur, wenn kein Berufsjäger zu bestellen ist. -/
theorem hund_grenze :
    hundPflicht ⟨2027, 1, 2⟩ 1000 false false = some false ∧ hundPflicht ⟨2027, 1, 2⟩ 1001 false false = some true ∧
      hundPflicht ⟨2027, 1, 2⟩ 1001 false true = some false ∧ hundPflicht ⟨2027, 1, 2⟩ 1001 true true = some true ∧
      hundPflicht ⟨2027, 1, 2⟩ 500 true false = some true ∧ hundPflicht ⟨2015, 9, 30⟩ 2000 true false = none := by
  decide +kernel

example : nachsucheAlsBerechtigt ⟨2027, 1, 2⟩ true true = some true ∧
    nachsucheAlsBerechtigt ⟨2027, 1, 2⟩ true false = some false ∧
    nachsucheAlsBerechtigt ⟨2015, 9, 30⟩ true true = none := by decide +kernel

end AustrianLawLean.TirJagdG.Leitung
