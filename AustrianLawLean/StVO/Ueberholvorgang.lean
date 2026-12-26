import AustrianLawLean.Grundlagen.Wertung

/-!
# Überholen: Seite, Anzeige, Seitenabstand, Geschwindigkeit des Überholten (§ 15 StVO)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. StVO 1960 (Gesetzesnummer 10011336) § 15 `NOR40276986`; § 2 Abs 1 Z 29 (Begriff „Überholen“) `NOR40276985`; § 22 Abs 1 Satz 1 (Warnzeichen) `NOR12155402`. Eine künftige Fassung ist nicht bekannt. Die Überholverbote (§ 16), das Vorbeifahren (§ 17) und den Abstand
beim Hintereinanderfahren (§ 18) behandelt `StVO.Ueberholen` (Lauf 1 von AP 178, mit `StVO.Ueberholen.ueberholenErgebnis`); dieses Modul ergänzt die Regeln des Überholvorgangs selbst. Die Strafe nach § 99 steht in `StVO.Strafen`.

**§ 15 StVO (Überholen).**
* **Abs 1:** „Außer in den Fällen der Abs. 2 und 2a darf der Lenker eines Fahrzeuges nur links überholen.“
* **Abs 2:** „Rechts sind zu überholen: a) Fahrzeuge, deren Lenker die Absicht anzeigen, nach links einzubiegen oder zum linken Fahrbahnrand zuzufahren und die Fahrzeuge links eingeordnet haben, b) Schienenfahrzeuge, wenn der Abstand zwischen ihnen und dem rechten Fahrbahnrand genügend groß ist; auf
  Einbahnstraßen dürfen Schienenfahrzeuge auch in diesem Fall links überholt werden.“
* **Abs 2a:** „Fahrzeuge des Straßendienstes, die bei einer Arbeitsfahrt einen anderen als den rechten Fahrstreifen benützen, dürfen rechts überholt werden, sofern nicht noch genügend Platz vorhanden ist, um links zu überholen, und sich aus Straßenverkehrszeichen nichts anderes ergibt.“
* **Abs 3:** „Der Lenker des überholenden Fahrzeuges hat den bevorstehenden Überholvorgang nach § 11 über den Wechsel des Fahrstreifens und nach § 22 über die Abgabe von Warnzeichen rechtzeitig anzuzeigen.“
* **Abs 4:** „Beim Überholen ist ein der Verkehrssicherheit und der Fahrgeschwindigkeit entsprechender seitlicher Abstand vom Fahrzeug, das überholt wird, einzuhalten. Beim Überholen mit Kraftfahrzeugen von Radfahrern und Rollerfahrern (§ 68a) hat der Seitenabstand im Ortsgebiet mindestens 1, 5 m und außerhalb des
  Ortsgebietes mindesten 2 m zu betragen; bei einer gefahrenen Geschwindigkeit des überholenden Kraftfahrzeuges von höchstens 30 km/h kann der Seitenabstand der Verkehrssicherheit entsprechend reduziert werden.“ (Die Schreibweisen „1, 5 m“ und „mindesten“ stehen so im RIS.)
* **Abs 5:** „Der Lenker eines Fahrzeuges, das überholt wird, darf die Geschwindigkeit nicht erhöhen, sobald ihm der Überholvorgang angezeigt worden ist (Abs. 3) oder er den Überholvorgang nach den Verkehrsverhältnissen sonst wahrgenommen haben mußte. Dies gilt nicht für die Führer von Schienenfahrzeugen.“

**§ 22 Abs 1 Satz 1 StVO (Warnzeichen), Verweis aus § 15 Abs 3.** „Wenn es die Verkehrssicherheit erfordert, hat der Lenker eines Fahrzeuges andere Straßenbenützer mit der zum Abgeben von akustischen Warnzeichen bestimmten Vorrichtung durch deutliche Schallzeichen, sofern solche Vorrichtungen nicht vorhanden oder gestört sind, durch deutliche Zurufe zu warnen.“ Das Warnzeichen
ist also nur zu geben, **wenn die Verkehrssicherheit es erfordert**.

**Begriff, § 2 Abs 1 Z 29 StVO (Auszug).** „Überholen: das Vorbeibewegen eines Fahrzeuges an einem auf derselben Fahrbahn in der gleichen Richtung fahrenden Fahrzeug; nicht als Überholen gelten […] das Nebeneinanderfahren von Fahrzeugreihen, auch mit unterschiedlicher Geschwindigkeit, auf Fahrbahnen mit mehr als einem Fahrstreifen
für die betreffende Fahrtrichtung“.

