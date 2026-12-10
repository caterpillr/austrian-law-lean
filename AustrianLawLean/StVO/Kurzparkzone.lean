import AustrianLawLean.Grundlagen.Wertung

/-!
# Kurzparkzonen: Kundmachung, Parkdauer und Kurzparknachweis (§ 25 StVO, Kurzparkzonen-Überwachungsverordnung)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. StVO 1960 (Gesetzesnummer 10011336) § 25 `NOR40276969`. Kurzparkzonen-Überwachungsverordnung (BGBl. Nr. 857/1994, Gesetzesnummer 10012343):
§ 1 `NOR40097866`, § 2 `NOR40097867`, § 3 `NOR40097868`, § 4 `NOR12154703` (alle ab 7. Mai 2008, § 4 ab 1. Jänner 1995). Eine künftige Fassung ist nicht bekannt. Die Gebühr (Parkometerabgabe) regelt Landesrecht und
Gemeinderecht; das Wiener Parkometergesetz steht in `WrParkG.Parkometer`. Die Strafen nach § 99 StVO stehen in `StVO.Strafen`.

**§ 25 StVO (Kurzparkzonen).**
* **Abs 1:** „Wenn und insoweit es zu bestimmten Zeiten aus ortsbedingten Gründen (auch im Interesse der Wohnbevölkerung) oder zur Erleichterung der Verkehrslage erforderlich ist, kann die Behörde durch Verordnung für bestimmte Straßen oder
  Straßenstrecken oder für Straßen innerhalb eines bestimmten Gebietes das Parken zeitlich beschränken (Kurzparkzone). Die Kurzparkdauer darf nicht weniger als 30 Minuten und nicht mehr als 3 Stunden betragen.“
* **Abs 2:** „Verordnungen nach Abs. 1 sind durch die Zeichen nach § 52 Z 13d und 13e kundzumachen; § 44 Abs. 1 gilt hiefür sinngemäß. Zusätzlich können Kurzparkzonen mit Bodenmarkierungen in blauer Farbe auf der Fahrbahn oder auf dem Randstein sowie
  mit blauen Markierungsstreifen an den im Bereich einer Kurzparkzone vorhandenen Anbringungsvorrichtungen für Straßenverkehrszeichen, Beleuchtungsmasten oder dergleichen gekennzeichnet werden.“
* **Abs 3:** „Beim Abstellen eines mehrspurigen Fahrzeuges in einer Kurzparkzone hat der Lenker das zur Überwachung der Kurzparkdauer bestimmte Hilfsmittel bestimmungsgemäß zu handhaben.“
* **Abs 4:** „Der Bundesminister für Innovation, Mobilität und Infrastruktur hat durch Verordnung die Art der Überwachung der Kurzparkdauer und das hiefür notwendige Hilfsmittel zu bestimmen; […]“ Die Verordnung ist die Kurzparkzonen-Überwachungsverordnung.
* **§ 99 Abs 6 lit d StVO (Verweis):** „Eine Verwaltungsübertretung liegt nicht vor, […] d) wenn durch eine Zuwiderhandlung gegen § 25 Abs. 3 oder gegen eine auf Grund des § 25 Abs. 1 oder 4 erlassene Verordnung auch ein abgabenrechtlich strafbarer Tatbestand verwirklicht wird“.

**Kurzparkzonen-Überwachungsverordnung (KPZÜV).**
* **§ 1:** „Hilfsmittel zur Überwachung der Kurzparkdauer sind folgende Kurzparknachweise: 1. Parkscheibe, 2. Parkschein, (Anm.: Z 3 aufgehoben durch BGBl. II Nr. 145/2008), 4. Parkometer, 5. Parkzeitgeräte oder 6. elektronische Kurzparknachweise.“
* **§ 2 Abs 1:** „Wird ein mehrspuriges Fahrzeug in einer Kurzparkzone abgestellt, so hat der Lenker 1. das Fahrzeug für die Dauer des Abstellens mit dem für die jeweilige Kurzparkzone entsprechenden Kurzparknachweis zu kennzeichnen und 2. dafür zu sorgen,
  daß das Fahrzeug spätestens mit Ablauf der höchsten zulässigen Parkzeit entfernt wird.“
* **§ 2 Abs 2 Satz 1:** „Parkscheibe, Parkschein oder Parkzeitgeräte sind bei Fahrzeugen mit einer Windschutzscheibe hinter dieser und durch diese von außen gut lesbar, bei anderen Fahrzeugen an einer sonst geeigneten Stelle gut wahrnehmbar und lesbar anzubringen;“
  Satz 2: „es dürfen an den genannten Stellen nur jene Kurzparknachweise sichtbar sein, die sich auf den jeweiligen Parkvorgang beziehen.“
