import AustrianLawLean.ZPO.Klage226
import AustrianLawLean.ZPO.AntiSlapp

/-!
# Klagebeantwortung und Einrede der Unzuständigkeit (§§ 239, 240 ZPO)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 239 (`NOR40283024`), § 240 (`NOR40030220`).

Zitate:
* **§ 239 ZPO:**
  * § 239 Abs 1 Satz 1: „Die nach § 230 Abs. 1 aufgetragene Beantwortung der Klage hat mittels vorbereitenden Schriftsatzes zu geschehen.“
  * § 239 Abs 1 Satz 2: „Sie hat ein bestimmtes Begehren zu enthalten und, soweit der Klagsanspruch bestritten wird, Anträge gestellt und Einreden erhoben werden, die Tatsachen und Umstände, auf welche sich die Einwendungen, Anträge und Einreden der beklagten Partei gründen, im Einzelnen kurz und vollständig anzugeben sowie die Beweismittel, deren sich der Beklagte zum Nachweis seiner tatsächlichen Behauptungen bei der Verhandlung zu bedienen beabsichtigt, im Einzelnen genau zu bezeichnen.“
  * § 239 Abs 2: „In dem Schriftsatz kann der Beklagte auch einen oder mehrere der im § 229 angeführten Anträge stellen.“
  * § 239 Abs 3 Satz 1: „Die Klagebeantwortung dient weiters“
  * § 239 Abs 3 Z 1: „zur Anmeldung der Einreden des Fehlens der inländischen Gerichtsbarkeit, der Unzulässigkeit des Rechtsweges, des Fehlens der sachlichen oder örtlichen Zuständigkeit, der Streitanhängigkeit, der rechtskräftig entschiedenen Streitsache und des Fehlens sonstiger Prozessvoraussetzungen,“
  * § 239 Abs 3 Z 1a (Klagen ab 24. Dezember 2026): „zur Stellung des Antrages auf gänzliche oder teilweise Klagsabweisung bei offensichtlich unbegründeten Klagen gegen öffentliche Beteiligung,“
  * § 239 Abs 3 Z 2: „zur Benennung des Auktors,“
  * § 239 Abs 3 Z 3: „zur Stellung des Antrages auf Sicherheitsleistung für Prozesskosten, zur Stellung des Antrages auf Sicherheitsleistung für Prozesskosten wegen offensichtlich unbegründeter Klage oder missbräuchlicher Klageerhebung gegen öffentliche Beteiligung, zur Stellung des Antrages auf Sicherheitsleistung für Entschädigung wegen offensichtlich unbegründeter Klage oder missbräuchlicher Klageerhebung gegen öffentliche Beteiligung und“
  * § 239 Abs 3 Z 4: „zur Abgabe eines Anerkenntnisses.“
* **§ 240 ZPO:**
  * § 240: „Wird die Einrede der sachlichen oder örtlichen Unzuständigkeit des Gerichtes nicht in der Klagebeantwortung geltend gemacht, so kann deren Fehlen nur noch berücksichtigt werden, wenn das Gericht auch durch ausdrückliche Vereinbarung der Parteien nicht zuständig gemacht werden könnte und die Unzuständigkeit noch nicht geheilt ist (§ 104 JN).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 239 (25 Treffer), § 240 (116). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Die Abfrage „ZPO §239“ liefert auch Rechtssätze, die „§ 239“ nur nebenbei nennen; gelesen und eingeordnet sind alle zehn je Paragraph. Rechtssätze im Wortlaut:
* § 239, OGH **RS0039711** (`ECLI:AT:OGH0002:1985:RS0039711`, 8Ob69/84; 6Ob82/98x; 8ObA2344/96; 6Ob330/98t; 1Ob254/09y; 1Ob249/15x; 1Ob36/16z; 9ObA160/16v; 2Ob76/24a; 2024-05-28): »Prozessvoraussetzungen sind verfahrensrechtliche Voraussetzungen für die Zulässigkeit der Sachbehandlung und Sachentscheidung. Sie beschränken sich nicht auf die im § 261 (§ 239 Abs 2) ZPO genannten Prozesshindernisse, sondern umfassen auch andere Fallgruppen. So ist auch die Prozessfähigkeit einer Partei eine Prozessvoraussetzung, deren Fehlen in jeder Lage des Verfahrens vom Amts wegen wahrzunehmen ist (§ 6 Abs 1 ZPO) und deren Fehlen (im Fall der Unbehebbarkeit, § 6 Abs 2 ZPO) nur zur Ablehnung der Sachentscheidung durch Zurückweisung der Klage führen kann.« Einordnung: Prozessvoraussetzungen sind nicht auf die in § 239 Abs 3 Z 1 genannten Prozesshindernisse beschränkt, auch die Prozessfähigkeit ist eine; modelliert in `einredeAnmeldbar` (`Einrede.prozessfaehigkeit`). Der Rechtssatz nennt „§ 239 Abs 2“ für die Aufzählung, die heute in Abs 3 Z 1 steht (Verweisstand, siehe Spannungen).
* § 239, OGH **RS0131482** (`ECLI:AT:OGH0002:2017:RS0131482`, 8Ob50/16k; 2017-03-28): »Die Bestreitung der Rechtzeitigkeit einer Wiederaufnahmsklage wegen Versäumung der Frist des § 534 Abs 1 ZPO zählt nicht zu den Einreden über eine Prozessvoraussetzung iSd § 239 Abs 3 Z 1 ZPO, sodass darüber im Fall ihrer Verneinung nicht mit Beschluss zu entscheiden ist.« Einordnung: Die Bestreitung der Rechtzeitigkeit einer Wiederaufnahmsklage ist keine Einrede über eine Prozessvoraussetzung im Sinn des § 239 Abs 3 Z 1; modelliert in `einredeAnmeldbar` (`Einrede.rechtzeitigkeitWiederaufnahmsklage`).
* § 239, OGH **RS0037426** (`ECLI:AT:OGH0002:1952:RS0037426`, 3Ob514/52; 4Ob88/56; 7Ob186/63; 6Ob53/64; 7Ob256/65; 5Ob55/69; 5Ob289/70; 5Ob221/71; 6Ob745/80; 5Ob1509/87; 9ObA205/98g; 7Ob212/98x; 2Ob145/99h; 2Ob96/08v; 6Ob30/09v; 9Ob56/09i; 2009-09-30): »Ein Anerkenntnis kann sowohl bei der ersten Tagsatzung als auch bei der ersten Streitverhandlung, es kann mündlich oder schriftlich erfolgen und muss nicht an bestimmte Worte geknüpft sein. Das Anerkenntnis ist eine einseitige, daher keine Annahme bedürftige, aber durch Abgabe unwiderruflich gewordene Erklärung der Prozesspartei an das Gericht. Seine Wirkung ist keine des Privatrechtes sondern eine prozessuale. Es ersetzt nicht nur die Feststellungen und Behauptungen, sondern es bindet das Gericht, wie es auch den Anerkennenden bindet. Bezieht es sich auf den Grund und die Höhe des Anspruches, ist ein Endurteil, wenn der Grund des Anspruches allein anerkannt wird, ein Zwischenurteil zu fällen.« Einordnung: Das Anerkenntnis (Abs 3 Z 4) bindet das Gericht; bezieht es sich auf Grund und Höhe, ist ein Endurteil, wird nur der Grund anerkannt, ein Zwischenurteil zu fällen; modelliert in `anerkenntnisurteil`.
* § 240, OGH **RS0039817** (`ECLI:AT:OGH0002:1950:RS0039817`, 2Ob603/50; 3Ob1020/37; 1Ob616/56; 1Ob302/57; 5Ob2/58; 1Ob298/58; 6Ob161/67; 4Ob304/69; 8Ob76/68; 5Ob305/69; 4Ob77/70; 4Ob18/72; 6Ob186/72; 4Ob18/74; 5Ob312/74; 4Ob1/75; 5Ob221/76; 3Ob519/76; 4Ob523/77; 4Ob337/77; 3Ob84/78; 1Ob628/82; 1Ob547/84; 14Ob28/86; 4Ob628/88; 3Ob609/91; 8Ob633/91; 3Ob543/94; 7Ob2097/96z; 1Ob641/95; 1Ob2193/96y; 8Ob304/97g; 8Ob258/99w; 1Ob126/00m; 7Ob110/00b; 7Ob67/01f; 1Ob300/00z; 7Ob310/02t; 10Ob10/07d; 3Ob139/08z; 4Ob185/12b; 3Ob24/15y; 5Ob251/15w; 3Ob127/20b; 9ObA4/21k; 4Ob200/25b; 2026-03-26): »1./ Die Schiedsgerichtsvereinbarung ist nicht mit der Einrede der Unzulässigkeit des Rechtsweges, sondern mit jener der sachlichen Unzuständigkeit geltend zu machen (so bereits SZ 6/122, SZ 2/41). 2./ Die Einhaltung eines Schiedsvertrages ist nicht eine von Amts wegen zu wahrenden Angelegenheit.« Einordnung: Die Schiedsgerichtsvereinbarung ist mit der Einrede der sachlichen Unzuständigkeit, nicht der Unzulässigkeit des Rechtsweges geltend zu machen; modelliert in `einredeAnmeldbar` (`Einrede.schiedsvereinbarung`).
* § 239, Gericht zweiter Instanz **RI0100194** (`ECLI:AT:OLG0819:2023:RI0100194`, 13Ra15/23p; 2023-07-27): »Ein Beweisantrag muss einerseits die Tatsachen, die mit dem Beweismittel bewiesen werden sollen (= Beweisthema), im Einzelnen genau (nach Art, Zeit und Ort) bezeichnen und andererseits auch die zum Nachweis dieser Tatsachen angebotenen Beweismittel so bestimmt angeben, dass das Gericht die zu seiner Aufnahme erforderlichen Maßnahmen sofort treffen kann. Ein Beweisanbot „wie vor“ oder „wie bisher“ genügt dem letztgenannten Bestimmtheitserfordernis in der Regel nicht.« Einordnung: Ein Beweisantrag muss das Beweisthema im Einzelnen genau bezeichnen und das Beweismittel so bestimmt angeben, dass das Gericht die nötigen Maßnahmen sofort treffen kann; ein Beweisanbot „wie vor“ genügt in der Regel nicht; stützt die Wertung `beweismittelGenau` (Eingabe von `beantwortungInhalt`, Abs 1 Satz 2), ist aber kein Rechtssatz des OGH.
* § 239, gelesen, nicht verwertet: RS0039200 (kein Rechtsmittel des Beklagten gegen den Auftrag zur Einleitung des Verfahrens nach Zurückweisung der Klage wegen Unzuständigkeit) und RS0037404 (Rekurs und Zweiseitigkeit bei Verneinung des Fortbestehens des Prozessverhältnisses) betreffen die Anfechtung, nicht die Klagebeantwortung; RS0131047 (Einmaligkeitswirkung des negativen Versäumungsurteils) und RS0130612 (gesonderter Beschluss über Prozesseinreden, § 261) betreffen die Entscheidung über die Einrede, der Rechtssatz zu § 261 steht in `Prozesseinreden260`; RW0000502 (leerer Einspruch setzt den Zahlungsbefehl außer Kraft) steht in `Mahnverfahren245`; RS0039734 (Form des Schiedsvertrags) betrifft das Schiedsverfahrensrecht (§§ 577 ff ZPO), nicht Paket 7. Nicht modelliert.
* § 240, gelesen, nicht verwertet: RS0039226, RS0039774, RS0046249, RS0035572 und RS0114196 betreffen die Bindungswirkung früherer Entscheidungen über Prozessvoraussetzungen in höherer Instanz (§ 42 Abs 3 JN), nicht die Rügepflicht der Klagebeantwortung; RS0007477 und RS0039897 (Rechtskraft von Amts wegen) und RS0000770 (Aufrechnung nach § 35 EO) betreffen andere Fragen. RS0039844 (Schiedsvertrag und Prozessaufrechnung) behandelt die Aufrechnung, nicht die Rüge. Nicht modelliert.