## Rechtsprechung

Abgefragt mit `ris.py judikatur "StVO 1960 §15"` am 10. Dezember 2026: OGH (11 Treffer, alle gelesen) und VwGH (73 Treffer, die ersten 50 gelesen). Wörtlich gelesen:

* **Abs 1 verbietet jedes andere Überholen (VwGH 89/18/0179, 11. 5. 1990, `ECLI:AT:VWGH:1990:1989180179.X02`, Dokumentnummer `JWR_1989180179_19900511X02`):** »§ 15 Abs 1 StVO enthält infolge der Wendung - darf der Lenker eines Fahrzeuges nur links überholen - ein Verbot, auf andere Weise zu überholen, sofern die Ausnahmsfälle des § 15 Abs 2 StVO und
  des § 15 Abs 2a StVO nicht gegeben sind.« (`abs1_ohne_ausnahme_nur_links`.)
* **Rechtsüberholen ist eine Ausnahme (OGH RS0073795, `ECLI:AT:OGH0002:1964:RS0073795`):** »Da das Rechtsüberholen eine Ausnahme darstellt, muß ein Kraftfahrzeuglenker, ehe er rechts überholt, besonders sorgfältig prüfen, ob alle Voraussetzungen für ein solches regelwidriges Fahrmanöver gegeben sind; dies insbesondere dann, wenn mit hoher Geschwindigkeit und einem hohen
  Geschwindigkeitsunterschied rechts überholt wird.«
* **Anzeige: gegenüber auch dem Überholten, Fahrstreifenwechsel vor dem Überholen (VwGH 97/03/0364, 17. 3. 1999, `ECLI:AT:VWGH:1999:1997030364.X04`, Dokumentnummer `JWR_1997030364_19990317X04`; ebenso VwGH 96/02/0224):** »Ein allfälliger Fahrstreifenwechsel NACH einem Überholvorgang ist in § 11 Abs 2 StVO geregelt; hingegen ist der beabsichtigte Fahrstreifenwechsel anläßlich eines BEVORSTEHENDEN Überholvorganges in § 15 Abs 3 StVO geregelt. Der in § 15 Abs 3 StVO
  enthaltene Hinweis auf § 11 und § 22 StVO bezieht sich lediglich auf die Art der Anzeige des Überholvorganges gegenüber anderen Straßenbenützern, worunter auch die zu überholenden Fahrzeuglenker zu verstehen sind (Hinweis E 23.10.1986, 86/02/0097).«
* **Seitenabstand nach der Lage (VwGH 83/03/0027, 16. 1. 1985, `ECLI:AT:VWGH:1985:1983030027.X01`, Dokumentnummer `JWR_1983030027_19850116X01`):** »Welcher seitliche Abstand als "entsprechend" im Sinne des § 15 Abs 4 StVO anzusehen ist, hängt von der jeweiligen Verkehrssituation im Einzelfall ab und ist ua unter Bedachtnahme auf die Fahrgeschwindigkeit und die Art des überholenden Fahrzeuges
  einerseits und des überholten Fahrzeuges andererseits zu beurteilen. Beim Überholen eines einspurigen Fahrzeuges muss jedenfalls ein größerer Seitenabstand als beim Überholen eines mehrspurigen Fahrzeuges eingehalten werden. Beim Überholen eines Radfahrers durch einen Tankwagenzug mit einer Geschwindigkeit von 40 km/h ist ein Seitenabstand von 75 cm zu gering, um ihn der Vorschrift des § 15
  Abs 4 StVO entsprechend ansehen zu können (Hinweis E 6.6.1963, 1224/62 und E 9.9.1981, 3464/80).« Und VwGH 87/03/0059 (1. 7. 1987, `ECLI:AT:VWGH:1987:1987030059.X04`, Dokumentnummer `JWR_1987030059_19870701X04`): »Da es am Maßstab des § 15 Abs 4 StVO gemessen jedenfalls unzulässig ist, dem überholten Fahrzeug bis zur Streifung nahe zu kommen, bedarf es im Falle des Streifens des überholten Fahrzeuges auch keiner weiteren Feststellungen etwa hinsichtlich der Geschwindigkeiten der beiden beteiligten Fahrzeuge und der Breite der Straße.« (`seitenabstandErfuellt`: Berührung ist immer ein Verstoß.)
