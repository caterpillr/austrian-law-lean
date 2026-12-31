import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Erdwärme, Wärmepumpe, Sand- und Kiesgewinnung (§ 31c)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Wasserrechtsgesetz 1959 (WRG, BGBl. Nr. 215/1959, Gesetzesnummer `10010290`): § 31c (`NOR40151483`).

Dazu für die Befristung von Anzeigen die früheren Fassungen `NOR40023240`, `NOR40080275` und `NOR40127545` (historisch). Die geltende Fassung gilt seit
19. Juni 2013; die früheren galten vom 11. August 2001 bis 26. Juli 2006 (kein Anzeigeverfahren), vom 27. Juli 2006 bis 30. März 2011 und vom 31. März 2011 bis 18. Juni 2013.
Für frühere Tage als den 19. Juni 2013 sagt das Modell nichts über die Bewilligungspflicht.

Zitate:
* **§ 31c WRG:**
  * § 31c Abs 1: „Unbeschadet der Bestimmungen der §§ 9, 32, 34 und 38 bedarf die Gewinnung von Sand und Kies der wasserrechtlichen Bewilligung, wenn sie mit besonderen Vorrichtungen erfolgt.“
  * § 31c Abs 2: „Bei Vorhaben nach Abs. 1, die nach den gewerberechtlichen Vorschriften genehmigungspflichtig sind oder die dem Mineralrohstoffgesetz unterliegen, entfällt die Bewilligungspflicht, wenn das Vorhaben außerhalb wasserrechtlich besonders geschützter Gebiete geplant ist.“
  * § 31c Abs 3 Satz 1: „In den Fällen des Abs. 1 und 2 hat die jeweils zuständige Behörde insbesondere die zur Vermeidung einer Gewässerverunreinigung (§ 30) notwendigen und nach dem Stand der Technik möglichen Vorkehrungen zu treffen, die nach Beendigung der Entnahme zu treffenden Maßnahmen aufzutragen sowie darauf zu achten, daß Gemeinden in der Versorgung ihrer Bewohner mit Trinkwasser nicht beeinträchtigt werden.“
  * § 31c Abs 3 Satz 2: „Die Bewilligung kann auch zeitlich befristet erteilt werden.“
  * § 31c Abs 4: „Auf die in Abs. 1 bis 3 genannten Vorhaben finden die §§ 27 Abs. 4 und 29, soweit es sich um Vorhaben handelt, die der Gewerbeordnung oder dem Bergrecht unterliegen, diese Vorschriften sinngemäß Anwendung.“
  * § 31c Abs 5 Satz 1: „Die Abs. 1 bis 4 finden sinngemäß Anwendung auf“
  * § 31c Abs 5 lit a: „Anlagen zur Gewinnung von Erdwärme in wasserrechtlich besonders geschützten Gebieten (§§ 34, 35 und 55g Abs. 1 Z 1) und in geschlossenen Siedlungsgebieten ohne zentrale Trinkwasserversorgung;“
  * § 31c Abs 5 lit b Satz 1: „Anlagen zur Gewinnung von Erdwärme in Form von Vertikalkollektoren (Tiefsonden), soweit sie nicht von lit. a erfasst sind, sofern sie eine Tiefe von 300 m überschreiten oder in Gebieten mit gespannten oder artesisch gespannten Grundwasservorkommen.“
  * § 31c Abs 5 lit b Satz 2: „Die Grenzen derartiger Gebiete sind im Wasserbuch in geeigneter Weise ersichtlich zu machen.“
  * § 31c Abs 5 lit c: „Anlagen zur Wärmenutzung der Gewässer.“
  * § 31c Abs 5 Schluss: „Auf Vorhaben gem. lit. a, b und c ist das Anzeigeverfahren gemäß § 114 anzuwenden.“
  * § 31c Abs 5 Schluss Satz 2: „In Abweichung von § 114 Abs. 4 sind Bewilligungen mit 25 Jahren ab Einbringung der Anzeige befristet.“
  * § 31c Abs 5 Schluss, Fassung `NOR40080275` (27. 7. 2006 bis 30. 3. 2011): „Auf Vorhaben gem. lit. b und c ist das Anzeigeverfahren gemäß § 114 anzuwenden. In Abweichung von § 114 Abs. 4 sind Bewilligungen für Tiefsonden mit 25 Jahren ab Einbringung der Anzeige befristet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz `WRG §31c` (0 Treffer, nach Rechtssätzen), VwGH `WRG 1959 §31c` (10 Rechtssätze, gelesen). VfGH und LVwG nicht abgefragt.

