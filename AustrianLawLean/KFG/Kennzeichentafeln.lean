import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.KFG.Fristenhemmung

/-!
# Kennzeichentafeln: Anbringung, Verlust, Hinterlegung (§§ 49 bis 54 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 49 (`NOR40277030`), § 50 (`NOR40030616`), § 51 (`NOR40089384`), § 52 (`NOR40180865`), § 53 (`NOR40227837`), § 54 (`NOR40227838`).

* **Verloren oder gestohlen:** unverzüglich anzeigen. Danach darf man eine Woche ab dem Verlust mit einer behelfsmäßigen Ersatztafel fahren, die der echten möglichst gleicht. Das Auto bekommt ein neues Kennzeichen.
* **Hinterlegen:** Schein und Tafeln kann man bis zu einem Jahr bei der Zulassungsstelle lassen. Wer sie nicht rechtzeitig abholt oder neu hinterlegt, verliert die Zulassung. Mit einer neuen Hinterlegung läuft wieder ein Jahr.
* **Fahrradträger:** Verdeckt er die hintere Tafel, muss sie auf den Träger, oder dort kommt eine eigene rote Tafel hin.
* **Folien und Abdeckungen,** die das Kennzeichen unlesbar machen können, sind verboten.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `KFG 1967 §49` bis `§52`, nur Rechtssätze): § 49 beim VwGH 46 Treffer, beim OGH 4; § 50 17 und 1; § 51 2 und 2; § 52 5 und 0. Die Rechtssätze des VwGH sind gelesen. Tragend:

* **VwGH 1875/69, 23. 11. 1970** (`ECLI:AT:VWGH:1970:1969001875.X01`): »Ein Zettel mit der Kennzeichennummer hinter der Windschutzscheibe kann nicht als behelfsmäßige Ersatztafel im Sinne dieser Bestimmung angesehen werden.«
* **VwGH 86/18/0167, 5. 9. 1986** (`ECLI:AT:VWGH:1986:1986180167.X01`): Die Ersatztafel gibt es nur nach einem Verlust, nicht, wenn die vorhandenen Tafeln bloß nicht montiert werden konnten.
* **VwGH 2013/11/0087, 17. 6. 2013** (`ECLI:AT:VWGH:2013:2013110087.X01`): Ein Jahr nach der Hinterlegung erlischt die Zulassung von selbst, ohne Bescheid.
* **VwGH 0543/78, 20. 2. 1980** (`ECLI:AT:VWGH:1980:1978000543.X01`): Eine Plastikfolie, durch die das Kennzeichen bei Spiegelung oder Beschlagen unlesbar werden kann, ist »im Sinne des § 50 Abs 1 KFG verboten«. Alterung oder Schmutz allein fallen nicht darunter (`X02`).
* **VwGH 1049/78, 27. 2. 1980** (`ECLI:AT:VWGH:1980:1978001049.X01`): Das Verbot trifft alle Vorrichtungen, »die geeignet sind, das Kennzeichen eines Fahrzeuges ganz oder teilweise zu verdecken oder unlesbar zu machen«.
* **VwGH 3065/78, 9. 10. 1979** (`ECLI:AT:VWGH:1979:1978003065.X03`): Auch ein Radargerät muss das Kennzeichen lesen können.
* **VwGH 89/02/0010, 24. 5. 1989** (`ECLI:AT:VWGH:1989:1989020010.X02`): Eine Motorradtafel im Winkel von 50 bis 55 Grad ist falsch montiert.
* **VwGH 97/02/0405, 19. 12. 1997** (`ECLI:AT:VWGH:1997:1997020405.X01` und `X03`): Eine an den Enden abgebogene Tafel verstößt gegen § 49 Abs 6. Dafür haftet neben dem Lenker auch der Zulassungsbesitzer.
* **VwGH 0049/73, 5. 7. 1973** (`ECLI:AT:VWGH:1973:1973000049.X02`): Mit Draht ist die Tafel nur »behelfsmäßig« befestigt. Die Regeln gelten auch für geparkte Fahrzeuge (`X01`).
* **OGH 4 Ob 131/91, 10. 3. 1992** (RS0065933): Ein Halter, aus dem man die Tafel ohne Werkzeug jederzeit leicht herausnehmen kann, ist keine »dauernden festen Verbindung«.

## Zweifel