* **§ 2 Abs 4:** „Wer ein mehrspuriges Fahrzeug in einer gebührenpflichtigen Kurzparkzone abstellt, hat als Kurzparknachweis eine Parkscheibe oder einen Parkschein zu verwenden, sofern für den betreffenden Haltevorgang keine Gebührenpflicht besteht.“
* **§ 3:** „Wer ein mehrspuriges Fahrzeug in einer gebührenpflichtigen Kurzparkzone abstellt, hat als Kurzparknachweis zu verwenden: 1. Parkschein, (Anm.: Z 2 aufgehoben durch BGBl. II Nr. 145/2008), 3. Parkometer, 4. Parkzeitgeräte, 5. Parkscheibe oder Parkschein in den
  Fällen des § 2 Abs. 4 oder 6. elektronische Kurzparknachweise.“
* **§ 4 Abs 2:** „Der Zeiger hat die Ankunftszeit anzuzeigen, wobei auf die dem Zeitpunkt des Abstellens folgende volle Viertelstunde aufgerundet werden kann.“

## Rechtsprechung

Abgefragt mit `ris.py judikatur "StVO 1960 §25" --gericht Vwgh` am 10. Dezember 2026: 109 Treffer, die ersten 100 gelesen; die Suchworte „Parkscheibe“, „Parkschein“, „Hilfsmittel“, „Parkdauer“ und „Parkuhr“ ergaben mit der Norm zusammen 0 Treffer, auch nicht in den
gelesenen Rechtssätzen zu Abs 3 (zum bestimmungsgemäßen Handhaben des Hilfsmittels wurde kein Rechtssatz gefunden); OGH „StVO 1960 §25“ (1 Treffer, RS0075061 zur Handbremse, nicht einschlägig). Wörtlich gelesen:

* **Kundmachung nur durch die Zeichen (VwGH 2006/02/0232, 24. 11. 2006, `ECLI:AT:VWGH:2006:2006020232.X01`, Dokumentnummer `JWR_2006020232_20061124X01`):** „Eine Kurzparkzone ist im Sinne des § 25 StVO 1960 nur dann gehörig kundgemacht, wenn die Zeichen nach § 52 Z 13d StVO 1960 und
  § 52 Z 13e leg. cit. ("Kurzparkzone" und "Ende der Kurzparkzone") aufgestellt sind (vgl. etwa das hg. Erkenntnis vom 7. März 1990, Zl. 89/03/0227). Durch Bodenmarkierungen allein, ohne die genannten Verkehrszeichen, wird eine Kurzparkzone nicht ordnungsgemäß kundgemacht.“
* **Blaue Markierungen nicht konstitutiv (VwGH 2003/17/0138, 22. 2. 2006, `ECLI:AT:VWGH:2006:2003170138.X06`, Dokumentnummer `JWR_2003170138_20060222X06`):** „Den blauen Bodenmarkierungen kommt keine konstitutive Bedeutung zu (vgl. etwa die hg. Erkenntnisse vom 23. Mai 1990, Zl. 88/17/0141,
  oder vom 21. April 1997, Zl. 95/17/0132).“ Ebenso VwGH 2003/17/0222 (`ECLI:AT:VWGH:2003:2003170222.X02`, Dokumentnummer `JWR_2003170222_20031125X02`): „Die Normativität der Anordnung einer Kurzparkzone ist allein aus der Kundmachung durch die Vorschriftszeichen nach § 52 Z 13d und Z 13e
  StVO abzuleiten und nicht aus der nicht normativen Kennzeichnung einer Kurzparkzone durch sogenannte blaue Bodenmarkierungen (Hinweis E 24.1.1979, 1952/78).“ (`zoneBesteht`: die blaue Markierung ist keine Eingabe.)
* **Größeres Gebiet: Zeichen an allen Ein- und Ausfahrten (VwGH Ra 2017/16/0056, 25. 1. 2018, `ECLI:AT:VWGH:2018:RA2017160056.L01.1`, Dokumentnummer `JWR_2017160056_20180125L01`):** „Nach der stRsp des VwGH genügt es dann, wenn von der Kurzparkzone ein größeres Gebiet erfasst werden soll, dass an allen
  Einfahrtsstellen und Ausfahrtsstellen Vorschriftszeichen nach § 52 Z 13d und 13e StVO angebracht sind. Ist diese Kennzeichnung erfolgt, so sind von der Kurzparkzone alle Straßen in dem von diesen Vorschriftszeichen umgrenzenden Gebiet erfasst.“ Und VwGH Ro 2020/16/0009 (17. 12. 2020, `ECLI:AT:VWGH:2020:RO2020160009.J01`,
  Dokumentnummer `JWR_2020160009_20201217J01`): „Eine Kurzparkzone ist ein in einer Verordnung (oder mehreren Verordnungen) näher beschriebenes Gebiet, welches durch die entsprechenden Verkehrszeichen an allen Einfahrts- und Ausfahrtsstraßen gekennzeichnet ist (vgl. VwGH 25.1.2018, Ra 2017/16/0056).“
