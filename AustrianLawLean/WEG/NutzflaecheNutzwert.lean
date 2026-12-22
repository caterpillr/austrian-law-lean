import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WEG.Begruendung

/-!
# Nutzfläche, Nutzwert und Änderung der Miteigentumsanteile (§§ 7, 8, 10 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 7 (`NOR40029891`), § 8 (`NOR40080361`), § 10 (`NOR40138440`).

Zitate:
* **§ 7 WEG 2002:**
  * § 7 Satz 1: „Die Nutzfläche ist in Quadratmetern auszudrücken.“
  * § 7 Satz 2: „Sie ist auf Grund des behördlich genehmigten Bauplans zu berechnen.“
  * § 7 Satz 3: „Ist dies jedoch nicht möglich oder wird eine Abweichung des Bauplans vom Naturmaß des jeweiligen Wohnungseigentumsobjekts um mehr als 3 vH erwiesen, so ist dessen Nutzfläche nach dem Naturmaß zu berechnen.“
* **§ 8 WEG 2002:**
  * § 8 Abs 1 Satz 1: „Der Nutzwert ist in einer ganzen Zahl auszudrücken, wobei Teilbeträge unter 0,5 abgerundet und ab 0,5 aufgerundet werden.“
  * § 8 Abs 1 Satz 2: „Er ist aus der Nutzfläche und aus Zuschlägen oder Abstrichen für Umstände zu berechnen, die nach der Verkehrsauffassung den Wert des Wohnungseigentumsobjekts erhöhen oder vermindern, wie etwa dessen Zweckbestimmung, Stockwerkslage, Lage innerhalb eines Stockwerks oder dessen Ausstattung mit offenen Balkonen, Terrassen und Zubehörobjekten im Sinne des § 2 Abs. 3.“
  * § 8 Abs 2 Satz 1: „Zuschläge für die Ausstattung mit Zubehörobjekten im Sinne des § 2 Abs. 3 sowie mit offenen Balkonen und Terrassen sind in einer ganzen Zahl auszudrücken; es gilt die Rundungsbestimmung des Abs. 1 erster Satz; der Zuschlag ist jedoch mindestens mit der Zahl Eins anzusetzen.“
  * § 8 Abs 2 Satz 2: „Sonstige werterhöhende oder wertvermindernde Unterschiede, die insgesamt nur einen Zuschlag oder Abstrich von nicht mehr als 2 vH rechtfertigen würden, sind zu vernachlässigen.“
  * § 8 Abs 3 Satz 1: „Der Nutzwert eines Abstellplatzes für ein Kraftfahrzeug darf dessen Nutzfläche - außer zur Berücksichtigung von Zubehörobjekten - rechnerisch nicht übersteigen.“
  * § 8 Abs 3 Satz 2: „Bei seiner Berechnung ist neben den in Abs. 1 genannten Umständen auch zu berücksichtigen, ob der Abstellplatz in einem Gebäude oder im Freien liegt, letzterenfalls ob er überdacht ist.“
* **§ 10 WEG 2002:**
  * § 10 Abs 1: „Die gerichtliche Nutzwertfestsetzung kann in den Fällen des § 9 Abs. 2 Z 1 bis 4 von jedem Miteigentümer und Wohnungseigentumsbewerber, in den Fällen des § 9 Abs. 2 Z 5 nur gemeinsam von den von der Änderung oder Übertragung betroffenen Wohnungseigentümern beantragt werden.“
  * § 10 Abs 2 Satz 1: „Die gerichtliche Nutzwertfestsetzung kann im Fall des § 9 Abs. 2 Z 2 nur innerhalb eines Jahres ab Rechtskraft der Bewilligung der Einverleibung von Wohnungseigentum und in den Fällen des § 9 Abs. 2 Z 3 und 4 nur innerhalb eines Jahres ab Vollendung der Bauführung beantragt werden.“
  * § 10 Abs 2 Satz 2: „Für einen Wohnungseigentumsbewerber beginnt im Fall des § 9 Abs. 2 Z 2 die Antragsfrist erst mit der Verständigung von der Einverleibung des Wohnungseigentums.“
  * § 10 Abs 3 Satz 1: „Sollen auf Grund einer gerichtlichen (§ 9 Abs. 2 und 3) oder einvernehmlichen (§ 9 Abs. 6) Nutzwertfestsetzung die Miteigentumsanteile geändert werden, so kann dies bei bereits einverleibtem Wohnungseigentum durch Berichtigung in sinngemäßer Anwendung des § 136 Abs. 1 GBG 1955 geschehen.“
  * § 10 Abs 3 Satz 2: „Wenn die Berichtigung bei keinem der Miteigentumsanteile zu einer Änderung von mehr als 10 vH führt, ist sie auf Antrag auch nur eines der von der Änderung betroffenen Miteigentümer vorzunehmen; einer Zustimmung der übrigen Miteigentümer oder Buchberechtigten bedarf es in diesem Fall nicht.“
  * § 10 Abs 3 Satz 3: „Wird hingegen ein Miteigentumsanteil durch die Berichtigung um mehr als 10 vH geändert, so ist die Berichtigung nur mit Zustimmung aller Miteigentümer und derjenigen Buchberechtigten zulässig, die Rechte an einem Miteigentumsanteil haben, der durch die Berichtigung kleiner wird.“
  * § 10 Abs 3 Satz 4: „Bücherliche Rechte, die auf den Miteigentumsanteilen lasten, beziehen sich ohne weiteres auf die berichtigten Miteigentumsanteile.“
  * § 10 Abs 4 Satz 1: „Liegen die im vorstehenden Absatz genannten Voraussetzungen einer Berichtigung in sinngemäßer Anwendung des § 136 Abs. 1 GBG 1955 nicht vor, so haben die Miteigentümer zur Änderung der Miteigentumsanteile entsprechend einer gerichtlichen oder einvernehmlichen Nutzwertfestsetzung gegenseitig Miteigentumsanteile in einem solchen Ausmaß zu übernehmen und zu übertragen, dass jedem Wohnungseigentümer der nun für sein Wohnungseigentumsobjekt erforderliche Mindestanteil zukommt.“
  * § 10 Abs 4 Satz 2: „Mangels vereinbarter Unentgeltlichkeit ist für die übernommenen Miteigentumsanteile ein angemessenes Entgelt zu entrichten.“
  * § 10 Abs 4 Satz 3: „Die durch die einzelne Übertragung entstehenden Kosten und Abgaben hat der Miteigentümer zu tragen, dem ein Miteigentumsanteil übertragen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 7 (0), § 8 (6), § 10 (18). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* RS0119359 (§ 8): »Eine allein auf Kosten eines Miteigentümers vorgenommene sonstige bessere Ausstattung oder Grundrissgestaltung eines WE-Objekts ist dagegen nicht zu berücksichtigen.« Dass ein Objekt vermietet ist, spielt nach demselben Rechtssatz keine Rolle; das Modell hat dafür keine Eingabe.
