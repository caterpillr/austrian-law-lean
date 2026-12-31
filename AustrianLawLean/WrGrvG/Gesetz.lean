import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Grundversorgungsgesetz: Schutzbedürftige, Ortsbezug, Ruhen bei Anhaltung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesetzesnummer 20000258, geltende Fassung am 31. Dezember 2026 (Textstand des RIS vom 30. Dezember 2026).
Dokumentnummern in Kraft am 31. Dezember 2026: § 0 LWI40004842, § 1 LWI40004836, § 2 LWI40004837, § 3 LWI40004838,
§ 4 LWI40012870 (seit 29. September 2018; davor LWI40004839 vom 23. Oktober 2010 bis 28. September 2018), § 5 LWI40004840,
§ 6 LWI40004841 (Stellen mit Dokumentnummer im Schlüssel, weil die Gesetzesnummer 20000258 mehrfach vergeben ist). Die übrigen Bestimmungen gelten seit 23. Oktober 2010.

Zitate (wörtlich, Auszüge; RIS, CC BY 4.0):
* **§ 1 Abs 3 Z 5 (LWI40004836):** „Fremde, denen ab 1. Mai 2004 nach den Bestimmungen des Asylgesetzes 1997 Asyl in Österreich
  gewährt wird (Asylberechtigte), während der ersten vier Monate nach Asylgewährung.“
* **§ 1 Abs 4 (LWI40004836):** „Die Unterstützung für einen Fremden, der angehalten wird, ruht für die Dauer der Anhaltung.“
* **§ 2 Abs 1 (LWI40004837):** „Leistungen der Grundversorgung nach diesem Gesetz können einem hilfs- und schutzbedürftigen
  Fremden gewährt werden, der seinen Hauptwohnsitz oder mangels eines solchen seinen Aufenthalt in Wien hat.“
* **§ 3 Abs 4 (LWI40004838), Auszug:** „Durch die Einschränkung oder Einstellung der Leistungen darf die medizinische
  Notversorgung des Fremden nicht gefährdet werden.“
* **§ 6 (LWI40004841), Auszug:** „Soweit in diesem Gesetz auf Bundesgesetze verwiesen wird, sind diese in der am 1. Mai 2004
  geltenden Fassung anzuwenden.“

## Rechtsprechung

Rechtssätze, die über den Wortlaut hinausgehen:
* **VwGH Ra 2024/17/0141, 20. 2. 2025, ECLI:AT:VWGH:2025:RA2024170141.L01:** »Im Falle der Einschränkung bzw. Entziehung von
  Leistungen, die von der Aufnahme-RL garantiert werden, hat eine bescheidmäßige Erledigung zu erfolgen.« Der Rechtssatz betrifft
  Leistungen nach der Aufnahme-RL (damals RL 2013/33/EU); dass er für jede Einschränkung nach § 3 Abs 3 gilt, ist eine Analogie
  (siehe `einschraenkungZulaessig`).
* **VwG Wien VGW-101/092/3061/2025, 25. 3. 2025, ECLI:AT:LVWGWI:2025:VGW.101.092.3061.2025** (Verwaltungsgericht, erste Instanz):
  Ein 2023 zuerkannter subsidiär Schutzberechtigter ist nach § 1 Abs 3 schutzbedürftig; Leistungen setzen zusätzlich
  Hilfsbedürftigkeit voraus.

## Spannungen

### Vertriebene aus der Ukraine stehen nicht im Gesetz
**Art:** Novelle. **Wortlaut:** § 1 Abs 3 Z 3 nennt Aufenthaltsrechte nach § 8 in Verbindung mit § 15 AsylG 1997, § 10 Abs 4 FrG 1997
oder einer Verordnung nach § 29 FrG 1997; § 6 wendet Verweise auf Bundesgesetze in der Fassung vom 1. Mai 2004 an. Das Aufenthaltsrecht
der Vertriebenen aus der Ukraine beruht auf der Vertriebenen-Verordnung (BGBl. II Nr. 92/2022, zuletzt geändert durch BGBl. II Nr. 304/2026)
nach § 62 AsylG 2005; es besteht laut RIS-Anmerkung zu § 4 (NOR40250753) bis 4. März 2028 (Durchführungsbeschluss (EU) 2026/1912).
Die Überschrift der Grundversorgungsvereinbarung, die § 1 Abs 5 anführt, nennt Vertriebene. **Rechtsprechung:** keine gefunden.
**Modell:** ob Vertriebene nach § 1 Abs 3 Z 3 zählen, bleibt eine Wertung (offen); Z 4 passt nicht, weil ein Aufenthaltsrecht besteht.