* **Fehlerhafte Kundmachung: keine Zone (VwGH 2002/17/0271, 18. 5. 2004, `ECLI:AT:VWGH:2004:2002170271.X03`, Dokumentnummer `JWR_2002170271_20040518X03`):** „Erfolgt die Kundmachung der Verordnung nicht gesetzmäßig, dann liegt mangels Geltung der betreffenden Verordnung keine Kurzparkzone vor. Da die Gebührenpflicht von der
  Existenz einer Kurzparkzone im Sinne der Straßenverkehrsordnung abhängig ist, entsteht der betreffende Abgabenanspruch dann nicht, wenn es infolge eines Fehlers bei der Kundmachung der betreffenden Kurzparkzonenverordnung an einer Kurzparkzone fehlt (Hinweis E 23. Februar 1996, 95/17/0153).“
* **Verbote unterbrechen die Zone nicht (VwGH Ro 2020/16/0009, `ECLI:AT:VWGH:2020:RO2020160009.J03`, Dokumentnummer `JWR_2020160009_20201217J04`):** „Kurzparkzonen werden nicht durch Stellen, für welche eine weitergehende Verkehrsbeschränkung (etwa nach § 24 Abs. 1 und 3 StVO) gilt, unterbrochen (VwGH 27.4.1995, 92/17/0300).“ Und VwGH Ra 2020/16/0165
  (25. 3. 2021, `ECLI:AT:VWGH:2021:RA2020160165.L01`, Dokumentnummer `JWR_2020160165_20210325L01`): „Die Gebührenpflicht innerhalb einer Kurzparkzone besteht auch dann, wenn an bestimmten Stellen der Kurzparkzone nach anderen Rechtsvorschriften das Parken oder das Halten und Parken verboten ist (vgl. VwGH 17.12.2020, Ro 2020/16/0009).“
* **Einfahrten und der allein Berechtigte (VwGH 98/17/0163, 25. 5. 1998, `ECLI:AT:VWGH:1998:1998170163.X02`, Dokumentnummer `JWR_1998170163_19980525X02`):** „Haus und Grundstückseinfahrten sind von der Kurzparkzone - als ein von § 1 Abs 3 Wr ParkometerG gefordertes Tatbestandsmerkmal - nicht ausgenommen (Hinweis E 14.2.1979, 892/78).“
  Und VwGH 88/17/0103 (14. 4. 1989, `ECLI:AT:VWGH:1989:1988170103.X03`, Dokumentnummer `JWR_1988170103_19890414X03`): „Auch wenn § 24 Abs 3 lit b StVO für diejenigen Personen keine Geltung hat, die hins der Hauseinfahrt und Grundstückseinfahrt allein benützungsberechtigt sind
  (Hinweis auf E 12.5.1964, 2261/63), wird damit lediglich zum Ausdruck gebracht, daß eine weitergehende gesetzliche Verkehrsbeschränkung - nicht jedoch die Regelung über die Kurzparkzone selbst - auf derartige Fälle nicht anzuwenden ist.“ (Der Rechtssatz sagt „Kurzparkzone“; er betrifft die Wiener Abgabe und die Zone, nicht das Parkverbot.)
* **Früherer Rechtssatz zur Parkscheibe (VwGH 2465/78, 28. 3. 1980, `ECLI:AT:VWGH:1980:1978002465.X01`, Dokumentnummer `JWR_1978002465_19800328X01`):** Er betrifft „entfernen“ und „wegfahren“ in § 3 Abs 1 lit b und Abs 5 der Parkscheibenverordnung 1961, nicht die heutige Verordnung. **Er wird nicht übertragen** (die Parkscheibenverordnung 1961 ist durch die Kurzparkzonen-Überwachungsverordnung abgelöst; ob die Auslegung weitergilt, ist ungeprüft).

## Spannungen

Keine. Die Rechtssätze zur Kundmachung legen Abs 2 aus und widersprechen dem Wortlaut nicht: Abs 2 Satz 2 spricht von „Zusätzlich“ blauen Markierungen, Satz 1 verlangt die Zeichen. Zu beachten ist, dass die Gebühr selbst nicht im Bundesrecht, sondern in Gemeinde- und Landesrecht
steht (siehe `WrParkG.Parkometer`).

## Befunde