* RS0082868 (§ 8, zum WEG 1975): »die Summe der Nutzwerte ist anzuführen.« (`NutzflaecheNutzwert.nutzwertSumme`).
* RS0117708 (§ 10 Abs 2): »die gemäß § 10 Abs 2 WEG 2002 unbefristete gerichtliche Festsetzung der Nutzwerte auf Antrag eines Miteigentümers oder Wohnungseigentumsbewerbers zu.« (Z 1: unbefristet).
* RS0134478 (§ 10 Abs 2): »Abzustellen ist dabei auf die Beendigung des eigentlichen baulichen Vorgangs, das allfällige baurechtliche Erfordernis einer Baubewilligung oder Bauanzeige hat auf den Lauf dieser Frist keinen Einfluss.«
* RS0133650 (§ 10 Abs 3): »setzt nach Wortlaut, Systematik und Zweck dieser Bestimmung eine vorangegangene gerichtliche (§ 9 Abs 2 und 3 WEG) oder einvernehmliche (§ 9 Abs 6 WEG) Neufestsetzung der Nutzwerte voraus.«
* RS0124537 (§ 10 Abs 3): »kommt es auf das Ausmaß der Anteilsveränderung im Verhältnis zum betreffenden Anteil und nicht auf das Ausmaß der Veränderung im Verhältnis zur Gesamtliegenschaft an.«
* RS0123506 (§ 10 Abs 4): »bedarf es bei Nichtanwendbarkeit des § 136 GBG einer grundbuchsfähigen Urkunde«.

Nicht übernommen:
* RS0118149 (Widmung als Rechtstitel für die Nutzung): betrifft Nutzungsbefugnisse, nicht die Berechnung.
* RS0083252 (Widmung als Grundlage der Festsetzung, zum WEG 1975): Verfahrensfrage, keine Rechengröße.
* RS0118481 (Begründung auf Grund von Bauplänen): beim § 6 (Modul MietverhaeltnisEinverleibung) verwendet.
* RS0123135 (Faktor 3,5 für ein Geschäftslokal im Einzelfall): Bestätigt die Bewertung als Eingabe (Grundwert), ohne Regel.
* RS0097520 (allgemeine Teile, zum WEG 1975): betrifft die Widmung, nicht § 10.
* RS0082872 (Festsetzung für alle Objekte): wie RS0082868.
* RS0083159 (Fälle der Neufestsetzung nach § 3 Abs 2 WEG 1975 nicht abschließend): betrifft die alte Fassung.
* RS0083126 (Antragslegitimation, zu § 13 WEG 1975): alte Rechtslage.
* RS0118638 (Verfahren nach § 52 Abs 1 Z 1, eigentumsrechtliche Folgen): betrifft § 52.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 7 Satz 3: die Bezugsgröße der 3 vH; das Modell nimmt das Naturmaß, wie ‚Abweichung des Bauplans vom Naturmaß‘ sagt.
* § 8 Abs 2 Satz 2: ‚insgesamt‘; das Modell saldiert Zuschläge und Abstriche.
* § 8 Abs 3 Satz 1: ‚rechnerisch nicht übersteigen‘, vor oder nach dem Runden; halten beide Lesarten die Fläche ein: erlaubt, übersteigen beide
  sie: nicht, sonst offen.
* § 10 Abs 2: befristet sind nur die Z 2 bis 4; die Z 1 (RS0117708) und, als Lesart, die Z 5 sind unbefristet.

## Befunde

* **Drei Prozent beim Naturmaß (`nutzflaeche_beispiele`):** Erst mehr als 3 vH verschiebt die Fläche auf das Naturmaß.
* **Mindestens 1 (`zubehoer_mindestens_eins`):** Jeder Zubehörzuschlag ist mindestens 1.
* **Frist ohne Baurecht (`baubewilligung_ohne_einfluss`):** Die Baubewilligung ändert das Fristende nicht.
* **Zehn Prozent je Anteil (`NutzflaecheNutzwert.berichtigung_beispiele`):** Über 10 vH eines Anteils braucht die Berichtigung alle Miteigentümer und die betroffenen Buchberechtigten.
* **Übernahmen und Übertragungen gleichen sich aus (`differenzen_ausgeglichen`):** Bei gleicher Summe der Anteile.