* **Eine Woche „vom Tage des Verlustes an“:** Ob der Tag des Verlustes mitzählt, ist nicht entschieden. Am siebenten Tag danach ist das Ergebnis `offen`. Die Woche läuft ab dem Verlust, nicht ab der Anzeige, und verlängert sich nicht am Wochenende.
* **Ein Jahr Hinterlegung:** Endet es an einem Samstag, Sonntag oder Feiertag, wird bis zum nächsten Werktag verlängert. Am 24. Dezember und am Karfreitag ist das `offen`.
* **Gestohlenes Kennzeichen wieder vergeben (§ 51 Abs 4):** Ist die Fahndung vor Ablauf eines Jahres beendet, ist `offen`, ob es trotzdem ein Jahr gesperrt bleibt.
* **Verdeckter Rand:** Erlaubt sind „zirka 10 cm²“ und nur durch einen serienmäßigen Halter. Ab dem Doppelten sagt das Modell `nein`, dazwischen `offen`. Diese Grenze steht nicht im Gesetz.
* **Versicherung bei der Abholung (§ 52 Abs 2):** Satz 1 erlaubt die Ausfolgung, wenn „kein Widerruf“ vorliegt; Satz 2 verlangt „in diesem Fall“ eine neue Versicherungsbestätigung. Wörtlich ergäbe das keinen Sinn. Das Modell liest: Nur nach einem Widerruf braucht man eine neue. Die Regierungsvorlage (1054 der Beilagen, XXV. GP, zu Z 43) stützt das: »Durch die künftige Ersichtlichmachung in der Deckungsevidenz, dass Versicherungsschutz gegeben ist, kann auf die Vorlage einer Versicherungsbestätigung vor Wiederausfolgung der Kennzeichentafeln verzichtet werden.«
* **Frühjahr 2020:** Fristen, die damals liefen, können gehemmt gewesen sein (§ 132a, `KFG.Fristenhemmung`). Das Ergebnis ist dann `offen` statt `nein`.

## Nicht modelliert

