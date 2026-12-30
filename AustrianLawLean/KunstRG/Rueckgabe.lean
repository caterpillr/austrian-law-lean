import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kunstrückgabegesetz: Rückgabefähigkeit (§ 1 Abs 1), Beirat (§ 3 Abs 7), Denkmalschutz-Befreiung (§ 4 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`NOR40111545`), § 2 (`NOR40111546`), § 3 (`NOR40111547`), § 4 (`NOR40111548`), Gesetzesnummer `10010094`; RIS, geltende Fassung am
30. Dezember 2026. Diese Paragraphen gelten in dieser Fassung seit 24. November 2009; die Vorfassung (bis 23. November 2009)
ist nicht gelesen. Darum antworten die Funktionen mit dem Stichtag (Tag der Übereignung bzw. des Beschlusses) vor dem 24. November 2009 mit
`offen` (`fassungStichtag`). Das Gesetz selbst gilt seit 5. Dezember 1998 (RIS, Fassungsübersicht; sein § 7 nennt nur den Tag
der Novelle 2023). Nicht gelesen sind die Materialien (ErläutRV) und die Gesetzesfassung von 1998.

**Was gerechnet wird.** (a) Ob ein Gegenstand unter eine Ziffer des § 1 Abs 1 fällt; das ist eine Befugnis der
Bundesministerin oder des Bundesministers, kein Anspruch (§ 2 Abs 2 Satz 2). (b) Ob ein Beschluss des Beirats
(§ 3 Abs 7) zustande kommt. (c) Ob die Befreiung vom Denkmalschutzgesetz nach § 4 Abs 1 (25 Jahre ab Übereignung) noch gilt.

**Was nicht gerechnet wird.** Die Rückerstattung einer Gegenleistung und ihre Valorisierung nach den Verbraucherpreisindizes
(§ 1 Abs 2 Sätze 1 und 2): der Index und die Summe liegen nicht im Gesetz. Die Befreiung nach § 4 Abs 2 (Übereignung durch
eine Gebietskörperschaft mit Anzeige an das Bundesdenkmalamt und sechswöchiger Frist): der Rahmen dieser Frist ist im Gesetz
nicht geregelt (Verschiebung, Beginn bei Einlangen) und wird nicht geraten. Der Vorschlag an den Nationalfonds nach § 2 Abs 1
Z 2 und die Auskunft an den Nationalrat (§ 2 Abs 3) sind Befugnisse ohne Rechenregel.

**Zählweise (Annahmen).** (1) Die Frist von „25 Jahren nach Übereignung“ (§ 4 Abs 1) beginnt mit dem Tag der Übereignung und
endet am Jahrestag (`Datum.plusJahre`). Am Jahrestag selbst steht `offen`: der Text sagt nicht, ob der Jahrestag noch zur
Frist zählt (Lesart; nach § 902 Abs 2 ABGB, falls er hier gilt, wäre er noch eingeschlossen). Ein Tag danach ist `nein`, ein Tag davor `ja`. (2) Das Datum „zwischen dem 30. Jänner 1933 und dem
8. Mai 1945“ (§ 1 Abs 1 Z 2a) schließt die Endtage nicht ein: an den Endtagen steht `offen`, weil der Text „zwischen“ nicht
festlegt, ob sie mitzählen. (3) Beim Beirat zählen anwesende Mitglieder; ob Ersatzmitglieder ein Mitglied vertreten und so
mitzählen, sagt der Text nicht (Lesart: die Zahl der anwesenden Mitglieder ist eine Eingabe). Eine Stimme zählt nur, wenn
sie abgegeben ist (Enthaltung ist keine abgegebene Stimme, Lesart; die Finanzprokuratur mit beratender Stimme stimmt nicht mit, Lesart). „Mehrheit“ heißt mehr Ja- als Nein-Stimmen.

## Rechtsprechung

Abgefragt im RIS am 30. Dezember 2026 über die Norm „KunstRückgabeG“ beim VwGH: zwei Rechtssätze. Die ordentliche Gerichtsbarkeit ist
nicht abgefragt; die Titelsuche „Kunstrückgabegesetz“ (VwGH, LVwG, VfGH) hatte nichts ergeben.