**Annahmen:** Nutzfläche und Grundwert in Hundertsteln. Die Prozentsätze der sonstigen Umstände beziehen sich auf den Grundwert. Die Jahresfristen sind materiellrechtlich (§§ 902, 903 ABGB, Art 5 EuFrÜb); Zählweise: Jahrestag, bei Fehlen der Monatsletzte.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 121 Mutanten, 103 gültig, 102 getötet, 1 überlebt, 18 ungültig. Der Überlebende (‚<‘ statt ‚≤‘ beim Betrag der Differenz) ist gleichwertig. Ohne brechenden Mutanten: `baubewilligung_ohne_einfluss` (Aussage über ein nicht gelesenes Feld).

## Nicht modelliert

* Die Wertung, welche Umstände den Wert erhöhen oder vermindern, und ihre Höhe (§ 8 Abs 1 Satz 2) sind Eingaben.
* Das Verfahren (§ 52) und die einzelnen Grundbuchsschritte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 10 WEG 2002, OGH RS0119359, RS0134478, RS0124537, RS0133650 | `nutzflaeche_beispiele`, `zubehoer_mindestens_eins`, `baubewilligung_ohne_einfluss`, `NutzflaecheNutzwert.berichtigung_beispiele`, `differenzen_ausgeglichen`

namespace AustrianLawLean.WEG.NutzflaecheNutzwert

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-! ## § 7: Nutzfläche -/

/-- § 7: Die Nutzfläche in Hundertstel Quadratmetern (Satz 1: in Quadratmetern auszudrücken). `bauplan` ist die Fläche des behördlich
    genehmigten Plans, `none`, wenn die Berechnung danach nicht möglich ist; `naturmass` ist das erwiesene Naturmaß, `none`, wenn keines
    erwiesen ist. Satz 3: Ist der Plan nicht möglich oder weicht er erwiesenermaßen um mehr als 3 vH ab (Bezugsgröße: das Naturmaß),
    gilt das Naturmaß; sonst der Plan. `none`, wenn weder Plan noch Naturmaß vorliegt.

    @key p7/t1/satz1
    @key p7/t1/satz2
    @key p7/t1/satz3 -/
def nutzflaeche (bauplan naturmass : Option Nat) : Option Nat :=
  match bauplan, naturmass with
  | none, n => n
  | some b, none => some b
  | some b, some n => if Begruendung.weichtUmMehrAlsDreiProzentAb b n then some n else some b

/-- Genau 3 vH Abweichung (103 m² Plan, 100 m² Natur) lässt den Plan gelten, 3,01 vH nicht, auch nach unten; ohne Plan gilt die Natur,
    ohne Naturmaß der Plan. -/
theorem nutzflaeche_beispiele :
    nutzflaeche (some 10300) (some 10000) = some 10300 ∧ nutzflaeche (some 10301) (some 10000) = some 10000 ∧
    nutzflaeche (some 9699) (some 10000) = some 10000 ∧ nutzflaeche (some 9700) (some 10000) = some 9700 ∧
    nutzflaeche none (some 8500) = some 8500 ∧ nutzflaeche (some 8500) none = some 8500 ∧
    nutzflaeche none none = none := by decide

/-! ## § 8: Nutzwert -/

/-- § 8 Abs 1 Satz 1: Aus Hundertsteln eine ganze Zahl, Teilbeträge unter 0,5 abgerundet, ab 0,5 aufgerundet.

    @key p8/abs1/satz1 -/
def runde (hundertstel : Nat) : Nat := (hundertstel + 50) / 100

/-- 12,49 wird 12, 12,50 wird 13. -/
theorem runde_grenze : runde 1249 = 12 ∧ runde 1250 = 13 ∧ runde 1200 = 12 ∧ runde 1299 = 13 := by decide

/-- Ein sonstiger werterhöhender oder wertvermindernder Umstand (§ 8 Abs 1 Satz 2, Abs 2 Satz 2). -/
structure Umstand where
  /-- Zuschlag (positiv) oder Abstrich (negativ) in Basispunkten des Grundwerts. -/
  satz : Int
  /-- Allein auf Kosten eines Miteigentümers vorgenommene bessere Ausstattung oder Grundrissgestaltung (RS0119359: nicht zu berücksichtigen). -/
  aufKostenEinesMiteigentuemers : Bool
  deriving DecidableEq, Repr

/-- Die Summe der zu berücksichtigenden sonstigen Unterschiede in Basispunkten (RS0119359 nimmt die auf eigene Kosten aus). -/
def sonstigeSumme (l : List Umstand) : Int :=
  (l.filter fun u => !u.aufKostenEinesMiteigentuemers).foldl (fun a u => a + u.satz) 0

/-- § 8 Abs 2 Satz 2: Unterschiede, die insgesamt nur einen Zuschlag oder Abstrich von nicht mehr als 2 vH rechtfertigen, sind zu
    vernachlässigen; „insgesamt“ liest das Modell als die saldierte Summe.

    @key p8/abs2/satz2 -/
def sonstigeZuschlag (l : List Umstand) : Int :=
  if (sonstigeSumme l).natAbs ≤ 200 then 0 else sonstigeSumme l