## Spannungen

**Wortlautfragen:**

* **Verweisstand in RS0039711:** Der Rechtssatz nennt „§ 261 (§ 239 Abs 2) ZPO“ als Aufzählung der Prozesshindernisse. Heute steht die Aufzählung der Einreden in § 239 Abs 3 Z 1 (Abs 2 betrifft Anträge nach § 229). Das Modell folgt dem geltenden Text (`einredeAnmeldbar` zu Abs 3 Z 1) und nimmt den Rechtssatz für den Gedanken, dass es weitere Prozessvoraussetzungen gibt.
* **„Einrede“ und Amtswahrnehmung (Abs 3 Z 1, § 240):** Der Text sagt, die Klagebeantwortung diene zur Anmeldung der Einreden; die Prozessfähigkeit nennt er nicht und der Rechtssatz RS0039711 nimmt ihre Prüfung „in jeder Lage des Verfahrens von Amts wegen“ an. Das Modell trennt Anmeldbarkeit (`einredeAnmeldbar`) und Beachtung von Amts wegen (nicht modelliert).
* **Rechtzeitigkeit der Wiederaufnahmsklage (Abs 3 Z 1, RS0131482):** Der Rechtssatz sagt nur, ihre Bestreitung zähle nicht zu den Einreden über eine Prozessvoraussetzung im Sinn der Z 1. Ob die Klagebeantwortung sie dennoch aufnehmen darf, sagt er nicht; „dient weiters“ ist nach `dientDerBeantwortung` nicht abschließend. Das Modell gibt `nichtGeregelt`, keinen Ausschluss (`einredeAnmeldbar`); `Prozesseinreden260.einredeErfasst` bleibt davon unberührt (nur `besteht` zählt).
* **Schiedsvereinbarung (Abs 3 Z 1 und § 240):** Der Text kennt nur die Einrede der sachlichen Unzuständigkeit; nach RS0039817 ist die Schiedsvereinbarung eine verzichtbare sachliche Unzuständigkeit, die nicht von Amts wegen wahrzunehmen ist. Das Modell zählt sie zur sachlichen Zuständigkeit und lässt in `unzustaendigkeitBeruecksichtigbar` offen, ob die Zuständigkeit durch ausdrückliche Vereinbarung herstellbar ist (Eingabe).