### Die Aufnahmerichtlinie ist seit 12. Juni 2026 eine andere
**Art:** Unionsrecht. **Wortlaut:** § 3 Abs 3 erlaubt die Einschränkung oder Einstellung bei fortgesetzter und nachhaltiger Gefährdung
der Ordnung oder im Fall des § 38a SPG. Art 23 der Richtlinie (EU) 2024/1346 (Wortlaut von CELLAR gelesen; Umsetzung bis 12. Juni 2026,
Art 35) gilt für Antragsteller auf internationalen Schutz und erlaubt Kürzung oder Entzug unter anderem, wenn sie ‚grob oder
wiederholt gegen die Vorschriften des Unterbringungszentrums verstoßen oder sich im Unterbringungszentrum gewalttätig verhalten oder
Personen bedroht‘ haben (Abs 2 lit e, EU-Recht, nicht aus dem RIS); die Entscheidung muss im Einzelfall begründet und verhältnismäßig sein, Zugang zur medizinischen
Versorgung und ein Lebensstandard sind zu gewährleisten (Abs 4), und vor einer Entscheidung darf nicht gekürzt oder entzogen werden
(Abs 5). **Rechtsprechung:** Ra 2024/17/0141 erging zur alten Richtlinie; zur neuen nichts gefunden. **Modell:** Art 23 ist nicht
gerechnet; die Schwelle des § 3 Abs 3 ist nicht mit der des Art 23 abgeglichen. Die Statusverordnung (EU) 2024/1347 wurde nicht
gelesen.

Gliederung der Bestimmungen: § 1 Abs 1 bis 5 (Gegenstand, Hilfsbedürftigkeit, Schutzbedürftigkeit, Ruhen, Einschränkung),
§ 2 (Zuständigkeit und Mitarbeit Dritter), § 3 (Umfang, Einschränkung), § 4 (Datenverarbeitung), § 5 (Geschlechtsneutrale
Bezeichnungen), § 6 (Verweise). Modelliert sind die Hilfsbedürftigkeit (§ 1 Abs 2), die Gruppen des § 1 Abs 3 Z 1 bis 5, das
Ruhen (§ 1 Abs 4), die Einschränkung nach Verurteilung (§ 1 Abs 5), der Ortsbezug (§ 2 Abs 1), das Taschengeld (§ 3 Abs 1 Z 3),
die Einschränkung (§ 3 Abs 3 und 4) und die Hilfstätigkeiten (§ 3 Abs 5).

## Geltungsbeginn

Die Bestimmungen gelten seit 23. Oktober 2010 (§ 4 seit 29. September 2018). Für Tage davor gibt `schutzbeduerftig` `offen`:
die frühere Fassung ist nicht gelesen. Das Modell fragt nach dem Tag, an dem der Fall gilt, und liefert dafür das Ergebnis der
Fassung von heute.

## Nicht modelliert

§ 1 Abs 1 (Grundsatz; die Voraussetzungen stehen in Abs 2 und 3), § 2 Abs 2 (Heranziehen von Einrichtungen), § 3 Abs 1 im Übrigen
(Katalog der Leistungen ohne eigene Zahl oder Voraussetzung), § 3 Abs 2 (Teilleistungen), § 4 (Datenverarbeitung und Auskunftsrechte),
§ 5 (Sprachregel), § 6 (Verweisregel: die Gruppen übernehmen die Bezeichnung des Wortlauts; ob ein heutiger Status dem gleichsteht, ist
Wertung). Z 1, 2, 3 und 5 nennen ausdrücklich das Asylgesetz 1997. Weder § 73 noch § 75 AsylG 2005 (gelesen) leiten Verweise anderer
Gesetze auf das AsylG 1997 auf das neue Gesetz über; § 75 Abs 5 lässt nur die Flüchtlingseigenschaft nach altem Recht als Status des
Asylberechtigten gelten. § 6 Abs 1 des Wiener Gesetzes hält Bundesverweise auf dem Stand 1. Mai 2004. Ob eine Zuerkennung oder ein
Antrag nach heutigem Recht darunter fällt, sagt der Text nicht: Wertung (offen).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 3 Wiener Grundversorgungsgesetz (Schutzbedürftige, Ortsbezug, Ruhen, Einschränkung) | `taschengeld_nicht_bei_individueller_unterbringung`, `einschraenkung_ohne_grund_unzulaessig`, `ruhen_nur_bei_anhaltung`