* VwGH 20. 5. 2015, Ra 2015/10/0044 (ECLI:AT:VWGH:2015:RA2015100044.L01): »Es handelt sich schon nach dem klaren Wortlaut des § 2 Abs. 2 KunstrückgabeG 1998 idF BGBl. I Nr. 117/2009, beim Verfahren nach diesem Gesetz nicht um ein hoheitliches behördliches Handeln, sondern um ein Handeln im Rahmen der Privatwirtschaftsverwaltung«
* Derselbe Rechtssatz (ECLI:AT:VWGH:2015:RA2015100044.L01): »In einem solchen Verfahren kommt der Person, an die die unentgeltliche Übereignung allenfalls erfolgen könnte, keine Parteistellung und daher auch kein Recht auf Akteneinsicht zu.«
* VwGH 29. 3. 2017, Ra 2017/10/0021 (ECLI:AT:VWGH:2017:RA2017100021.L01): »Bei einem Verfahren nach dem KunstrückgabeG 1998 handelt es sich nicht um ein hoheitliches behördliches Handeln, sondern um ein Handeln im Rahmen der Privatwirtschaftsverwaltung«

Zu § 1 Abs 1 Z 2a oder zur Zählweise der Frist in § 4 Abs 1 ist darunter nichts; die Zählweise ist eine Annahme und keine Auslegung.

## Spannungen

Keine. Der Text lässt zwei Lesarten offen (Zählweise der 25 Jahre; Endtage von Z 2a), sie stehen als `offen` und sind keine
Spannung im Sinne des Abschnitts, weil kein Rechtssatz sie entscheidet.

## Geltungsbeginn

Die Fassung gilt ab dem 24. November 2009 (`fassungStichtag`). Davor antworten die Funktionen mit `offen`. Das Gesetz selbst gilt
seit dem 5. Dezember 1998 (RIS, Fassungsübersicht); die Vorfassung der Paragraphen ist nicht gelesen. Ob die heutige
Fassung des § 4 Abs 1 auch Übereignungen vor dem 24. November 2009 erfasst, ist nicht geklärt; `befreiungFrist` antwortet für sie
`offen`.

## Befunde

* **Ohne Bundeseigentum keine Rückgabe.** Die Voraussetzung „sich noch im Eigentum des Bundes befinden“ gilt in jeder Ziffer
  des § 1 Abs 1 und steht vor allen Ziffern (`rueckgabefaehig`, `rueckgabefaehig_nein_ohne_bundeseigentum`).
* **Die Befreiung endet mit dem Jahrestag, nicht mit einem Verfahren.** Nach dem Jahrestag gilt die Befreiung nicht
  mehr (`nein`), am Jahrestag selbst ist sie offen (`befreiungFrist`). Die Übereignung nach § 4 Abs 2 (Anzeige an das
  Bundesdenkmalamt, sechs Wochen) ist nicht gerechnet.
* **Ein Beschluss des Beirats braucht Anwesenheit und Mehrheit.** Ist weniger als die Hälfte der Mitglieder anwesend, kommt kein Beschluss zustande
  (`beschlossen`); das ist ein `nein` im Sinne von „kein Beschluss“, nicht „gegen die Rückgabe“.

## Annahmen

* Die Tatsachen (Bundeseigentum, Kulturgut aus Bundesbesitz, Verfahren, Ausland, Herrenlosigkeit, Übergangsdatum) sind Eingaben.
  Die Wertungen (`Wertung`) sagen nichts über den Ausgang eines Verfahrens; `offen` ist das Ergebnis, wenn der Wert fehlt.
* Die Ziffern 1, 2, 2a und 3 sind je eigene Merkmale; jedes wird einzeln eingegeben und nicht als Sammelwertung.

## Nicht modelliert

* § 1 Abs 1 Z 1 bis 3: Die Feststellung der Merkmale (Rückstellungsverfahren, StGBl. Nr. 90/1918, BGBl. Nr. 106/1946) ist
  Tatsachenarbeit der Kommission; das Modell nimmt sie als Eingabe.