* **§ 31c Abs 5 lit b, VwGH Ro 2019/07/0007** (23. 2. 2022, `ECLI:AT:VWGH:2022:RO2019070007.J03`): »Damit die Bewilligungspflicht ausgelöst wird, muss die Behörde bzw. das VwG daher das Vorliegen eines solchen Gebietes feststellen.« Deshalb ist ein gespanntes Grundwasservorkommen eine festgestellte Eingabe; der Bohrbefund allein ändert daran nichts (J04), die Sorgfaltspflicht nach § 31 bleibt.
* **§ 31c Abs 5, VwGH Ra 2023/04/0111** (12. 10. 2023, `ECLI:AT:VWGH:2023:RA2023040111.L03`): »Gemäß § 356b Abs. 1 Z 2 GewO 1994 sind die Vorschriften des WRG 1959 von der Gewerbebehörde (dem VwG) dann mitanzuwenden, wenn die zu genehmigende Betriebsanlage eine Erd- oder Wasserwärmepumpe (§ 31c Abs. 5 WRG 1959) umfasst.« Die Mitanwendung modelliert `GewO.Mitanwendung356a.wrgMitanzuwenden`.
* **§ 31c Abs 5, VwGH Ro 2017/07/0003** (27. 7. 2017, `ECLI:AT:VWGH:2017:RO2017070003.J01` ff): Das Anzeigeverfahren schützt Rechte Dritter; Parteistellung und Verfahren sind nicht modelliert. Parteistellung von Gemeinden: VwGH 2006/07/0108 (`ECLI:AT:VWGH:2007:2006070108.X01`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 31c Abs 2 und Abs 5: entfällt die Anzeigepflicht bei gewerblichen Erdwärmeanlagen?** Abs 5 lässt Abs 1 bis 4 „sinngemäß“ gelten, also auch den Wegfall nach Abs 2 für gewerberechtlich genehmigungspflichtige Vorhaben außerhalb geschützter Gebiete; § 356b Abs 1 Z 2 GewO 1994 verlangt aber die Mitanwendung des WRG bei Erd- und Wasserwärmepumpen. Für solche Anlagen gibt das Modell offen aus.

## Annahmen

* Abs 5 lit a gilt, wenn die Anlage in einem geschützten Gebiet ODER in einem geschlossenen Siedlungsgebiet ohne zentrale Trinkwasserversorgung liegt.
* Der 25. Jahrestag der Anzeige selbst ist offen (Fristende nach dem Wortlaut „25 Jahren ab Einbringung“, die Anwendung der §§ 32, 33 AVG auf diese Frist ist nicht geklärt).
* Die COVID-Sondervorschriften von 2020 betreffen diese Befristung nicht (sie sind nicht einschlägig).

## Befunde

* **Wärmepumpe mit Sonde (`wrg_erdwaerme_faelle`):** Außerhalb geschützter Gebiete und geschlossener Siedlungen braucht eine Tiefsonde erst über 300 m oder in Gebieten mit gespanntem Grundwasser das Anzeigeverfahren; exakt 300 m nicht.
* **Ab 2027:** Sieht § 31c ein Anzeigeverfahren vor, ist nach § 13 Abs 7 des Erneuerbaren-Ausbau-Beschleunigungsgesetzes
  das Anzeigeverfahren nach jenem Gesetz anzuwenden, sofern es die Zahl der Parteien nicht erweitert
  (`EABG.Verfahren.waermepumpen_erdreich`). Ob die 25 Jahre dann gelten, ist offen; ältere Anzeigen bleiben (§ 63 Abs 1 EABG).
* **Befristung 25 Jahre (`wrg_befristung_grenzen`):** ab Einbringung der Anzeige, nicht ab Bewilligung.
* **Keine Entwarnung:** Auch ohne § 31c können §§ 10 oder 34 und Landesrecht eine Bewilligung verlangen.

## Nicht modelliert

* Das Anzeigeverfahren (§ 114), Auflagen, Parteistellung, Landesrecht, §§ 10 und 34.
* @nicht-modelliert p31c/abs3/satz1: Pflichten der Behörde bei der Vorschreibung von Vorkehrungen
* @nicht-modelliert p31c/abs3/satz2: Befristung im Ermessen der Behörde
* @nicht-modelliert p31c/abs4: sinngemäße Anwendung anderer Paragraphen
* @nicht-modelliert p31c/abs5/satz1: Verweisungssatz
* @nicht-modelliert p31c/abs5/litb/satz2: Ersichtlichmachung im Wasserbuch

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 31c WRG: Sand und Kies, Erdwärme (Tiefsonde über 300 m oder gespanntes Grundwasser), Wärmenutzung, Anzeigeverfahren, 25 Jahre | `wrg_erdwaerme_faelle`, `wrg_befristung_grenzen`, `wrg_sand_kies_entfall`

namespace AustrianLawLean.WRG.Erdwaerme31c

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gilt die gelesene geltende Fassung. -/
def stand : Datum := ⟨2013, 6, 19⟩

/-- Was für ein Vorhaben nach § 31c gilt. -/
inductive Pflicht where
  /-- Bewilligungspflicht (Abs 1). -/
  | bewilligung
  /-- Anzeigeverfahren nach § 114 (Abs 5 Schlussteil). -/
  | anzeigeverfahren
  /-- Die Bewilligungspflicht entfällt (Abs 2). -/
  | entfaellt
  /-- § 31c erfasst das Vorhaben nicht; andere Bewilligungen bleiben möglich. -/
  | nichtVon31cErfasst
  | offen
  deriving DecidableEq, Repr

/-- § 31c Abs 1 und 2 WRG: Sand- und Kiesgewinnung mit besonderen Vorrichtungen; Wegfall bei gewerberechtlich genehmigungspflichtigem oder MinroG-Vorhaben außerhalb besonders geschützter Gebiete.
    @key p31c/abs1
    @key p31c/abs2 -/
def sandUndKies (tag : Datum) (mitBesonderenVorrichtungen gewerbeGenehmigungspflichtigOderMinroG : Bool) (ausserhalbGeschuetzterGebiete : Wertung) : Option Pflicht :=
  if Datum.lt tag stand then none
  else some (if !mitBesonderenVorrichtungen then .nichtVon31cErfasst
    else if !gewerbeGenehmigungspflichtigOderMinroG then .bewilligung
    else match ausserhalbGeschuetzterGebiete with
      | .ja => .entfaellt
      | .nein => .bewilligung
      | .offen => .offen)

/-- Die Anlage nach Abs 5. -/
inductive Anlage where
  /-- Erdwärmeanlage; `tiefsonde`: Vertikalkollektor, `tiefeM`: Tiefe in Metern. -/
  | erdwaerme (tiefsonde : Bool) (tiefeM : Nat)
  /-- Anlage zur Wärmenutzung der Gewässer (etwa Grundwasser-Wärmepumpe). -/
  | waermenutzungGewaesser

/-- § 31c Abs 5 lit a bis c: Ist die Anlage erfasst? lit a: geschütztes Gebiet (§§ 34, 35, 55g Abs 1 Z 1) oder geschlossenes Siedlungsgebiet ohne zentrale Trinkwasserversorgung; lit b: Tiefsonde
    über 300 m oder in Gebieten mit (festgestelltem) gespanntem oder artesisch gespanntem Grundwasser; lit c: Wärmenutzung der Gewässer.
    @key p31c/abs5/lita
    @key p31c/abs5/litb/satz1
    @key p31c/abs5/litc -/
def erfasstAbs5 (a : Anlage) (geschuetztesGebiet geschlosseneSiedlungOhneTrinkwasser gespanntesGrundwasser : Wertung) : Wertung :=
  match a with
  | .erdwaerme tiefsonde m =>
      let litA := geschuetztesGebiet.oder geschlosseneSiedlungOhneTrinkwasser
      let litB := if tiefsonde then (Wertung.ofBool (decide (300 < m))).oder gespanntesGrundwasser else Wertung.nein
      litA.oder litB
  | .waermenutzungGewaesser => .ja

/-- § 31c Abs 5 Schlussteil WRG: das Ergebnis für Wärmeanlagen. Gewerberechtlich genehmigungspflichtige Anlagen außerhalb geschützter Gebiete sind offen (Abs 2 sinngemäß).
    @key p31c/abs5/s1/satz1 -/
def waermeanlage (tag : Datum) (a : Anlage) (geschuetztesGebiet geschlosseneSiedlungOhneTrinkwasser gespanntesGrundwasser gewerbeGenehmigungspflichtig : Wertung) : Option Pflicht :=
  if Datum.lt tag stand then none
  else some (match erfasstAbs5 a geschuetztesGebiet geschlosseneSiedlungOhneTrinkwasser gespanntesGrundwasser with
    | .nein => .nichtVon31cErfasst
    | .offen => .offen
    | .ja => match gewerbeGenehmigungspflichtig, geschuetztesGebiet with
      | .nein, _ => .anzeigeverfahren
      | _, .ja => .anzeigeverfahren
      | _, _ => .offen)

/-- § 31c Abs 5 Schlussteil Satz 2 WRG: Ist die Befristung der durch Anzeige erlangten Bewilligung noch nicht abgelaufen? ‚ja‘ heißt nicht, dass die Bewilligung noch besteht: Sie kann vorher erlöschen (§ 27), was
    hier nicht geprüft ist. Vor dem Anzeigetag offen. 25 Jahre ab Einbringung der Anzeige; der 25. Jahrestag selbst ist offen. Anzeigen
    zwischen 27. Juli 2006 und 30. März 2011 (alte Fassung): 25 Jahre nur für Tiefsonden; vom 31. März 2011 bis 18. Juni 2013: Anzeigeverfahren für lit a, b und c, 25 Jahre nur für
    Tiefsonden; vor dem 27. Juli 2006 gab es kein Anzeigeverfahren; für andere Anlagen als Tiefsonden aus den alten Fassungen offen.
    @key p31c/abs5/s1/satz2 -/
def befristungNochNichtAbgelaufen (anzeigeTag heute : Datum) (tiefsonde : Bool) : Wertung :=
  if Datum.lt anzeigeTag ⟨2006, 7, 27⟩ then .offen
  else if !tiefsonde && Datum.lt anzeigeTag stand then .offen
  else if Datum.lt heute anzeigeTag then .offen
  else
    let ende := anzeigeTag.plusJahre 25
    if Datum.lt heute ende then .ja else if heute = ende then .offen else .nein

/-- Tiefsonde außerhalb geschützter Gebiete und Siedlungen: erst über 300 m oder in gespanntem Grundwasser; in geschützten Gebieten auch ohne Tiefsonde; Grundwasserwärmepumpe immer; Unbekanntes bleibt offen. -/
theorem wrg_erdwaerme_faelle :
    waermeanlage stand (.erdwaerme true 300) .nein .nein .nein .nein = some .nichtVon31cErfasst ∧ waermeanlage stand (.erdwaerme true 301) .nein .nein .nein .nein = some .anzeigeverfahren ∧
    waermeanlage stand (.erdwaerme true 100) .nein .nein .ja .nein = some .anzeigeverfahren ∧ waermeanlage stand (.erdwaerme false 2) .nein .nein .ja .nein = some .nichtVon31cErfasst ∧
    waermeanlage stand (.erdwaerme false 2) .ja .nein .nein .nein = some .anzeigeverfahren ∧ waermeanlage stand (.erdwaerme false 2) .nein .ja .nein .nein = some .anzeigeverfahren ∧
    waermeanlage stand .waermenutzungGewaesser .nein .nein .nein .nein = some .anzeigeverfahren ∧ waermeanlage stand (.erdwaerme true 100) .nein .nein .offen .nein = some .offen ∧
    waermeanlage stand .waermenutzungGewaesser .nein .nein .nein .ja = some .offen ∧ waermeanlage stand .waermenutzungGewaesser .ja .nein .nein .ja = some .anzeigeverfahren ∧
    waermeanlage ⟨2013, 6, 18⟩ .waermenutzungGewaesser .nein .nein .nein .nein = none := by decide

/-- Befristung: am Vortag des 25. Jahrestags nicht abgelaufen, am Jahrestag offen, danach abgelaufen; vor dem Anzeigetag und bei älteren Anzeigen ohne Tiefsonde offen. -/
theorem wrg_befristung_grenzen :
    befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2040, 5, 3⟩ false = .ja ∧ befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2040, 5, 4⟩ false = .offen ∧ befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2040, 5, 5⟩ false = .nein ∧
    befristungNochNichtAbgelaufen ⟨2007, 1, 2⟩ ⟨2032, 1, 3⟩ true = .nein ∧ befristungNochNichtAbgelaufen ⟨2007, 1, 2⟩ ⟨2030, 1, 1⟩ true = .ja ∧ befristungNochNichtAbgelaufen ⟨2007, 1, 2⟩ ⟨2030, 1, 1⟩ false = .offen ∧
    befristungNochNichtAbgelaufen ⟨2005, 1, 2⟩ ⟨2030, 1, 1⟩ true = .offen ∧ befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2015, 5, 3⟩ false = .offen ∧
    befristungNochNichtAbgelaufen ⟨2015, 5, 4⟩ ⟨2015, 5, 4⟩ false = .ja := by decide

/-- § 31c Abs 1 und 2: besondere Vorrichtungen nötig; der Wegfall braucht Genehmigungspflicht oder MinroG und die Lage außerhalb geschützter Gebiete. -/
theorem wrg_sand_kies_entfall :
    sandUndKies stand false true .ja = some .nichtVon31cErfasst ∧ sandUndKies stand true false .ja = some .bewilligung ∧ sandUndKies stand true true .ja = some .entfaellt ∧
    sandUndKies stand true true .nein = some .bewilligung ∧ sandUndKies stand true true .offen = some .offen ∧ sandUndKies ⟨2013, 6, 18⟩ true true .ja = none := by decide

/-- Fassungstag und die Grenztage der früheren Fassungen (27. Juli 2006, 19. Juni 2013). -/
theorem wrg_erdwaerme_stichtage :
    sandUndKies ⟨2013, 6, 19⟩ true false .ja = some .bewilligung ∧ sandUndKies ⟨2013, 6, 18⟩ true false .ja = none ∧
    befristungNochNichtAbgelaufen ⟨2006, 7, 27⟩ ⟨2010, 1, 1⟩ true = .ja ∧ befristungNochNichtAbgelaufen ⟨2006, 7, 26⟩ ⟨2010, 1, 1⟩ true = .offen ∧
    befristungNochNichtAbgelaufen ⟨2013, 6, 19⟩ ⟨2020, 1, 1⟩ false = .ja ∧ befristungNochNichtAbgelaufen ⟨2013, 6, 18⟩ ⟨2020, 1, 1⟩ false = .offen := by decide

end AustrianLawLean.WRG.Erdwaerme31c