namespace AustrianLawLean.WrGrvG.Gesetz

open Grundlagen
open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Gruppen des § 1 Abs 3 Z 1 bis 5.
    @key 20000258/p1@LWI40004836/abs3
    @nicht-modelliert 20000258/p1@LWI40004836/abs1: Grundsatz der Leistungen an hilfs- und schutzbedürftige Fremde; die Voraussetzungen stehen in Abs 2 und 3
    Jede Angabe ist eine Tatsache des Falls (Pflichtfeld) oder eine Wertung; es gibt keine
    stille Voreinstellung. -/
inductive Gruppe where
  /-- Z 1: Asylwerber bis zum rechtskräftigen Abschluss des Verfahrens (Tatsache: `rechtskraeftigAbgeschlossen`). Z 1 nennt
      einen Asylantrag nach dem Asylgesetz 1997. `antragNachAsylG1997` ist die Wertung, ob der Antrag darunter fällt oder dem
      gleichsteht (bei einem Antrag nach dem AsylG 2005 eine Auslegungsfrage, siehe Kopf; `offen`, wenn unklar). -/
  | asylwerber (antragNachAsylG1997 : Wertung) (rechtskraeftigAbgeschlossen : Bool)
  /-- Z 2: Fremde ohne Aufenthaltsrecht nach dem rechtskräftigen negativen Abschluss, wenn sie nicht abschiebbar sind.
      `ohneAufenthaltsrecht` und `abgeschlossen` sind Tatsachen, `nichtAbschiebbar` die Wertung „aus rechtlichen oder
      tatsächlichen Gründen nicht abschiebbar“. Auch Z 2 nennt einen Asylantrag nach dem Asylgesetz 1997
      (`antragNachAsylG1997` wie bei Z 1); ohne einen solchen Antrag kann Z 4 zutreffen. -/
  | negativAbgeschlossen (antragNachAsylG1997 : Wertung) (ohneAufenthaltsrecht abgeschlossen : Bool)
      (nichtAbschiebbar : Wertung)
  /-- Z 3: Aufenthaltsrecht nach § 8 in Verbindung mit § 15 AsylG 1997, § 10 Abs 4 FrG 1997 oder einer Verordnung nach § 29 FrG 1997
      (`vorliegend`). Vertriebene mit dem Aufenthaltsrecht nach der Vertriebenen-Verordnung (§ 62 AsylG 2005) sind dort nicht
      genannt; ob sie gleichstehen, ist offen (Kopf, „Spannungen“).
      Ob ein Status nach späterem Asylrecht dem entspricht, ist eine Wertung: Das VwG Wien (25. 3. 2025, VGW-101/092/3061/2025,
      ECLI:AT:LVWGWI:2025:VGW.101.092.3061.2025) hielt einen 2023 zuerkannten subsidiär Schutzberechtigten nach § 1 Abs 3 für
      schutzbedürftig; für einen solchen Fall ist `ja` einzusetzen, ungeklärt `offen`. -/
  | aufenthaltsrecht (vorliegend : Wertung)
  /-- Z 4: Fremde ohne Aufenthaltsrecht (`ohneAufenthaltsrecht`, Tatsache), die aus rechtlichen oder tatsächlichen Gründen nicht
      abschiebbar sind (Wertung). -/
  | ohneAufenthalt (ohneAufenthaltsrecht : Bool) (nichtAbschiebbar : Wertung)
  /-- Z 5: Asylberechtigte; `gewaehrt` ist der Tag der Asylgewährung. `nachAsylG1997` ist die Wertung, ob die Gewährung
      nach den Bestimmungen des Asylgesetzes 1997 erfolgte (Frage der Fassung, siehe Kopf; `offen`, wenn unklar). -/
  | asylberechtigt (gewaehrt : Datum) (nachAsylG1997 : Wertung)