* § 1 Abs 2: Gegenleistung, Wert im Zeitpunkt der Rückgabe, Valorisierung nach VPI (Indizes nicht im Text).
* § 2: Zuständigkeit der Ministerien, Übereignung an die Ursprungseigentümer oder den Nationalfonds (Befugnis, kein Anspruch).
* § 3 Abs 1 bis 6 und 8: Bestellung, Abberufung, Geschäftsordnung, Sachverständige.
* § 4 Abs 2: Übereignung durch Gebietskörperschaften und Frist von sechs Wochen (Rahmen ungeklärt, siehe oben).
* § 4a, § 4b: Kommission für Provenienzforschung und Datenverarbeitung.
* § 5: Abgabenbefreiung der unmittelbar veranlassten Zuwendungen.
* § 6: Vollziehung. § 7: Inkrafttreten der Novelle 2023.

* @nicht-modelliert 10010094/p1/abs2: Gegenleistung und Valorisierung nach dem Verbraucherpreisindex (Werte außerhalb des Gesetzes).
* @nicht-modelliert 10010094/p2/abs1: Zuständige Ministerien und Befugnis zur Übereignung; die Zuordnung der Rechtsnachfolger ist Tatsachenarbeit.
* @nicht-modelliert 10010094/p2/abs2/satz1: Anhörung des Beirats vor der Übereignung: Verfahrensschritt ohne eigene Frist.
* @nicht-modelliert 10010094/p2/abs2/satz2: Ausschluss eines Anspruchs; keine Funktion gibt je einen Anspruch aus.
* @nicht-modelliert 10010094/p2/abs3: Bericht an den Nationalrat.
* @nicht-modelliert 10010094/p3/abs1: Einrichtung des Beirats.
* @nicht-modelliert 10010094/p3/abs2: Zusammensetzung; die Mitgliederzahl ist Eingabe von `beschlossen`.
* @nicht-modelliert 10010094/p3/abs3: Bestellung von Ersatzmitgliedern.
* @nicht-modelliert 10010094/p3/abs4: Berichtsgrundlage und Sachverständige.
* @nicht-modelliert 10010094/p3/abs5: Bestellung auf drei Jahre und Abberufung (Befugnis).
* @nicht-modelliert 10010094/p3/abs6: Einberufung.
* @nicht-modelliert 10010094/p3/abs8: Geschäftsordnung.
* @nicht-modelliert 10010094/p4/abs2: Übereignung durch Gebietskörperschaften mit sechswöchiger Frist, deren Rahmen das Gesetz nicht regelt.

-/

-- Modultabelle: §§ 1, 3 Abs 7, 4 Abs 1 Kunstrückgabegesetz (Rückgabefähigkeit, Beschluss des Beirats, Befreiung vom Denkmalschutz) | `beispiel_befreiung_jahrestag`, `befreiung_nach_jahrestag`

namespace AustrianLawLean.KunstRG.Rueckgabe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung gilt ab dem 24. November 2009 (`NOR40111545`, `NOR40111547`, `NOR40111548`). Davor `offen`. -/
def fassungStichtag : Datum := ⟨2009, 11, 24⟩

/-- Ein Datum vor dem Stichtag der Fassung: die Vorfassung ist nicht gelesen. -/
def vorStichtag (d : Datum) : Bool := Datum.lt d fassungStichtag

/-- @key 10010094/p1/abs1/z1

§ 1 Abs 1 Z 1: Gegenstand von Rückstellungen (oder nach damaligen Bestimmungen zu restituieren), der nach dem 8. Mai 1945 im
engen Zusammenhang mit einem Verfahren nach dem StGBl. Nr. 90/1918 in das Eigentum des Bundes übergegangen ist. Die Eingaben:
`uebergang` (Tag des Übergangs), `rueckstellung` und `verfahren` (Tatsachen, je Merkmal). Der Übergang muss „nach dem 8. Mai 1945“
liegen; am 8. Mai 1945 selbst und davor ist die Ziffer ausgeschlossen (`nein`).
Stelle: § 1 Abs 1 Z 1. -/
def ziffer1 (uebergang : Datum) (rueckstellung verfahren : Wertung) : Wertung :=
  if Datum.lt ⟨1945, 5, 8⟩ uebergang then Wertung.und rueckstellung verfahren else .nein