* **Die Zone gilt nur durch die Zeichen (`zone_beispiele`, `markierung_ohne_zeichen_keine_zone`):** Ohne die Vorschriftszeichen an allen Ein- und Ausfahrten besteht keine (gehörig kundgemachte) Kurzparkzone, auch wenn blaue Markierungen vorhanden sind; offene Kundmachung bleibt offen. Ob die blauen Markierungen
  vorhanden sind, ändert nichts (Definition `blaue_markierung_ohne_wirkung`, kein Befund; Beispiel `markierung_ohne_zeichen_keine_zone`).
* **Die Dauer: 30 Minuten bis 3 Stunden (`zone_beispiele`):** Eine Verordnung nach Abs 1 darf 30 bis 180 Minuten festlegen: 29 Minuten und 181 Minuten liegen außerhalb, 30 und 180 innerhalb.
* **Welcher Kurzparknachweis? (`nachweis_beispiele`):** In einer gebührenpflichtigen Zone genügen Parkschein, Parkometer, Parkzeitgerät und elektronischer Nachweis; die Parkscheibe nur, wenn für den Vorgang keine Gebühr besteht (§ 2 Abs 4, § 3 Z 5 KPZÜV). Wer in einer gebührenpflichtigen Zone nur eine Parkscheibe auslegt
  und für den Vorgang Gebühr zu zahlen hätte, hat den falschen Nachweis. In einer nicht gebührenpflichtigen Zone gilt „dem für die jeweilige Kurzparkzone entsprechenden Kurzparknachweis“ (§ 2 Abs 1 Z 1 der Verordnung); welcher das ist, bestimmt die Verordnung der Behörde (Wertung des Aufrufers, Voreinstellung `offen`).
* **Parkscheibe: Ankunftszeit oder die nächste Viertelstunde (`parkscheibe_grenzen`):** Der Zeiger zeigt die Ankunftszeit; aufgerundet werden darf auf die folgende volle Viertelstunde (10:07 Uhr: 10:07 oder 10:15 Uhr; 10:20 Uhr: nicht 10:15 Uhr, nicht 10:50 Uhr). Wer zurückstellt oder weiter aufrundet, hat sie falsch eingestellt.
* **Spätestens mit Ablauf der Parkzeit entfernen (`parkdauer_grenze`):** Bei 90 Minuten höchster Parkdauer und eingestellter Zeit 10:15 Uhr ist 11:45 Uhr noch erlaubt (Ablauf), 11:46 Uhr nicht (**Lesart:** Die Parkzeit läuft ab der angezeigten, gegebenenfalls aufgerundeten Zeit; kein Rechtssatz sagt es).
* **Gesamt (`kurzparken_beispiele`):** Alles muss zusammenpassen; fehlt bei gehörig kundgemachter Zone der Nachweis, sind die Pflichten nach Abs 3 und § 2 Abs 1 Z 1 der Verordnung verletzt; ist die Zone nicht gehörig kundgemacht, treffen sie nicht; für ein einspuriges Fahrzeug gelten sie nicht. Ist die Kundmachung `offen`, gibt es keine Verletzung (`kein_nachweis_bleibt_verletzung`, `offene_zone_keine_verletzung`): Ohne gesicherte Zone steht auch die Pflicht nicht fest. Ob mit der Verletzung auch eine abgabenrechtliche Strafbarkeit vorliegt (dann keine
  Verwaltungsübertretung nach § 99 Abs 6 lit d), regelt `StVO.Strafen`.

**Annahmen:** (1) Die Wertungen `zeichenAnAllenEinUndAusfahrten`, `nachweisEntsprichtZone` und `gutLesbarUndEinschlaegig` entscheidet der Aufrufer; Voreinstellung `offen`. (2) Zeiten sind Minuten seit Mitternacht am selben Tag; über Mitternacht hinaus rechnet das Modul nicht. (3) Die höchste Parkdauer ist ein
Parameter der Verordnung der Behörde. (4) Ob die Zone gebührenpflichtig ist und ob für den Vorgang Gebühr besteht, sind Tatsachen des Aufrufers (Landesrecht).

## Nicht modelliert