/-- Das Ende der ersten vier Monate nach der Asylgewährung (§ 1 Abs 3 Z 5). Die Monatsrechnung folgt `Datum.plusMonate`:
    fehlt der Tag im Zielmonat, gilt dessen letzter Tag (Klemmregel). -/
def viermonatsEnde (gewaehrt : Datum) : Datum := Datum.plusMonate gewaehrt 4

/-- Die Asylgewährung nach dem AsylG 1997 gilt erst ab dem 1. Mai 2004 (§ 1 Abs 3 Z 5). -/
def asylrechtBeginn : Datum := ⟨2004, 5, 1⟩

/-- § 1 Abs 3 Z 5 am Tag `t`, nur für diese Gruppe. Der Tag der Gewährung zählt mit. Der Tag `viermonatsEnde` ist die
    Lesart-Grenze: der Wortlaut „während der ersten vier Monate“ lässt offen, ob er noch dazugehört (`offen`). Nach diesem
    Tag ist die Gruppe nicht mehr erfüllt (`nein`), auch bei einer Gewährung vor dem 1. Mai 2004: der Text setzt diesen Tag
    als Untergrenze, und die vier Monate sind dann ohnehin vorbei. Vor der Gewährung `nein`. Innerhalb der vier Monate
    entscheidet `nachAsylG1997`, sonst Konjunktion mit `und`. -/
def asylSchutzZ5 (gewaehrt t : Datum) (nachAsylG1997 : Wertung) : Wertung :=
  if Datum.lt t gewaehrt then nein
  else if Datum.lt gewaehrt asylrechtBeginn then nein
  else if Datum.lt t (viermonatsEnde gewaehrt) then nachAsylG1997
  else if t = viermonatsEnde gewaehrt then und nachAsylG1997 offen
  else nein

/-- Geltungsbeginn der Fassung des RIS (§ 1 bis § 3 und § 5 bis § 6 seit 23. Oktober 2010). -/
def geltungsbeginn : Datum := ⟨2010, 10, 23⟩

/-- Die Gruppen nach dem Beginn des Gesetzes (23. Oktober 2010, siehe Kopf). Die Gruppen sind alternativ (`oder`); für die
    Wirkung zählt, dass eine Gruppe ‚ja‘ ergibt. -/
def schutzbeduerftigNachGeltung : Gruppe → Datum → Wertung
  | .asylwerber nach abgeschlossen, _ => if abgeschlossen then nein else nach
  | .negativAbgeschlossen nach ohne abgeschlossen nab, _ => if ohne && abgeschlossen then und nach nab else nein
  | .aufenthaltsrecht vorliegend, _ => vorliegend
  | .ohneAufenthalt ohne nab, _ => if ohne then nab else nein
  | .asylberechtigt gewaehrt nach, t => asylSchutzZ5 gewaehrt t nach

/-- Schutzbedürftig nach § 1 Abs 3 am Tag `t`, je Gruppe; vor dem Geltungsbeginn `offen`. -/
def schutzbeduerftig (g : Gruppe) (t : Datum) : Wertung :=
  if Datum.lt t geltungsbeginn then offen else schutzbeduerftigNachGeltung g t


/-- § 1 Abs 2: Hilfsbedürftig ist, wer den Lebensbedarf (für sich und die unterhaltsberechtigten Angehörigen im Haushalt) weder
    ausreichend aus eigenen Kräften und Mitteln beschaffen kann noch ihn ausreichend von anderen erhält. `eigeneReichen` und
    `andereReichen` sind Wertungen.
    @key 20000258/p1@LWI40004836/abs2 -/
def hilfsbeduerftig (eigeneReichen andereReichen : Wertung) : Wertung :=
  und (nicht eigeneReichen) (nicht andereReichen)

