import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Landes-Forstgesetz 1979: Teilung von Waldgrundstücken (§§ 1 und 2)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Kärntner Landes-Forstgesetz 1979 – K-LFG, Gesetzesnummer `10000071`:
§ 1 (`LKT40019935`) und § 2 (`LKT40019936`), beide seit 29. November 2024. Frühere Fassungen nicht gelesen: § 1 vom
18. Dezember 2014 bis 28. November 2024 und davor (1979); § 2 vom 1. April 2020 bis 28. November 2024
und davor (2014 und 2010).

## Geltungsbeginn

`teilung` gibt vor dem 29. November 2024 `none`. Für früher geteilte Grundstücke gilt die damalige Fassung, die hier nicht gelesen
ist; ob sich die Grenzen geändert haben, ist nicht geprüft.

Zitate:
* **§ 1 Abs 1 K-LFG:** „Die Teilung von Grundstücken, die zumindest teilweise die Benützungsart Wald aufweisen, ist verboten, wenn
  durch die Teilung Grundflächen mit der Benützungsart Wald betroffen sind und Grundstücke entstehen, auf denen die Waldfläche das
  für die Walderhaltung und eine zweckmäßige Waldbewirtschaftung erforderliche Mindestausmaß unterschreitet (§ 15 Abs. 1 Forstgesetz 1975).“
* **§ 1 Abs 2 K-LFG:** „Das Mindestausmaß (Abs. 1) einer zusammenhängenden Waldfläche auf den durch die Teilung entstehenden
  Grundstücken muß – bei einer durchschnittlichen Breite von mindestens 40 m – 1 ha betragen.“
* **§ 2 Abs 1 K-LFG:** „In besonders begründeten Fällen hat die Bezirksverwaltungsbehörde, unbeschadet sonstiger bundes- oder
  landesgesetzlich erforderlicher Voraussetzungen, auf Antrag des Grundstückseigentümers mit Bescheid Ausnahmen vom Verbot des § 1
  zu bewilligen …, wenn das Interesse an den Erfordernissen des Gemeinwohles die aus dieser Teilung für die Walderhaltung und eine
  zweckmäßige Waldbewirtschaftung zu erwartenden Nachteile erheblich überwiegt.“
* **§ 2 Abs 2 K-LFG (Eingang und lit a, c, d, e):** „Die Voraussetzung für die Erteilung einer Ausnahmebewilligung nach Abs. 1 ist
  insbesondere gegeben, a) wenn für einen Teil des Grundstückes bereits 1. eine rechtskräftige dauernde Rodungsbewilligung … erteilt
  wurde oder 2. eine angemeldete dauernde Rodung … durchgeführt werden darf, und die Teilung jeweils entlang der … Grenzen erfolgen
  soll; … c) wenn eine Waldfläche auf einem durch die Teilung entstehenden Grundstück zwar nicht das Mindestmaß nach § 1 Abs. 2
  aufweist, aber 1. dieses Grundstück einem benachbarten Grundstück so angeschlossen werden soll, …; d) wenn die Teilung für die
  Errichtung von Anlagen der militärischen Landesverteidigung erforderlich ist, e) wenn die Teilung als Folge einer Enteignung
  zugunsten einer Gebietskörperschaft erfolgt.“
* **§ 2 Abs 4 K-LFG:** „Vom Teilungsverbot nach Abs. 1 sind Teilungen ausgenommen, auf die die Voraussetzungen des § 15 des
  Liegenschaftsteilungsgesetzes zutreffen (§ 15 Abs. 2 Forstgesetz 1975).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (RIS-Norm „ForstG Krnt 1979“, Vwgh 14 Treffer, Lvwg 2 Treffer; Vfgh und Justiz keine). Gelesen:

* VwGH 19. 1. 1982, 81/07/0142 (`ECLI:AT:VWGH:1982:1981070142.X01`), Rechtssatz zu § 1 (frühere Fassung „LFG“): »Das Waldteilungsverbot nach
  § 1 LFG gilt auch für Grundstücke, die bereits vor der Teilung eine geringere Fläche als 1 ha aufweisen. § 15 Abs 1 FG 1975 und
  § 1 Abs 1 LFG sehen ein Mindestausmaß nur für die durch die Teilung entstehenden Grundstücksteile, nicht aber für die der Teilung
  zu unterziehenden Waldgrundstücke vor.« Das stützt die Lesart, dass das Mindestmaß nur an den entstehenden Teilen zu messen ist.
