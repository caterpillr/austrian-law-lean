import AustrianLawLean.Grundlagen.Sammlungsrecht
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

## Stichtag

Jede Funktion bekommt den Tag des Sachverhalts (bei Fristen den Tag der Handlung) und antwortet vor dem 1. 1. 2014 nicht (`none`,
`KtnSG.Sammlung.geltungsbeginn`). §§ 4 und 6 gelten laut RIS in dieser Fassung seit 1. 1. 2014. Für §§ 1 bis 3 und 9 nennt das RIS den 1. 10. 1983;
das kann für den heutigen Wortlaut nicht stimmen (§ 2 lit d nennt das Internet, § 9 einen Eurobetrag), und die Änderungsgesetze sind
nicht gelesen. Darum antwortet das Modell für das ganze Gesetz erst ab dem Inkrafttreten der letzten Novelle (Annahme).

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf); VfGH 4. 10. 1967, G 5, 6/67,
ist mit diesen Abfragen kein Treffer und wird nur im Rechtssatz zu 1411/66 zitiert.

* **VfGH 1. 3. 1982, K II-4/79** (ECLI:AT:VFGH:1982:KII4.1979, VfSlg. 9337, zum Entwurf eines Kärntner Sammlungsgesetzes): Spendensammlungen für
  gemeinnützige und wohltätige Zwecke zu regeln, ist Landessache, soweit nicht besondere Kompetenzen des Bundes bestehen; das Verbot, sie mit
  einer erwerbswirtschaftlichen Tätigkeit zu verbinden, fiel als Bekämpfung des unlauteren Wettbewerbs in die Zuständigkeit des Bundes. Das
  erklärt § 1 Abs 2 des geltenden Gesetzes; der Entwurf ist nicht der geltende Text. Seit
  Art IV der Bundes-Verfassungsgesetz-Novelle 1988, BGBl. Nr. 685/1988, sind verwaltungsbehördliche Beschränkungen gewinnorientierter Tätigkeit in
  Verbindung mit solchen Sammlungen Landessache.
* **VwGH 13. 2. 1991, 90/01/0217** (ECLI:AT:VWGH:1991:1990010217.X01, zu § 2 Abs 4 NÖ Sammlungsgesetz 1974): Eine ‚Beitrittserklärung als Förderer‘, die
  sich nach ihrem Text in einer jährlichen Zahlung bis auf Widerruf erschöpft, während die Statuten keine Mitgliedschaft nur als Förderer
  kennen, zielt nicht auf einen Beitritt; die Werbung dafür war eine bewilligungspflichtige Sammlung. Der Wortlaut des § 1 Abs 4
  ist ähnlich; die Übertragung auf Kärnten ist eine **Analogie** (`foerderbeitritt_ohne_bewilligung_nein`).
* **VwGH 14. 12. 1995, 95/18/0786** (zu einem anderen Gesetz; Wortlaut in `Grundlagen/Fristende.lean`): Auf materiell-rechtliche Fristen des
  Verwaltungsrechts ist Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen anzuwenden; das Ende verschiebt sich auf den nächsten Werktag.

## Befunde

* `ktn_erwerb_nicht_geregelt`: Für Sammlungen mit erwerbswirtschaftlicher Tätigkeit oder mit Bundeszuständigkeit regelt das Gesetz
  nichts (§ 1 Abs 2). Das Ergebnis ist deshalb `offen`, nicht `ja`.
* Die Eigenschaft einer Vereinsaufforderung als Sammlung (§ 1 Abs 4) ist eine Wertung und kein Umkehrschluss aus Abs 3. Im Modell ein
  Eingabefeld mit Voreinstellung `offen` (`ktn_verein_offen_nicht_nein`).
