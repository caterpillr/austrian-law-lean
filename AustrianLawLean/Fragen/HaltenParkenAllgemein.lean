import AustrianLawLean.StVO.HaltenParkenAllaussagen

/-!
# Fragen: Wie nah darf ich an Kreuzung, Schutzweg und Haltestelle parken? (für jeden Abstand)

Beispielfragen (fünf) an `StVO.HaltenParkenAllaussagen` (Ergänzung zu `StVO.HaltenParken`, §§ 23, 24 StVO). Die Antworten gelten im Modell, nicht als Auskunft; Abstände
sind vom nächsten Fahrzeugteil gemessen. Wertungen (etwa ob eine Einfahrt äußerlich erkennbar ist) sind Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HaltenParkenAllgemein

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Ich habe mein Auto 4,80 m vor einer Kreuzung abgestellt; reicht es, wenn ich weiter wegrücke, und ab wie viel Metern wäre es kein Verbot mehr?
    **Antwort:** Ja: Ab genau 5 m (500 cm) trifft das Verbot des § 24 Abs 1 lit d nicht mehr zu; darunter gilt es für jeden Abstand (`StVO.HaltenParken.kreuzung_gdw`,
    `kreuzung_nein_gdw`). 4,80 m sind verboten (hier als Halten geprüft, wie jede Abstellung nach lit d), 5,00 m nicht. Andere Verbote (etwa ein Zeichen) bleiben ungeprüft. -/
theorem frage_kreuzung :
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1d (StVO.HaltenParken.kreuzungsBereich 480)) = .verboten .abs1d ∧
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1d (StVO.HaltenParken.kreuzungsBereich 500)) = .keinVerbotNachAbs1Und3 ∧
    StVO.HaltenParken.pruefe .halten (StVO.HaltenParken.lageNur .abs1d (StVO.HaltenParken.kreuzungsBereich 499)) = .verboten .abs1d := by
  decide

/-- **Frage:** Wie nah vor einem Schutzweg ohne Ampel darf ich stehen? Wie ist es bei genau 5 m?
    **Antwort:** Offen: Unter 5 m ist es verboten, über 5 m nicht (§ 24 Abs 1 lit c, für jeden Abstand: `StVO.HaltenParken.schutzweg_ohne_licht`); bei genau 5 m ordnet der
    Wortlaut den Randpunkt nicht zu, das Modul lässt es offen. Ist die Benützung des Schutzwegs durch Lichtzeichen geregelt, gilt der Bereich davor nicht, auf dem Schutzweg
    selbst aber immer (`schutzweg_mit_licht`, `schutzweg_auf`). -/
theorem frage_schutzweg :
    StVO.HaltenParken.schutzwegBereich (some 499) false = ja ∧ StVO.HaltenParken.schutzwegBereich (some 500) false = offen ∧
    StVO.HaltenParken.schutzwegBereich (some 501) false = nein ∧ StVO.HaltenParken.schutzwegBereich (some 100) true = nein ∧
    StVO.HaltenParken.schutzwegBereich (some 0) true = ja := by
  decide

/-- **Frage:** Ich parke in einer Straße mit Gegenverkehr; zwischen meinem Auto und der Gegenseite bleiben 4,60 m frei. Ist das zu wenig?
    **Antwort:** Ja, im Modell: Bei geradem Verlauf zählt jeder volle Streifen von 2,50 m (VwGH 93/02/0042); 4,60 m ergeben einen freibleibenden Fahrstreifen, nach
    § 24 Abs 3 lit d müssen zwei freibleiben, also genau ab 5,00 m Restbreite nicht mehr (`StVO.HaltenParken.gegenverkehr_gdw`, `gegenverkehr_nein_gdw`). In einer Kurve
    sagt das Modul nichts (`kurvig_offen`). -/
theorem frage_fahrstreifen :
    StVO.HaltenParken.zuWenigFahrstreifen .gegenverkehr (StVO.HaltenParken.freibleibendeFahrstreifen true 460) = ja ∧
    StVO.HaltenParken.zuWenigFahrstreifen .gegenverkehr (StVO.HaltenParken.freibleibendeFahrstreifen true 500) = nein ∧
    StVO.HaltenParken.zuWenigFahrstreifen .gegenverkehr (StVO.HaltenParken.freibleibendeFahrstreifen false 460) = offen := by
  decide

/-- **Frage:** Ich lade 20 Minuten lang Möbel aus. Gilt das noch als Halten (nicht als Parken)?
    **Antwort:** Ja: Ich halte, solange die Ladetätigkeit dauert, auch über zehn Minuten (§ 2 Abs 1 Z 27); ohne Ladetätigkeit wäre es ab mehr als 600 Sekunden Parken
    (`StVO.HaltenParken.art_halten_gdw`, `art_parken_gdw`), und das für jede Dauer. Vorausgesetzt ist, dass das Stehenbleiben nicht erzwungen war. -/
theorem frage_laden :
    StVO.HaltenParken.art nein 1200 true = .halten ∧ StVO.HaltenParken.art nein 1200 false = .parken ∧ StVO.HaltenParken.art nein 600 false = .halten ∧ StVO.HaltenParken.art nein 601 false = .parken := by
  decide

/-- **Frage:** Wie nah an einer Haltestellentafel darf ich während der Betriebszeit halten?
    **Antwort:** Offen bei genau 15 m: Unter 15 m ist es verboten, über 15 m nicht (§ 24 Abs 1 lit e, für jeden Abstand: `StVO.HaltenParken.haltestelle_betrieb`,
    `haltestelle_pruefe`); bei genau 15 m ordnet der Wortlaut „innerhalb von 15 m“ den Randpunkt nicht zu, das Modul lässt es offen (Lesart). Außerhalb der Betriebszeit
    gilt lit e nie (`haltestelle_ohne_betrieb`). -/
theorem frage_haltestelle :
    StVO.HaltenParken.haltestellenBereich 1499 true = ja ∧ StVO.HaltenParken.haltestellenBereich 1500 true = offen ∧
    StVO.HaltenParken.haltestellenBereich 1501 true = nein ∧ StVO.HaltenParken.haltestellenBereich 500 false = nein := by
  decide

end AustrianLawLean.Fragen.HaltenParkenAllgemein