* VwGH 6. 7. 1982, 82/07/0036 (`ECLI:AT:VWGH:1982:1982070036.X01`), Rechtssatz zu § 1 und § 2: »Das Krnt ForstG 1979 sieht ein Mindestmaß
  nur für die durch die Teilung entstehenden Grundstücksteile, nicht aber für die der Teilung zu unterziehenden Waldgrundstücke vor
  (Hinweis E VwGH 19.1.1982, 81/07/0142).« Gleiche Aussage.
* VwGH 10. 11. 1981, 81/07/0126 (`ECLI:AT:VWGH:1981:1981070126.X01`), Rechtssatz zu § 2 Abs 1: »Die Auflösung von Miteigentum zu
  Gunsten von Alleineigentum an Waldgrundstücken stellt kein Interesse der den Erfordernissen des Gemeinwohls iSd § 2 Abs 1 Ktn LFG
  dar, eine Ausnahmebewilligung um Verbot der Waldteilung nach § 1 LFG wird dadurch allein nicht begründet.« Das ist eine Aussage über
  das Interesse, die das Modell nicht vorwegnimmt: `abwaegung` bleibt Eingabe.
* VwGH 24. 8. 2020, Ro 2020/10/0008 (`ECLI:AT:VWGH:2020:RO2020100008.J02`): Den forstrechtlichen Normen ist kein subjektives Recht
  auf grundbücherliche Durchführung eines Realteilungsbeschlusses zu entnehmen. Das betrifft § 2 Abs 5 und ist hier nicht gerechnet.
* LVwG Kärnten 28. 10. 2021, KLVwG-1788/2/2021 (`ECLI:AT:LVWGKA:2021:KLVwG.1788.2.2021`): Beschluss zu einer Ausnahmebewilligung nach
  § 2 Abs 2 lit c Z 1. In den Feststellungen heißt es, nach dem Zusammenschluss ergebe sich eine Waldfläche, »die dem erforderlichen
  Mindestausmaß von 40 m und der Mindestgröße von 1 ha entspricht«. Das spricht für die Gegenlesart in Lesart 3 (40 m sind selbst
  Mindestmaß). Die Beschwerde wurde zurückgewiesen; über einen schmaleren Streifen war nicht zu entscheiden. Kein Rechtssatz.

## Annahmen

* Die Waldfläche (`waldM2`) und ob Wald betroffen ist (`waldBetroffen`) sind Eingaben; die Waldeigenschaft stellt die Behörde fest.
  VwGH 81/07/0142 X03 betrifft die Waldeigenschaft nach § 1 Abs 4 lit b ForstG (bestockte Fläche) und ist hier nur ein Hinweis,
  nicht die Grundlage des Mindestausmaßes.
* Die durchschnittliche Breite (`breiteM`) ist in ganzen Metern angegeben und wird mit 40 m verglichen.
* „das Interesse an den Erfordernissen des Gemeinwohles … erheblich überwiegt“ (§ 2 Abs 1) ist eine Wertung (`abwaegung`), keine Zahl.

## Lesarten

1. Ein Teilstück ohne Waldfläche (`waldM2 = 0`) hat kein Mindestausmaß nach § 1 Abs 2 (das Mindestausmaß gilt für „einer
   zusammenhängenden Waldfläche“); es ist `nichtVerboten`. Das stützt sich auf den Wortlaut, der Rechtssatz steht dazu nicht.
2. Das Mindestausmaß gilt nur für die entstehenden Teilstücke, nicht für das ungeteilte Grundstück (VwGH 81/07/0142).
3. Bei einer durchschnittlichen Breite unter 40 m gibt § 1 Abs 2 kein Mindestmaß an. Das Ergebnis ist `offen`, nie
   `nichtVerboten` (der Text schweigt, und die Schranke ist nicht gesetzt). Gegenlesart: Ein schmalerer Streifen erreicht das
   Mindestausmaß nicht, die Teilung wäre verboten; dafür spricht die Wendung in KLVwG-1788/2/2021 (oben), die die Frage aber nicht
   entscheidet.
4. § 2 Abs 2 sagt „insbesondere“: die Liste ist nicht abschließend. Ist keine Ziffer erfüllt, ist die Voraussetzung `offen`, nicht `nein`.
5. Eine erfüllte Ziffer des § 2 Abs 2 macht die Voraussetzung des Abs 1 (das erheblich überwiegende Interesse) erfüllt; die
   Bewilligung braucht noch die „besonders begründeten Fälle“ (Eingabe). Das ist eine Lesart des „Voraussetzung … ist gegeben“.