/-- Die 2 vH sind eine Grenze: 2 vH fällt weg, 2,01 vH wirkt ganz, auch als Abstrich; Gegenläufiges saldiert; auf eigene Kosten zählt nicht. -/
theorem sonstige_beispiele :
    sonstigeZuschlag [⟨200, false⟩] = 0 ∧ sonstigeZuschlag [⟨201, false⟩] = 201 ∧ sonstigeZuschlag [⟨-200, false⟩] = 0 ∧
    sonstigeZuschlag [⟨-201, false⟩] = -201 ∧ sonstigeZuschlag [⟨500, false⟩, ⟨-400, false⟩] = 0 ∧
    sonstigeZuschlag [⟨500, false⟩, ⟨-200, false⟩] = 300 ∧ sonstigeZuschlag [⟨500, true⟩] = 0 ∧
    sonstigeZuschlag [⟨300, false⟩, ⟨900, true⟩] = 300 := by decide

/-- § 8 Abs 2 Satz 1: Der Zuschlag für ein Zubehörobjekt, einen offenen Balkon oder eine Terrasse, in einer ganzen Zahl, mindestens 1.

    @key p8/abs2/satz1 -/
def zubehoerZuschlag (hundertstel : Nat) : Nat := max 1 (runde hundertstel)

/-- Auch ein kleiner Zubehörwert zählt mindestens 1; 1,50 wird 2. -/
theorem zubehoer_beispiele : zubehoerZuschlag 0 = 1 ∧ zubehoerZuschlag 40 = 1 ∧ zubehoerZuschlag 149 = 1 ∧ zubehoerZuschlag 150 = 2 ∧
    zubehoerZuschlag 500 = 5 := by decide

/-- Der Zubehörzuschlag ist nie 0. -/
theorem zubehoer_mindestens_eins (h : Nat) : 1 ≤ zubehoerZuschlag h := by unfold zubehoerZuschlag; omega

/-- § 8 Abs 1 Satz 2: Der Nutzwert aus dem Grundwert (in Hundertsteln; er ergibt sich aus der Nutzfläche und der Bewertung des Gutachtens),
    den sonstigen Zuschlägen oder Abstrichen (in Basispunkten dieses Grundwerts) und den Zuschlägen nach Abs 2 Satz 1.

    @key p8/abs1/satz2 -/
def nutzwert (grundwert : Nat) (sonstige : List Umstand) (zubehoer : List Nat) : Nat :=
  runde (grundwert * (10000 + sonstigeZuschlag sonstige).toNat / 10000) + (zubehoer.map zubehoerZuschlag).sum

/-- Ein Grundwert unter 0,5 ergibt 0, ein Zubehör unter 0,5 zählt 1. Grundwert 80: ohne Umstände 80; mit 5 vH Zuschlag 84; ein Zuschlag von 2 vH wirkt nicht; ein Balkon (Wert 2,4) gibt 2 dazu;
    ein Abstrich von 10 vH gibt 72. -/
theorem nutzwert_beispiele :
    nutzwert 8000 [] [] = 80 ∧ nutzwert 8000 [⟨500, false⟩] [] = 84 ∧ nutzwert 8000 [⟨200, false⟩] [] = 80 ∧
    nutzwert 8000 [] [240] = 82 ∧ nutzwert 8000 [⟨-1000, false⟩] [] = 72 ∧ nutzwert 8050 [] [] = 81 ∧
    nutzwert 1004949 [] [] = 10049 ∧ nutzwert 1004950 [] [] = 10050 ∧ nutzwert 40 [] [] = 0 ∧ nutzwert 8000 [] [40] = 81 := by decide

/-- § 8 Abs 3 Satz 1: Der Nutzwert eines Abstellplatzes darf dessen Nutzfläche (in Hundertsteln, ohne Zubehör) rechnerisch nicht übersteigen.
    `grund` ist der Nutzwert ohne Zubehör vor dem Runden. Ob „rechnerisch“ vor oder nach dem Runden gilt, sagt der Text nicht; beide Lesarten
    werden gerechnet: halten beide die Fläche ein, `.ja`, übersteigen beide sie, `.nein`, sonst `.offen`.

    @key p8/abs3/satz1 -/
def abstellplatzZulaessig (grund flaeche : Nat) : Wertung :=
  if flaeche < grund && flaeche < runde grund * 100 then .nein
  else if grund ≤ flaeche && runde grund * 100 ≤ flaeche then .ja
  else .offen

/-- Fläche 12,50 m²: Grundwert 13 darüber ist unzulässig; 12,50 rundet auf 13 und bleibt offen; 12 ist zulässig. 12,01 bei 12 m² und 12,20 bei
    12,10 m² liegen ungerundet darüber, gerundet (12) nicht: offen. -/
theorem abstellplatz_beispiele :
    abstellplatzZulaessig 1300 1250 = .nein ∧ abstellplatzZulaessig 1250 1250 = .offen ∧
    abstellplatzZulaessig 1249 1250 = .ja ∧ abstellplatzZulaessig 1200 1200 = .ja ∧
    abstellplatzZulaessig 1201 1200 = .offen ∧ abstellplatzZulaessig 1220 1210 = .offen ∧
    abstellplatzZulaessig 1251 1250 = .nein ∧ abstellplatzZulaessig 1300 1290 = .nein ∧ abstellplatzZulaessig 40 30 = .offen ∧ abstellplatzZulaessig 1299 1299 = .offen ∧ abstellplatzZulaessig 40 40 = .ja := by decide

/-- Wo ein Abstellplatz liegt (§ 8 Abs 3 Satz 2). -/
inductive Stellplatzlage where
  /-- In einem Gebäude. -/
  | gebaeude
  /-- Im Freien; `ueberdacht` ist `none`, solange nicht erhoben. -/
  | frei (ueberdacht : Option Bool)
  deriving DecidableEq, Repr

