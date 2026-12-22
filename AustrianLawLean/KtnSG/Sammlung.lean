import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Sammlungsgesetz (K-SG): Bewilligung, Ausnahmen, Antragsfrist, Rechnungslegung und Strafen (§§ 1 bis 3, 6, 9 K-SG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Kärntner Sammlungsgesetz – K-SG, LGBl. Nr. 4/1984, zuletzt geändert durch LGBl. Nr. 85/2013 (Gesetzesnummer `10000095`).
Dokumentnummern je Bestimmung in Klammern: § 1 (`LKT12000884`), § 2 (`LKT12000885`), § 3 (`LKT12000886`), § 4 (`LKT40009551`),
§ 6 (`LKT40009552`), § 9 (`LKT12000892`).

Zitate (wörtlich, mit […] gekürzt):
* **§ 1 Abs 1** (`LKT12000884`): „Die Veranstaltung einer Sammlung bedarf - soweit keine Ausnahme nach § 2 vorliegt - einer
  Bewilligung (Sammlungsbewilligung).“
* **§ 1 Abs 2** (`LKT12000884`): „Dieses Gesetz gilt nicht für Sammlungen, die mit einer erwerbswirtschaftlichen Tätigkeit verbunden
  werden, sowie für sonstige Sammlungen, für die sich auf Grund eines speziellen Kompetenztatbestandes die Zuständigkeit des Bundes
  ergibt.“
* **§ 1 Abs 3** (`LKT12000884`): „Eine Sammlung im Sinne dieses Gesetzes ist jede an eine Mehrzahl von Personen gerichtete Aufforderung,
  unentgeltliche und freiwillige Sach- und Geldleistungen zu erbringen […].“
* **§ 1 Abs 4** (`LKT12000884`): „Eine Sammlung im Sinne dieses Gesetzes ist weiters die an eine Mehrzahl von Personen gerichtete
  Aufforderung, einem Verein beizutreten, wenn nach der Art und dem Umfang der Aufforderung oder den sonstigen Umständen anzunehmen ist,
  dass die Aufforderung nicht die Herbeiführung eines dauernden Verhältnisses zum Verein, sondern die Erlangung einer finanziellen
  Zuwendung oder einer sonstigen Leistung bezweckt.“
* **§ 2** (`LKT12000885`): „Einer Sammlungsbewilligung bedürfen nicht: a) Sammlungen, die vom Bund, vom Land, von einer Gemeinde oder von
  einem Gemeindeverband veranstaltet werden; […] d) Sammlungen, die durch Versenden von schriftlichen Aufforderungen - einschließlich
  elektronischer Post - oder durch Aufrufe auf Plakaten, in der Presse, über Film, Rundfunk oder Internet durchgeführt werden; […]“
* **§ 3 Abs 1** (`LKT12000886`): „Ansuchen um Erteilung einer Sammlungsbewilligung müssen spätestens vier Wochen vor dem beabsichtigten
  Beginn bei der zuständigen Behörde eingebracht werden.“
* **§ 3 Abs 2** (`LKT12000886`): „Eine Sammlungsbewilligung ist zu erteilen, wenn a) das Sammlungsergebnis - von einer allfälligen
  Entlohnung im Sinne der lit c abgesehen - ausschließlich für gemeinnützige (Abs 6) oder wohltätige (Abs 7), nicht in der Person des
  Bewilligungswerbers gelegene Zwecke bestimmt ist; b) die ordnungsgemäße Durchführung der Sammlung und die bestimmungsgemäße
  Verwendung des Sammlungsergebnisses insbesondere auch im Hinblick auf die Verläßlichkeit des Bewilligungswerbers gewährleistet ist;
  c) die Entlohnung […] einen in einem angemessenen Verhältnis zum voraussichtlichen Sammlungsergebnis stehenden Betrag nicht übersteigt.“
* **§ 6 Abs 1** (`LKT40009552`): „Spätestens acht Wochen nach Abschluss der Sammlung ist der zuständigen Verwaltungsbehörde über das
  Ergebnis und die Verwendung des Erträgnisses der Sammlung Rechnung zu legen.“