6. § 2 Abs 4 nimmt Teilungen nach § 15 Liegenschaftsteilungsgesetz vom Verbot aus; das ist eine Eingabe. § 15 gilt für
   Grundstücke, die für eine Straßen-, Weg-, Eisenbahn-, Gewässer- oder Lawinenschutzanlage verwendet worden sind, für
   dadurch abgeschnittene Grundstücksreste und für aufgelassene Straßen, Wege, Bahngrundstücke oder Gewässerbetten.
7. Ist Wald betroffen, aber kein entstehendes Grundstück mit Wald angegeben, ist die Angabe unvollständig (`offen`).
8. § 2 Abs 5: Die Dreijahresfrist zählt vom Tag der Rechtskraft; fällt das Ende auf einen freien Tag, ist offen, ob es rückt
   (Ausschlussfrist). „oder wird keine Bescheinigung … erteilt“ nennt keinen Zeitpunkt; fehlt sie trotz rechtzeitiger
   Durchführung, ist das Ergebnis `offen`.

## Nicht modelliert

* § 1 Abs 1 Verweis auf § 15 Abs 1 ForstG 1975: das Bundesgesetz ist hier nicht gerechnet (eigenes Modul `ForstG/Teilung.lean`).
* § 2 Abs 3 (Plan als Antragsbeilage): Verfahrensvorschrift.
* § 5 bis § 14 (Wildbach, Forstschutzorgane), siehe `KrntLFG/Wildbach.lean` für § 4 und § 15.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 K-LFG (Teilungsverbot für Waldgrundstücke, Mindestausmaß 1 ha ab 40 m Breite, Ausnahmen, Dreijahresfrist) | `grenze_1_ha`, `grenze_40_m`, `kein_wald_nicht_verboten`, `ausnahme_nur_mit_besonders`, `krntlfg_genehmigung_drei_jahre`

namespace AustrianLawLean.KrntLFG.Teilung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ergebnis der Prüfung nach § 1 Abs 1: das Verbot trifft zu, greift nicht, oder das Modell kann es nicht sagen. -/
inductive Teilungsergebnis where
  | verboten
  | nichtVerboten
  | offen
  deriving DecidableEq, Repr

/-- Ein durch die Teilung entstehendes Grundstück. `waldM2` in Quadratmetern (0: kein Wald), `breiteM` die durchschnittliche
    Breite der zusammenhängenden Waldfläche in ganzen Metern. Tatsachen, keine Voreinstellung. -/
structure Teilstueck where
  waldM2 : Nat
  breiteM : Nat
  deriving Repr, DecidableEq

/-- Beurteilung eines Teilstücks (§ 1 Abs 1 und 2, Lesarten 1 bis 3). Bei mindestens 40 m Breite gilt 1 ha (10 000 m2):
    darunter verboten, darüber nicht verboten. Unter 40 m Breite `offen`. Ohne Wald nicht verboten. @key p1/abs2 -/
def beurteilung (t : Teilstueck) : Teilungsergebnis :=
  if t.waldM2 = 0 then .nichtVerboten
  else if t.breiteM < 40 then .offen
  else if t.waldM2 < 10000 then .verboten
  else .nichtVerboten

/-- Zusammenfassung: ein Verbot genügt; sonst ist es `offen`, wenn ein Teilstück offen ist; sonst nicht verboten. -/
def kombinieren (rs : List Teilungsergebnis) : Teilungsergebnis :=
  if rs.contains .verboten then .verboten
  else if rs.contains .offen then .offen
  else .nichtVerboten

/-- Die Teilung (§ 1 Abs 1). Vor dem 29. November 2024 `none` (frühere Fassung nicht gelesen). `waldBetroffen` ist die Tatsache,
    dass durch die Teilung Grundflächen mit Wald betroffen sind (§ 1 Abs 1 Satz 1, Eingabe). Ohne das ist die Teilung nicht verboten.
    Sonst das Ergebnis der Teilstücke (Lesart 1). @key p1/abs1 -/
def teilung (stichtag : Datum) (waldBetroffen : Bool) (teile : List Teilstueck) : Option Teilungsergebnis :=
  if Datum.lt stichtag ⟨2024, 11, 29⟩ then none
  else if !waldBetroffen then some .nichtVerboten
  else if teile.all (fun t => t.waldM2 == 0) then some .offen
  else some (kombinieren (teile.map beurteilung))