/-- § 8 Abs 3 Satz 2: Bei der Berechnung ist neben den Umständen des Abs 1 zu berücksichtigen, ob der Abstellplatz in einem Gebäude oder im Freien
    liegt und im zweiten Fall, ob er überdacht ist: Erhoben ist, was der Text dafür verlangt.

    @key p8/abs3/satz2 -/
def lageErhoben : Stellplatzlage → Bool
  | .gebaeude => true
  | .frei u => u.isSome

/-- Im Gebäude genügt die Lage; im Freien muss die Überdachung feststehen, gleich wie sie ausfällt. -/
theorem lage_beispiele :
    lageErhoben .gebaeude = true ∧ lageErhoben (.frei (some true)) = true ∧ lageErhoben (.frei (some false)) = true ∧
    lageErhoben (.frei none) = false := by decide

/-- RS0082868: Die Festsetzung hat alle als Wohnungseigentumsobjekte in Betracht kommenden Objekte zu erfassen und die Summe der Nutzwerte
    anzuführen: `none`, wenn ein Objekt keinen Nutzwert hat oder keines genannt ist. -/
def nutzwertSumme (objekte : List (Option Nat)) : Option Nat :=
  if objekte.isEmpty then none
  else objekte.foldl (fun a n => match a, n with | some s, some v => some (s + v) | _, _ => none) (some 0)

/-- Die Summe der Nutzwerte ist der Nenner des Mindestanteils (`WEG.Begruendung.istMindestanteil`): 60 und 140 sind 200; ein Objekt ohne Wert macht
    die Festsetzung unvollständig. -/
theorem summe_beispiele :
    nutzwertSumme [some 60, some 140] = some 200 ∧ nutzwertSumme [some 60, none] = none ∧ nutzwertSumme [] = none ∧
    nutzwertSumme [none, some 5] = none := by decide

/-! ## § 10 Abs 1 und 2: Antragsrecht und Fristen -/

/-- Die Fälle des § 9 Abs 2 nach ihren Ziffern. -/
inductive Fall9 where
  | z1 | z2 | z3 | z4 | z5
  deriving DecidableEq, Repr

/-- Antwort auf die Frage nach dem Antragsrecht. -/
inductive Antragsrecht where
  /-- Der Antrag steht offen. -/
  | zulaessig
  /-- „Nur gemeinsam“ verfehlt. -/
  | ausgeschlossen
  /-- § 10 Abs 1 nennt die Person nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
structure Antragsteller9 where
  miteigentuemer : Bool
  wohnungseigentumsbewerber : Bool
  /-- Alle von der Änderung oder Übertragung betroffenen Wohnungseigentümer beantragen gemeinsam (nur für Z 5). -/
  alleBetroffenenGemeinsam : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1.

    @key p10/abs1 -/
def antragsrecht (f : Fall9) (a : Antragsteller9) : Antragsrecht :=
  match f with
  | .z5 => if a.alleBetroffenenGemeinsam then .zulaessig else .ausgeschlossen
  | _ => if a.miteigentuemer || a.wohnungseigentumsbewerber then .zulaessig else .nichtGeregelt

/-- In Z 1 bis 4 genügt jeder Miteigentümer oder Bewerber; in Z 5 nur die betroffenen Wohnungseigentümer gemeinsam, ein einzelner Miteigentümer
    nicht. -/
theorem antragsrecht_beispiele :
    antragsrecht .z2 ⟨true, false, false⟩ = .zulaessig ∧ antragsrecht .z4 ⟨false, true, false⟩ = .zulaessig ∧
    antragsrecht .z1 ⟨false, false, true⟩ = .nichtGeregelt ∧ antragsrecht .z5 ⟨true, true, false⟩ = .ausgeschlossen ∧
    antragsrecht .z5 ⟨true, false, true⟩ = .zulaessig := by decide

/-- Die Antragsfrist einer gerichtlichen Nutzwertfestsetzung. -/
inductive Antragsfrist where
  /-- Ein Jahr, mit diesem Ende. -/
  | endet (ende : Ende)
  /-- Unbefristet (Z 1 nach RS0117708; Z 5 als Lesart, weil § 10 Abs 2 keine Frist nennt). -/
  | unbefristet
  /-- Das fristauslösende Ereignis ist noch nicht eingetreten oder nicht bekannt. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Ereignisse, an die § 10 Abs 2 die Frist knüpft. -/
structure Ereignisse10 where
  /-- Rechtskraft der Bewilligung der Einverleibung des Wohnungseigentums. -/
  rechtskraftEinverleibung : Option Datum
  /-- Beendigung des baulichen Vorgangs (RS0134478). -/
  bauvollendung : Option Datum
  /-- Baurechtliche Bewilligung oder Anzeige (RS0134478: ohne Einfluss). -/
  baubewilligung : Option Datum
  /-- Verständigung eines Wohnungseigentumsbewerbers von der Einverleibung. -/
  verstaendigungBewerber : Option Datum

/-- Ein Jahr ab dem Ereignis, mit der Regel des Zivilrechts für das Ende an einem freien Tag (§§ 902, 903 ABGB, Art 5 EuFrÜb). -/
def jahresfrist (k : Fristkalender) (ab : Datum) : Ende :=
  Regel.zivilrecht.ende k (Datum.toTag (Datum.plusJahre ab 1))

/-- § 10 Abs 2: Für Z 2 läuft die Frist ab Rechtskraft der Einverleibungsbewilligung, für den Bewerber erst ab seiner Verständigung; für Z 3 und 4
    ab Vollendung der Bauführung. Die Z 1 ist nach RS0117708 unbefristet. Für die Z 5 nennt der Text ebenso keine Frist; Lesart: auch sie ist
    unbefristet.

    @key p10/abs2/satz1
    @key p10/abs2/satz2 -/