* **Seitenabstand zum Radfahrer (OGH RS0074028, `ECLI:AT:OGH0002:1963:RS0074028`):** »Mit Schwankungen eines Radfahrers muß beim Überholen immer gerechnet werden; es ist daher ein etwas größerer Sicherheitsabstand einzuhalten als beim Überholen eines mehrspurigen Fahrzeuges.« **Und (OGH RS0074003, `ECLI:AT:OGH0002:1969:RS0074003`):** »Der Seitenabstand muss umso größer sein, je höher die Fahrgeschwindigkeit des überholenden Fahrzeuges und je labiler das überholte Fahrzeug
  (mehrspurig, einspurig) ist. Beim Überholen eines einspurigen Fahrzeuges ist unter normalen Umständen ein Seitenabstand von einem Meter ausreichend, nicht aber bei einer Fahrgeschwindigkeit von fünfundachtzig bis einhundert km/h und einer Sichtbehinderung gegenüber dem zu überholenden Fahrzeug.« (Siehe die Spannung unten.)
* **Abs 5: jede Erhöhung (VwGH 86/18/0097, 4. 7. 1986, `ECLI:AT:VWGH:1986:1986180097.X01`, Dokumentnummer `JWR_1986180097_19860704X01`):** »§ 15 Abs 5 der StVO 1960 verbietet schlechthin jede Erhöhung der Geschwindigkeit unter den dort weiter genannten Umständen; dem Bfr musste demnach nicht eine "relevante Erhöhung der Fahrgeschwindigkeit" zum Vorwurf gemacht werden, damit der Tatbestand des § 15 Abs 5 legcit als hergestellt
  angesehen werden konnte.« (`abs5_grenze`: schon ein km/h mehr ist ein Verstoß.)
* **Nebeneinanderfahren von Fahrzeugreihen (VwGH 2000/03/0032, 11. 12. 2002, `ECLI:AT:VWGH:2002:2000030032.X01`, Dokumentnummer `JWR_2000030032_20021211X01`):** »Voraussetzung dafür, dass das Nebeneinanderfahren mit unterschiedlicher Geschwindigkeit nicht als "Überholen" gilt, ist daher, dass sich auf beiden Fahrstreifen Fahrzeugreihen fortbewegen. Von einer Fahrzeugreihe kann aber erst dann gesprochen werden, wenn mindestens drei Fahrzeuge auf einem Fahrstreifen hintereinander fahren.«

## Spannungen

### Seitenabstand beim Überholen eines Radfahrers: ein Meter oder 1,5 m und 2 m?
**Art:** Novelle

**Wortlaut:** § 15 Abs 4 Satz 2: „Beim Überholen mit Kraftfahrzeugen von Radfahrern und Rollerfahrern (§ 68a) hat der Seitenabstand im Ortsgebiet mindestens 1, 5 m und außerhalb des Ortsgebietes mindesten 2 m zu betragen; […]“ (`NOR40276986`).

**Rechtsprechung:** OGH RS0074003 (`ECLI:AT:OGH0002:1969:RS0074003`): „Beim Überholen eines einspurigen Fahrzeuges ist unter normalen Umständen ein Seitenabstand von einem Meter ausreichend, […]“; das RIS führt als letzte Entscheidung zu diesem Rechtssatz 2Ob166/22h vom 27. 9. 2022 (Abfrage vom 10. Dezember 2026).

**Fassungen:** Die Fassung vom 30. September 2022 (Abfrage mit Datum 30. 9. 2022) hat in Abs 4 nur den Satz 1; die Fassung vom 1. Oktober 2022 hat den Satz 2 mit 1, 5 m und 2 m. Die letzte im Rechtssatz genannte Entscheidung (27. 9. 2022) liegt vor dem Inkrafttreten des Satzes 2, der Rechtssatz von 1969 ist also zu einer Fassung ohne Satz 2 ergangen.

**Modell:** Das Modul folgt dem Wortlaut: Für Kraftfahrzeuge, die Radfahrer und Rollerfahrer überholen, sind 150 cm im Ortsgebiet und 200 cm außerhalb ein Mindestmaß (`mindestabstand`); für sonstige Überholvorgänge gibt der Wortlaut nur den Maßstab des Satzes 1 (Wertung). Der Rechtssatz von 1969 wird für Kraftfahrzeuge und Radfahrer nicht übertragen. Ob der Rechtssatz seither, zum Beispiel in einer neueren Entscheidung, an Satz 2 angepasst wurde, sagt das RIS nicht (keine Entscheidung nach dem 27. 9. 2022 in seiner Liste); der Unterschied zeigt `spannung_seitenabstand`: 100 cm genügen nach dem Rechtssatz „unter normalen Umständen“, nicht nach dem Wortlaut des Satzes 2.