/-- § 1 Abs 5: Die Unterstützung kann eingeschränkt oder abgelehnt werden, wenn die Person wegen einer gerichtlich strafbaren Handlung
    verurteilt wurde, die einen Ausschlussgrund nach § 13 AsylG 1997 darstellen kann. `verurteilt` ist eine Tatsache,
    `ausschlussgrundMoeglich` eine Wertung. `ja` heißt nur, dass diese Befugnis besteht; `nein`, dass sie aus Abs 5 nicht folgt.
    @key 20000258/p1@LWI40004836/abs5 -/
def einschraenkungNachVerurteilung (verurteilt : Bool) (ausschlussgrundMoeglich : Wertung) : Wertung :=
  if verurteilt then ausschlussgrundMoeglich else nein

/-- § 3 Abs 1 Z 3: Gehört das monatliche Taschengeld zur Grundversorgung? Für Personen in organisierten Unterkünften und für
    unbegleitete minderjährige Fremde, ausgenommen bei individueller Unterbringung (Lesart: die Ausnahme gilt für beide). `ja`
    heißt, das Taschengeld ist Teil der Grundversorgung, nicht dass ein Anspruch besteht („kann“, § 2 Abs 1). Organisiert und
    individuell zugleich ist ein widersprüchlicher Sachverhalt (`offen`).
    @key 20000258/p3@LWI40004838/abs1/z3 -/
def taschengeldUmfasst (organisierteUnterkunft unbegleitetMinderjaehrig individuelleUnterbringung : Bool) : Wertung :=
  if organisierteUnterkunft && individuelleUnterbringung then offen
  else if individuelleUnterbringung then nein
  else ofBool (organisierteUnterkunft || unbegleitetMinderjaehrig)

/-- § 3 Abs 5: Zu Hilfstätigkeiten, die unmittelbar mit Unterbringung und Betreuung zusammenhängen, darf eine Person nach § 1
    Abs 1 nur mit ihrem Einverständnis herangezogen werden. `ja` heißt zulässig, nicht geschuldet.
    @key 20000258/p3@LWI40004838/abs5 -/
def hilfstaetigkeitZulaessig (einverstanden : Bool) (unmittelbarerZusammenhang : Wertung) : Wertung :=
  if einverstanden then unmittelbarerZusammenhang else nein

/-- Der Ortsbezug des § 2 Abs 1: Hauptwohnsitz, mangels eines solchen der Aufenthalt. -/
inductive Wohnsitz where
  /-- Hauptwohnsitz in Wien. -/
  | hauptwohnsitzWien
  /-- Hauptwohnsitz außerhalb von Wien (dann zählt der Aufenthalt in Wien nicht). -/
  | hauptwohnsitzAnderswo
  /-- Kein Hauptwohnsitz; `aufenthaltWien` ist die Tatsache des Aufenthalts in Wien. -/
  | keinHauptwohnsitz (aufenthaltWien : Bool)

/-- § 2 Abs 1: `ja` heißt nur, dass der Ortsbezug erfüllt ist (‚können gewährt werden‘ ist eine Befugnis, keine Pflicht).
    @key 20000258/p2@LWI40004837/abs1
    @nicht-modelliert 20000258/p2@LWI40004837/abs2: Heranziehen humanitärer, kirchlicher oder privater Einrichtungen, keine Rechtsfolge für Betroffene -/
def ortsbezug : Wohnsitz → Wertung
  | .hauptwohnsitzWien => ja
  | .hauptwohnsitzAnderswo => nein
  | .keinHauptwohnsitz aufenthalt => ofBool aufenthalt

/-- § 1 Abs 4: Die Unterstützung ruht für die Dauer der Anhaltung. `ja` heißt: sie ruht.
    @key 20000258/p1@LWI40004836/abs4 -/
def ruhtWegAnhaltung (angehalten : Bool) : Wertung := ofBool angehalten