* `ktn_ohne_bewilligung_nein`: Eine Sammlung im Sinne des Abs 3 ohne Ausnahme und ohne Bewilligung ist verboten (§ 1 Abs 1, § 9 Abs 1 lit a).
* `ktn_antrag_vier_wochen_grenze`: „spätestens vier Wochen vor“ Beginn, gezählt als 28 Tage (Lesart), zurückberechnet: fällt der
  28. Tag vor Beginn auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist zwischen ihm und dem letzten nicht
  freien Tag davor offen; bis zu diesem Tag ist es sicher rechtzeitig, nach dem 28. Tag nicht mehr (§ 33 Abs 2 AVG spiegelbildlich
  als Lesart, Issue #1312).
* `ktn_fehlender_zweck_versagen`: Die Bewilligung ist zu erteilen, wenn die Voraussetzungen des § 3 Abs 2 vorliegen; fehlt eine,
  ist sie nach § 3 Abs 5 zu versagen, sobald die Voraussetzung feststeht. Solange eine Wertung offen ist, bleibt der Ausgang offen.
* `ktn_rechnung_acht_wochen_grenze`: Die Rechnungslegung ist rechtzeitig bis zum 56. Tag nach Abschluss (Lesart: acht Wochen sind 56
  Tage). Endet die Frist an einem freien Tag, hängt es an der Fristart: § 33 Abs 2 AVG (verfahrensrechtlich, auch Karfreitag und 24.
  Dezember) oder Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen (materiellrechtlich, VwGH 95/18/0786). Wo die
  beiden Regeln verschiedene Ergebnisse geben, ist die Antwort offen.
* `ktn_vereinswerbung_als_sammlung_ohne_bewilligung_nein`: Steht fest, dass eine Vereinswerbung nur auf Zahlungen zielt, ist sie ohne
  Ausnahme und ohne Bewilligung verboten.

## Nicht modelliert

Ein Teil der folgenden Punkte (Ausnahmen im Einzelnen, Aufsicht, Strafen, Übergang) ist in `KtnSG.Pflichten` ergänzt; was dort
fehlt, steht in dessen Kopf.

* § 2 lit a bis m im Einzelnen (Bund, Land, Gemeinde, Schule, Kirche, Vereine, Teilnehmer, Betriebe, Hausbewohner, Festabzeichen,
  Parteien, Rotes Kreuz, Feuerwehr): als Tatsache `ausgenommen` zusammengefasst. Nach lit d sind Aufrufe im Internet und per
  elektronischer Post ausgenommen (auch mit Kontonummer: der Text unterscheidet nicht).
* § 3 Abs 3, 4, 6 und 7 (Auflagen, Festsetzungen im Bescheid, Begriffe gemeinnützig und wohltätig): nicht ausgerechnet.
* § 4 (Ausweise, Sammellisten, Kennzeichnung vor Beginn) und § 5 (Behörden, Verständigungen): nicht modelliert.
* § 6 Abs 2 und 3 (Einsicht, Aberkennung der Bewilligung), § 10 (überholt) und § 11 (Inkrafttreten): nicht modelliert.
* § 7 bis § 8 (Gemeinde, Bundespolizei) und § 9 Abs 1 lit b, c und e und Abs 2 bis 4 (Irreführung, Versuch, Verfall): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 3, 6, 9 K-SG | `ktn_erwerb_nicht_geregelt`, `ktn_antrag_vier_wochen_grenze`, `ktn_rechnung_acht_wochen_grenze`


namespace AustrianLawLean.KtnSG.Sammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Sammlungsrecht

/-- Geltungsbeginn: 1. 1. 2014, das späteste Inkrafttreten der gebrauchten Paragraphen (§ 6); Begründung im Kopf. -/
def geltungsbeginn : Datum := ⟨2014, 1, 1⟩

/-- Tatsachen über eine Sammlung nach dem K-SG. Pflichtfelder ohne Voreinstellung; die Eigenschaft als Sammlung nach § 1 Abs 4
    (Vereinsaufforderung) ist eine Wertung mit Voreinstellung `offen`. -/
structure Sammlung where
  /-- Aufforderung an eine Mehrzahl von Personen, unentgeltliche und freiwillige Sach- und Geldleistungen zu erbringen oder für
      gemeinnützige oder wohltätige Zwecke Gegenstände anzukaufen oder Waren zu bestellen (§ 1 Abs 3) -/
  aufforderung : Bool
  /-- Vereinsaufforderung als Sammlung (§ 1 Abs 4), Wertung -/
  vereinsAufforderung : Wertung := .offen
  /-- erwerbswirtschaftliche Tätigkeit oder Bundeszuständigkeit (§ 1 Abs 2) -/
  nichtVomGesetzGeregelt : Bool
  /-- Ausnahme nach § 2 mit ihren Bedingungen (Bund, Land, Gemeinde, Gemeindeverband, Schule im Schulgebäude, Kirche, Versand,
      elektronische Post, Plakat, Presse, Film, Rundfunk, Internet, Vereine, Teilnehmer, Betriebe, Hausbewohner, Festabzeichen,
      Parteien, Schwarzes Kreuz, Rotes Kreuz, Feuerwehr) -/
  ausgenommen : Bool
  /-- Sammlungsbewilligung liegt vor -/
  bewilligt : Bool

/-- Ist die Sammlung nach § 1 Abs 3 oder § 1 Abs 4 eine Sammlung dieses Gesetzes? Die Vereinsaufforderung ist eine Wertung. -/
def istSammlung (s : Sammlung) : Wertung :=
  if s.aufforderung then .ja else s.vereinsAufforderung

/-- Die Regel ohne Datum: `ja`, wenn dieses Gesetz nicht entgegensteht (ausgenommen oder bewilligt), `nein`, wenn eine Sammlung
    ohne Ausnahme und ohne Bewilligung vorliegt, `offen`, wenn das Gesetz nicht gilt (§ 1 Abs 2) oder die Eigenschaft als Sammlung
    offen ist. -/
def verbotRegel (s : Sammlung) : Wertung :=
  if s.nichtVomGesetzGeregelt then .offen
  else if s.ausgenommen then .ja
  else
    match istSammlung s with
    | .ja => if s.bewilligt then .ja else .nein
    | .nein => .ja
    | .offen => if s.bewilligt then .ja else .offen

/-- Verbotsfreiheit am Tag `tag`; vor dem Geltungsbeginn keine Antwort. -/
def verbotFrei (tag : Datum) (s : Sammlung) : Option Wertung := abGeltung geltungsbeginn tag (verbotRegel s)

/-- Befund `ktn_erwerb_nicht_geregelt`: Ohne Geltung des Gesetzes (§ 1 Abs 2) ist das Ergebnis `offen`, auch wenn alles andere
    erfüllt ist. -/
theorem ktn_erwerb_nicht_geregelt (s : Sammlung) (h : s.nichtVomGesetzGeregelt = true) : verbotRegel s = .offen := by
  simp [verbotRegel, h]

/-- Befund `ktn_ohne_bewilligung_nein`: Eine Sammlung nach § 1 Abs 3 ohne Ausnahme und ohne Bewilligung ist verboten. -/
theorem ktn_ohne_bewilligung_nein (s : Sammlung) (h1 : s.aufforderung = true)
    (h2 : s.nichtVomGesetzGeregelt = false) (h3 : s.ausgenommen = false) (h4 : s.bewilligt = false) :
    verbotRegel s = .nein := by
  simp [verbotRegel, istSammlung, h1, h2, h3, h4]

/-- Befund: Ausnahme nach § 2 steht dem Gesetz nicht entgegen. -/
theorem ktn_ausnahme_ja (s : Sammlung) (h1 : s.nichtVomGesetzGeregelt = false) (h2 : s.ausgenommen = true) :
    verbotRegel s = .ja := by
  simp [verbotRegel, h1, h2]

/-- Befund: Eine Vereinsaufforderung, deren Eigenschaft als Sammlung offen ist, ergibt ohne Bewilligung `offen`, nicht `nein`. -/
theorem ktn_verein_offen_nicht_nein (s : Sammlung) (h1 : s.aufforderung = false) (h2 : s.vereinsAufforderung = .offen)
    (h3 : s.nichtVomGesetzGeregelt = false) (h4 : s.ausgenommen = false) (h5 : s.bewilligt = false) :
    verbotRegel s = .offen := by
  simp [verbotRegel, istSammlung, h1, h2, h3, h4, h5]

/-- Befund `ktn_vereinswerbung_als_sammlung_ohne_bewilligung_nein`: Ist die Wertung des § 1 Abs 4 bejaht (die Aufforderung bezweckt
    nur eine finanzielle Zuwendung), ist die Werbung ohne Ausnahme und ohne Bewilligung verboten. So hat der VwGH 13. 2. 1991,
    90/01/0217 (ECLI:AT:VWGH:1991:1990010217.X01) zum niederösterreichischen Gesetz die Werbung von ‚Förderern‘ bewertet (Analogie;
    die Wertung selbst beweist das Modell nicht). -/
theorem ktn_vereinswerbung_als_sammlung_ohne_bewilligung_nein (s : Sammlung) (h1 : s.vereinsAufforderung = .ja)
    (h2 : s.nichtVomGesetzGeregelt = false) (h3 : s.ausgenommen = false) (h4 : s.bewilligt = false) :
    verbotRegel s = .nein := by
  simp [verbotRegel, istSammlung, h1, h2, h3, h4]

/-- Beispiel: Straßensammlung ohne Bewilligung. -/
def beispielOhne : Sammlung := ⟨true, .offen, false, false, false⟩

/-- Beispiel: Vereinsaufforderung mit Bewilligung. -/
def beispielVerein : Sammlung := ⟨false, .ja, false, false, true⟩

example : verbotFrei ⟨2014, 1, 1⟩ beispielOhne = some .nein ∧ verbotFrei ⟨2013, 12, 31⟩ beispielOhne = none ∧
    verbotRegel beispielVerein = .ja ∧ verbotRegel ⟨false, .offen, false, false, false⟩ = .offen ∧
    verbotRegel ⟨true, .offen, true, false, false⟩ = .offen ∧ verbotRegel ⟨true, .offen, false, true, false⟩ = .ja := by
  decide

/-! ## Antrag und Rechnungslegung (§ 3 Abs 1, § 6 Abs 1) -/

/-- § 3 Abs 1: Antrag „spätestens vier Wochen vor dem beabsichtigten Beginn“ eingebracht, in Tagen gezählt (Lesart: 28) und
    zurückberechnet. `eingang` ist der Tag der Einbringung. -/
def antragRechtzeitig (beginn eingang : Datum) : Option Wertung :=
  abGeltung geltungsbeginn eingang
    ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 28)).rechtzeitig eingang.toTag)