/-- @key 10010094/p1/abs1/z2

§ 1 Abs 1 Z 2: zwar rechtmäßig in das Eigentum des Bundes übergegangen, aber zuvor Gegenstand eines Rechtsgeschäftes oder einer
Rechtshandlung nach § 1 des BGBl. Nr. 106/1946 (Nichtigerklärung der Rechtsgeschäfte während der deutschen Besetzung). Eingaben:
`rechtmaessig` und `nichtig` (je Merkmal).
Stelle: § 1 Abs 1 Z 2. -/
def ziffer2 (rechtmaessig nichtig : Wertung) : Wertung := Wertung.und rechtmaessig nichtig

/-- @key 10010094/p1/abs1/z2a

§ 1 Abs 1 Z 2a: zwar rechtmäßig in das Eigentum des Bundes übergegangen, aber zwischen dem 30. Jänner 1933 und dem 8. Mai 1945
in einem Herrschaftsgebiet des Deutschen Reiches außerhalb der heutigen Republik Österreich Gegenstand eines Rechtsgeschäftes oder
einer Rechtshandlung, die den Nichtigkeiten nach BGBl. Nr. 106/1946 vergleichbar sind. Der Tag des Geschäfts (`geschaeft`) muss im
Zeitraum liegen; die Endtage sind `offen` (Zählweise, siehe Kopf). Außerhalb des Zeitraums ist die Ziffer ausgeschlossen (`nein`); ein sicheres `nein` eines Merkmals bleibt auch an den Endtagen `nein`.
Stelle: § 1 Abs 1 Z 2a. -/
def ziffer2a (geschaeft : Datum) (rechtmaessig ausserhalb vergleichbar : Wertung) : Wertung :=
  let merkmale := Wertung.und rechtmaessig (Wertung.und ausserhalb vergleichbar)
  if Datum.lt geschaeft ⟨1933, 1, 30⟩ || Datum.lt ⟨1945, 5, 8⟩ geschaeft then .nein
  else if decide (geschaeft = ⟨1933, 1, 30⟩) || decide (geschaeft = ⟨1945, 5, 8⟩) then
    (if merkmale = .nein then .nein else .offen)
  else merkmale

/-- @key 10010094/p1/abs1/z3

§ 1 Abs 1 Z 3: nach Abschluss von Rückstellungsverfahren nicht an die ursprünglichen Eigentümer oder deren Rechtsnachfolger
von Todes wegen zurückgegeben, als herrenloses Gut unentgeltlich in das Eigentum des Bundes übergegangen. Eingaben je Merkmal:
`abgeschlossen`, `nichtZurueckgegeben`, `herrenlosUnentgeltlich`.
Stelle: § 1 Abs 1 Z 3. -/
def ziffer3 (abgeschlossen nichtZurueckgegeben herrenlosUnentgeltlich : Wertung) : Wertung :=
  Wertung.und abgeschlossen (Wertung.und nichtZurueckgegeben herrenlosUnentgeltlich)

/-- @key 10010094/p1/abs1/satz1

§ 1 Abs 1 (Gesamtbild): Der Gegenstand fällt unter eine Ziffer, wenn er sich noch im Eigentum des Bundes befindet
(`imBundeseigentum`), es bewegliches Kulturgut aus Bundesmuseen, Sammlungen oder dem sonstigen unmittelbaren Bundeseigentum ist
(`kulturgutAusBundesbesitz`, Tatsache) und eine der vier Ziffern zutrifft. `ja`: fällt darunter; damit ist die Befugnis nach § 1 Abs 1 eröffnet,
nicht ein Anspruch (§ 2 Abs 2 Satz 2). `nein`: keine Ziffer, oder kein Bundeseigentum. Vor dem Stichtag `offen`.
Stelle: § 1 Abs 1. -/
def rueckgabefaehig (stichtag : Datum) (kulturgutAusBundesbesitz imBundeseigentum z1 z2 z2a z3 : Wertung) : Wertung :=
  if vorStichtag stichtag then .offen
  else Wertung.und (Wertung.und kulturgutAusBundesbesitz imBundeseigentum)
    (Wertung.oder (Wertung.oder z1 z2) (Wertung.oder z2a z3))