## Befunde

* **Nur links, außer in drei Fällen (`abs1_ohne_ausnahme_nur_links`, `links_abbieger_genau_bei_beiden`, `seite_beispiele`):** Rechts zu überholen ist nur erlaubt oder geboten bei einem linksabbiegenden Fahrzeug, wenn sein Lenker die Absicht angezeigt **und** sich links eingeordnet hat (nur eines von beiden genügt nicht), bei Schienenfahrzeugen mit genügendem Abstand zum rechten Rand (in der Einbahnstraße
  wahlweise auch links) und bei Fahrzeugen des Straßendienstes auf Arbeitsfahrt, wenn links nicht mehr genug Platz ist und kein Zeichen etwas anderes anordnet. Dass beim Straßendienst links daneben erlaubt bleibt, ist **Lesart**. Das Rechtsüberholen verlangt besondere Sorgfalt (OGH RS0073795).
* **Die Anzeige verlangt ein Warnzeichen nur, wenn es die Verkehrssicherheit erfordert (`warnzeichen_beispiele`):** Abs 3 verweist für die Anzeige auf § 11 (Wechsel des Fahrstreifens) und § 22 (Warnzeichen); nach § 22 Abs 1 Satz 1 ist das Warnzeichen nur zu geben, „wenn es die Verkehrssicherheit erfordert“. Ein fehlendes Warnzeichen macht die Anzeige also nur dann mangelhaft, wenn es erforderlich war.
* **Seitenabstand: Mindestmaß und Wertung (`seitenabstand_grenzen`, `spannung_seitenabstand`):** Ein Kraftfahrzeug muss beim Überholen eines Radfahrers oder Rollerfahrers im Ortsgebiet mindestens 150 cm, außerhalb mindestens 200 cm halten (149 und 199 cm: zu wenig; 150 und 200 cm: das Mindestmaß erfüllt, der Satz 1 entscheidet weiter); bei höchstens 30 km/h ist es
  der Verkehrssicherheit entsprechend reduzierbar, bei 31 km/h gilt wieder das Mindestmaß. Eine Berührung ist immer ein Verstoß (VwGH 87/03/0059). Erfüllt das Mindestmaß, ist der Satz 1 (Verkehrssicherheit und Fahrgeschwindigkeit) eine eigene Wertung: Das Mindestmaß allein macht den Abstand nicht `ja`.
* **Der Überholte darf nicht schneller werden (`abs5_grenze`):** Sobald ihm der Überholvorgang angezeigt wurde oder er ihn sonst wahrgenommen haben musste, ist jede Erhöhung der Geschwindigkeit verboten, auch um ein km/h (VwGH 86/18/0097); für Schienenfahrzeuge gilt das nicht.
* **Nebeneinanderfahren ist kein Überholen nur bei Fahrzeugreihen (`fahrzeugreihen_grenze`):** Der Wortlaut nimmt das Nebeneinanderfahren von Fahrzeugreihen auf Fahrbahnen mit mehr als einem Fahrstreifen aus; nach VwGH 2000/03/0032 sind zwei Reihen und „erst“ ab drei Fahrzeugen hintereinander auf jedem Fahrstreifen vorhanden. Das ist ein Mindestmaß, keine Definition; das Modul behandelt das Mindestmaß als hinreichend (**Lesart**): zwei Fahrstreifen und mindestens drei Fahrzeuge je Fahrstreifen ergeben `ja`. Sonst `offen`: Die anderen Ausnahmen der Z 29 prüft das Modul nicht.