/-- Befund `ktn_antrag_vier_wochen_grenze`: Beginn Montag, 28. 6. 2027: 31. 5. rechtzeitig, 1. 6. nicht. Beginn Sonntag, 27. 6.:
    der 28. Tag davor ist Sonntag, 30. 5.: Freitag, 28. 5., sicher, Samstag und Sonntag offen, Montag zu spät. Ist der 28. Tag
    Karfreitag (26. 3.) oder der 24. Dezember, ist auch an ihm offen, ebenso am Samstag (Beginn 26. 6.: 28. 5. sicher, 29. 5.
    offen, 30. 5. zu spät). -/
theorem ktn_antrag_vier_wochen_grenze :
    antragRechtzeitig ⟨2027, 6, 28⟩ ⟨2027, 5, 31⟩ = some .ja ∧ antragRechtzeitig ⟨2027, 6, 28⟩ ⟨2027, 6, 1⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 6, 27⟩ ⟨2027, 5, 28⟩ = some .ja ∧
    antragRechtzeitig ⟨2027, 6, 27⟩ ⟨2027, 5, 29⟩ = some .offen ∧ antragRechtzeitig ⟨2027, 6, 27⟩ ⟨2027, 5, 30⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 6, 27⟩ ⟨2027, 5, 31⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 4, 23⟩ ⟨2027, 3, 25⟩ = some .ja ∧
    antragRechtzeitig ⟨2027, 4, 23⟩ ⟨2027, 3, 26⟩ = some .offen ∧ antragRechtzeitig ⟨2027, 4, 23⟩ ⟨2027, 3, 27⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 1, 21⟩ ⟨2026, 12, 23⟩ = some .ja ∧
    antragRechtzeitig ⟨2027, 1, 21⟩ ⟨2026, 12, 24⟩ = some .offen ∧ antragRechtzeitig ⟨2027, 1, 21⟩ ⟨2026, 12, 25⟩ = some .nein ∧
    antragRechtzeitig ⟨2027, 6, 26⟩ ⟨2027, 5, 28⟩ = some .ja ∧ antragRechtzeitig ⟨2027, 6, 26⟩ ⟨2027, 5, 29⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 6, 26⟩ ⟨2027, 5, 30⟩ = some .nein ∧
    antragRechtzeitig ⟨2014, 2, 1⟩ ⟨2013, 12, 31⟩ = none := by
  decide