* **§ 9 Abs 1** (`LKT12000892`): „Wer a) eine Sammlung ohne die erforderliche Sammlungsbewilligung veranstaltet, […] d) entgegen der
  Regelung des § 6 Abs 1 nicht Rechnung legt, […] begeht eine Verwaltungsübertretung und ist hiefür von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 800 Euro zu bestrafen.“

## Rechtsprechung

Im RIS ist zu „Kärntner Sammlungsgesetz“ kein Treffer in Rechtssätzen oder Entscheidungstexten der Gerichte Vwgh, Lvwg und Vfgh
verzeichnet (Abfrage am 22. Dezember 2026).

## Befunde

* `erwerb_nicht_geregelt`: Für Sammlungen mit erwerbswirtschaftlicher Tätigkeit oder mit Bundeszuständigkeit regelt das Gesetz
  nichts (§ 1 Abs 2). Das Ergebnis ist deshalb `offen`, nicht `ja`.
* Die Eigenschaft einer Vereinsaufforderung als Sammlung (§ 1 Abs 4) ist eine Wertung und kein Umkehrschluss aus Abs 3. Im Modell ein
  Eingabefeld mit Voreinstellung `offen` (`verein_offen_nicht_nein`).
* `ohne_bewilligung_nein`: Eine Sammlung im Sinne des Abs 3 ohne Ausnahme und ohne Bewilligung ist verboten (§ 1 Abs 1, § 9 Abs 1 lit a).
* `antrag_vier_wochen_grenze`: Der Antrag ist rechtzeitig, wenn er mindestens 28 Tage vor Beginn eingebracht wird (Lesart „vier Wochen“
  als 28 Tage; Verschiebung nach Grundlagen/Fristende nicht gerechnet).
* `fehlender_zweck_nein`: Die Bewilligung ist zu erteilen, wenn die Voraussetzungen des § 3 Abs 2 vorliegen (ja); fehlt eine, ist sie
  nach § 3 Abs 5 zu versagen (nein), sobald die Voraussetzung feststeht. Solange eine Wertung offen ist, bleibt das Ergebnis offen.
* `rechnung_acht_wochen_grenze`: Die Rechnungslegung ist rechtzeitig bis zum 56. Tag nach Abschluss (Lesart, wie oben).

## Nicht modelliert

* § 1 Abs 3 zweiter Fall (Ankauf von Gegenständen oder Bestellung von Waren für gemeinnützige Zwecke): nicht modelliert.
* § 2 lit b, c, e bis m (Schule, Kirche, Vereine, Betriebe, Parteien, Festabzeichen, Feuerwehr, Rotes Kreuz) im Einzelnen: als Tatsache
  „ausgenommen“ zusammengefasst.
* § 3 Abs 3 bis 7 (Auflagen, Festsetzungen im Bescheid, Begriffe gemeinnützig und wohltätig, Abs 6 und 7): nicht ausgerechnet.
* § 4 (Ausweise, Sammellisten, Kennzeichnung vor Beginn) und § 5 (Behörden, Verständigungen): nicht modelliert.
* § 6 Abs 2 und 3 (Einsicht, Aberkennung der Bewilligung): nicht modelliert.
* § 7 bis § 8 (Gemeinde, Bundespolizei) und § 9 Abs 2 bis 4 (Irreführung, Versuch, Verfall): nicht modelliert.
* Die Fristen des § 3 Abs 1 und § 6 Abs 1 sind als Zählweise in Tagen gesetzt, nicht nach dem Fristende des Verfahrensrechts gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 3, 6, 9 K-SG | `erwerb_nicht_geregelt`, `antrag_vier_wochen_grenze`, `rechnung_acht_wochen_grenze`


namespace AustrianLawLean.KtnSG.Sammlung

open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen über eine Sammlung nach dem K-SG. Pflichtfelder ohne Voreinstellung; die Eigenschaft als Sammlung nach § 1 Abs 4
    (Vereinsaufforderung) ist eine Wertung mit Voreinstellung `offen`. -/