**Annahmen:** (1) Die Wertungen `abstandRechtsGenuegt`, `nochPlatzLinks`, `zeichenAnders`, `satz1` (Verkehrssicherheit und Fahrgeschwindigkeit) und `haetteWahrnehmenMuessen` entscheidet der Aufrufer; Voreinstellung (wo vorhanden) `offen`. (2) Abstände in Zentimetern, gemessen vom nächsten Teil des überholenden zum Fahrzeug, das überholt wird; Geschwindigkeiten in km/h.
(3) „Rollerfahrer (§ 68a)“ wird nicht weiter bestimmt; das Modul behandelt Radfahrer und Rollerfahrer gleich (`radOderRoller`). (4) Das Mindestmaß betrifft nur Kraftfahrzeuge als überholende Fahrzeuge. (5) Lesarten: Beim Straßendienst (Abs 2a) bleibt das Überholen links erlaubt (`linksOderRechts`); zwei Reihen mit je drei Fahrzeugen sind eine Fahrzeugreihe im Sinn der Z 29 (`fahrzeugreihenKeinUeberholen`). (6) Die Wertungen `fahrstreifenwechselAngezeigt`, `warnzeichenErforderlich` und `warnzeichenAbgegeben` (Abs 3) entscheidet der Aufrufer.

## Nicht modelliert