def antragsfrist (k : Fristkalender) (f : Fall9) (bewerber : Bool) (e : Ereignisse10) : Antragsfrist :=
  match f with
  | .z1 | .z5 => .unbefristet
  | .z2 =>
    match (if bewerber then e.verstaendigungBewerber else e.rechtskraftEinverleibung) with
    | some d => .endet (jahresfrist k d)
    | none => .offen
  | .z3 | .z4 =>
    match e.bauvollendung with
    | some d => .endet (jahresfrist k d)
    | none => .offen

/-- Ist der Antrag am Tag `heute` rechtzeitig? `ja`, wenn unbefristet oder nicht nach dem Ende; `offen`, wenn die Frist offen ist. -/
def rechtzeitigBeantragt (f : Antragsfrist) (heute : Datum) : Wertung :=
  match f with
  | .endet e => e.rechtzeitig (Datum.toTag heute)
  | .unbefristet => .ja
  | .offen => .offen

/-- Die Baubewilligung ändert die Frist nicht (RS0134478). -/
theorem baubewilligung_ohne_einfluss (k : Fristkalender) (f : Fall9) (b : Bool) (e : Ereignisse10) (d : Option Datum) :
    antragsfrist k f b { e with baubewilligung := d } = antragsfrist k f b e := by
  cases f <;> rfl

/-- Rechtskraft am 13. 6. 2026: Das Jahr endet am Sonntag, 13. 6. 2027, also erst am Montag, 14. 6.; der 15. ist zu spät. Der Bewerber rechnet ab der
    Verständigung am 1. 7. 2026. -/
theorem antragsfrist_nutzwert_beispiele :
    rechtzeitigBeantragt (antragsfrist kalender2026 .z2 false ⟨some ⟨2026, 6, 13⟩, none, none, none⟩) ⟨2027, 6, 14⟩ = .ja ∧
    rechtzeitigBeantragt (antragsfrist kalender2026 .z2 false ⟨some ⟨2026, 6, 13⟩, none, none, none⟩) ⟨2027, 6, 15⟩ = .nein ∧
    rechtzeitigBeantragt (antragsfrist kalender2026 .z2 true ⟨some ⟨2026, 6, 13⟩, none, none, some ⟨2026, 7, 1⟩⟩) ⟨2027, 7, 1⟩ = .ja ∧
    rechtzeitigBeantragt (antragsfrist kalender2026 .z2 true ⟨some ⟨2026, 6, 13⟩, none, none, some ⟨2026, 7, 1⟩⟩) ⟨2027, 7, 2⟩ = .nein ∧
    antragsfrist kalender2026 .z2 true ⟨some ⟨2026, 6, 13⟩, none, none, none⟩ = .offen ∧
    rechtzeitigBeantragt (antragsfrist kalender2026 .z3 false ⟨none, some ⟨2026, 3, 1⟩, none, none⟩) ⟨2027, 3, 1⟩ = .ja ∧
    rechtzeitigBeantragt (antragsfrist kalender2026 .z4 false ⟨none, some ⟨2026, 3, 1⟩, none, none⟩) ⟨2027, 3, 2⟩ = .nein ∧
    antragsfrist kalender2026 .z3 false ⟨some ⟨2026, 1, 1⟩, none, none, none⟩ = .offen ∧
    antragsfrist kalender2026 .z1 false ⟨none, none, none, none⟩ = .unbefristet ∧
    antragsfrist kalender2026 .z5 false ⟨some ⟨2026, 1, 1⟩, some ⟨2026, 1, 1⟩, none, none⟩ = .unbefristet ∧
    rechtzeitigBeantragt .offen ⟨2027, 1, 1⟩ = .offen ∧ rechtzeitigBeantragt .unbefristet ⟨2030, 1, 1⟩ = .ja := by
  decide +kernel

/-! ## § 10 Abs 3 und 4: Änderung der Miteigentumsanteile -/

/-- Die Nutzwertfestsetzung, auf deren Grundlage geändert werden soll. -/
inductive Festsetzung where
  /-- Gerichtlich (§ 9 Abs 2 und 3). -/
  | gerichtlich
  /-- Einvernehmlich (§ 9 Abs 6). -/
  | einvernehmlich
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 1 mit RS0133650: Der Weg der Berichtigung. -/
inductive Berichtigungsweg where
  /-- Berichtigung in sinngemäßer Anwendung des § 136 Abs 1 GBG 1955 möglich. -/
  | eroeffnet
  /-- Ohne vorangegangene Neufestsetzung der Nutzwerte keine Berichtigung (RS0133650). -/
  | ausgeschlossen
  /-- Bei nicht einverleibtem Wohnungseigentum sagt Satz 1 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 1.

    @key p10/abs3/satz1 -/
def berichtigungsweg (f : Option Festsetzung) (einverleibt : Bool) : Berichtigungsweg :=
  match f with
  | none => .ausgeschlossen
  | some _ => if einverleibt then .eroeffnet else .nichtGeregelt

/-- Ohne Festsetzung ausgeschlossen, mit ihr und Einverleibung eröffnet, ohne Einverleibung nicht geregelt. -/
theorem berichtigungsweg_beispiele :
    berichtigungsweg none true = .ausgeschlossen ∧ berichtigungsweg (some .gerichtlich) true = .eroeffnet ∧
    berichtigungsweg (some .einvernehmlich) true = .eroeffnet ∧ berichtigungsweg (some .gerichtlich) false = .nichtGeregelt := by
  decide