* Die Gebühr selbst und das Abgabenrecht (Wiener Parkometerabgabe: `WrParkG.Parkometer`), die Verordnungen einzelner Behörden und ihre Ausnahmen (Anrainer, Ausweise, § 45 Abs 4 StVO), die Bewohnerparkzonen und die Abgrenzungsverordnung nach § 43 Abs 2a mit § 25 Abs 5.
* Die Parkscheibe im Einzelnen (§ 4 Abs 1: Muster, Mindestdurchmesser), Parkscheine (§ 5), Parkometer, Parkzeitgeräte und elektronische Nachweise (Hinweis: § 2a und §§ 7 bis 10 der Verordnung nicht gelesen), die Änderung von Nachweisen (§ 2 Abs 3), die Kundmachung im Einzelnen (§ 44 Abs 1).
* Die Beweisfragen (Erkennbarkeit des Zeichens, Kenntnis; VwGH 96/17/0456 zur Erwartung an den Verkehrsteilnehmer wurde gelesen, aber nicht modelliert) und die Strafe (`StVO.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVO.Kurzparkzone

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 25 Abs 1 und 2: Die Zone -/

/-- § 25 Abs 1 Satz 2: Die Kurzparkdauer darf nicht weniger als 30 Minuten und nicht mehr als 3 Stunden betragen (30 bis 180 Minuten). -/
def kurzparkdauerZulaessig (minuten : Nat) : Bool := 30 ≤ minuten && minuten ≤ 180

/-- Besteht die Kurzparkzone? § 25 Abs 2 Satz 1 mit VwGH 2006/02/0232, Ra 2017/16/0056: Maßgeblich sind allein die Zeichen nach § 52 Z 13d und 13e an allen Einfahrts- und Ausfahrtsstellen
    (`zeichenAnAllenEinUndAusfahrten`, Wertung); blaue Markierungen sind keine Eingabe, da sie nicht konstitutiv sind (VwGH 2003/17/0138). `ja`: die Zone besteht; `nein`: nicht (mangels Kundmachung);
    `offen`: nicht entschieden. -/
def zoneBesteht (zeichenAnAllenEinUndAusfahrten : Wertung) : Wertung := zeichenAnAllenEinUndAusfahrten

/-- Befund (Zone): Die Zone besteht nur mit den Zeichen; Grenze der Dauer beidseitig. -/
theorem zone_beispiele :
    zoneBesteht ja = ja ∧ zoneBesteht nein = nein ∧ zoneBesteht offen = offen ∧
    kurzparkdauerZulaessig 29 = false ∧ kurzparkdauerZulaessig 30 = true ∧ kurzparkdauerZulaessig 180 = true ∧ kurzparkdauerZulaessig 181 = false := by
  decide


/-! ## KPZÜV §§ 1 bis 4: Kurzparknachweise -/

/-- Kurzparknachweise nach § 1 KPZÜV (Z 3 ist aufgehoben). -/
inductive Kurzparknachweis where
  | parkscheibe
  | parkschein
  | parkometer
  | parkzeitgeraet
  | elektronisch
  deriving DecidableEq, Repr

/-- Ist der Nachweis in dieser Zone zulässig? In einer gebührenpflichtigen Zone (§ 3 KPZÜV) genügen Parkschein, Parkometer, Parkzeitgerät und elektronischer Nachweis; Parkscheibe oder Parkschein
    auch dann, wenn für den Vorgang keine Gebühr besteht (§ 2 Abs 4). Eine Parkscheibe ist bei bestehender Gebührenpflicht für den Vorgang `nein`. In einer nicht gebührenpflichtigen Zone gilt „dem für die jeweilige
    Kurzparkzone entsprechenden Kurzparknachweis“ (§ 2 Abs 1 Z 1): Welcher das ist, entscheidet `entsprichtZone` (Wertung des Aufrufers). -/
def nachweisZulaessig (gebuehrenpflichtigeZone gebuehrFuerVorgang : Bool) (entsprichtZone : Wertung) (n : Kurzparknachweis) : Wertung :=
  if gebuehrenpflichtigeZone then
    match n with
    | .parkscheibe => ofBool (!gebuehrFuerVorgang)
    | _ => ja
  else entsprichtZone

/-- § 4 Abs 2 KPZÜV: Die Parkscheibe zeigt die Ankunftszeit; aufgerundet werden darf auf die dem Zeitpunkt des Abstellens folgende volle Viertelstunde. Zeiten in Minuten seit Mitternacht. -/
def parkscheibeKorrekt (ankunftMin eingestelltMin : Nat) : Bool :=
  eingestelltMin == ankunftMin || eingestelltMin == (ankunftMin / 15 + 1) * 15

/-- Befund (Nachweis): Alle Ausgänge; in der gebührenpflichtigen Zone genügt die Parkscheibe nur ohne Gebühr für den Vorgang. -/
theorem nachweis_beispiele :
    nachweisZulaessig true true offen .parkscheibe = nein ∧ nachweisZulaessig true false offen .parkscheibe = ja ∧
    nachweisZulaessig true true offen .parkschein = ja ∧ nachweisZulaessig true true offen .parkometer = ja ∧
    nachweisZulaessig true true offen .elektronisch = ja ∧ nachweisZulaessig false false offen .parkscheibe = offen ∧
    nachweisZulaessig false false ja .parkscheibe = ja ∧ nachweisZulaessig false false nein .parkschein = nein := by
  decide

/-- Befund (Parkscheibe): 10:07 Uhr (607 Minuten): eingestellt 10:07 oder 10:15 (615) richtig; 10:00 (600), 10:30 (630) falsch. 10:20 Uhr (620): 10:20 oder 10:30 (630), nicht 10:15 (615), nicht 10:50 (650). -/
theorem parkscheibe_grenzen :
    parkscheibeKorrekt 607 607 = true ∧ parkscheibeKorrekt 607 615 = true ∧ parkscheibeKorrekt 607 600 = false ∧ parkscheibeKorrekt 607 630 = false ∧
    parkscheibeKorrekt 620 620 = true ∧ parkscheibeKorrekt 620 630 = true ∧ parkscheibeKorrekt 620 615 = false ∧ parkscheibeKorrekt 620 650 = false := by
  decide

/-! ## § 25 Abs 3 und KPZÜV § 2: Der Abstellvorgang -/

/-- Der Abstellvorgang in der Zone. Zeiten in Minuten seit Mitternacht. Wertungen haben die Voreinstellung `offen`. -/
structure Abstellvorgang where
  /-- Mehrspuriges Fahrzeug (Abs 3 und § 2 KPZÜV betreffen nur mehrspurige Fahrzeuge). -/
  mehrspurig : Bool
  /-- Die Zone ist gebührenpflichtig (Landesrecht). -/
  gebuehrenpflichtigeZone : Bool
  /-- Für diesen Haltevorgang besteht Gebührenpflicht (§ 2 Abs 4 KPZÜV). -/
  gebuehrFuerVorgang : Bool
  /-- Der angebrachte Nachweis; `none`, wenn keiner angebracht ist. -/
  nachweis : Option Kurzparknachweis
  /-- Der angebrachte Nachweis ist der für diese Zone entsprechende (nicht gebührenpflichtige Zone). -/
  nachweisEntsprichtZone : Wertung := offen
  /-- Gut lesbar angebracht, und nur Nachweise zu diesem Parkvorgang sichtbar (§ 2 Abs 2). -/
  gutLesbarUndEinschlaegig : Wertung := offen
  /-- Ankunftszeit (Zeitpunkt des Abstellens). -/
  ankunftMin : Nat
  /-- Die auf Parkscheibe oder Parkschein eingestellte Zeit. -/
  eingestelltMin : Nat
  /-- Zeitpunkt, zu dem das Fahrzeug entfernt wurde. -/
  entferntMin : Nat
  deriving DecidableEq, Repr

/-- Die Zone (nach Kundmachung und Verordnung). -/
structure Zone where
  /-- Die Zeichen nach § 52 Z 13d und 13e stehen an allen Einfahrts- und Ausfahrtsstellen. -/
  zeichenAnAllenEinUndAusfahrten : Wertung := offen
  /-- Blaue Bodenmarkierungen sind vorhanden (ohne Wirkung auf den Bestand der Zone, VwGH 2003/17/0138; das Modul liest das Feld nicht). -/
  blaueMarkierung : Bool := false
  /-- Höchste zulässige Parkzeit nach der Verordnung in Minuten. -/
  hoechstdauerMin : Nat
  deriving DecidableEq, Repr

/-- Warum Abs 3 verletzt ist. -/
inductive Verletzung where
  /-- Kein Kurzparknachweis angebracht. -/
  | keinNachweis
  /-- Ein nicht zulässiger Nachweis (§ 2 Abs 4, § 3 KPZÜV oder nicht der Zone entsprechend). -/
  | falscherNachweis
  /-- Parkscheibe falsch eingestellt (§ 4 Abs 2 KPZÜV). -/
  | falschEingestellt
  /-- Die höchste Parkzeit wurde überschritten (§ 2 Abs 1 Z 2 KPZÜV). -/
  | dauerUeberschritten
  /-- Nicht gut lesbar oder fremde Nachweise sichtbar (§ 2 Abs 2 KPZÜV). -/
  | nichtLesbar
  deriving DecidableEq, Repr

/-- Das Ergebnis. `pflichtenErfuellt` heißt nur, dass die geprüften Pflichten erfüllt sind (Gebühr und Landesrecht sind nicht geprüft). -/
inductive Ergebnis where
  /-- Es besteht keine (gehörig kundgemachte) Kurzparkzone: Abs 3 trifft nicht. -/
  | keineKurzparkzone
  /-- Einspuriges Fahrzeug: Abs 3 und § 2 KPZÜV gelten nur für mehrspurige. -/
  | nichtMehrspurig
  /-- Die geprüften Pflichten sind erfüllt. -/
  | pflichtenErfuellt
  /-- Eine Pflicht ist verletzt. -/
  | verletzt (v : Verletzung)
  /-- Nicht entschieden: eine Wertung ist offen, die Verordnung ist außerhalb des Rahmens des Abs 1, oder beides. -/
  | offen
  deriving DecidableEq, Repr

/-- Ablauf der höchsten Parkzeit: Die Parkzeit läuft ab der eingestellten Zeit (**Lesart**); entfernt wird spätestens mit Ablauf (`entfernt ≤ eingestellt + höchstdauer`). -/
def dauerEingehalten (z : Zone) (v : Abstellvorgang) : Bool :=
  v.entferntMin ≤ v.eingestelltMin + z.hoechstdauerMin

/-- **Hat der Lenker in der Kurzparkzone die Pflichten erfüllt?** (§ 25 Abs 3 StVO, §§ 2 bis 4 KPZÜV). Zuerst: Verordnung im Rahmen des Abs 1 Satz 2 (sonst `offen`), Zone gehörig kundgemacht (`nein`: keine Zone), mehrspuriges Fahrzeug.
    Dann in der Reihenfolge: Nachweis angebracht, zulässig, lesbar, Parkscheibe richtig eingestellt, Dauer eingehalten. Eine Verletzung steht nur fest, wenn die Zone gehörig kundgemacht ist (`ja`): Ist die Kundmachung `offen`, ist das Ergebnis für ein mehrspuriges Fahrzeug `offen`, nie `verletzt` und nie „erfüllt“. Eine offene Wertung ergibt auch sonst `offen` (nie „erfüllt“), wenn keine Pflichtverletzung feststeht. -/
def pruefe (z : Zone) (v : Abstellvorgang) : Ergebnis :=
  if !kurzparkdauerZulaessig z.hoechstdauerMin then .offen
  else match zoneBesteht z.zeichenAnAllenEinUndAusfahrten with
  | .nein => .keineKurzparkzone
  | .offen => if !v.mehrspurig then .nichtMehrspurig else .offen
  | w =>
    if !v.mehrspurig then .nichtMehrspurig
    else match v.nachweis with
    | none => .verletzt .keinNachweis
    | some n =>
      if nachweisZulaessig v.gebuehrenpflichtigeZone v.gebuehrFuerVorgang v.nachweisEntsprichtZone n = nein then .verletzt .falscherNachweis
      else if v.gutLesbarUndEinschlaegig = nein then .verletzt .nichtLesbar
      else if n = .parkscheibe && !parkscheibeKorrekt v.ankunftMin v.eingestelltMin then .verletzt .falschEingestellt
      else if !dauerEingehalten z v then .verletzt .dauerUeberschritten
      else if w = ja && nachweisZulaessig v.gebuehrenpflichtigeZone v.gebuehrFuerVorgang v.nachweisEntsprichtZone n = ja &&
              v.gutLesbarUndEinschlaegig = ja then .pflichtenErfuellt
      else .offen

/-- Ein Beispiel-Vorgang: mehrspuriges Fahrzeug, Parkscheibe 10:15, gebührenfreie Zone, angekommen 10:07, entfernt 11:00 Uhr. -/
def beispielVorgang : Abstellvorgang :=
  { mehrspurig := true, gebuehrenpflichtigeZone := false, gebuehrFuerVorgang := false, nachweis := some .parkscheibe, nachweisEntsprichtZone := ja,
    gutLesbarUndEinschlaegig := ja, ankunftMin := 607, eingestelltMin := 615, entferntMin := 660 }

/-- Eine Beispiel-Zone: gehörig kundgemacht, 90 Minuten. -/
def beispielZone : Zone := { zeichenAnAllenEinUndAusfahrten := ja, hoechstdauerMin := 90 }

/-- Befund (Dauer): Bei 90 Minuten Höchstdauer und eingestellter Zeit 10:15 (615) ist die Entfernung um 11:45 (705) noch erlaubt, um 11:46 (706) nicht. -/
theorem parkdauer_grenze :
    dauerEingehalten beispielZone { beispielVorgang with entferntMin := 705 } = true ∧
    dauerEingehalten beispielZone { beispielVorgang with entferntMin := 706 } = false := by
  decide

/-- Befund (Gesamt): Alle Ausgänge: alles in Ordnung; kein Nachweis; falscher Nachweis (Parkscheibe in gebührenpflichtiger Zone mit Gebühr); falsch eingestellt; Dauer überschritten;
    nicht lesbar; keine Zone; einspurig; offen. -/
theorem kurzparken_beispiele :
    pruefe beispielZone beispielVorgang = .pflichtenErfuellt ∧
    pruefe beispielZone { beispielVorgang with nachweis := none } = .verletzt .keinNachweis ∧
    pruefe beispielZone { beispielVorgang with gebuehrenpflichtigeZone := true, gebuehrFuerVorgang := true } = .verletzt .falscherNachweis ∧
    pruefe beispielZone { beispielVorgang with eingestelltMin := 600 } = .verletzt .falschEingestellt ∧
    pruefe beispielZone { beispielVorgang with entferntMin := 706 } = .verletzt .dauerUeberschritten ∧
    pruefe beispielZone { beispielVorgang with gutLesbarUndEinschlaegig := nein } = .verletzt .nichtLesbar ∧
    pruefe { beispielZone with zeichenAnAllenEinUndAusfahrten := nein } beispielVorgang = .keineKurzparkzone ∧
    pruefe beispielZone { beispielVorgang with mehrspurig := false } = .nichtMehrspurig ∧
    pruefe { beispielZone with zeichenAnAllenEinUndAusfahrten := offen } beispielVorgang = .offen ∧
    pruefe { beispielZone with zeichenAnAllenEinUndAusfahrten := offen } { beispielVorgang with mehrspurig := false } = .nichtMehrspurig ∧
    pruefe beispielZone { beispielVorgang with nachweisEntsprichtZone := offen } = .offen ∧
    pruefe { beispielZone with hoechstdauerMin := 20 } beispielVorgang = .offen := by
  decide

/-- Hauptsatz: Ist die Verordnung im Rahmen des Abs 1, die Zone gehörig kundgemacht (`ja`) und das Fahrzeug mehrspurig, so ist ein fehlender Kurzparknachweis eine Verletzung der Pflichten (Abs 3, § 2 Abs 1 Z 1 der Verordnung). Beispiel: `beispielZone` und `beispielVorgang` ohne Nachweis (`kein_nachweis_beispiele`). -/
theorem kein_nachweis_bleibt_verletzung (z : Zone) (v : Abstellvorgang) (hz : kurzparkdauerZulaessig z.hoechstdauerMin = true)
    (hb : zoneBesteht z.zeichenAnAllenEinUndAusfahrten = ja) (hm : v.mehrspurig = true) (hn : v.nachweis = none) :
    pruefe z v = .verletzt .keinNachweis := by
  unfold pruefe
  simp only [hz, hm, hn, hb]
  simp [zoneBesteht] at hb ⊢

/-- Satz (offene Zone ist keine Verletzung): Ist die Verordnung im Rahmen des Abs 1, die Kundmachung `offen` und das Fahrzeug mehrspurig, so ist das Ergebnis `offen`, gleichgültig, was am Fahrzeug angebracht ist: Ohne gesicherte Zone steht keine Pflicht und also keine Verletzung fest, und „erfüllt“ steht ebenso wenig fest. Beispiel: `kein_nachweis_beispiele`. -/
theorem offene_zone_keine_verletzung (z : Zone) (v : Abstellvorgang) (hz : kurzparkdauerZulaessig z.hoechstdauerMin = true)
    (hb : zoneBesteht z.zeichenAnAllenEinUndAusfahrten = offen) (hm : v.mehrspurig = true) : pruefe z v = .offen := by
  unfold pruefe
  simp only [hz, hm, hb]
  simp [zoneBesteht] at hb ⊢

/-- Nicht-Leerheit von `kein_nachweis_bleibt_verletzung` (gehörige Kundmachung `ja`) und `offene_zone_keine_verletzung` (Kundmachung `offen`, auch ohne Nachweis). -/
theorem kein_nachweis_beispiele :
    pruefe beispielZone { beispielVorgang with nachweis := none } = .verletzt .keinNachweis ∧
    pruefe { beispielZone with zeichenAnAllenEinUndAusfahrten := offen } { beispielVorgang with nachweis := none } = .offen := by
  decide

/-- Ausgewiesen (Definition, kein Befund; VwGH 2003/17/0138 `.X06`): Das Feld `blaueMarkierung` wird nicht gelesen; mit oder ohne blaue Markierung kommt dasselbe heraus. -/
theorem blaue_markierung_ohne_wirkung (z : Zone) (v : Abstellvorgang) (b : Bool) :
    pruefe { z with blaueMarkierung := b } v = pruefe z v := rfl

/-- Die Markierung allein begründet keine Zone: Ohne Zeichen (`nein`) steht trotz blauer Markierung `keineKurzparkzone` (bei gültiger Verordnungsdauer). -/
theorem markierung_ohne_zeichen_keine_zone :
    pruefe { beispielZone with zeichenAnAllenEinUndAusfahrten := nein, blaueMarkierung := true } beispielVorgang = .keineKurzparkzone := by
  decide

end AustrianLawLean.StVO.Kurzparkzone