/-- @key 10010094/p4/abs1

§ 4 Abs 1: Die Bestimmungen des Denkmalschutzgesetzes über die freiwillige Veräußerung und die Verbringung ins Ausland finden
auf Gegenstände, die nach diesem Bundesgesetz übereignet werden, „auf die Dauer von 25 Jahren nach Übereignung“ keine Anwendung.
`uebereignung` ist der Tag der Übereignung, `tag` der Tag der Handlung. Vor der Übereignung `offen` (die Eingabe passt nicht zur
Frage), am Tag des Jahrestags `offen` (Zählweise), davor `ja`, danach `nein`. Übereignungen nach Abs 2 sind nicht gerechnet (siehe Kopf).
Stelle: § 4 Abs 1. -/
def befreiungFrist (uebereignung tag : Datum) : Wertung :=
  if vorStichtag uebereignung || Datum.lt tag uebereignung then .offen
  else if Datum.lt tag (uebereignung.plusJahre 25) then .ja
  else if Datum.lt (uebereignung.plusJahre 25) tag then .nein
  else .offen

/-- § 4 Abs 1 mit der Tatsache `erfasst` (Übereignung nach § 1 und § 2 dieses Bundesgesetzes). Nach dem Jahrestag (`nein` der
Frist) gilt die Befreiung nicht, gleich ob nach Abs 1 oder Abs 2 übereignet wurde, denn Abs 2 verweist auf dieselben Ausnahmen.
Innerhalb der Frist: `ja` nur bei `erfasst = ja`; sonst `offen`, weil eine Übereignung nach Abs 2 (Landesgesetz, Organbeschluss,
Anzeige an das Bundesdenkmalamt, Abs 2) nicht gerechnet ist und die Befreiung dann greifen kann. Stelle: § 4 Abs 1 und 2. -/
def befreiung (erfasst : Wertung) (uebereignung tag : Datum) : Wertung :=
  match befreiungFrist uebereignung tag with
  | .nein => .nein
  | .ja => if erfasst = .ja then .ja else .offen
  | .offen => .offen

/-- § 3 Abs 7 Satz 1: Zu einem Beschluss ist die Anwesenheit von mindestens der Hälfte der Mitglieder nötig. Das ist die Zahl
`mitglieder` (Eingabe) gegenüber `anwesend`: `2 · anwesend ≥ mitglieder`. Stelle: § 3 Abs 7 Satz 1. -/
def beschlussfaehig (mitglieder anwesend : Nat) : Bool := mitglieder ≤ 2 * anwesend

/-- @key 10010094/p3/abs7

§ 3 Abs 7: Beschluss des Beirats bei Beschlussfähigkeit und der Mehrheit der abgegebenen Stimmen (`ja` und `nein`, Lesart:
Enthaltungen sind keine abgegebenen Stimmen). `ja`: der Beschluss kommt zustande. `nein`: er kommt nicht zustande (fehlende
Beschlussfähigkeit oder keine Mehrheit); das ist kein Votum gegen die Rückgabe. `offen`: unmögliche Eingaben (kein Mitglied,
mehr Anwesende als Mitglieder, mehr Stimmen als Anwesende) oder Datum vor dem Stichtag.
Die Finanzprokuratur mit beratender Stimme (§ 3 Abs 2 Z 2) zählt als Mitglied, aber nicht als abgegebene Stimme (Lesart);
`ja` und `nein` sind daher ohne ihre beratende Stimme zu zählen.
Stelle: § 3 Abs 7. -/
def beschlossen (datum : Datum) (mitglieder anwesend ja nein : Nat) : Wertung :=
  if vorStichtag datum || mitglieder == 0 || mitglieder < anwesend || anwesend < ja + nein then .offen
  else if beschlussfaehig mitglieder anwesend && nein < ja then .ja
  else .nein