/-- Ein Miteigentumsanteil vor und nach der Berichtigung, als Zähler über demselben Nenner. -/
structure Anteil10 where
  alt : Nat
  neu : Nat
  deriving DecidableEq, Repr

/-- Die Änderung eines Anteils ist größer als 10 vH seiner selbst (RS0124537: im Verhältnis zum Anteil, nicht zur Liegenschaft). -/
def mehrAlsZehnProzent (a : Anteil10) : Bool :=
  a.alt < 10 * (if a.alt ≤ a.neu then a.neu - a.alt else a.alt - a.neu)

/-- 10 vH sind noch keine Änderung von mehr als 10 vH, darüber schon, auch nach unten. -/
theorem zehn_prozent_grenze :
    mehrAlsZehnProzent ⟨100, 110⟩ = false ∧ mehrAlsZehnProzent ⟨100, 111⟩ = true ∧ mehrAlsZehnProzent ⟨100, 90⟩ = false ∧
    mehrAlsZehnProzent ⟨100, 89⟩ = true ∧ mehrAlsZehnProzent ⟨10, 12⟩ = true := by decide

/-- Ausgang der Berichtigung. -/
inductive Berichtigung where
  /-- Auf Antrag auch nur eines Betroffenen vorzunehmen, ohne Zustimmung der übrigen. -/
  | vorzunehmen
  /-- Zulässig, weil alle Zustimmungen vorliegen. -/
  | zulaessig
  /-- Zustimmung aller Miteigentümer oder der Buchberechtigten fehlt. -/
  | unzulaessig
  /-- Keine Änderung über 10 vH und kein Antrag: Abs 3 Satz 2 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Zustimmungen zur Berichtigung. -/
structure Zustimmungen10 where
  /-- Antrag eines von der Änderung betroffenen Miteigentümers. -/
  antragEinesBetroffenen : Bool
  /-- Zustimmung aller Miteigentümer. -/
  alleMiteigentuemer : Bool
  /-- Zustimmung aller Buchberechtigten an Anteilen, die durch die Berichtigung kleiner werden. -/
  buchberechtigteDerVerkleinerten : Bool
  /-- Es gibt überhaupt Buchberechtigte an Anteilen, die kleiner werden. -/
  buchberechtigteVorhanden : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 2 und 3: Ohne Änderung von mehr als 10 vH ist die Berichtigung auf Antrag auch nur eines Betroffenen vorzunehmen, ohne
    Zustimmungen; mit einer solchen nur mit Zustimmung aller Miteigentümer und der Buchberechtigten an kleiner werdenden Anteilen.

    @key p10/abs3/satz2
    @key p10/abs3/satz3 -/
def berichtigung (anteile : List Anteil10) (z : Zustimmungen10) : Berichtigung :=
  if anteile.any mehrAlsZehnProzent then
    if z.alleMiteigentuemer && (!z.buchberechtigteVorhanden || z.buchberechtigteDerVerkleinerten) then .zulaessig else .unzulaessig
  else if z.antragEinesBetroffenen then .vorzunehmen
  else .nichtGeregelt

/-- Unter 10 vH genügt ein Antrag; über 10 vH braucht es alle Miteigentümer und die Buchberechtigten; gibt es keine, genügen die Miteigentümer. -/
theorem berichtigung_beispiele :
    berichtigung [⟨100, 105⟩, ⟨100, 95⟩] ⟨true, false, false, true⟩ = .vorzunehmen ∧
    berichtigung [⟨100, 105⟩, ⟨100, 95⟩] ⟨false, true, true, true⟩ = .nichtGeregelt ∧
    berichtigung [⟨100, 120⟩] ⟨true, false, true, true⟩ = .unzulaessig ∧
    berichtigung [⟨100, 120⟩] ⟨false, true, false, true⟩ = .unzulaessig ∧
    berichtigung [⟨100, 120⟩] ⟨false, true, true, true⟩ = .zulaessig ∧
    berichtigung [⟨100, 80⟩] ⟨false, true, false, false⟩ = .zulaessig := by decide

/-- § 10 Abs 3 Satz 4: Bücherliche Rechte auf den Anteilen beziehen sich ohne weiteres auf die berichtigten Anteile.

    @key p10/abs3/satz4 -/
def belasteterAnteil (berichtigt : Bool) (a : Anteil10) : Nat := if berichtigt then a.neu else a.alt

/-- Vor der Berichtigung belastet das Recht den alten, danach den neuen Anteil. -/
theorem belasteter_anteil_folgt_der_berichtigung (a : Anteil10) :
    belasteterAnteil true a = a.neu ∧ belasteterAnteil false a = a.alt := ⟨rfl, rfl⟩

/-- § 10 Abs 4 Satz 1: Die Differenz, die ein Wohnungseigentümer zum erforderlichen Mindestanteil übernehmen (positiv) oder übertragen
    (negativ) muss; Anteile als Zähler über demselben Nenner (der Summe der Nutzwerte).

    @key p10/abs4/satz1 -/
def differenz (ist soll : Nat) : Int := (soll : Int) - (ist : Int)

/-- Die Übernahmen und Übertragungen gleichen einander aus, wenn die Ist- und die Soll-Anteile dieselbe Summe haben. -/
theorem differenzen_ausgeglichen (l : List (Nat × Nat)) (h : (l.map Prod.fst).sum = (l.map Prod.snd).sum) :
    (l.map fun p => differenz p.1 p.2).sum = 0 := by
  have hh : ∀ l : List (Nat × Nat), (l.map fun p => differenz p.1 p.2).sum
      = ((l.map Prod.snd).sum : Int) - ((l.map Prod.fst).sum : Int) := by
    intro l
    induction l with
    | nil => simp
    | cons p t ih =>
      rw [List.map_cons, List.sum_cons, ih]
      simp only [List.map_cons, List.sum_cons, differenz]
      push_cast
      omega
  rw [hh, h]; omega