/-- § 3 Abs 3 und 4: Ist die Einschränkung oder Einstellung der Grundversorgung zulässig? Gründe sind die fortgesetzte und
    nachhaltige Gefährdung der Ordnung in einer Unterkunft (`gefaehrdung`, Wertung) oder ein Fall des § 38a SPG (`fall38a`,
    Tatsache; § 38a SPG in der Fassung vom 1. Mai 2004, § 6, nicht gelesen). Fehlt beides, ist sie ausgeschlossen. Die medizinische
    Notversorgung darf durch die Maßnahme nicht gefährdet werden (`notversorgungGefaehrdet`, Wertung). Der Rechtssatz
    Ra 2024/17/0141 verlangt einen Bescheid für Leistungen nach der Aufnahme-RL; ob das für jede Einschränkung nach Abs 3 gilt,
    sagt der Wortlaut nicht (Analogie): ohne Bescheid bleibt das Ergebnis offen. `ja` heißt nur, dass die Befugnis besteht
    („kann“), nicht dass eingeschränkt werden muss, und `nein` nicht, dass ein erlassener Bescheid unwirksam wäre.
    @key 20000258/p3@LWI40004838/abs3
    @key 20000258/p3@LWI40004838/abs4
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/satz1: Einleitung des Leistungskatalogs
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z1: Unterbringung, Leistungsart ohne Zahl oder Voraussetzung
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z2: Verpflegung, Leistungsart ohne Zahl oder Voraussetzung
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z4: Erstuntersuchung im Bedarfsfall, Wertung des Bedarfs
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z5: Krankenversicherungsbeiträge nach ASVG, Leistungsart
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z6: Zusatzleistungen nach Einzelfallprüfung, Ermessen
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z7: Maßnahmen für Pflegebedürftige, Leistungsart
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z8: Information, Beratung und soziale Betreuung, Leistungsart
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z9: Beförderungskosten bei Überstellungen und Ladungen, Leistungsart
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z10: Schulfahrten und Schulbedarf, Leistungsart ohne Betrag
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z11: Tagesstrukturierung im Bedarfsfall, Leistungsart
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z12: Bekleidung als Sach- oder Geldleistung, Leistungsart ohne Betrag
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z13: Begräbnis oder Rückführungsbetrag, Leistungsart ohne Betrag
    @nicht-modelliert 20000258/p3@LWI40004838/abs1/z14: Rückkehrhilfe „in besonderen Fällen“, Wertung
    @nicht-modelliert 20000258/p3@LWI40004838/abs2: Gewährung in Teilleistungen, Befugnis
    @nicht-modelliert 20000258/p4/abs1: Ermittlung und Zugriff auf Daten, keine Frist
    @nicht-modelliert 20000258/p4/abs2: Zugriff der beauftragten Einrichtungen
    @nicht-modelliert 20000258/p4/abs3: Übermittlung an Stellen
    @nicht-modelliert 20000258/p4/abs4: Auskunftspflicht der Sozialversicherungsträger
    @nicht-modelliert 20000258/p4/abs5: Datenschutzvorkehrungen der Einrichtungen
    @nicht-modelliert 20000258/p5@LWI40004840/t1: Sprachregel
    @nicht-modelliert 20000258/p6@LWI40004841/t1: Verweisregel; Wirkung als Wertung in den Gruppen (Kopf) -/
def einschraenkungZulaessig (gefaehrdung : Wertung) (fall38a : Bool) (notversorgungGefaehrdet : Wertung)
    (bescheidErgangen : Bool) : Wertung :=
  let befugt := und (oder gefaehrdung (ofBool fall38a)) (nicht notversorgungGefaehrdet)
  if bescheidErgangen then befugt else und befugt offen

/-! Beispiele und Sätze -/

/-- Ausgewiesen: Der Hauptwohnsitz außerhalb Wiens geht dem Aufenthalt in Wien vor (§ 2 Abs 1 zweiter Halbsatz). Ein Aufenthalt in Wien
    hilft nur, wenn es keinen Hauptwohnsitz gibt. -/
theorem aufenthalt_hilft_nur_ohne_hauptwohnsitz (b : Bool) :
    ortsbezug .hauptwohnsitzAnderswo = nein ∧ ortsbezug (.keinHauptwohnsitz b) = ofBool b :=
  ⟨rfl, rfl⟩

/-- Beispiel: Ein Hauptwohnsitz in Niederösterreich schließt Wien aus, auch bei Aufenthalt in Wien. -/
example : ortsbezug .hauptwohnsitzAnderswo = nein := rfl