* @nicht-modelliert 10011384/p49/abs1/satz1: Die Behörde gibt die Tafeln aus.
* @nicht-modelliert 10011384/p49/abs1/satz2: Die Tafeln sind öffentliche Urkunden.
* @nicht-modelliert 10011384/p49/abs1/satz3: Kostenersatz für die Tafeln.
* @nicht-modelliert 10011384/p49/abs1/satz4: Gebühr und Sicherstellung für Überstellungstafeln; die Rückzahlung rechnet `KFG.Ueberstellung`.
* @nicht-modelliert 10011384/p49/abs2: Zuständigkeit bei Zuweisung durch den Landeshauptmann.
* @nicht-modelliert 10011384/p49/abs4/satz1: Das Kennzeichen ist eingepresst.
* @nicht-modelliert 10011384/p49/abs4/satz2: Lesbar auf 40 m, bei Mopeds auf 20 m.
* @nicht-modelliert 10011384/p49/abs4/satz3: Farben, siehe `KFG.Kennzeichen`.
* @nicht-modelliert 10011384/p49/abs4/satz4: Blaues Feld mit dem A.
* @nicht-modelliert 10011384/p49/abs4/satz5: Landeswappen.
* @nicht-modelliert 10011384/p49/abs4/satz6: Bundeswappen und Feuerwehrabzeichen.
* @nicht-modelliert 10011384/p49/abs4/satz7: Farbige Ränder.
* @nicht-modelliert 10011384/p49/abs4/satz8: Jahreszahl bei vorübergehender Zulassung.
* @nicht-modelliert 10011384/p49/abs4/satz9: Material und Prägung.
* @nicht-modelliert 10011384/p49/abs4a/satz1: Umstieg auf EU-Tafeln auf Antrag; die Abholfrist rechnet `KFG.Kennzeichen`.
* @nicht-modelliert 10011384/p49/abs4a/satz2: Dabei gibt es ein neues Kennzeichen.
* @nicht-modelliert 10011384/p49/abs4a/satz3: Das bisherige kann man behalten.
* @nicht-modelliert 10011384/p49/abs4a/satz4: Kosten beim Antrag.
* @nicht-modelliert 10011384/p49/abs4a/satz5: Neue Tafeln nur gegen die alten.
* @nicht-modelliert 10011384/p49/abs4a/satz6: Alten Zulassungsschein abliefern.
* @nicht-modelliert 10011384/p49/abs4a/satz7: Sechs Monate Abholfrist, siehe `KFG.Kennzeichen`.
* @nicht-modelliert 10011384/p49/abs4b/satz1: E-Auto mit herkömmlichen Tafeln, auf Antrag.
* @nicht-modelliert 10011384/p49/abs4b/satz2: Grüne Schrift für E-Autos, auf Antrag.
* @nicht-modelliert 10011384/p49/abs4b/satz3: Dabei gibt es ein neues Kennzeichen.
* @nicht-modelliert 10011384/p49/abs4b/satz4: Das bisherige kann man behalten.
* @nicht-modelliert 10011384/p49/abs4b/satz5: Kosten beim Antrag.
* @nicht-modelliert 10011384/p49/abs4b/satz6: Neue Tafeln nur gegen die alten.
* @nicht-modelliert 10011384/p49/abs4b/satz7: Alten Zulassungsschein abliefern.
* @nicht-modelliert 10011384/p49/abs4b/satz8: Sechs Monate Abholfrist.
* @nicht-modelliert 10011384/p49/abs5/satz1: Bewilligung für Hersteller.
* @nicht-modelliert 10011384/p49/abs5/satz2: Ihre Voraussetzungen.
* @nicht-modelliert 10011384/p49/abs5/satz3: Gewerbeberechtigung der Hersteller.
* @nicht-modelliert 10011384/p49/abs5a/satz1: Gewerberechtlicher Geschäftsführer des Herstellers.
* @nicht-modelliert 10011384/p49/abs5a/satz2: Anzeige an den Minister.
* @nicht-modelliert 10011384/p49/abs5b/satz1: Entzug der Bewilligung.
* @nicht-modelliert 10011384/p49/abs5b/satz2: Rückgabe der Prägestempel.
* @nicht-modelliert 10011384/p49/abs5b/satz3: Keine Entschädigung.
* @nicht-modelliert 10011384/p49/abs5c/satz1: Entgelt des Herstellers.
* @nicht-modelliert 10011384/p49/abs5c/satz2: Seine Höhe.
* @nicht-modelliert 10011384/p49/abs5d/satz1: Verordnung über die Beschaffenheit.
* @nicht-modelliert 10011384/p49/abs5d/satz2: Ihr Inhalt.
* @nicht-modelliert 10011384/p49/abs5d/z1: Material.
* @nicht-modelliert 10011384/p49/abs5d/z2: Gestaltung.
* @nicht-modelliert 10011384/p49/abs5d/z3: Qualität.
* @nicht-modelliert 10011384/p49/abs6/satz1: Welche Tafel wohin gehört, siehe `KFG.Kennzeichen`.
* @nicht-modelliert 10011384/p49/abs6/z1: Zwei Tafeln bei Autos.
* @nicht-modelliert 10011384/p49/abs6/z2: Eine Tafel hinten bei Motorrad, Moped und Anhänger.
* @nicht-modelliert 10011384/p49/abs6/s1/satz1: Vordere Tafel bei Arbeitsmaschinen.
* @nicht-modelliert 10011384/p49/abs6/s1/satz4: Seitliche Tafeln, wenn hinten kein Platz ist.
* @nicht-modelliert 10011384/p49/abs6/s1/satz7: Rückgabe alter Tafeln bis Ende 2007.
* @nicht-modelliert 10011384/p50/abs2/satz1: Neue Tafel, wenn die alte nicht mehr gut lesbar ist.
* @nicht-modelliert 10011384/p50/abs2/satz2: Dabei gibt es EU-Tafeln.
* @nicht-modelliert 10011384/p50/abs2/satz3: Alte schwarze Tafeln: neues Kennzeichen.
* @nicht-modelliert 10011384/p50/abs2/satz4: Kosten beim Antrag.
* @nicht-modelliert 10011384/p50/abs2/satz5: Neue Tafeln nur gegen die alten.
* @nicht-modelliert 10011384/p50/abs2/satz6: Sechs Monate Abholfrist.
* @nicht-modelliert 10011384/p51/abs2/satz1: Bestätigung der Anzeige.
* @nicht-modelliert 10011384/p51/abs2/satz2: Neues Kennzeichen nach dem Verlust.
* @nicht-modelliert 10011384/p51/abs2/satz3: Neue Tafeln gegen diese Bestätigung.
* @nicht-modelliert 10011384/p51/abs2/satz4: Die verbliebene alte Tafel ist abzuliefern.
* @nicht-modelliert 10011384/p51/abs2/satz5: Keine Entschädigung.
* @nicht-modelliert 10011384/p52/abs1/satz2: Hinterlegung, bevor die Scheckkarte zugestellt ist.
* @nicht-modelliert 10011384/p52/abs1/satz3: Die Karte ist dann nachzureichen.
* @nicht-modelliert 10011384/p53/t1/satz1: Tafeln am Auto des Bundespräsidenten bei feierlichen Anlässen.
* @nicht-modelliert 10011384/p53/t1/satz2: Dasselbe bei ausländischen Staatsoberhäuptern.
* @nicht-modelliert 10011384/p54/abs1/satz1: Standarten und Flaggen mit dem Bundeswappen.
* @nicht-modelliert 10011384/p54/abs1/satz2: Ihre Anbringung vorne in der Mitte.
* @nicht-modelliert 10011384/p54/abs2/satz1: Hoheitszeichen ausländischer Staaten.
* @nicht-modelliert 10011384/p54/abs2/satz2: Konsuln bei Dienstfahrten.
* @nicht-modelliert 10011384/p54/abs3/satz1: Zeichen „CD“.
* @nicht-modelliert 10011384/p54/abs3/lita: Dienstfahrzeuge von Botschaften und internationalen Organisationen.
* @nicht-modelliert 10011384/p54/abs3/litb: Diplomaten.
* @nicht-modelliert 10011384/p54/abs3/litc: Angestellte internationaler Organisationen.
* @nicht-modelliert 10011384/p54/abs3a/satz1: Zeichen „CC“.
* @nicht-modelliert 10011384/p54/abs3a/lita: Dienstfahrzeuge der Konsulate.
* @nicht-modelliert 10011384/p54/abs3a/litb: Berufskonsuln.
* @nicht-modelliert 10011384/p54/abs3a/litc/satz1: Honorarkonsuln.
* @nicht-modelliert 10011384/p54/abs3a/litc/satz2: Nur ein Fahrzeug je Honorarkonsul.
* @nicht-modelliert 10011384/p54/abs3b: Familienangehörige.
* @nicht-modelliert 10011384/p54/abs3c/satz1: Anbringung der Zeichen.
* @nicht-modelliert 10011384/p54/abs3c/satz2: Eintragung im Zulassungsschein.
* @nicht-modelliert 10011384/p54/abs4: Andere Aufschriften und Fahnen kann die Behörde verbieten.
* Die Anzeige des Verlusts rechnet `KFG.Meldungen`, Strafen `KFG.Strafrahmen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 49 bis 52 KFG: Anbringung der Kennzeichentafeln, Folien, Fahrradträger, Ersatztafel nach Verlust, Hinterlegung | `ersatztafel_eine_woche`, `hinterlegung_ein_jahr`, `fahrradtraeger_braucht_tafel`, `ohne_ersatz_nie_fahren`

namespace AustrianLawLean.KFG.Kennzeichentafeln

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (endeAvgOderArt5 rechtzeitigAvgOderArt5)

/-! ### Anbringung (§ 49 Abs 6 und 7, § 50 Abs 1) -/

/-- Welche Tafel angebracht ist. -/
inductive Tafel where
  | gewoehnlich
  /-- Probekennzeichen, Überstellungskennzeichen oder rote Tafel für Anhänger und Fahrradträger. -/
  | behelfsmaessigErlaubt
  deriving DecidableEq, Repr

/-- Weitere Kennzeichentafeln am Fahrzeug. -/
inductive WeitereTafel where
  | keine
  /-- Probekennzeichen bei einer Probefahrt. -/
  | probekennzeichen
  /-- Rote Tafel am Fahrradträger oder auf einem fremden Anhänger (§ 49 Abs 3 und 8). -/
  | roteTafelAmTraeger
  | andere
  deriving DecidableEq, Repr

/-- Wie die Tafel angebracht ist. -/
structure Anbringung where
  tafel : Tafel
  /-- Annähernd senkrecht und quer zur Fahrtrichtung. -/
  annaeherndLotrecht : Bool
  vollstaendigSichtbar : Bool
  gutLesbar : Bool
  /-- Die Kennzeichenleuchten können das Kennzeichen ausreichend beleuchten, soweit solche vorgeschrieben sind. -/
  beleuchtbar : Bool
  /-- Fest verbunden, nicht nur mit Draht oder in einem Halter, aus dem man die Tafel ohne Werkzeug nimmt. -/
  dauerndFest : Bool
  /-- Verdeckte Fläche am Rand in cm². -/
  randVerdecktCm2 : Nat
  /-- Der Rand ist durch einen serienmäßig hergestellten Halter verdeckt. -/
  serienhalter : Bool
  weitereTafeln : WeitereTafel
  deriving DecidableEq, Repr

/-- § 49 Abs 6 Satz 5 und 6: Ist der Rand der Tafel ausreichend sichtbar?
    * @key 10011384/p49/abs6/s1/satz5
    * @key 10011384/p49/abs6/s1/satz6 -/
def randErlaubt (cm2 : Nat) (serienhalter : Bool) : Wertung :=
  if cm2 = 0 then .ja else if !serienhalter then .nein else if cm2 ≤ 10 then .ja else if cm2 < 20 then .offen else .nein

/-- § 49 Abs 6 und 7: Ist die Tafel richtig angebracht?
    * @key 10011384/p49/abs6/s1/satz2
    * @key 10011384/p49/abs6/s1/satz3
    * @key 10011384/p49/abs7 -/
def richtigAngebracht (a : Anbringung) : Wertung :=
  if a.annaeherndLotrecht && a.vollstaendigSichtbar && a.gutLesbar && a.beleuchtbar && (a.dauerndFest || a.tafel == .behelfsmaessigErlaubt) && a.weitereTafeln != .andere
  then randErlaubt a.randVerdecktCm2 a.serienhalter else .nein

/-- Was jemand an der Tafel macht. -/
inductive Eingriff where
  /-- Die Tafel selbst verändern, etwa bekleben, bemalen oder zuschneiden. -/
  | tafelAendern
  /-- Eine Vorrichtung, die das Kennzeichen verdecken oder unlesbar machen kann, etwa eine Klappe oder eine Folie, die spiegelt oder beschlägt. -/
  | vorrichtungKannVerdecken
  /-- Eine Folie, bei der nicht feststeht, ob sie das Lesen stören kann. -/
  | folieWirkungUngeklaert
  /-- Kein Eingriff, nur Alterung, Kratzer oder Schmutz. -/
  | nurAbnuetzung
  deriving DecidableEq, Repr

/-- § 50 Abs 1: Ist das verboten? Auch wenn § 50 nicht verletzt ist, muss das Kennzeichen lesbar sein; dafür sorgt der Lenker (§ 102 Abs 2).
    * @key 10011384/p50/abs1 -/
def verboten50 : Eingriff → Wertung
  | .tafelAendern | .vorrichtungKannVerdecken => .ja
  | .folieWirkungUngeklaert => .offen
  | .nurAbnuetzung => .nein

/-! ### Fahrradträger und fremde Anhänger (§ 49 Abs 3 und 8) -/

/-- Wohin eine Tafel mit dem Kennzeichen des Autos kommt. -/
inductive Loesung where
  | keineNoetig
  /-- Die hintere Tafel oder eine rote Tafel mit demselben Kennzeichen auf den Träger. -/
  | hintereOderRoteTafel
  deriving DecidableEq, Repr

/-- § 49 Abs 8: Fahrradträger auf der Anhängekupplung. `verdeckt`: Der Träger oder die Räder verdecken die hintere Tafel. Der Lenker ist verantwortlich.
    * @key 10011384/p49/abs8/satz1
    * @key 10011384/p49/abs8/z1
    * @key 10011384/p49/abs8/z2 -/
def amFahrradtraeger (verdeckt : Bool) : Loesung := if verdeckt then .hintereOderRoteTafel else .keineNoetig

/-- Wofür jemand eine rote Tafel will. -/
inductive Verwendung where
  /-- Anhänger mit ausländischem Kennzeichen, für Fahrten vom Ausland nach Österreich. -/
  | auslaendischerAnhaengerHerein
  /-- Nicht zugelassener Anhänger, der im Ausland gezogen werden soll. -/
  | nichtZugelassenerAnhaengerImAusland
  /-- Lastenträger auf der Anhängekupplung, abnehmbarer Ladekran am Heck oder Skikorb am Bus. -/
  | traegerAmHeck
  | andere
  deriving DecidableEq, Repr

/-- § 49 Abs 3: Bekommt der Zulassungsbesitzer auf Antrag eine rote Tafel? `glaubhaft`: Er macht die Fahrten mit dem Anhänger glaubhaft.
    * @key 10011384/p49/abs3/satz1
    * @key 10011384/p49/abs3/z1
    * @key 10011384/p49/abs3/z2
    * @key 10011384/p49/abs3/z3 -/
def roteTafel (v : Verwendung) (glaubhaft : Bool) : Bool :=
  match v with
  | .auslaendischerAnhaengerHerein | .nichtZugelassenerAnhaengerImAusland => glaubhaft
  | .traegerAmHeck => true
  | .andere => false

/-! ### Verlust (§ 51 Abs 3 und 4) -/

/-- Womit nach dem Verlust gefahren wird. -/
inductive Ersatz where
  | nichts
  /-- Zettel hinter der Scheibe oder Ähnliches, das einer Tafel nicht gleicht. -/
  | zettel
  /-- Behelfsmäßige Tafel, die der echten möglichst gleicht. -/
  | ersatztafel
  /-- Überstellungskennzeichen mit aufrechter Bewilligung. -/
  | ueberstellungskennzeichen
  deriving DecidableEq, Repr

/-- § 51 Abs 3: Darf das Fahrzeug am Tag `heute` auf die öffentliche Straße, wenn die Tafeln am Tag `verlust` verloren gingen? `none`: `heute` liegt vor dem Verlust. Die Woche wird ohne Verschiebung gerechnet: Sie begrenzt das Fahren und ist keine Frist für eine Handlung bei der Behörde.
    * @key 10011384/p51/abs3 -/
def fahrenNachVerlust (e : Ersatz) (verlust heute : Datum) : Option Wertung :=
  if Datum.lt heute verlust then none else some <| match e with
    | .ueberstellungskennzeichen => .ja
    | .ersatztafel =>
      Fristenhemmung.mitHemmung verlust (verlust.plusTage 7) heute (if Datum.lt heute (verlust.plusTage 7) then .ja else if heute = verlust.plusTage 7 then .offen else .nein)
    | _ => .nein

/-- § 51 Abs 4: Darf das verlorene Kennzeichen am Tag `heute` wieder vergeben werden? `fahndung`: `none` bei bloßem Verlust, `some beendet` nach einem Diebstahl.
    * @key 10011384/p51/abs4 -/
def wiederZuweisbar (anzeige heute : Datum) (fahndung : Option Bool) : Wertung :=
  let ende := anzeige.plusJahre 1
  match fahndung with
  | none => if Datum.lt ende heute then .ja else if heute = ende then .offen else .nein
  | some false => .nein
  | some true => if Datum.lt ende heute then .ja else .offen

/-! ### Hinterlegung (§ 52) -/

/-- Was der Besitzer nach der Hinterlegung getan hat. -/
inductive Danach where
  | nichts
  /-- Ausfolgung beantragt. -/
  | abgeholt (tag : Datum)
  /-- Neuerlich hinterlegt. Ab diesem Tag läuft wieder ein Jahr. -/
  | neuHinterlegt (tag : Datum)
  deriving DecidableEq, Repr

/-- § 52 Abs 1 Satz 4: Ist das Jahr ab der Hinterlegung am Tag `tag` noch offen? -/
def imJahr (hinterlegt tag : Datum) : Wertung :=
  Fristenhemmung.mitHemmung hinterlegt (hinterlegt.plusJahre 1) tag (rechtzeitigAvgOderArt5 (hinterlegt.plusJahre 1) tag)

/-- § 52 Abs 1 Satz 4: Ist die Zulassung am Tag `heute` noch aufrecht, soweit es um die Hinterlegung geht? Was am Tag `heute` noch nicht geschehen ist, zählt nicht.
    * @key 10011384/p52/abs1/satz1
    * @key 10011384/p52/abs1/satz4 -/
def zulassungAufrecht (hinterlegt : Datum) (danach : Danach) (heute : Datum) : Wertung :=
  match danach with
  | .nichts => imJahr hinterlegt heute
  | .abgeholt t => if Datum.le t heute then imJahr hinterlegt t else imJahr hinterlegt heute
  | .neuHinterlegt t => if Datum.le t heute then (imJahr hinterlegt t).und (imJahr t heute) else imJahr hinterlegt heute

/-- § 52 Abs 2: Braucht man bei der Abholung am Tag `abholung` eine neue Versicherungsbestätigung? Seit 1. April 2017 nur, wenn die bisherige widerrufen ist (zur Lesart siehe Zweifel); davor immer.
    * @key 10011384/p52/abs2/satz1
    * @key 10011384/p52/abs2/satz2 -/
def neueBestaetigungNoetig (abholung : Datum) (widerrufen : Bool) : Bool := widerrufen || Datum.lt abholung ⟨2017, 4, 1⟩

/-! ### Sätze -/

/-- Eine richtig montierte Tafel in einem serienmäßigen Halter. -/
def beispielTafel : Anbringung := ⟨.gewoehnlich, true, true, true, true, true, 8, true, .keine⟩

/-- **Richtig montiert:** Der übliche Halter darf den Rand ein wenig verdecken. Schräg, abgebogen, unlesbar, unbeleuchtet, mit Draht oder mit einer fremden zweiten Tafel ist falsch. Die rote Tafel am Fahrradträger ist erlaubt. -/
theorem anbringung_beispiele :
    richtigAngebracht beispielTafel = .ja ∧ richtigAngebracht { beispielTafel with annaeherndLotrecht := false } = .nein ∧ richtigAngebracht { beispielTafel with vollstaendigSichtbar := false } = .nein ∧
    richtigAngebracht { beispielTafel with gutLesbar := false } = .nein ∧ richtigAngebracht { beispielTafel with dauerndFest := false } = .nein ∧ richtigAngebracht { beispielTafel with weitereTafeln := .andere } = .nein ∧
    richtigAngebracht { beispielTafel with beleuchtbar := false } = .nein ∧ richtigAngebracht { beispielTafel with weitereTafeln := .roteTafelAmTraeger } = .ja ∧ richtigAngebracht { beispielTafel with weitereTafeln := .probekennzeichen } = .ja ∧
    richtigAngebracht { beispielTafel with dauerndFest := false, tafel := .behelfsmaessigErlaubt } = .ja := by decide

/-- **Rand:** ohne serienmäßigen Halter muss er ganz frei sein. -/
theorem rand_grenzen : randErlaubt 0 false = .ja ∧ randErlaubt 1 false = .nein ∧ randErlaubt 10 true = .ja ∧ randErlaubt 11 true = .offen ∧ randErlaubt 19 true = .offen ∧ randErlaubt 20 true = .nein := by decide

/-- **Folien und Klappen:** Verboten ist schon, was das Kennzeichen verdecken kann. -/
theorem folie_verboten : verboten50 .vorrichtungKannVerdecken = .ja ∧ verboten50 .tafelAendern = .ja ∧ verboten50 .folieWirkungUngeklaert = .offen ∧ verboten50 .nurAbnuetzung = .nein := by decide

/-- **Fahrradträger:** Sobald er die Tafel verdeckt, muss eine auf den Träger. Die rote Tafel gibt es dafür ohne weitere Begründung. -/
theorem fahrradtraeger_braucht_tafel : amFahrradtraeger true = .hintereOderRoteTafel ∧ amFahrradtraeger false = .keineNoetig ∧ (∀ g, roteTafel .traegerAmHeck g = true) := by decide

/-- **Rote Tafel für Anhänger:** nur mit glaubhaftem Grund, für andere Zwecke gar nicht. -/
theorem rote_tafel_anhaenger :
    roteTafel .auslaendischerAnhaengerHerein true = true ∧ roteTafel .auslaendischerAnhaengerHerein false = false ∧ roteTafel .nichtZugelassenerAnhaengerImAusland true = true ∧
    roteTafel .nichtZugelassenerAnhaengerImAusland false = false ∧ roteTafel .andere true = false := by decide

/-- **Eine Woche Ersatztafel:** Verlust am Freitag, 5. März 2027. Bis Donnerstag, 11. März darf man fahren, am 12. März ist es offen, ab 13. März nicht mehr. Ein Zettel genügt nie. -/
theorem ersatztafel_eine_woche :
    fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = some .ja ∧ fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 11⟩ = some .ja ∧ fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 12⟩ = some .offen ∧
    fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 13⟩ = some .nein ∧ fahrenNachVerlust .ersatztafel ⟨2027, 3, 5⟩ ⟨2027, 3, 4⟩ = none ∧
    fahrenNachVerlust .zettel ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = some .nein ∧ fahrenNachVerlust .ueberstellungskennzeichen ⟨2027, 3, 5⟩ ⟨2027, 3, 20⟩ = some .ja := by decide +kernel

/-- **Ohne Ersatz** darf man nach dem Verlust keinen Tag fahren. -/
theorem ohne_ersatz_nie_fahren (v h : Datum) (r : Wertung) (hr : fahrenNachVerlust .nichts v h = some r) : r = .nein := by
  unfold fahrenNachVerlust at hr
  split at hr
  · cases hr
  · exact (Option.some.inj hr).symm

/-- **Altes Kennzeichen:** erst nach einem Jahr ab der Anzeige sicher wieder frei, am Jahrestag selbst offen, bei Diebstahl nie vor dem Ende der Fahndung. -/
theorem kennzeichen_wieder_frei :
    wiederZuweisbar ⟨2027, 3, 5⟩ ⟨2028, 3, 4⟩ none = .nein ∧ wiederZuweisbar ⟨2027, 3, 5⟩ ⟨2028, 3, 5⟩ none = .offen ∧ wiederZuweisbar ⟨2027, 3, 5⟩ ⟨2028, 3, 6⟩ none = .ja ∧ wiederZuweisbar ⟨2027, 3, 5⟩ ⟨2028, 3, 6⟩ (some false) = .nein ∧
    wiederZuweisbar ⟨2027, 3, 5⟩ ⟨2028, 3, 6⟩ (some true) = .ja ∧ wiederZuweisbar ⟨2027, 3, 5⟩ ⟨2028, 3, 5⟩ (some true) = .offen ∧ wiederZuweisbar ⟨2027, 3, 5⟩ ⟨2027, 6, 1⟩ (some true) = .offen := by decide +kernel

/-- **Ein Jahr Hinterlegung:** Hinterlegt am Donnerstag, 12. November 2026. Der letzte Tag ist Freitag, 12. November 2027; am 13. November ist die Zulassung erloschen. Wer rechtzeitig abholt, behält sie. -/
theorem hinterlegung_ein_jahr :
    zulassungAufrecht ⟨2026, 11, 12⟩ .nichts ⟨2027, 11, 12⟩ = .ja ∧ zulassungAufrecht ⟨2026, 11, 12⟩ .nichts ⟨2027, 11, 13⟩ = .nein ∧ zulassungAufrecht ⟨2026, 11, 12⟩ (.abgeholt ⟨2027, 11, 12⟩) ⟨2028, 1, 1⟩ = .ja ∧
    zulassungAufrecht ⟨2026, 11, 12⟩ (.abgeholt ⟨2027, 11, 13⟩) ⟨2028, 1, 1⟩ = .nein ∧ zulassungAufrecht ⟨2026, 11, 12⟩ (.abgeholt ⟨2027, 12, 1⟩) ⟨2027, 11, 12⟩ = .ja := by decide +kernel

/-- **Neu hinterlegt:** Dann läuft wieder ein Jahr. Wer am 12. November 2027 neu hinterlegt, muss bis Montag, 13. November 2028, abholen oder neu hinterlegen, weil der 12. ein Sonntag ist. War die neue Hinterlegung zu spät, hilft sie nicht. -/
theorem neue_hinterlegung_neues_jahr :
    zulassungAufrecht ⟨2026, 11, 12⟩ (.neuHinterlegt ⟨2027, 11, 12⟩) ⟨2028, 11, 13⟩ = .ja ∧ zulassungAufrecht ⟨2026, 11, 12⟩ (.neuHinterlegt ⟨2027, 11, 12⟩) ⟨2028, 11, 14⟩ = .nein ∧
    zulassungAufrecht ⟨2026, 11, 12⟩ (.neuHinterlegt ⟨2027, 11, 13⟩) ⟨2028, 1, 1⟩ = .nein ∧ zulassungAufrecht ⟨2026, 11, 12⟩ (.neuHinterlegt ⟨2027, 12, 1⟩) ⟨2027, 11, 12⟩ = .ja ∧
    zulassungAufrecht ⟨2026, 11, 12⟩ (.neuHinterlegt ⟨2027, 12, 1⟩) ⟨2027, 11, 15⟩ = .nein ∧ zulassungAufrecht ⟨2026, 11, 12⟩ (.abgeholt ⟨2027, 12, 1⟩) ⟨2027, 11, 15⟩ = .nein := by decide +kernel

/-- **Frühjahr 2020:** Endete das Jahr am 13. März 2020, war die Zulassung danach erloschen. Endete es am 16. März, ist es offen, ebenso bei der Ersatztafel. -/
theorem hinterlegung_2020_offen :
    zulassungAufrecht ⟨2019, 3, 13⟩ .nichts ⟨2020, 3, 14⟩ = .nein ∧ zulassungAufrecht ⟨2019, 3, 16⟩ .nichts ⟨2020, 4, 1⟩ = .offen ∧ fahrenNachVerlust .ersatztafel ⟨2020, 3, 16⟩ ⟨2020, 4, 1⟩ = some .offen ∧
    fahrenNachVerlust .ersatztafel ⟨2020, 3, 6⟩ ⟨2020, 3, 14⟩ = some .nein ∧ fahrenNachVerlust .ersatztafel ⟨2020, 3, 7⟩ ⟨2020, 3, 15⟩ = some .offen := by decide +kernel

/-- **Ende am Wochenende oder am 24. Dezember:** Aus Samstag, 9. Jänner 2027, wird Montag, 11. Jänner. Endet das Jahr am 24. Dezember 2027, ist der Montag danach offen. -/
theorem hinterlegung_freier_tag :
    zulassungAufrecht ⟨2026, 1, 9⟩ .nichts ⟨2027, 1, 11⟩ = .ja ∧ zulassungAufrecht ⟨2026, 1, 9⟩ .nichts ⟨2027, 1, 12⟩ = .nein ∧
    zulassungAufrecht ⟨2026, 12, 24⟩ .nichts ⟨2027, 12, 24⟩ = .ja ∧ zulassungAufrecht ⟨2026, 12, 24⟩ .nichts ⟨2027, 12, 27⟩ = .offen := by decide +kernel

/-- **Versicherung:** Eine neue Bestätigung braucht man bei der Abholung nur nach einem Widerruf. Bis 31. März 2017 brauchte man sie immer. -/
theorem abholung_versicherung :
    neueBestaetigungNoetig ⟨2027, 3, 1⟩ true = true ∧ neueBestaetigungNoetig ⟨2027, 3, 1⟩ false = false ∧ neueBestaetigungNoetig ⟨2017, 4, 1⟩ false = false ∧ neueBestaetigungNoetig ⟨2017, 3, 31⟩ false = true := by decide

end AustrianLawLean.KFG.Kennzeichentafeln