structure Sammlung where
  /-- Aufforderung an eine Mehrzahl von Personen zu Sach- und Geldleistungen (§ 1 Abs 3) -/
  aufforderung : Bool
  /-- Vereinsaufforderung als Sammlung (§ 1 Abs 4), Wertung -/
  vereinsAufforderung : Wertung := .offen
  /-- erwerbswirtschaftliche Tätigkeit oder Bundeszuständigkeit (§ 1 Abs 2) -/
  nichtVomGesetzGeregelt : Bool
  /-- Ausnahme nach § 2 (Bund, Land, Schule, Kirche, Versand und Presse, Vereine, Teilnehmer, Betriebe, Hausbewohner, Festabzeichen,
      Parteien, Schwarzes Kreuz, Rotes Kreuz, Feuerwehr) -/
  ausgenommen : Bool
  /-- Sammlungsbewilligung liegt vor -/
  bewilligt : Bool

/-- Ist die Sammlung nach § 1 Abs 3 oder § 1 Abs 4 eine Sammlung dieses Gesetzes? Die Vereinsaufforderung ist eine Wertung. -/
def istSammlung (s : Sammlung) : Wertung :=
  if s.aufforderung then .ja else s.vereinsAufforderung

/-- Verbotsfreiheit nach § 1 Abs 1 und § 2: `ja`, wenn dieses Gesetz nicht entgegensteht (ausgenommen oder bewilligt), `nein`, wenn
    eine Sammlung ohne Ausnahme und ohne Bewilligung vorliegt, `offen`, wenn das Gesetz nicht gilt (§ 1 Abs 2) oder die Eigenschaft
    als Sammlung offen ist. -/
def verbotFrei (s : Sammlung) : Wertung :=
  if s.nichtVomGesetzGeregelt then .offen
  else if s.ausgenommen then .ja
  else
    match istSammlung s with
    | .ja => if s.bewilligt then .ja else .nein
    | .nein => .ja
    | .offen => if s.bewilligt then .ja else .offen

/-- Befund `erwerb_nicht_geregelt`: Ohne Geltung des Gesetzes (§ 1 Abs 2) ist das Ergebnis `offen`, auch wenn alles andere erfüllt ist. -/
theorem erwerb_nicht_geregelt (s : Sammlung) (h : s.nichtVomGesetzGeregelt = true) : verbotFrei s = .offen := by
  simp [verbotFrei, h]

/-- Befund `ohne_bewilligung_nein`: Eine Sammlung nach § 1 Abs 3 ohne Ausnahme und ohne Bewilligung ist verboten. -/
theorem ohne_bewilligung_nein (s : Sammlung) (h1 : s.aufforderung = true)
    (h2 : s.nichtVomGesetzGeregelt = false) (h3 : s.ausgenommen = false) (h4 : s.bewilligt = false) :
    verbotFrei s = .nein := by
  simp [verbotFrei, istSammlung, h1, h2, h3, h4]

/-- Befund: Ausnahme nach § 2 steht dem Gesetz nicht entgegen. -/
theorem ausnahme_ja (s : Sammlung) (h1 : s.nichtVomGesetzGeregelt = false) (h2 : s.ausgenommen = true) :
    verbotFrei s = .ja := by
  simp [verbotFrei, h1, h2]

/-- Befund: Eine Vereinsaufforderung, deren Eigenschaft als Sammlung offen ist, ergibt ohne Bewilligung `offen`, nicht `nein`. -/
theorem verein_offen_nicht_nein (s : Sammlung) (h1 : s.aufforderung = false) (h2 : s.vereinsAufforderung = .offen)
    (h3 : s.nichtVomGesetzGeregelt = false) (h4 : s.ausgenommen = false) (h5 : s.bewilligt = false) :
    verbotFrei s = .offen := by
  simp [verbotFrei, istSammlung, h1, h2, h3, h4, h5]