/-! ## Beispiele und Sätze -/

/-- Beispiel: Ein Kunstwerk aus den Bundesmuseen, das 1950 nach dem Rückstellungsverfahren herrenlos an den Bund kam und noch dort
ist, fällt unter § 1 Abs 1 Z 3. -/
example : rueckgabefaehig ⟨2026, 1, 1⟩ .ja .ja .nein .nein .nein (ziffer3 .ja .ja .ja) = .ja := by decide

/-- Beispiel: Ist der Gegenstand nicht mehr im Eigentum des Bundes, fällt er unter keine Ziffer, auch wenn Z 3 zutrifft. -/
example : rueckgabefaehig ⟨2026, 1, 1⟩ .ja .nein .nein .nein .nein (ziffer3 .ja .ja .ja) = .nein := by decide

/-- Beispiel: Kein Kulturgut aus Bundesbesitz (etwa ein Gebäude) ist nicht rückgabefähig, auch wenn Z 3 zutrifft. -/
example : rueckgabefaehig ⟨2026, 1, 1⟩ .nein .ja .ja .nein .nein (ziffer3 .ja .ja .ja) = .nein := by decide

/-- Beispiel: Vor dem Stichtag der Fassung ist nichts gerechnet. -/
example : rueckgabefaehig ⟨2009, 11, 23⟩ .ja .ja .ja .nein .nein .nein = .offen := by decide

/-- Beispiel Z 2: rechtmäßig übergegangen und nichtig, also `ja`; nichtig, aber nicht rechtmäßig übergegangen, also `nein`. -/
example : ziffer2 .ja .ja = .ja := by decide
example : ziffer2 .nein .ja = .nein := by decide

/-- Beispiel Z 2a: Ein Geschäft am 1. Jänner 1940 in Berlin (außerhalb Österreichs) ist `ja`; ein Geschäft am 1. Jänner 1940 in Wien
ist `nein` (nicht außerhalb); am 30. Jänner 1933 (Endtag) ist es `offen`, außer ein Merkmal fehlt sicher. -/
example : ziffer2a ⟨1940, 1, 1⟩ .ja .ja .ja = .ja := by decide
example : ziffer2a ⟨1940, 1, 1⟩ .ja .nein .ja = .nein := by decide
example : ziffer2a ⟨1933, 1, 30⟩ .ja .ja .ja = .offen := by decide
example : ziffer2a ⟨1933, 1, 30⟩ .ja .nein .ja = .nein := by decide

/-- Der Übergang am 8. Mai 1945 selbst ist nicht „nach dem 8. Mai 1945“. -/
example : ziffer1 ⟨1945, 5, 8⟩ .ja .ja = .nein := by decide

/-- Der Übergang am 9. Mai 1945 ist „nach dem 8. Mai 1945“. -/
example : ziffer1 ⟨1945, 5, 9⟩ .ja .ja = .ja := by decide

/-- Beispiel: Die Befreiung nach § 4 Abs 1 ist für eine Übereignung am 15. Juni 2010 am 14. Juni 2035 gegeben, am 15. Juni 2035
(Jahrestag) offen und am 16. Juni 2035 nicht mehr. Eine Übereignung vor dem 24. November 2009 ist `offen` (Vorfassung). Ist die
Übereignung nicht nach § 1 und § 2 erfolgt (`erfasst = nein`), bleibt es innerhalb der Frist `offen` (Abs 2), nach der Frist `nein`. -/
theorem beispiel_befreiung_jahrestag :
    befreiung .ja ⟨2010, 6, 15⟩ ⟨2035, 6, 14⟩ = .ja ∧
      befreiung .ja ⟨2010, 6, 15⟩ ⟨2035, 6, 15⟩ = .offen ∧
      befreiung .ja ⟨2010, 6, 15⟩ ⟨2035, 6, 16⟩ = .nein ∧
      befreiung .ja ⟨2000, 6, 15⟩ ⟨2026, 12, 30⟩ = .offen ∧
      befreiung .nein ⟨2010, 6, 15⟩ ⟨2026, 12, 30⟩ = .offen ∧
      befreiung .nein ⟨2010, 6, 15⟩ ⟨2035, 6, 16⟩ = .nein := by
  decide +kernel