* Die Überholverbote (§ 16), Vorrang und Vorbeifahren (§§ 17, 19), die Anzeige im Einzelnen (§§ 11, 22: Warnzeichen, Blinker), wann der Abstand zum rechten Fahrbahnrand „genügend groß“ ist (§ 15 Abs 2 lit b: Wertung des Aufrufers, das Gesetz nennt keine Zahl), das Überholen auf Autobahnen, die Verordnungen und Zeichen (§ 52 Z 4a).
* Die übrigen Ausnahmen des Begriffs „Überholen“ (§ 2 Abs 1 Z 29: Verzögerungs- und Beschleunigungsstreifen, Radfahrstreifen, § 7 Abs 3a), das Verschulden, die Haftung und Verschuldensteilung bei Überholunfällen (OGH RS0058972 und andere, `StVO.Ueberholen`), die Strafe (`StVO.Strafen`: § 99 Abs 3 lit a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 StVO (Überholen: Seite, Anzeige, Seitenabstand, Geschwindigkeit des Überholten), § 2 Abs 1 Z 29, OGH RS0073795, RS0074028, RS0074003, VwGH 89/18/0179, 97/03/0364, 83/03/0027, 87/03/0059, 86/18/0097, 2000/03/0032 | `links_abbieger_genau_bei_beiden`, `seite_beispiele`, `seitenabstand_grenzen`, `spannung_seitenabstand`, `abs5_grenze`, `fahrzeugreihen_grenze`, `warnzeichen_beispiele`

namespace AustrianLawLean.StVO.Ueberholvorgang

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Abs 1, 2, 2a: Die Seite -/

/-- Auf welcher Seite darf oder muss überholt werden? -/
inductive Seite where
  /-- Abs 1: nur links; keine Ausnahme liegt vor. -/
  | nurLinks
  /-- Abs 2: rechts ist zu überholen (Linksabbieger lit a; Schienenfahrzeug lit b). -/
  | rechtsPflicht
  /-- Links oder rechts: auf Einbahnstraßen bei Schienenfahrzeugen (Wortlaut Abs 2 lit b Halbsatz 2: „auch in diesem Fall links überholt werden“) und bei Fahrzeugen des Straßendienstes (Abs 2a sagt nur „dürfen rechts überholt werden“; dass links erlaubt bleibt, ist **Lesart**: Abs 1 gilt „außer in den Fällen der Abs. 2 und 2a“ und verbietet das Überholen auf der anderen Seite dort nicht). -/
  | linksOderRechts
  /-- Nicht entschieden: eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 2 lit a: Rechts ist zu überholen, wenn der Lenker die Absicht angezeigt hat, nach links einzubiegen oder zum linken Fahrbahnrand zuzufahren, **und** das Fahrzeug links eingeordnet ist; sonst gilt Abs 1.
    * @key 10011336/p15/abs1
    * @key 10011336/p15/abs2/satz1
    * @key 10011336/p15/abs2/lita -/
def seiteLinksAbbieger (absichtAngezeigt linksEingeordnet : Bool) : Seite :=
  if absichtAngezeigt && linksEingeordnet then .rechtsPflicht else .nurLinks

/-- Abs 2 lit b: Schienenfahrzeuge sind rechts zu überholen, wenn der Abstand zwischen ihnen und dem rechten Fahrbahnrand genügend groß ist (Wertung); auf Einbahnstraßen dürfen sie auch dann links überholt werden. Ist der Abstand nicht genügend groß, gilt Abs 1.
    * @key 10011336/p15/abs2/litb -/
def seiteSchienenfahrzeug (einbahn : Bool) (abstandRechtsGenuegt : Wertung) : Seite :=
  match abstandRechtsGenuegt with
  | .ja => if einbahn then .linksOderRechts else .rechtsPflicht
  | .nein => .nurLinks
  | .offen => .offen

/-- Abs 2a: Fahrzeuge des Straßendienstes auf Arbeitsfahrt in einem anderen als dem rechten Fahrstreifen dürfen rechts überholt werden, wenn links nicht mehr genügend Platz ist (`nochPlatzLinks`, Wertung) und sich aus Straßenverkehrszeichen nichts anderes ergibt (`zeichenAnders`, Wertung). `linksOderRechts`: die Erlaubnis zum Rechtsüberholen, links bleibt (Lesart, siehe `Seite.linksOderRechts`) daneben erlaubt; sonst `nurLinks`.
    * @key 10011336/p15/abs2a -/
def seiteStrassendienst (arbeitsfahrtAndererFahrstreifen : Bool) (nochPlatzLinks zeichenAnders : Wertung) : Seite :=
  if !arbeitsfahrtAndererFahrstreifen then .nurLinks
  else match und (nicht nochPlatzLinks) (nicht zeichenAnders) with
    | .ja => .linksOderRechts
    | .nein => .nurLinks
    | .offen => .offen

/-- Ausgewiesen (Definition, kein Befund; VwGH 89/18/0179 `.X02`): Fehlt eine Voraussetzung des Abs 2 lit a (Linksabbieger), so gilt Abs 1: nur links. Der Satz betrifft nur lit a; Schienenfahrzeuge und Straßendienst stehen in `seiteSchienenfahrzeug` und `seiteStrassendienst`. Die Aussage steckt in der Funktion. -/
theorem abs1_ohne_ausnahme_nur_links (a l : Bool) (h : ¬(a = true ∧ l = true)) : seiteLinksAbbieger a l = .nurLinks := by
  cases a <;> cases l <;> simp_all [seiteLinksAbbieger]

/-- Hauptsatz (Abs 2 lit a): Rechts zu überholen ist beim Linksabbieger genau dann geboten, wenn Absicht angezeigt **und** links eingeordnet ist. Beispiel: `seite_beispiele`. -/
theorem links_abbieger_genau_bei_beiden (a l : Bool) : seiteLinksAbbieger a l = .rechtsPflicht ↔ (a = true ∧ l = true) := by
  cases a <;> cases l <;> simp [seiteLinksAbbieger]

/-- Befund (Seite): Alle Ausgänge: Linksabbieger angezeigt und eingeordnet; nur angezeigt; nur eingeordnet; Schienenfahrzeug mit und ohne Einbahn, mit zu geringem Abstand, offen; Straßendienst mit und ohne Platz links, mit Zeichen, ohne Arbeitsfahrt, offen. -/
theorem seite_beispiele :
    seiteLinksAbbieger true true = .rechtsPflicht ∧ seiteLinksAbbieger true false = .nurLinks ∧ seiteLinksAbbieger false true = .nurLinks ∧
    seiteSchienenfahrzeug false ja = .rechtsPflicht ∧ seiteSchienenfahrzeug true ja = .linksOderRechts ∧ seiteSchienenfahrzeug false nein = .nurLinks ∧
    seiteSchienenfahrzeug true nein = .nurLinks ∧ seiteSchienenfahrzeug false offen = .offen ∧
    seiteStrassendienst true nein nein = .linksOderRechts ∧ seiteStrassendienst true ja nein = .nurLinks ∧ seiteStrassendienst true nein ja = .nurLinks ∧
    seiteStrassendienst false nein nein = .nurLinks ∧ seiteStrassendienst true offen nein = .offen ∧ seiteStrassendienst true nein offen = .offen := by
  decide

/-- Ausnahme „Fahrzeugreihen“ vom Begriff des Überholens (§ 2 Abs 1 Z 29 mit VwGH 2000/03/0032): Mehr als ein Fahrstreifen für die Fahrtrichtung und auf beiden Fahrstreifen eine Fahrzeugreihe von mindestens drei Fahrzeugen hintereinander. Der Rechtssatz sagt, von einer Fahrzeugreihe könne „erst“ ab drei Fahrzeugen gesprochen werden: Das ist ein Mindestmaß; dass es auch **hinreicht**, ist
**Lesart** des Moduls. `ja`: kein Überholen (nach dieser Lesart). `offen`, wenn die Ausnahme nicht erfüllt ist (andere Ausnahmen der Z 29 sind ungeprüft). -/
def fahrzeugreihenKeinUeberholen (fahrstreifen reiheA reiheB : Nat) : Wertung :=
  if 2 ≤ fahrstreifen && 3 ≤ reiheA && 3 ≤ reiheB then ja else offen

/-- Befund (Fahrzeugreihen): Grenze beidseitig: zwei Fahrstreifen und je drei Fahrzeuge genügen, ein Fahrstreifen oder je zwei Fahrzeuge nicht. -/
theorem fahrzeugreihen_grenze :
    fahrzeugreihenKeinUeberholen 2 3 3 = ja ∧ fahrzeugreihenKeinUeberholen 1 3 3 = offen ∧ fahrzeugreihenKeinUeberholen 2 2 3 = offen ∧
    fahrzeugreihenKeinUeberholen 2 3 2 = offen := by
  decide

/-! ## Abs 3: Anzeige -/

/-- Abs 3: Der Überholende hat den bevorstehenden Überholvorgang nach § 11 (Fahrstreifenwechsel) und nach § 22 (Warnzeichen) rechtzeitig anzuzeigen; auch gegenüber dem Überholten (VwGH 97/03/0364). Das Warnzeichen ist nach § 22 Abs 1 Satz 1 nur zu geben, „wenn es die Verkehrssicherheit erfordert“: Ist es nicht erforderlich
(`warnzeichenErforderlich` = `nein`), fehlt es der Anzeige nicht. `fahrstreifenwechselAngezeigt`: der bevorstehende Wechsel des Fahrstreifens wurde angezeigt (Wertung; `ja` auch, wenn nach der Lage kein Wechsel anzuzeigen war). `ja`: erfüllt; `nein`: der Wechsel wurde nicht angezeigt oder ein erforderliches Warnzeichen fehlt;
`offen`: sonst.
    * @key 10011336/p15/abs3 -/
def anzeigeErfuellt (fahrstreifenwechselAngezeigt warnzeichenErforderlich warnzeichenAbgegeben : Wertung) : Wertung :=
  und fahrstreifenwechselAngezeigt (oder (nicht warnzeichenErforderlich) warnzeichenAbgegeben)

/-- Befund (Anzeige): Ein Warnzeichen fehlt der Anzeige nur, wenn es erforderlich war: nicht erforderlich und nicht gegeben: erfüllt; erforderlich und nicht gegeben: nicht erfüllt; erforderlich und gegeben: erfüllt; ist die Erforderlichkeit offen, bleibt es offen; ohne angezeigten Wechsel nie erfüllt. -/
theorem warnzeichen_beispiele :
    anzeigeErfuellt ja nein nein = ja ∧ anzeigeErfuellt ja ja nein = nein ∧ anzeigeErfuellt ja ja ja = ja ∧ anzeigeErfuellt ja offen nein = offen ∧
    anzeigeErfuellt nein nein ja = nein ∧ anzeigeErfuellt offen nein ja = offen := by
  decide

/-! ## Abs 4: Seitenabstand -/

/-- Das Mindestmaß des Seitenabstands. -/
inductive Mindest where
  /-- Satz 2: mindestens `n` Zentimeter. -/
  | cm (n : Nat)
  /-- Satz 2 Halbsatz 2: bei höchstens 30 km/h der Verkehrssicherheit entsprechend reduzierbar. -/
  | reduzierbar
  /-- Kein festes Mindestmaß im Wortlaut: nur Satz 1 (Verkehrssicherheit und Fahrgeschwindigkeit). -/
  | nurSatz1
  deriving DecidableEq, Repr

/-- Abs 4 Satz 2: Überholt ein Kraftfahrzeug einen Radfahrer oder Rollerfahrer, sind es im Ortsgebiet mindestens 150 cm und außerhalb mindestens 200 cm; bei höchstens 30 km/h ist der Abstand reduzierbar. Sonst gilt nur Satz 1.
    * @key 10011336/p15/abs4/satz2 -/
def mindestabstand (kraftfahrzeugUeberholt radOderRoller ortsgebiet : Bool) (geschwindigkeitKmh : Nat) : Mindest :=
  if kraftfahrzeugUeberholt && radOderRoller then
    if geschwindigkeitKmh ≤ 30 then .reduzierbar
    else if ortsgebiet then .cm 150 else .cm 200
  else .nurSatz1

/-- Ist Abs 4 erfüllt? Berührung ist immer ein Verstoß; ein festes Mindestmaß, das unterschritten ist, ebenfalls; sonst entscheidet Satz 1 (`satz1`, Wertung: der Verkehrssicherheit und der Fahrgeschwindigkeit entsprechender Abstand). `ja`: erfüllt; `nein`: verletzt; `offen`: hängt an Satz 1.
    * @key 10011336/p15/abs4/satz1 -/
def seitenabstandErfuellt (m : Mindest) (abstandCm : Nat) (beruehrung : Bool) (satz1 : Wertung) : Wertung :=
  if beruehrung then nein
  else match m with
    | .cm n => if abstandCm < n then nein else satz1
    | _ => satz1

/-- Befund (Seitenabstand): Grenze beidseitig: im Ortsgebiet 149 cm verletzt, 150 cm erfüllt das Mindestmaß (Satz 1 entscheidet weiter); außerhalb 199 cm verletzt, 200 cm erfüllt das Mindestmaß; bei 30 km/h reduzierbar, bei 31 km/h gilt wieder das Mindestmaß; Berührung ist immer verletzt. -/
theorem seitenabstand_grenzen :
    mindestabstand true true true 50 = .cm 150 ∧ mindestabstand true true false 80 = .cm 200 ∧ mindestabstand true true true 30 = .reduzierbar ∧
    mindestabstand true true true 31 = .cm 150 ∧ mindestabstand false true true 50 = .nurSatz1 ∧ mindestabstand true false true 50 = .nurSatz1 ∧
    seitenabstandErfuellt (.cm 150) 149 false ja = nein ∧ seitenabstandErfuellt (.cm 150) 150 false ja = ja ∧ seitenabstandErfuellt (.cm 150) 150 false offen = offen ∧
    seitenabstandErfuellt (.cm 200) 199 false ja = nein ∧ seitenabstandErfuellt (.cm 200) 200 false ja = ja ∧
    seitenabstandErfuellt .reduzierbar 80 false ja = ja ∧ seitenabstandErfuellt .reduzierbar 80 false offen = offen ∧
    seitenabstandErfuellt (.cm 150) 300 true ja = nein ∧ seitenabstandErfuellt .nurSatz1 100 false nein = nein := by
  decide

/-- Spannung (OGH RS0074003 gegen Abs 4 Satz 2): 100 cm genügen nach dem Rechtssatz „unter normalen Umständen“ (Satz 1 `ja`), sind aber beim Überholen eines Radfahrers durch ein Kraftfahrzeug im Ortsgebiet mit 50 km/h nach dem Wortlaut des Satzes 2 ein Verstoß. -/
theorem spannung_seitenabstand :
    seitenabstandErfuellt (mindestabstand true true true 50) 100 false ja = nein ∧
    seitenabstandErfuellt (mindestabstand false true true 50) 100 false ja = ja := by
  decide

/-! ## Abs 5: Der Überholte -/

/-- Abs 5: Der Überholte darf die Geschwindigkeit nicht erhöhen, sobald ihm der Überholvorgang angezeigt worden ist oder er ihn nach den Verkehrsverhältnissen sonst wahrgenommen haben musste (`haetteWahrnehmenMuessen`, Wertung); nicht für Schienenfahrzeuge. Jede Erhöhung genügt (VwGH 86/18/0097). `ja`: Verstoß.
    * @key 10011336/p15/abs5/satz1
    * @key 10011336/p15/abs5/satz2 -/
def verstossAbs5 (schienenfahrzeug angezeigt : Bool) (haetteWahrnehmenMuessen : Wertung) (vorherKmh nachherKmh : Nat) : Wertung :=
  if schienenfahrzeug || nachherKmh ≤ vorherKmh then nein
  else oder (ofBool angezeigt) haetteWahrnehmenMuessen

/-- Befund (Abs 5): Grenze beidseitig: ein km/h schneller ist ein Verstoß, gleich schnell nicht; ohne Anzeige und ohne Wahrnehmenmüssen kein Verstoß; offen bei offener Wahrnehmung; Schienenfahrzeuge nie. -/
theorem abs5_grenze :
    verstossAbs5 false true nein 50 51 = ja ∧ verstossAbs5 false true nein 50 50 = nein ∧ verstossAbs5 false false ja 50 60 = ja ∧
    verstossAbs5 false false nein 50 60 = nein ∧ verstossAbs5 false false offen 50 60 = offen ∧ verstossAbs5 true true ja 50 90 = nein := by
  decide

end AustrianLawLean.StVO.Ueberholvorgang