/-- Beispiel: Ohne Hauptwohnsitz genügt der Aufenthalt in Wien. -/
example : ortsbezug (.keinHauptwohnsitz true) = ja := rfl

/-- Die Ruhens-Regel gilt nur bei Anhaltung: ein Ruhen ohne Anhaltung gibt es nicht. -/
theorem ruhen_nur_bei_anhaltung (a : Bool) (h : ruhtWegAnhaltung a = ja) : a = true := by
  cases a
  · exact absurd h (by decide)
  · rfl

/-- Beispiel: Während der Anhaltung ruht die Unterstützung, danach nicht mehr. -/
example : ruhtWegAnhaltung true = ja ∧ ruhtWegAnhaltung false = nein := ⟨rfl, rfl⟩

/-- Asylberechtigte: Die vier Monate beginnen mit der Gewährung. Der Monat wird nach der Klemmregel gezählt. -/
example : viermonatsEnde ⟨2026, 10, 31⟩ = ⟨2027, 2, 28⟩ := by decide

/-- Beispiel (Klemmregel): Gewährung am 31. Oktober 2026, der letzte sichere Tag ist der 27. Februar 2027 (Annahme: nach dem
    AsylG 1997 gewährt). -/
example : asylSchutzZ5 ⟨2026, 10, 31⟩ ⟨2027, 2, 27⟩ ja = ja := by decide

/-- Beispiel: ohne die Annahme bleibt der Tag offen. -/
example : asylSchutzZ5 ⟨2026, 10, 31⟩ ⟨2027, 2, 27⟩ offen = offen := by decide

/-- Beispiel (Grenzfall): am 28. Februar 2027 ist der Wortlaut nicht eindeutig. -/
example : asylSchutzZ5 ⟨2026, 10, 31⟩ ⟨2027, 2, 28⟩ ja = offen := by decide

/-- Beispiel: am 1. März 2027 sind die vier Monate vorbei. -/
example : asylSchutzZ5 ⟨2026, 10, 31⟩ ⟨2027, 3, 1⟩ ja = nein := by decide

/-- Beispiel: Gewährung vor dem 1. Mai 2004 fällt nicht unter Z 5 (Untergrenze im Text). -/
example : asylSchutzZ5 ⟨2004, 4, 30⟩ ⟨2004, 5, 1⟩ ja = nein := by decide

/-- Beispiel: Die Asylwerber-Gruppe endet mit dem rechtskräftigen Abschluss (Annahme: Antrag nach dem AsylG 1997). -/
example : schutzbeduerftig (.asylwerber ja false) ⟨2026, 12, 31⟩ = ja ∧
    schutzbeduerftig (.asylwerber ja true) ⟨2026, 12, 31⟩ = nein := ⟨by decide, by decide⟩

/-- Beispiel: Ist ungeklärt, ob ein Antrag nach späterem Asylrecht unter Z 1 fällt, bleibt das Ergebnis offen. Nach dem
    rechtskräftigen Abschluss ist die Antwort trotzdem `nein`. -/
example : schutzbeduerftig (.asylwerber offen false) ⟨2026, 12, 31⟩ = offen ∧
    schutzbeduerftig (.asylwerber offen true) ⟨2026, 12, 31⟩ = nein := ⟨by decide, by decide⟩

/-- Beispiel (Z 2): negativ abgeschlossen, ohne Aufenthaltsrecht, nicht abschiebbar; mit Aufenthaltsrecht greift Z 2 nicht. -/
example : schutzbeduerftig (.negativAbgeschlossen ja true true ja) ⟨2026, 12, 31⟩ = ja ∧
    schutzbeduerftig (.negativAbgeschlossen offen true true ja) ⟨2026, 12, 31⟩ = offen ∧
    schutzbeduerftig (.negativAbgeschlossen ja false true ja) ⟨2026, 12, 31⟩ = nein := ⟨by decide, by decide, by decide⟩

/-- Ohne Gefährdung der Ordnung und ohne Fall nach § 38a SPG ist die Einschränkung unzulässig, mit oder ohne Bescheid. -/
theorem einschraenkung_ohne_grund_unzulaessig (bescheid : Bool) (notfall : Wertung) :
    einschraenkungZulaessig nein false notfall bescheid = nein := by
  cases bescheid <;> cases notfall <;> rfl