/-- Ein Eigentümer mit 30 und erforderlichen 40 übernimmt 10, der andere überträgt 10. -/
theorem differenz_beispiele : differenz 30 40 = 10 ∧ differenz 40 30 = -10 ∧ differenz 25 25 = 0 := by decide

/-- § 10 Abs 4 Satz 1: Müssen die Anteile durch Übernahme und Übertragung geändert werden? Der Satz setzt eine gerichtliche oder einvernehmliche
    Nutzwertfestsetzung voraus („entsprechend“): Ohne sie (Weg `.ausgeschlossen`) nein. Bei nicht einverleibtem Wohnungseigentum (Weg
    `.nichtGeregelt`) spricht der Satz von noch keinem „Wohnungseigentümer“: offen. Ist der Weg eröffnet, ja, wenn die Berichtigung an einer
    Zustimmung scheitert, nein, wenn sie vorzunehmen oder zulässig ist, und offen, wenn Abs 3 zum Fall ohne Antrag nichts sagt. -/
def uebertragungNoetig (weg : Berichtigungsweg) (b : Berichtigung) : Wertung :=
  match weg with
  | .ausgeschlossen => .nein
  | .nichtGeregelt => .offen
  | .eroeffnet =>
    match b with
    | .unzulaessig => .ja
    | .vorzunehmen | .zulaessig => .nein
    | .nichtGeregelt => .offen

/-- Zulässige Berichtigung: keine Übertragung; scheitert sie an der Zustimmung, schon; ohne Festsetzung nein; ohne Einverleibung oder ohne Antrag
    offen. -/
theorem uebertragung_beispiele :
    uebertragungNoetig .eroeffnet .vorzunehmen = .nein ∧ uebertragungNoetig .eroeffnet .zulaessig = .nein ∧
    uebertragungNoetig .eroeffnet .unzulaessig = .ja ∧ uebertragungNoetig .eroeffnet .nichtGeregelt = .offen ∧
    uebertragungNoetig .nichtGeregelt .zulaessig = .offen ∧ uebertragungNoetig .nichtGeregelt .unzulaessig = .offen ∧
    uebertragungNoetig .ausgeschlossen .vorzunehmen = .nein ∧ uebertragungNoetig .ausgeschlossen .unzulaessig = .nein := by decide

/-- § 10 Abs 4 Satz 2: Mangels vereinbarter Unentgeltlichkeit ist ein angemessenes Entgelt zu entrichten; `none` heißt: kein Entgelt. `angemessen`
    ist der Betrag, den die Angemessenheit verlangt (Wertung, Eingabe).

    @key p10/abs4/satz2 -/
def entgelt (unentgeltlichVereinbart : Bool) (angemessen : Nat) : Option Nat :=
  if unentgeltlichVereinbart then none else some angemessen

/-- Vereinbarte Unentgeltlichkeit: kein Entgelt; sonst das angemessene. -/
theorem entgelt_beispiele (n : Nat) : entgelt true n = none ∧ entgelt false n = some n := ⟨rfl, rfl⟩

/-- Eine einzelne Übertragung eines Anteils mit den Kosten und Abgaben, die sie auslöst (Cent). -/
structure Uebertragung where
  /-- Miteigentümer, der überträgt. -/
  uebertraeger : Nat
  /-- Miteigentümer, dem ein Anteil übertragen wird. -/
  erwerber : Nat
  /-- Kosten und Abgaben dieser Übertragung. -/
  kosten : Nat
  deriving DecidableEq, Repr

/-- § 10 Abs 4 Satz 3: Was die Person an Kosten und Abgaben trägt: die aller Übertragungen, bei denen sie erwirbt.

    @key p10/abs4/satz3 -/
def kostenLast (l : List Uebertragung) (person : Nat) : Nat :=
  ((l.filter fun u => u.erwerber == person).map Uebertragung.kosten).sum

/-- Der Erwerber trägt, nicht der Übertragende; wer zweimal erwirbt, trägt beides. -/
theorem kosten_beispiele :
    kostenLast [⟨1, 2, 100⟩, ⟨3, 2, 50⟩, ⟨2, 1, 7⟩] 2 = 150 ∧ kostenLast [⟨1, 2, 100⟩, ⟨3, 2, 50⟩] 1 = 0 ∧
    kostenLast [⟨1, 2, 100⟩, ⟨3, 2, 50⟩, ⟨2, 1, 7⟩] 1 = 7 := by decide

/-- RS0123506: Die Urkunde zur Übertragung nach Abs 4 bedarf ‚insbesondere‘ bestimmter Übertragungen, Aufsandungserklärungen und eines Rechtsgrunds:
    `true` heißt, dieser Mindestinhalt ist da, nicht, dass die Urkunde genügt. -/
def urkundeMindestinhalt (bestimmteAnteile aufsandung rechtsgrund : Bool) : Bool :=
  bestimmteAnteile && aufsandung && rechtsgrund

/-- Fehlt eines der drei, genügt die Urkunde nicht. -/
theorem urkunde_beispiele :
    urkundeMindestinhalt true true true = true ∧ urkundeMindestinhalt false true true = false ∧
    urkundeMindestinhalt true false true = false ∧ urkundeMindestinhalt true true false = false := by decide

end AustrianLawLean.WEG.NutzflaecheNutzwert