/-- § 2 Abs 2: die Ziffern (a bis e), deren Erfüllung die Voraussetzung „insbesondere gegeben“ ist. @key p2/abs2 -/
structure Ausnahmelage where
  /-- lit a: Rodungsbewilligung (Z 1) oder angemeldete Rodung (Z 2) für einen Teil, Teilung entlang der Grenzen. -/
  rodungEntlangGrenze : Bool
  /-- lit b: Feststellung, dass ein Teil kein Wald ist, Teilung entlang der Grenzen der Feststellung. -/
  nichtWaldEntlangGrenze : Bool
  /-- lit c Z 1: Zusammenschluss mit einem Nachbargrundstück, der die Mindestfläche ergibt. -/
  zusammenschluss : Bool
  /-- lit c Z 2: die Teilung erleichtert die künftige Bewirtschaftung wesentlich. -/
  bewirtschaftungErleichtert : Bool
  /-- lit d: Anlagen der militärischen Landesverteidigung. -/
  militaer : Bool
  /-- lit e: Folge einer Enteignung zugunsten einer Gebietskörperschaft. -/
  enteignung : Bool

/-- Eine der Ziffern des § 2 Abs 2 ist erfüllt. -/
def ziffernErfuellt (l : Ausnahmelage) : Bool :=
  l.rodungEntlangGrenze || l.nichtWaldEntlangGrenze || l.zusammenschluss || l.bewirtschaftungErleichtert || l.militaer || l.enteignung

/-- Voraussetzung des § 2 Abs 1 („Interesse … erheblich überwiegt“): eine erfüllte Ziffer macht sie `ja` (§ 2 Abs 2 „insbesondere
    gegeben, wenn“); sonst bleibt es bei der Abwägung (`abwaegung`, Eingabe). -/
def voraussetzungInteresse (l : Ausnahmelage) (abwaegung : Wertung) : Wertung :=
  if ziffernErfuellt l then .ja else abwaegung

/-- Ausnahme vom Verbot (§ 2 Abs 1): auf Antrag des Grundstückseigentümers (`antrag`, Eingabe), die Voraussetzung des Interesses und
    die „besonders begründeten Fälle“ (`besonders`, Eingabe) zugleich. `nein` in einem Teil macht es `nein`, `offen` bleibt offen. @key p2/abs1
    @nicht-modelliert p2/abs3: Plan im Sinne des Liegenschaftsteilungsgesetzes als Antragsbeilage; Verfahrensvorschrift. -/
def ausnahmeBewilligbar (l : Ausnahmelage) (antrag abwaegung besonders : Wertung) : Wertung :=
  Wertung.und antrag (Wertung.und (voraussetzungInteresse l abwaegung) besonders)

/-- § 2 Abs 4: Teilungen nach § 15 Liegenschaftsteilungsgesetz sind vom Verbot ausgenommen (Eingabe `ausgenommen`). Ist es
    `ja`, gilt nicht verboten; `offen` lässt ein Verbot offen. @key p2/abs4 -/
def ausnahmeLiegTeilG (ausgenommen : Wertung) (t : Teilungsergebnis) : Teilungsergebnis :=
  match ausgenommen with
  | .ja => .nichtVerboten
  | .nein => t
  | .offen => if t = .verboten then .offen else t

/-- Grenze des Mindestausmaßes: 9 999 m2 (bei 40 m Breite) sind verboten, 10 000 m2 nicht (beidseitig, § 1 Abs 2). -/
theorem grenze_1_ha :
    teilung ⟨2027, 1, 2⟩ true [⟨9999, 40⟩] = some .verboten ∧ teilung ⟨2027, 1, 2⟩ true [⟨10000, 40⟩] = some .nichtVerboten := by
  decide

/-- Grenze der Breite: bei 39 m ist das Mindestausmaß nicht gesagt (`offen`), bei 40 m gilt der Hektar (§ 1 Abs 2). -/
theorem grenze_40_m :
    teilung ⟨2027, 1, 2⟩ true [⟨9999, 39⟩] = some .offen ∧ teilung ⟨2027, 1, 2⟩ true [⟨9999, 40⟩] = some .verboten := by
  decide

/-- Ohne Wald ist die Teilung nicht verboten (§ 1 Abs 1: „Grundflächen mit der Benützungsart Wald betroffen“). -/
theorem kein_wald_nicht_verboten :
    teilung ⟨2027, 1, 2⟩ true [⟨0, 10⟩, ⟨20000, 60⟩] = some .nichtVerboten ∧
    teilung ⟨2027, 1, 2⟩ false [⟨5000, 45⟩, ⟨0, 0⟩] = some .nichtVerboten := by
  decide

/-- Wald ist betroffen, aber kein Grundstück mit Wald angegeben: unvollständig. -/
theorem krntlfg_ohne_teilstueck_offen :
    teilung ⟨2027, 1, 2⟩ true [] = some .offen ∧ teilung ⟨2027, 1, 2⟩ true [⟨0, 10⟩, ⟨0, 60⟩] = some .offen ∧
    teilung ⟨2027, 1, 2⟩ false [] = some .nichtVerboten := by decide