## Befunde

* **Inhalt der Klagebeantwortung (`beantwortung_form_beispiele`, `inhalt_beispiele`, `inhalt_wie_klage`, `inhalt_monoton_tatsachen`, `inhalt_monoton_beweismittel`, `begehren_schlaegt_offen`, `ohne_bestreiten_genuegt_begehren`, `antrag_beispiele`):** Die aufgetragene Beantwortung geschieht durch vorbereitenden Schriftsatz, mit einem bestimmten Begehren und, soweit bestritten oder beantragt wird, mit kurzen vollständigen Tatsachenangaben und genau bezeichneten Beweismitteln; das entspricht dem Inhalt der Klage nach § 226 (Satz `inhalt_wie_klage`). Ein feststehend fehlendes Begehren schlägt offene Wertungen.
* **Einreden und weitere Zwecke (`zweck_beispiele`, `einrede_beispiele`, `anerkenntnis_beispiele`):** Die Klagebeantwortung dient weiters der Anmeldung von Prozesseinreden, der Benennung des Auktors, dem Antrag auf Sicherheitsleistung und dem Anerkenntnis, bei Klagen ab 24. Dezember 2026 auch dem Antrag auf frühe Klagsabweisung und auf Sicherheit wegen Unbegründetheit oder Missbrauch; „weiters“ ist nicht abschließend (andere Zwecke: nicht geregelt). Das Anerkenntnis über Grund und Höhe führt zum Endurteil, über den Grund allein zum Zwischenurteil.
* **Rüge der Unzuständigkeit (`unzustaendigkeit_beispiele`, `rechtzeitige_ruege_unbeschraenkt`, `unzustaendigkeit_endgueltig`):** Wurde die Unzuständigkeit nicht in der Klagebeantwortung geltend gemacht, kann sie nur noch berücksichtigt werden, wenn das Gericht auch durch ausdrückliche Vereinbarung nicht zuständig gemacht werden könnte und die Unzuständigkeit nicht geheilt ist (§ 104 JN); die beiden Bedingungen sind notwendig, nicht hinreichend.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `Klage226` und `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; „hat zu geschehen“ und „hat zu enthalten“ als Anforderung (`besteht` erfüllt, `ausgeschlossen` verfehlt); die Rechtsfolge eines Mangels regelt § 239 nicht (siehe `SchriftsatzVerbesserung`).
* Ob die Tatsachen „im Einzelnen kurz und vollständig“, die Beweismittel „im Einzelnen genau“ bezeichnet sind, ist eine Wertung (Eingaben, Voreinstellung offen); die Frage, ob der Beklagte bestreitet, Anträge stellt oder Einreden erhebt, ist eine Tatsache.
* Die Zuständigkeitsregeln der Jurisdiktionsnorm und die Heilung nach § 104 JN gehören zur Jurisdiktionsnorm; § 240 nimmt sie als Tatsachen.

## Nicht modelliert

* Keine; alle Stellen sind einer Definition zugeordnet.

## Mutationstest

`tools/mutiere.py`: 24 Mutanten, 19 gültig, 19 getötet, 0 überlebt, 5 ungültig. Sätze ohne brechenden Mutanten (4 von 14): `inhalt_monoton_tatsachen`, `inhalt_monoton_beweismittel`, `zweck_beispiele`, `einrede_beispiele`. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (eine Ausgabe oder Wertungszuordnung geändert) und von Sätzen des Moduls gebrochen: `dientDerBeantwortung` (`zweck_beispiele`); `einredeAnmeldbar` (`einrede_beispiele`). Die Monotonie- und Unabhängigkeitssätze brechen Handmutanten (der Fall `offen` wird `besteht`, oder ein bisher ungenutzter Parameter wird benutzt): `beantwortungInhalt` (`inhalt_beispiele`, `inhalt_monoton_beweismittel`, `inhalt_monoton_tatsachen`, `inhalt_wie_klage`).

Nach dem Review (Befund 4) von Hand mutiert (das Werkzeug hat für `einredeAnmeldbar` keinen gültigen Mutanten): `rechtzeitigkeitWiederaufnahmsklage` gibt `ausgeschlossen`; `einrede_beispiele` bricht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 239, 240 ZPO, OGH RS0039711, RS0037426, RS0039817 | `beantwortung_form_beispiele`, `inhalt_beispiele`, `einrede_beispiele`, `unzustaendigkeit_beispiele`

namespace AustrianLawLean.ZPO.Klagebeantwortung239

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Klage226 (klageinhalt)

/-! ## Inhalt der Klagebeantwortung (§ 239 Abs 1 und 2) -/

/-- Geschieht die aufgetragene Klagebeantwortung in der vorgeschriebenen Form? Die nach § 230 Abs 1 aufgetragene Beantwortung hat mittels vorbereitenden Schriftsatzes zu geschehen: Ja (`besteht`), wenn sie so geschieht, sonst nicht (`ausgeschlossen`); ohne Auftrag nach § 230 Abs 1 regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p239/abs1/satz1 -/
def beantwortungForm (aufgetragenNach230 mittelsVorbereitendenSchriftsatzes : Bool) : Ausgang :=
  if !aufgetragenNach230 then .nichtGeregelt
  else if mittelsVorbereitendenSchriftsatzes then .besteht else .ausgeschlossen

/-- Genügt die Klagebeantwortung dem Inhalt nach? Sie hat ein bestimmtes Begehren zu enthalten (Tatsache). Soweit der Klagsanspruch bestritten wird, Anträge gestellt und Einreden erhoben werden (Tatsache `bestreitetOderBeantragt`), sind außerdem die Tatsachen „im Einzelnen kurz und vollständig“ anzugeben (Wertung `tatsachenKurzUndVollstaendig`) und die Beweismittel „im Einzelnen genau“ zu bezeichnen (Wertung `beweismittelGenau`; vgl. RI0100194: Beweisthema und Beweismittel müssen so bestimmt sein, dass das Gericht die Aufnahme sofort veranlassen kann).
    Fehlt das Begehren feststehend, ist der Inhalt ausgeschlossen, auch bei offenen Wertungen; wird nichts bestritten, beantragt oder eingewendet, genügt das bestimmte Begehren (`besteht`).
    Sonst wie die Klage (`klageinhalt`): erfüllt `besteht`, fehlt eines feststehend `ausgeschlossen`, sonst `offen`.
    * @key p239/abs1/satz2 -/
def beantwortungInhalt (bestimmtesBegehren bestreitetOderBeantragt : Bool) (tatsachenKurzUndVollstaendig beweismittelGenau : Wertung) : Ausgang :=
  if !bestimmtesBegehren then .ausgeschlossen
  else if bestreitetOderBeantragt then klageinhalt true tatsachenKurzUndVollstaendig beweismittelGenau
  else .besteht

/-- Kann der Beklagte in der Klagebeantwortung einen oder mehrere der im § 229 angeführten Anträge stellen? Ja (`besteht`), wenn er sie in dem Schriftsatz stellt und mindestens einen Antrag stellt; sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p239/abs2 -/
def antragNach229Moeglich (imSchriftsatzDerKlagebeantwortung : Bool) (anzahlAntraege : Nat) : Ausgang :=
  if imSchriftsatzDerKlagebeantwortung && 1 ≤ anzahlAntraege then .besteht else .nichtGeregelt

/-! ## Weitere Zwecke der Klagebeantwortung (§ 239 Abs 3) -/

/-- Die Zwecke, denen die Klagebeantwortung außer der Verteidigung dient (Abs 3). -/
inductive Beantwortungszweck where
  /-- Anmeldung der Einreden (Z 1). -/
  | einredeAnmelden
  /-- Benennung des Auktors (Z 2). -/
  | auktorBenennen
  /-- Antrag auf Sicherheitsleistung für Prozesskosten (Z 3, 1. Fall). -/
  | sicherheitsleistungBeantragen
  /-- Antrag auf frühe Klagsabweisung (Z 1a, Klagen ab 24. Dezember 2026). -/
  | fruehabweisungBeantragen
  /-- Antrag auf Sicherheit für Prozesskosten oder Entschädigung wegen Unbegründetheit oder Missbrauch (Z 3, 2. und 3. Fall, Klagen ab 24. Dezember 2026). -/
  | sicherheitSlappBeantragen
  /-- Abgabe eines Anerkenntnisses (Z 4). -/
  | anerkenntnisAbgeben
  /-- Ein anderer Zweck als die in Abs 3 genannten. -/
  | andererZweck
  deriving DecidableEq, Repr

/-- Dient die Klagebeantwortung dem Zweck? Ja (`besteht`) für die Zwecke des Abs 3 Z 1 bis 4 („dient weiters“), die Zwecke nach Z 1a und Z 3 2. und 3. Fall nur bei Klagen nach dem 23. Dezember 2026; für jeden anderen Zweck regelt der Text nichts (`nichtGeregelt`), „weiters“ ist keine abschließende Aufzählung und kein Ausschluss.
    * @key p239/abs3/satz1
    * @key p239/abs3/z2
    * @key p239/abs3/z3
    * @key p239/abs3/z4 -/
def dientDerBeantwortung (klageEingebracht : AustrianLawLean.AVG.Fristen.Tag) : Beantwortungszweck → Ausgang
  | .einredeAnmelden => .besteht
  | .auktorBenennen => .besteht
  | .sicherheitsleistungBeantragen => .besteht
  | .fruehabweisungBeantragen => if AustrianLawLean.ZPO.AntiSlapp.neuesRecht klageEingebracht then .besteht else .nichtGeregelt
  | .sicherheitSlappBeantragen => if AustrianLawLean.ZPO.AntiSlapp.neuesRecht klageEingebracht then .besteht else .nichtGeregelt
  | .anerkenntnisAbgeben => .besteht
  | .andererZweck => .nichtGeregelt

/-- Einreden und Einwendungen, bei denen fraglich ist, ob die Klagebeantwortung zu ihrer Anmeldung dient. -/
inductive Einrede where
  /-- Fehlen der inländischen Gerichtsbarkeit. -/
  | inlaendischeGerichtsbarkeit
  /-- Unzulässigkeit des Rechtsweges. -/
  | rechtsweg
  /-- Fehlen der sachlichen Zuständigkeit. -/
  | sachlicheZustaendigkeit
  /-- Fehlen der örtlichen Zuständigkeit. -/
  | oertlicheZustaendigkeit
  /-- Streitanhängigkeit. -/
  | streitanhaengigkeit
  /-- Rechtskräftig entschiedene Streitsache. -/
  | entschiedeneSache
  /-- Fehlen der Prozessfähigkeit, eine ‚sonstige Prozessvoraussetzung‘ (OGH RS0039711). -/
  | prozessfaehigkeit
  /-- Die Schiedsvereinbarung, geltend zu machen als sachliche Unzuständigkeit (OGH RS0039817). -/
  | schiedsvereinbarung
  /-- Die Bestreitung der Rechtzeitigkeit einer Wiederaufnahmsklage (OGH RS0131482). -/
  | rechtzeitigkeitWiederaufnahmsklage
  deriving DecidableEq, Repr

/-- Dient die Klagebeantwortung der Anmeldung der Einrede? Ja (`besteht`) für die Einreden der Z 1 (Gerichtsbarkeit, Rechtsweg, sachliche und örtliche Zuständigkeit, Streitanhängigkeit, entschiedene Sache), für die Prozessfähigkeit als sonstige Prozessvoraussetzung (OGH RS0039711) und für die Schiedsvereinbarung als sachliche Unzuständigkeit (OGH RS0039817);
    für die Bestreitung der Rechtzeitigkeit einer Wiederaufnahmsklage regelt Z 1 nach RS0131482 nichts (`nichtGeregelt`): Sie ist keine Einrede über eine Prozessvoraussetzung im Sinn des Abs 3 Z 1; ob die Klagebeantwortung sie trotzdem aufnehmen darf, sagen weder Text noch Rechtssatz („dient weiters“ ist nicht abschließend, `dientDerBeantwortung`).
    * @key p239/abs3/z1 -/
def einredeAnmeldbar : Einrede → Ausgang
  | .inlaendischeGerichtsbarkeit => .besteht
  | .rechtsweg => .besteht
  | .sachlicheZustaendigkeit => .besteht
  | .oertlicheZustaendigkeit => .besteht
  | .streitanhaengigkeit => .besteht
  | .entschiedeneSache => .besteht
  | .prozessfaehigkeit => .besteht
  | .schiedsvereinbarung => .besteht
  | .rechtzeitigkeitWiederaufnahmsklage => .nichtGeregelt

/-- Was ein Anerkenntnis anerkennt. -/
inductive Anerkenntnisgegenstand where
  /-- Grund und Höhe des Anspruchs. -/
  | grundUndHoehe
  /-- Nur der Grund des Anspruchs. -/
  | nurGrund
  /-- Nur die Höhe des Anspruchs. -/
  | nurHoehe
  deriving DecidableEq, Repr

/-- Das Urteil auf Grund eines Anerkenntnisses. -/
inductive Anerkenntnisurteil where
  /-- Ein Endurteil. -/
  | endurteil
  /-- Ein Zwischenurteil. -/
  | zwischenurteil
  /-- Der Rechtssatz sagt für diesen Fall nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Welches Urteil ergeht auf Grund des Anerkenntnisses (Abs 3 Z 4)? Bezieht es sich auf den Grund und die Höhe des Anspruchs, ist ein Endurteil zu fällen, wird der Grund des Anspruchs allein anerkannt, ein Zwischenurteil (OGH RS0037426); für die Anerkennung der Höhe allein sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p239/abs3/z4 -/
def anerkenntnisurteil : Anerkenntnisgegenstand → Anerkenntnisurteil
  | .grundUndHoehe => .endurteil
  | .nurGrund => .zwischenurteil
  | .nurHoehe => .nichtGeregelt

/-! ## Rüge der Unzuständigkeit (§ 240) -/

/-- Kann die Unzuständigkeit nach unterbliebener Rüge in der Klagebeantwortung noch berücksichtigt werden? Wurde die Einrede der sachlichen oder örtlichen Unzuständigkeit in der Klagebeantwortung geltend gemacht, regelt § 240 nichts (`nichtGeregelt`).
    Sonst kann das Fehlen „nur noch“ berücksichtigt werden, wenn das Gericht auch durch ausdrückliche Vereinbarung der Parteien nicht zuständig gemacht werden könnte und die Unzuständigkeit noch nicht geheilt ist (§ 104 JN): Fehlt eine der beiden Bedingungen feststehend, ist die Berücksichtigung ausgeschlossen; sind beide erfüllt, regelt § 240 nur, dass sie nicht an der unterbliebenen Rüge scheitert (`nichtGeregelt`: weitere Voraussetzungen der Zuständigkeitsregeln bleiben).
    * @key p240/t1 -/
def unzustaendigkeitBeruecksichtigbar (inKlagebeantwortungGeltendGemacht durchVereinbarungZustaendigMachbar bereitsGeheilt : Bool) : Ausgang :=
  if inKlagebeantwortungGeltendGemacht then .nichtGeregelt
  else if !durchVereinbarungZustaendigMachbar && !bereitsGeheilt then .nichtGeregelt
  else .ausgeschlossen

/-! ## Sätze -/

theorem beantwortung_form_beispiele :
    beantwortungForm true true = .besteht ∧ beantwortungForm true false = .ausgeschlossen ∧
    beantwortungForm false true = .nichtGeregelt ∧ beantwortungForm false false = .nichtGeregelt := by
  decide

theorem inhalt_beispiele :
    beantwortungInhalt true true .ja .ja = .besteht ∧ beantwortungInhalt true true .ja .nein = .ausgeschlossen ∧
    beantwortungInhalt true true .ja .offen = .offen ∧ beantwortungInhalt true true .nein .offen = .ausgeschlossen ∧
    beantwortungInhalt false true .ja .ja = .ausgeschlossen ∧ beantwortungInhalt true false .nein .nein = .besteht := by
  decide

/-- Ein feststehend fehlendes Begehren schlägt offene Wertungen (feststehend schlägt offen). -/
theorem begehren_schlaegt_offen (b : Bool) (t w : Wertung) :
    beantwortungInhalt false b t w = .ausgeschlossen := by
  cases b <;> simp [beantwortungInhalt]

/-- Wird nichts bestritten, beantragt oder eingewendet, kommt es auf die Wertungen nicht an (Satz 2: „soweit“). -/
theorem ohne_bestreiten_genuegt_begehren (t w t' w' : Wertung) :
    beantwortungInhalt true false t w = beantwortungInhalt true false t' w' := by
  simp [beantwortungInhalt]

/-- Wird bestritten, entspricht der Inhalt dem der Klage (§ 226 Abs 1): dieselben Anforderungen an Tatsachen und Beweismittel. -/
theorem inhalt_wie_klage (t w : Wertung) :
    beantwortungInhalt true true t w = klageinhalt true t w := by
  simp [beantwortungInhalt]

theorem inhalt_monoton_tatsachen (b a : Bool) (w : Wertung) :
    Monoton (fun t => beantwortungInhalt b a t w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> cases a <;> (try cases y) <;> cases w <;>
    simp [beantwortungInhalt, klageinhalt, befugnis, Wertung.und]

theorem inhalt_monoton_beweismittel (b a : Bool) (t : Wertung) :
    Monoton (fun w => beantwortungInhalt b a t w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> cases a <;> (try cases y) <;> cases t <;>
    simp [beantwortungInhalt, klageinhalt, befugnis, Wertung.und]

theorem antrag_beispiele :
    antragNach229Moeglich true 1 = .besteht ∧ antragNach229Moeglich true 3 = .besteht ∧
    antragNach229Moeglich true 0 = .nichtGeregelt ∧ antragNach229Moeglich false 2 = .nichtGeregelt := by
  decide

theorem zweck_beispiele :
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .einredeAnmelden = .besteht ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .auktorBenennen = .besteht ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .sicherheitsleistungBeantragen = .besteht ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .anerkenntnisAbgeben = .besteht ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2027 1 1) .andererZweck = .nichtGeregelt ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2026 12 24) .fruehabweisungBeantragen = .besteht ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23) .fruehabweisungBeantragen = .nichtGeregelt ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2026 12 24) .sicherheitSlappBeantragen = .besteht ∧
    dientDerBeantwortung (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23) .sicherheitSlappBeantragen = .nichtGeregelt := by
  decide +kernel

theorem einrede_beispiele :
    einredeAnmeldbar .inlaendischeGerichtsbarkeit = .besteht ∧ einredeAnmeldbar .rechtsweg = .besteht ∧
    einredeAnmeldbar .sachlicheZustaendigkeit = .besteht ∧ einredeAnmeldbar .oertlicheZustaendigkeit = .besteht ∧
    einredeAnmeldbar .streitanhaengigkeit = .besteht ∧ einredeAnmeldbar .entschiedeneSache = .besteht ∧
    einredeAnmeldbar .prozessfaehigkeit = .besteht ∧ einredeAnmeldbar .schiedsvereinbarung = .besteht ∧
    einredeAnmeldbar .rechtzeitigkeitWiederaufnahmsklage = .nichtGeregelt := by
  decide

theorem anerkenntnis_beispiele :
    anerkenntnisurteil .grundUndHoehe = .endurteil ∧ anerkenntnisurteil .nurGrund = .zwischenurteil ∧
    anerkenntnisurteil .nurHoehe = .nichtGeregelt := by
  decide

theorem unzustaendigkeit_beispiele :
    unzustaendigkeitBeruecksichtigbar true false false = .nichtGeregelt ∧
    unzustaendigkeitBeruecksichtigbar true true true = .nichtGeregelt ∧
    unzustaendigkeitBeruecksichtigbar false false false = .nichtGeregelt ∧
    unzustaendigkeitBeruecksichtigbar false true false = .ausgeschlossen ∧
    unzustaendigkeitBeruecksichtigbar false false true = .ausgeschlossen ∧
    unzustaendigkeitBeruecksichtigbar false true true = .ausgeschlossen := by
  decide

/-- Eine rechtzeitig in der Klagebeantwortung geltend gemachte Unzuständigkeit unterliegt der Beschränkung des § 240 nicht, gleich ob die Zuständigkeit durch Vereinbarung herstellbar oder geheilt ist. -/
theorem rechtzeitige_ruege_unbeschraenkt (v h : Bool) :
    unzustaendigkeitBeruecksichtigbar true v h = .nichtGeregelt := by
  simp [unzustaendigkeitBeruecksichtigbar]

/-- Ist die Zuständigkeit durch Vereinbarung herstellbar oder geheilt, ist die unterbliebene Rüge endgültig (ausgeschlossen). -/
theorem unzustaendigkeit_endgueltig (v h : Bool) (hv : (v || h) = true) :
    unzustaendigkeitBeruecksichtigbar false v h = .ausgeschlossen := by
  cases v <;> cases h <;> simp_all [unzustaendigkeitBeruecksichtigbar]

end AustrianLawLean.ZPO.Klagebeantwortung239