/-- Beispiel: Straßensammlung ohne Bewilligung. -/
def beispielOhne : Sammlung := ⟨true, .offen, false, false, false⟩

/-- Beispiel: Vereinsaufforderung mit Bewilligung. -/
def beispielVerein : Sammlung := ⟨false, .ja, false, false, true⟩

example : verbotFrei beispielOhne = .nein ∧ verbotFrei beispielVerein = .ja := by decide

example : verbotFrei ⟨false, .offen, false, false, false⟩ = .offen := by decide

/-! ## Antrag und Rechnungslegung (§ 3 Abs 1, § 6 Abs 1) -/

/-- § 3 Abs 1: Antrag „spätestens vier Wochen vor dem beabsichtigten Beginn“, in Tagen gezählt (Lesart: 28 Tage). -/
def antragRechtzeitig (tageVorBeginn : Nat) : Bool := 28 ≤ tageVorBeginn

/-- Befund `antrag_vier_wochen_grenze`: der letzte Tag, der noch passt, ist der 28. vor Beginn; 27 nicht mehr. -/
theorem antrag_vier_wochen_grenze : antragRechtzeitig 27 = false ∧ antragRechtzeitig 28 = true := by decide

/-- § 6 Abs 1: Rechnungslegung spätestens acht Wochen nach Abschluss, in Tagen gezählt (Lesart: 56 Tage). -/
def rechnungRechtzeitig (tageNachAbschluss : Nat) : Bool := tageNachAbschluss ≤ 56

/-- Befund `rechnung_acht_wochen_grenze`: der 56. Tag passt noch, der 57. nicht mehr (Lesart). -/
theorem rechnung_acht_wochen_grenze : rechnungRechtzeitig 56 = true ∧ rechnungRechtzeitig 57 = false := by decide

/-! ## Erteilung (§ 3 Abs 2) -/

/-- Die drei Voraussetzungen des § 3 Abs 2. Die Zweckbestimmung (lit a) ist eine Tatsache; Verlässlichkeit (lit b) und
    Angemessenheit der Entlohnung (lit c) sind Wertungen. -/
structure Erteilung where
  /-- lit a: Ergebnis ausschließlich für gemeinnützige oder wohltätige Zwecke, nicht für den Bewerber -/
  zweck : Bool
  /-- lit b: Verlässlichkeit des Bewerbers und ordnungsgemäße Verwendung (Wertung) -/
  verlaesslich : Wertung := .offen
  /-- lit c: Entlohnung in angemessenem Verhältnis (Wertung) -/
  entlohnung : Wertung := .offen

/-- § 3 Abs 2 „ist zu erteilen, wenn“ und Abs 5 „ist zu versagen, wenn eine der Voraussetzungen nach Abs 2 nicht vorliegt“:
    `ja` nur, wenn alle Voraussetzungen bejaht sind; `nein`, wenn eine feststeht (verneint); sonst `offen`. -/
def Erteilung.ergebnis (e : Erteilung) : Wertung :=
  if e.zweck = false ∨ e.verlaesslich = .nein ∨ e.entlohnung = .nein then .nein
  else if e.verlaesslich = .ja ∧ e.entlohnung = .ja then .ja
  else .offen

/-- Befund `fehlender_zweck_nein`: Fehlt die Zweckbestimmung, ist die Bewilligung zu versagen (§ 3 Abs 5), also `nein`. -/
theorem fehlender_zweck_nein : (Erteilung.mk false .ja .ja).ergebnis = .nein := by decide

/-- Befund: alle Voraussetzungen bejaht ergeben `ja`. -/
theorem alle_ja_erteilt : (Erteilung.mk true .ja .ja).ergebnis = .ja := by decide

/-! ## Strafe (§ 9 Abs 1) -/

/-- § 9 Abs 1: Geldstrafe bis zu 800 Euro, in ganzen Cent (Stand RIS 22. Dezember 2026). -/
def geldstrafeMaxCent : Nat := 80000

theorem geldstrafe_cent : geldstrafeMaxCent = 80000 := rfl

end AustrianLawLean.KtnSG.Sammlung