/-- Vor dem Geltungsbeginn (29. November 2024) ist nichts gesagt. -/
theorem teilung_geltungsbeginn :
    teilung ⟨2024, 11, 28⟩ true [⟨9999, 40⟩] = none ∧ teilung ⟨2024, 11, 29⟩ true [⟨9999, 40⟩] = some .verboten := by
  decide

/-- Eine Ausnahme braucht die besonderen Fälle: ohne sie ist sie `nein`, auch bei erfüllter Ziffer (§ 2 Abs 1). -/
theorem ausnahme_nur_mit_besonders :
    ausnahmeBewilligbar ⟨true, false, false, false, false, false⟩ .ja .offen .nein = .nein ∧
    ausnahmeBewilligbar ⟨true, false, false, false, false, false⟩ .ja .offen .ja = .ja := by
  decide

/-- Beispiel: Ohne erfüllte Ziffer bleibt die Abwägung offen (die Liste ist nicht abschließend). -/
example : ausnahmeBewilligbar ⟨false, false, false, false, false, false⟩ .ja .offen .ja = .offen := by decide

/-- Beispiel: Eine Abwägung „nein“ ohne Ziffer verhindert die Ausnahme. -/
example : ausnahmeBewilligbar ⟨false, false, false, false, false, false⟩ .ja .nein .ja = .nein := by decide

/-- Beispiel: Nach § 2 Abs 4 (LiegTeilG) gilt nicht verboten, auch wenn die Teilung sonst verboten wäre. -/
example : ausnahmeLiegTeilG .ja .verboten = .nichtVerboten := by decide

/-- Beispiel: Eine offene Ausnahme nach § 2 Abs 4 lässt ein Verbot offen. -/
example : ausnahmeLiegTeilG .offen .verboten = .offen := by decide

/-! ## Dreijahresfrist der Genehmigung (§ 2 Abs 5) -/

/-- Ist die Ausnahmegenehmigung am Tag `stichtag` außer Kraft (§ 2 Abs 5)? `rechtskraft`: Tag der Rechtskraft der Genehmigung;
    `durchgefuehrt`: Tag der grundbücherlichen Durchführung des Plans (`none`: noch nicht); `bescheinigung`: Ist die
    Bescheinigung des Vermessungsamtes nach § 39 Abs 3 VermG erteilt worden? `ja`: außer Kraft. Solange die Frist läuft, ist die
    Genehmigung nicht außer Kraft. @key p2/abs5 -/
def krntLfg_genehmigungAusserKraft (rechtskraft : Datum) (durchgefuehrt : Option Datum) (bescheinigung : Wertung)
    (stichtag : Datum) : Wertung :=
  if rechtskraft.jahr < 2000 || Datum.lt stichtag rechtskraft then .offen
  else
    let ende := Datum.plusJahre rechtskraft 3
    let tag := durchgefuehrt.getD stichtag
    match Fristende.rechtzeitigMitOderOhneVerschiebung ende tag, durchgefuehrt with
    | .ja, none => .nein
    | .ja, some _ => match bescheinigung with
      | .ja => .nein
      | _ => .offen
    | .nein, _ => .ja
    | .offen, _ => .offen

/-- Rechtskraft am 1. März 2027: ohne Durchführung am 1. März 2030 (Freitag) noch in Kraft, am 5. März außer Kraft. -/
theorem krntlfg_genehmigung_drei_jahre :
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ none .nein ⟨2030, 3, 1⟩ = .nein ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ none .nein ⟨2030, 3, 5⟩ = .ja ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ (some ⟨2029, 5, 2⟩) .ja ⟨2031, 1, 1⟩ = .nein ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ (some ⟨2030, 3, 5⟩) .ja ⟨2031, 1, 1⟩ = .ja ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ (some ⟨2029, 5, 2⟩) .nein ⟨2031, 1, 1⟩ = .offen := by decide +kernel

/-! ## Grenzfälle -/

example : krntLfg_genehmigungAusserKraft ⟨2000, 1, 3⟩ none .nein ⟨2000, 6, 1⟩ = .nein ∧
    krntLfg_genehmigungAusserKraft ⟨1999, 1, 4⟩ none .nein ⟨1999, 6, 1⟩ = .offen ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ none .nein ⟨2027, 2, 1⟩ = .offen ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ none .nein ⟨2027, 3, 1⟩ = .nein ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 2⟩ none .nein ⟨2030, 3, 4⟩ = .offen := by decide +kernel

end AustrianLawLean.KrntLFG.Teilung