/-- § 6 Abs 1: Rechnungslegung „spätestens acht Wochen nach Abschluss“ (56 Tage, Lesart). Offen ist, ob § 33 Abs 2 AVG oder Art 5
    EuFrÜb gilt: nur übereinstimmende Ergebnisse sind `ja` oder `nein`. `rechnung` ist der Tag der Rechnungslegung. -/
def rechnungRechtzeitig (abschluss rechnung : Datum) : Option Wertung :=
  abGeltung geltungsbeginn rechnung (rechtzeitigAvgOderArt5 (abschluss.plusTage 56) rechnung)

/-- Befund `ktn_rechnung_acht_wochen_grenze`: Abschluss 29. 10. 2026: der 56. Tag ist Donnerstag, 24. 12.: nach § 33 Abs 2 AVG
    reicht Montag, 28. 12., nach Art 5 nicht, also offen. Abschluss 29. 1. 2027: der 56. Tag ist Karfreitag, 26. 3.: bis dahin
    sicher, bis Dienstag, 30. 3. offen. Abschluss 1. 3. 2027: der 56. Tag ist Montag, 26. 4. -/
theorem ktn_rechnung_acht_wochen_grenze :
    rechnungRechtzeitig ⟨2026, 10, 29⟩ ⟨2026, 12, 24⟩ = some .ja ∧ rechnungRechtzeitig ⟨2026, 10, 29⟩ ⟨2026, 12, 28⟩ = some .offen ∧
    rechnungRechtzeitig ⟨2026, 10, 29⟩ ⟨2026, 12, 29⟩ = some .nein ∧
    rechnungRechtzeitig ⟨2027, 1, 29⟩ ⟨2027, 3, 26⟩ = some .ja ∧ rechnungRechtzeitig ⟨2027, 1, 29⟩ ⟨2027, 3, 30⟩ = some .offen ∧
    rechnungRechtzeitig ⟨2027, 1, 29⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    rechnungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some .ja ∧ rechnungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = some .nein := by
  decide