/-- Beispiel: Gefährdung, Bescheid, Notversorgung gesichert: zulässig. Ohne Bescheid offen (Analogie), bei Gefahr für die
    Notversorgung unzulässig, im Fall des § 38a SPG auch ohne Gefährdung der Ordnung zulässig. -/
example : einschraenkungZulaessig ja false nein true = ja ∧ einschraenkungZulaessig ja false nein false = offen ∧
    einschraenkungZulaessig ja false ja true = nein ∧ einschraenkungZulaessig nein true nein true = ja ∧
    einschraenkungZulaessig offen false nein true = offen ∧ einschraenkungZulaessig ja false offen true = offen :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Beispiel: Hilfsbedürftig ist, wer weder aus eigenem noch von anderen genug bekommt. -/
example : hilfsbeduerftig nein nein = ja ∧ hilfsbeduerftig ja nein = nein ∧ hilfsbeduerftig nein ja = nein ∧
    hilfsbeduerftig offen nein = offen := ⟨by decide, by decide, by decide, by decide⟩

/-- Beispiel (§ 1 Abs 5): ohne Verurteilung keine Befugnis aus diesem Absatz. -/
example : einschraenkungNachVerurteilung false ja = nein ∧ einschraenkungNachVerurteilung true ja = ja ∧
    einschraenkungNachVerurteilung true offen = offen ∧ einschraenkungNachVerurteilung true nein = nein :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- Bei individueller Unterbringung gehört kein Taschengeld zur Grundversorgung, auch nicht für unbegleitete Minderjährige. -/
theorem taschengeld_nicht_bei_individueller_unterbringung (uma : Bool) :
    taschengeldUmfasst false uma true = nein := by
  cases uma <;> rfl

/-- Beispiel: organisierte Unterkunft ja; unbegleitete Minderjährige ja; sonst nein; widersprüchlich offen. -/
example : taschengeldUmfasst true false false = ja ∧ taschengeldUmfasst false true false = ja ∧
    taschengeldUmfasst false false false = nein ∧ taschengeldUmfasst true false true = offen :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- Beispiel (§ 3 Abs 5): ohne Einverständnis nie zulässig. -/
example : hilfstaetigkeitZulaessig false ja = nein ∧ hilfstaetigkeitZulaessig true ja = ja ∧
    hilfstaetigkeitZulaessig true offen = offen := ⟨by decide, by decide, by decide⟩

/-- Beispiel (Z 4): mit Aufenthaltsrecht greift Z 4 nicht, ohne ist die Wertung maßgebend. -/
example : schutzbeduerftig (.ohneAufenthalt false ja) ⟨2026, 12, 31⟩ = nein ∧
    schutzbeduerftig (.ohneAufenthalt true ja) ⟨2026, 12, 31⟩ = ja ∧
    schutzbeduerftig (.ohneAufenthalt true offen) ⟨2026, 12, 31⟩ = offen := ⟨by decide, by decide, by decide⟩


/-- Beispiel (§ 1 Abs 3 Z 5): Die Untergrenze 1. Mai 2004 und der Tag der Gewährung zählen mit; vor der Gewährung `nein`. -/
example : asylSchutzZ5 ⟨2004, 5, 1⟩ ⟨2004, 5, 1⟩ ja = ja ∧ asylSchutzZ5 ⟨2026, 10, 31⟩ ⟨2026, 10, 30⟩ ja = nein := by
  decide

/-- Beispiel (Fassung): bis 22. Oktober 2010 `offen`, ab 23. Oktober 2010 gerechnet. -/
example : schutzbeduerftig (.asylwerber ja false) ⟨2010, 10, 22⟩ = offen ∧
    schutzbeduerftig (.asylwerber ja false) ⟨2010, 10, 23⟩ = ja := by decide

/-- Beispiel (§ 2 Abs 1): Der Hauptwohnsitz in Wien erfüllt den Ortsbezug. -/
example : ortsbezug .hauptwohnsitzWien = ja := by decide

end AustrianLawLean.WrGrvG.Gesetz