/-- Die Ränder der Z 2a und der Stichtage: außerhalb des Zeitraums `nein`, am 8. Mai 1945 `offen`, ein Beschluss vor dem
24. November 2009 `offen`. -/
example : ziffer2a ⟨1933, 1, 29⟩ .ja .ja .ja = .nein ∧ ziffer2a ⟨1945, 5, 8⟩ .ja .ja .ja = .offen ∧
    ziffer2a ⟨1945, 5, 9⟩ .ja .ja .ja = .nein ∧ beschlossen ⟨2009, 11, 23⟩ 8 4 3 1 = .offen ∧
    beschlossen ⟨2009, 11, 24⟩ 8 4 3 1 = .ja := by decide +kernel

/-- Vor der Übereignung ist die Frage nicht zu beantworten: `offen`. -/
example : befreiungFrist ⟨2010, 6, 15⟩ ⟨2010, 6, 14⟩ = .offen := by decide +kernel

/-- Ist a vor b, dann ist b nicht vor a (Asymmetrie von `Datum.lt`, Hilfssatz für die Befreiung). -/
theorem lt_asymm_bool (a b : Datum) (h : Datum.lt a b = true) : Datum.lt b a = false := by
  cases hb : Datum.lt b a
  · rfl
  · unfold Datum.lt at h hb
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h hb
    omega

/-- Nach dem Jahrestag der Übereignung ist die Befreiung nicht mehr gegeben (`nein`), wenn die Übereignung nicht vor dem Stichtag
liegt und die Handlung nicht vor der Übereignung. -/
theorem befreiung_nach_jahrestag (u t : Datum) (hs : vorStichtag u = false) (hu : Datum.lt t u = false)
    (ht : Datum.lt (u.plusJahre 25) t = true) : befreiungFrist u t = .nein := by
  have h1 : Datum.lt t (u.plusJahre 25) = false := lt_asymm_bool _ _ ht
  unfold befreiungFrist
  simp [hs, hu, h1, ht]

/-- Ohne Bundeseigentum gibt es keine Rückgabe, welche Ziffern und welche Kulturgut-Eigenschaft auch zutreffen (nach dem Stichtag). -/
theorem rueckgabefaehig_nein_ohne_bundeseigentum (s : Datum) (kult z1 z2 z2a z3 : Wertung) (hs : vorStichtag s = false) :
    rueckgabefaehig s kult .nein z1 z2 z2a z3 = .nein := by
  unfold rueckgabefaehig
  simp only [hs, Bool.false_eq_true, ↓reduceIte]
  cases kult <;> rfl

/-- Beispiel: drei von acht Mitgliedern sind anwesend: keine Beschlussfähigkeit, also kein Beschluss. -/
example : beschlossen ⟨2026, 3, 1⟩ 8 3 3 0 = .nein := by decide

/-- Beispiel: vier von acht anwesend, drei Ja- und eine Nein-Stimme: der Beschluss kommt zustande (Hälfte genau erreicht). -/
example : beschlossen ⟨2026, 3, 1⟩ 8 4 3 1 = .ja := by decide

/-- Beispiel: Stimmengleichheit (zwei zu zwei) ist keine Mehrheit. -/
example : beschlossen ⟨2026, 3, 1⟩ 8 4 2 2 = .nein := by decide

/-- Beispiel: Enthaltungen sind keine abgegebenen Stimmen (Lesart): vier anwesend, eine Ja-Stimme, keine Nein-Stimme, ergibt Beschluss. -/
example : beschlossen ⟨2026, 3, 1⟩ 8 4 1 0 = .ja := by decide

/-- Beispiel: mehr Stimmen als Anwesende sind unmöglich. -/
example : beschlossen ⟨2026, 3, 1⟩ 8 3 2 2 = .offen := by decide

end AustrianLawLean.KunstRG.Rueckgabe