/-! ## Erteilung (§ 3 Abs 2) -/

/-- Die drei Voraussetzungen des § 3 Abs 2. Die Zweckbestimmung (lit a) ist eine Tatsache; Verlässlichkeit (lit b) und
    Angemessenheit der Entlohnung (lit c) sind Wertungen. -/
structure Erteilung where
  /-- lit a: Ergebnis ausschließlich für gemeinnützige oder wohltätige Zwecke, nicht für den Bewerber -/
  zweck : Bool
  /-- lit b: Verlässlichkeit des Bewerbers und ordnungsgemäße Verwendung (Wertung) -/
  verlaesslich : Wertung := .offen
  /-- lit c: ist eine Entlohnung vorgesehen? (Tatsache) -/
  entlohnungVorgesehen : Bool
  /-- lit c: die vorgesehene Entlohnung ist angemessen (Wertung) -/
  entlohnung : Wertung := .offen

/-- § 3 Abs 2 „ist zu erteilen, wenn“ und Abs 5 „ist zu versagen, wenn eine der Voraussetzungen nach Abs 2 nicht vorliegt“. -/
def Erteilung.regel (e : Erteilung) : Erteilungsausgang :=
  Erteilungsausgang.aus .zuErteilen
    (if !e.zweck then .nein else Wertung.und e.verlaesslich (if e.entlohnungVorgesehen then e.entlohnung else .ja))

/-- Der Erteilungsausgang am Tag `tag`. -/
def Erteilung.ergebnis (tag : Datum) (e : Erteilung) : Option Erteilungsausgang := abGeltung geltungsbeginn tag e.regel

/-- Befund `ktn_fehlender_zweck_versagen`: Fehlt die Zweckbestimmung, ist die Bewilligung zu versagen (§ 3 Abs 5). -/
theorem ktn_fehlender_zweck_versagen (e : Erteilung) (h : e.zweck = false) : e.regel = .zuVersagen := by
  simp [Erteilung.regel, h, Erteilungsausgang.aus]

/-- Befund: alle Voraussetzungen bejaht: zu erteilen; ohne vorgesehene Entlohnung zählt lit c nicht; eine verneinte Wertung
    führt zur Versagung, eine offene bleibt offen. -/
theorem ktn_alle_ja_erteilt : (Erteilung.mk true .ja true .ja).regel = .zuErteilen ∧
    (Erteilung.mk true .ja false .nein).regel = .zuErteilen ∧ (Erteilung.mk true .ja true .nein).regel = .zuVersagen ∧
    (Erteilung.mk true .offen false .offen).regel = .offen := by
  decide

example : (Erteilung.mk true .ja true .ja).ergebnis ⟨2014, 1, 1⟩ = some .zuErteilen ∧
    (Erteilung.mk true .ja true .ja).ergebnis ⟨2013, 12, 31⟩ = none := by
  decide

/-! ## Strafe (§ 9 Abs 1) -/

/-- § 9 Abs 1: Geldstrafe bis zu 800 Euro, in ganzen Cent. -/
def geldstrafeMaxCent (tag : Datum) : Option Nat := abGeltung geltungsbeginn tag 80000

example : geldstrafeMaxCent ⟨2014, 1, 1⟩ = some 80000 ∧ geldstrafeMaxCent ⟨2013, 12, 31⟩ = none := by decide

/-- Was keine Sammlung ist, braucht keine Bewilligung; mit Bewilligung schadet die offene Einordnung nicht. -/
theorem ktn_grenzfaelle_keine_sammlung_bewilligt :
    verbotRegel ⟨false, .nein, false, false, false⟩ = .ja ∧ verbotRegel ⟨false, .offen, false, false, true⟩ = .ja := by
  decide

end AustrianLawLean.KtnSG.Sammlung
