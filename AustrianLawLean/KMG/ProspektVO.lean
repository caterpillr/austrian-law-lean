import AustrianLawLean.KMG.Prospektpflicht
import AustrianLawLean.Grundlagen.Datum

/-!
# Befreiungen nach Art 1 Abs 4 lit. da bis k der Verordnung (EU) 2017/1129

`KMG.Prospektpflicht` rechnet lit. a bis d aus den Feldern von `Angebot`; dieses Modul rechnet die übrigen Tatbestände aus ihren Tatsachen (Issue #795).

Text: Verordnung (EU) 2017/1129, konsolidierte Fassung vom 5. 6. 2026 (CELEX `02017R1129-20260605`), über CELLAR gelesen am 24. 12. 2026; Quelle: EUR-Lex, Amt für Veröffentlichungen der Europäischen Union. Der Wortlaut des Art 1 Abs 4 ist in
den konsolidierten Fassungen vom 4. 12. 2024, 5. 3. 2026 und 5. 6. 2026 derselbe (bis auf Satzzeichen). Die konsolidierte Fassung dient nach ihrem eigenen Vorspann nur der Information; verbindlich ist das Amtsblatt (Änderung zuletzt
durch die Verordnung (EU) 2024/2809, ABl L, 14. 11. 2024; ihr Art 1 Nr 1, die Änderung des Art 1, gilt ab dem Inkrafttreten am 4. 12. 2024, Art 4 jener Verordnung).

## Geltungsbeginn

`Weitere.tatfrage` verlangt den Tag des Angebots. Vor dem 4. 12. 2024 gibt es `offen`: Die früheren Fassungen des Abs 4 (unter anderem ohne lit. da und db) sind nicht modelliert.

## Wortlaut

Einleitung: „Die Pflicht zur Veröffentlichung eines Prospekts gemäß Artikel 3 Absatz 1 findet keine Anwendung auf folgende Arten öffentlicher Angebote von Wertpapieren“.

* **lit. a bis d** (gerechnet in `KMG.Prospektpflicht.befreiungNachVOTatfrage`): „ein Wertpapierangebot, das sich ausschließlich an qualifizierte Anleger richtet“; „ein Wertpapierangebot, das sich an weniger als 150 natürliche oder juristische Personen pro Mitgliedstaat richtet, bei denen es sich nicht um qualifizierte Anleger handelt“; „ein Wertpapierangebot mit einer Mindeststückelung von 100 000 EUR“; „ein Wertpapierangebot, das sich an Anleger richtet, die bei jedem gesonderten Angebot Wertpapiere ab einem Mindestbetrag von 100 000 EUR pro Anleger erwerben“.
* **lit. da:** „ein Angebot von Wertpapieren, die zum Handel an einem geregelten Markt oder einem KMU-Wachstumsmarkt zugelassen werden sollen und die mit bereits zum Handel am selben Markt zugelassenen Wertpapieren fungibel sind“, sofern (i)
  „die Wertpapiere machen über einen Zeitraum von 12 Monaten weniger als 30 % der Anzahl von Wertpapieren aus, die bereits zum Handel am selben Markt zugelassen sind“, (ii) „der Emittent der Wertpapiere befindet sich nicht in einem
  Restrukturierungs- oder Insolvenzverfahren“ und (iii) „ein Dokument mit den in Anhang IX genannten Informationen wird bei der zuständigen Behörde des Herkunftsmitgliedstaats in elektronischer Form hinterlegt und gemäß den Bestimmungen des Artikels 21 Absatz 2 der Öffentlichkeit zur gleichen Zeit wie dieser zuständigen Behörde zur Verfügung gestellt“.
* **lit. db:** „ein Angebot von Wertpapieren, die mit Wertpapieren fungibel sind, die mindestens während der 18 Monate vor dem Angebot der neuen Wertpapiere ununterbrochen zum Handel an einem geregelten Markt oder einem KMU-Wachstumsmarkt
  zugelassen waren“, sofern (i) „die öffentlich angebotenen Wertpapiere werden nicht im Zusammenhang mit einer Übernahme im Wege eines Tauschangebots, einer Verschmelzung oder einer Spaltung begeben“, (ii) wie oben und (iii) wie oben.
* **Unterabsatz zum Dokument:** „Das unter Unterabsatz 1 Buchstabe da Ziffer iii und Buchstabe db Ziffer iii genannte Dokument darf in gedruckter Version nicht mehr als elf DIN-A4-Seiten umfassen“; es „muss in einer Weise präsentiert und aufgemacht sein, die leicht lesbar ist“ und in einer dort genannten Sprache abgefasst sein.
* **lit. e:** „Aktien, die im Austausch für bereits ausgegebene Aktien derselben Gattung ausgegeben werden, sofern mit der Emission dieser neuen Aktien keine Kapitalerhöhung des Emittenten verbunden ist“.
* **lit. f:** „Wertpapiere, die anlässlich einer Übernahme im Wege eines Tauschangebots angeboten werden, sofern ein Dokument gemäß den Bestimmungen des Artikels 21 Absatz 2 der Öffentlichkeit zur Verfügung gestellt wurde, das Informationen zu der Transaktion und ihren Auswirkungen auf den Emittenten enthält“.
* **lit. g:** „Wertpapiere, die anlässlich einer Verschmelzung oder Spaltung angeboten oder zugeteilt werden bzw. zugeteilt werden sollen“, mit demselben Vorbehalt (ein Dokument mit Informationen zu der Transaktion und ihren Auswirkungen auf den Emittenten).
* **Abs 6a:** „Die in Absatz 4 Buchstabe f und Absatz 5 Buchstabe e genannten Ausnahmen gelten nur für Dividendenwerte“, und nur wenn a) die angebotenen Dividendenwerte schon vor der Übernahme mit den zugelassenen Dividendenwerten des Emittenten
  fungibel sind und die Übernahme nicht als umgekehrter Unternehmenserwerb (IFRS 3 Paragraph B19) gilt, oder b) die Aufsichtsstelle das Dokument vorher gebilligt hat.
* **Abs 6b:** lit. g gilt nur für Dividendenwerte, „bezüglich derer die Transaktion nicht als umgekehrter Unternehmenserwerb“ gilt, und nur wenn a) die Dividendenwerte der übernehmenden Einrichtung oder b) die der gespaltenen Einrichtungen schon
  vor der Transaktion an einem geregelten Markt zugelassen waren.
* **lit. h:** „an die vorhandenen Aktieninhaber ausgeschüttete Dividenden in Form von Aktien derselben Gattung wie die Aktien, für die solche Dividenden ausgeschüttet werden, sofern ein Dokument zur Verfügung gestellt wird, das Informationen über Anzahl und Art der Aktien enthält und in dem die Gründe und Einzelheiten des Angebots
  dargelegt werden“.
* **lit. i:** „Wertpapiere, die derzeitigen oder ehemaligen Führungskräften oder Beschäftigten von ihrem Arbeitgeber oder von einem verbundenen Unternehmen angeboten oder zugeteilt werden bzw. zugeteilt werden sollen“, sofern ein Dokument
  „zur Verfügung gestellt wird, das Informationen über Anzahl und Art der Wertpapiere enthält und in dem die Gründe und Einzelheiten des Angebots oder der Zuteilung dargelegt werden“.
* **lit. j:** „Nichtdividendenwerte, die von einem Kreditinstitut dauernd oder wiederholt begeben werden, wobei der aggregierte Gesamtgegenwert der angebotenen Wertpapiere in der Union weniger als 150 000 000 EUR pro Kreditinstitut über einen
  Zeitraum von 12 Monaten beträgt“, sofern diese Wertpapiere „nicht nachrangig, konvertibel oder austauschbar sind“ und „nicht zur Zeichnung oder zum Erwerb anderer Arten von Wertpapieren berechtigen und nicht an ein Derivat gebunden sind“.
* **lit. k:** „ein von einem im Rahmen der Verordnung (EU) 2020/1503 des Europäischen Parlaments und des Rates“ zugelassenen Schwarmfinanzierungsdienstleister unterbreitetes Angebot, „sofern es nicht den in Artikel 1 Absatz 2 Buchstabe c jener
  Verordnung genannten Schwellenwert übersteigt“.
* **Abs 6:** „Die in den Absätzen 4 und 5 genannten Ausnahmen von der Pflicht zur Veröffentlichung eines Prospekts können miteinander kombiniert werden.“

## Rechtsprechung

RIS-Volltextsuche nach ‚2017/1129‘ am 24. 12. 2026 (Justiz, VwGH, VfGH, BVwG): sechs Treffer (OGH 1 Ob 261/22x, VwGH Ra 2019/02/0020, VfGH E 3982/2025, BVwG W276 2282010-1, W204 2281982-1, W172 2224700-1); keiner legt Art 1 Abs 4 aus. Zur
Norm ‚KMG 2019 §12‘ (Justiz, VwGH): kein Treffer. Rechtsprechung des EuGH ist nicht gesichtet.

**EFTA-Gerichtshof, 18. 6. 2021, E-10/20 (ADCADA), zu lit. b** (Tenor Nr. 3, ABl C 417 vom 14. 10. 2021, S. 23, CELEX `E2020J0010`, über CELLAR gelesen am 24. 12. 2026; ein Urteil zum EWR-Recht, kein österreichisches Gericht und nicht der EuGH): »muss sich das Wertpapierangebot tatsächlich an weniger als 150
natürliche oder juristische Personen pro EWR-Staat richten, bei denen es sich nicht um qualifizierte Anleger handelt.« Die Grenze kann nach demselben Tenor nicht dadurch umgangen werden, dass das Angebot in einem EWR-Staat über verschiedene Medien verbreitet wird. Das passt zum Feld
`nichtQualifizierteJeStaat` (angesprochene Personen) in `KMG.Prospektpflicht`: Der Aufrufer zählt alle Angesprochenen über alle Wege zusammen. Angesprochen ist der Kreis, an den sich das Angebot richtet, nicht wer tatsächlich zugreift.

**BVwG, 25. 6. 2015, W204 2010318-1, zum Vorgängerrecht** (§ 3 Abs 1 Z 14 KMG 1991, Umsetzung der Richtlinie 2003/71/EG; für die Verordnung und das KMG 2019 nur **Analogie**; Volltext gelesen, gleichlautend W204 2010321-1 vom selben Tag): Bei einem Angebot auf einer für jedermann zugänglichen Website half weder ein Hinweis auf wenige Adressaten noch eine Zugriffsstatistik.
BVwG ECLI:AT:BVWG:2015:W204.2010318.1.00: »Folglich ist irrelevant, wie viele Personen tatsächlich zugegriffen haben, und ist die Bewertung vielmehr anhand jenes unbeschränkten Personenkreises zu tätigen, der auf die Webseite Zugriff hatte.«
Die Revision ist nach dem Spruch nicht zulässig; eine Volltextsuche beim VwGH nach beiden Geschäftszahlen am 24. 12. 2026 ergab keinen Treffer.

## Befunde

* **Die Pflicht steht erst nach allen Verneinungen fest:** Solange die Rechtsfrage zum vereinfachten Prospekt nach § 12 Abs 3 KMG 2019 nicht verneint ist, ergibt das Modell dessen Pflicht nur, wenn lit. a bis d, die Tatbestände dieses Moduls und die Kombination nach Abs 6 verneint sind (`KMG.Prospektpflicht.anlageD_nur_bei_verneinung`).
* **Weniger neue Wertpapiere schaden nie (`litDa_weniger_bleibt`):** Ist lit. da bei einer Zahl erfüllt, ist sie es auch bei jeder kleineren.
* **Grenzen (ausgewiesen, entfalten die Definition):** 30 % (lit. da) und 150 000 000 Euro (lit. j) sind „weniger als“, die 18 Monate (lit. db) „mindestens“; lit. f und g erfassen nur Dividendenwerte (Abs 6a und 6b).

## Lesarten

* **Ganzes Angebot und Kombination (Abs 6):** Jeder Buchstabe ist erst `ja`, wenn er allein das ganze Angebot deckt; der Aufrufer gibt die Tatsachen für das ganze Angebot an. Decken mehrere Ausnahmen es nur zusammen (etwa lit. i für die Beschäftigten, lit. b für
  die übrigen), sagt er das beim Wert zur Kombination; das Modell rechnet die Aufteilung der Angesprochenen nicht selbst.
* **Mängel der Form des Dokuments (lit. da und db):** Die Verordnung verlangt höchstens elf Seiten, leichte Lesbarkeit und bestimmte Sprachen, nennt aber keine Folge eines Verstoßes. Ist alles andere erfüllt und eines davon verletzt, ist das Ergebnis offen, weder ja noch nein.
* **lit. da, Zählung:** Die 30 % rechnet das Modell mit der Anzahl der Wertpapiere „über einen Zeitraum von 12 Monaten“ (der Aufrufer zählt sie, dieses Angebot eingeschlossen) gegen die Anzahl der bereits zugelassenen.
* **lit. g, Buchstaben a und b:** Das Modell verlangt nicht, dass a zur Verschmelzung und b zur Spaltung passt; der Aufrufer beantwortet die beiden Fragen.

## Nicht modelliert

* Welche Sprachen und welche Gestaltung im Einzelnen genügen (Eingabe `formUndSprache`), und der Inhalt des Dokuments nach Anhang IX; ob die Dokumente nach lit. f bis i den dort genannten Inhalt haben (der Aufrufer beurteilt das); die Berechnung der Gesamtgegenwerte nach dem Unterabsatz zu lit. j (der Aufrufer gibt die Summe an).
* Der Schwellenwert der Verordnung (EU) 2020/1503 (lit. k; Eingabe).
* Die Wertpapierarten, auf die die Verordnung nach Art 1 Abs 2 gar nicht anzuwenden ist (unter anderem Anteile offener Fonds, von Mitgliedstaaten garantierte Wertpapiere); Art 1 Abs 5 (Zulassung zum Handel), Art 3; ob eine Befreiung nach Abs 4 die Pflicht zum vereinfachten Prospekt nach § 12 Abs 3 KMG 2019 beseitigt, ist offen (`KMG.Prospektpflicht`, Issue #144).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 1 Abs 4 lit. da bis k, Abs 6, 6a und 6b der Verordnung (EU) 2017/1129 | `litDa_weniger_bleibt`

namespace AustrianLawLean.KMG.ProspektVO

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Tatsachen zu lit. da. -/
structure AngabenDa where
  /-- Die Wertpapiere sollen an einem geregelten Markt oder KMU-Wachstumsmarkt zugelassen werden und sind mit dort bereits zugelassenen fungibel. -/
  zulassungUndFungibel : Bool
  /-- Anzahl der Wertpapiere über einen Zeitraum von 12 Monaten (lit. da Ziffer i). -/
  anzahl12Monate : Nat
  /-- Anzahl der bereits zum Handel am selben Markt zugelassenen Wertpapiere. -/
  bereitsZugelassen : Nat
  /-- Der Emittent befindet sich in einem Restrukturierungs- oder Insolvenzverfahren. -/
  restrukturierungOderInsolvenz : Bool
  /-- Das Dokument nach Anhang IX ist elektronisch bei der Behörde hinterlegt und der Öffentlichkeit zur gleichen Zeit nach Art 21 Abs 2 zur Verfügung gestellt. -/
  dokumentHinterlegtUndVeroeffentlicht : Bool
  /-- Seiten der gedruckten Fassung des Dokuments in DIN A4. -/
  seiten : Nat
  /-- Das Dokument ist leicht lesbar aufgemacht und in einer zulässigen Sprache abgefasst. -/
  formUndSprache : Bool
  deriving DecidableEq, Repr

/-- Art 1 Abs 4 lit. da. Ein Dokument mit mehr als elf Seiten oder mit mangelnder Form oder Sprache ergibt bei sonst erfüllten Voraussetzungen `offen` (Lesart, siehe Kopf). Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`.
-/
def litDa (a : AngabenDa) : Wertung :=
  if a.zulassungUndFungibel && decide (10 * a.anzahl12Monate < 3 * a.bereitsZugelassen) && !a.restrukturierungOderInsolvenz &&
      a.dokumentHinterlegtUndVeroeffentlicht then
    if a.seiten ≤ 11 && a.formUndSprache then .ja else .offen
  else .nein

/-- Tatsachen zu lit. db. -/
structure AngabenDb where
  /-- Fungibel mit Wertpapieren, die an einem geregelten Markt oder KMU-Wachstumsmarkt zugelassen sind. -/
  fungibel : Bool
  /-- Volle Monate, während derer diese unmittelbar vor dem neuen Angebot ununterbrochen zugelassen waren. -/
  monateZugelassen : Nat
  /-- Begeben im Zusammenhang mit einer Übernahme im Wege eines Tauschangebots, einer Verschmelzung oder Spaltung. -/
  uebernahmeVerschmelzungSpaltung : Bool
  /-- Der Emittent befindet sich in einem Restrukturierungs- oder Insolvenzverfahren. -/
  restrukturierungOderInsolvenz : Bool
  /-- Das Dokument nach Anhang IX ist elektronisch bei der Behörde hinterlegt und der Öffentlichkeit zur gleichen Zeit nach Art 21 Abs 2 zur Verfügung gestellt. -/
  dokumentHinterlegtUndVeroeffentlicht : Bool
  /-- Seiten der gedruckten Fassung des Dokuments in DIN A4. -/
  seiten : Nat
  /-- Das Dokument ist leicht lesbar aufgemacht und in einer zulässigen Sprache abgefasst. -/
  formUndSprache : Bool
  deriving DecidableEq, Repr

/-- Art 1 Abs 4 lit. db (Seitenzahl, Form und Sprache wie bei `litDa`). Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litDb (a : AngabenDb) : Wertung :=
  if a.fungibel && decide (18 ≤ a.monateZugelassen) && !a.uebernahmeVerschmelzungSpaltung && !a.restrukturierungOderInsolvenz &&
      a.dokumentHinterlegtUndVeroeffentlicht then
    if a.seiten ≤ 11 && a.formUndSprache then .ja else .offen
  else .nein

/-- Art 1 Abs 4 lit. e: Aktien im Austausch für Aktien derselben Gattung ohne Kapitalerhöhung. Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litE (aktienImAustauschGleicherGattung kapitalerhoehung : Bool) : Wertung :=
  Wertung.ofBool (aktienImAustauschGleicherGattung && !kapitalerhoehung)

/-- Tatsachen zu lit. f und Abs 6a; die bilanzrechtliche Einordnung nach IFRS 3 ist eine Wertung. -/
structure AngabenF where
  /-- Angeboten anlässlich einer Übernahme im Wege eines Tauschangebots. -/
  tauschangebot : Bool
  /-- Ein Dokument mit Informationen zu der Transaktion und ihren Auswirkungen auf den Emittenten ist nach Art 21 Abs 2 zur Verfügung gestellt. -/
  dokument : Bool
  /-- Es sind Dividendenwerte. -/
  dividendenwert : Bool
  /-- Schon vor der Übernahme fungibel mit den zugelassenen Dividendenwerten des Emittenten (Abs 6a lit. a). -/
  vorherFungibel : Bool
  /-- Die zuständige Aufsichtsstelle hat das Dokument vorher gebilligt (Abs 6a lit. b). -/
  vorherGebilligt : Bool
  /-- Die Übernahme gilt als umgekehrter Unternehmenserwerb (IFRS 3 B19). -/
  umgekehrterErwerb : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 1 Abs 4 lit. f mit Abs 6a. Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litF (a : AngabenF) : Wertung :=
  Wertung.und (Wertung.ofBool (a.tauschangebot && a.dokument && a.dividendenwert))
    (Wertung.oder (Wertung.ofBool a.vorherGebilligt)
      (Wertung.und (Wertung.ofBool a.vorherFungibel) (Wertung.nicht a.umgekehrterErwerb)))

/-- Tatsachen zu lit. g und Abs 6b. -/
structure AngabenG where
  /-- Angeboten oder zugeteilt anlässlich einer Verschmelzung oder Spaltung. -/
  verschmelzungOderSpaltung : Bool
  /-- Ein Dokument mit Informationen zu der Transaktion und ihren Auswirkungen auf den Emittenten ist nach Art 21 Abs 2 zur Verfügung gestellt. -/
  dokument : Bool
  /-- Es sind Dividendenwerte. -/
  dividendenwert : Bool
  /-- Dividendenwerte der übernehmenden Einrichtung waren schon vor der Transaktion an einem geregelten Markt zugelassen (lit. a). -/
  uebernehmendeZugelassen : Bool
  /-- Dividendenwerte der gespaltenen Einrichtungen waren schon vor der Transaktion an einem geregelten Markt zugelassen (lit. b). -/
  gespalteneZugelassen : Bool
  /-- Die Transaktion gilt als umgekehrter Unternehmenserwerb (IFRS 3 B19). -/
  umgekehrterErwerb : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 1 Abs 4 lit. g mit Abs 6b. Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litG (a : AngabenG) : Wertung :=
  Wertung.und
    (Wertung.ofBool (a.verschmelzungOderSpaltung && a.dokument && a.dividendenwert && (a.uebernehmendeZugelassen || a.gespalteneZugelassen)))
    (Wertung.nicht a.umgekehrterErwerb)

/-- Art 1 Abs 4 lit. h: Aktiendividende derselben Gattung an die vorhandenen Aktieninhaber. `dokument` heißt: Ein Dokument ist zur Verfügung gestellt, das Informationen über Anzahl und Art der Aktien enthält und die Gründe und Einzelheiten des Angebots darlegt. Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litH (dividendeInAktienGleicherGattungAnAktionaere dokument : Bool) : Wertung :=
  Wertung.ofBool (dividendeInAktienGleicherGattungAnAktionaere && dokument)

/-- Art 1 Abs 4 lit. i: Angebot an derzeitige oder ehemalige Führungskräfte oder Beschäftigte durch den Arbeitgeber oder ein verbundenes Unternehmen. `dokument` heißt: Ein Dokument ist zur Verfügung gestellt, das Informationen über Anzahl und Art der Wertpapiere enthält und die Gründe und Einzelheiten des Angebots oder der Zuteilung darlegt. Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litI (anBeschaeftigteDurchArbeitgeberOderVerbundene dokument : Bool) : Wertung :=
  Wertung.ofBool (anBeschaeftigteDurchArbeitgeberOderVerbundene && dokument)

/-- Tatsachen zu lit. j. -/
structure AngabenJ where
  /-- Nichtdividendenwerte, die ein Kreditinstitut dauernd oder wiederholt begibt. -/
  nichtdividendenwertKreditinstitutDauernd : Bool
  /-- Aggregierter Gesamtgegenwert in der Union über 12 Monate je Kreditinstitut, in Cent. -/
  gesamt12MonateCent : Nat
  /-- Nachrangig, konvertibel oder austauschbar. -/
  nachrangigKonvertibelAustauschbar : Bool
  /-- Berechtigt zu Zeichnung oder Erwerb anderer Arten von Wertpapieren oder ist an ein Derivat gebunden. -/
  bezugsrechtOderDerivat : Bool
  deriving DecidableEq, Repr

/-- Art 1 Abs 4 lit. j: weniger als 150 000 000 Euro. Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litJ (a : AngabenJ) : Wertung :=
  Wertung.ofBool (a.nichtdividendenwertKreditinstitutDauernd && decide (a.gesamt12MonateCent < 15000000000) &&
    !a.nachrangigKonvertibelAustauschbar && !a.bezugsrechtOderDerivat)

/-- Art 1 Abs 4 lit. k: Angebot eines zugelassenen Schwarmfinanzierungsdienstleisters, das den Schwellenwert nicht übersteigt. Gerechnet ist der Wortlaut ab 4. 12. 2024; den Stichtag prüft nur `Weitere.tatfrage`. -/
def litK (zugelassenerDienstleister ueberSchwellenwert : Bool) : Wertung :=
  Wertung.ofBool (zugelassenerDienstleister && !ueberSchwellenwert)

/-- Die neun Tatbestände des Art 1 Abs 4 außerhalb der lit. a bis d, je als Wertung dazu, ob der Tatbestand das **ganze** Angebot deckt (die Werte liefern `litDa` bis `litK`), und die Kombination nach Abs 6 (Voreinstellung `offen`: nicht geprüft). -/
structure Weitere where
  da : Wertung := .offen
  db : Wertung := .offen
  e : Wertung := .offen
  f : Wertung := .offen
  g : Wertung := .offen
  h : Wertung := .offen
  i : Wertung := .offen
  j : Wertung := .offen
  k : Wertung := .offen
  /-- Abs 6: Mehrere Ausnahmen (auch lit. a bis d) decken zusammen das ganze Angebot, ohne dass eine allein es deckt. -/
  kombination : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die zehn Werte als Liste. -/
def Weitere.werte (w : Weitere) : List Wertung := [w.da, w.db, w.e, w.f, w.g, w.h, w.i, w.j, w.k, w.kombination]

/-- Tag, ab dem der hier gelesene Wortlaut des Abs 4 gilt (Inkrafttreten der Verordnung (EU) 2024/2809). -/
def fassungAb : Datum := ⟨2024, 12, 4⟩

/-- Die Tatfrage für die übrigen Tatbestände am Tag des Angebots: Kleene-‚oder‘ der zehn Werte (ein Tatbestand für das ganze Angebot genügt, oder die Kombination nach Abs 6); vor der gelesenen Fassung `offen`. -/
def Weitere.tatfrage (w : Weitere) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassungAb then .offen
  else w.werte.foldl Wertung.oder .nein

/-- Alle zehn verneint. -/
def Weitere.keine : Weitere :=
  { da := .nein, db := .nein, e := .nein, f := .nein, g := .nein, h := .nein, i := .nein, j := .nein, k := .nein, kombination := .nein }

/-! ## Sätze -/

/-- Vor dem 4. 12. 2024 sagt das Modell zu den übrigen Tatbeständen nichts. Ausgewiesen: entfaltet `Weitere.tatfrage`. -/
theorem weitere_vor_fassung_offen (w : Weitere) (t : Datum) (h : Datum.lt t fassungAb = true) : w.tatfrage t = .offen := by
  simp [Weitere.tatfrage, h]

/-- Ab dem 4. 12. 2024 ist die Tatfrage genau dann `nein`, wenn alle zehn Werte `nein` sind. Ausgewiesen: entfaltet `Weitere.tatfrage` (Kleene-‚oder‘). -/
theorem weitere_nein_gdw (w : Weitere) (t : Datum) (h : Datum.lt t fassungAb = false) :
    w.tatfrage t = .nein ↔ w = Weitere.keine := by
  obtain ⟨da, db, e, f, g, h', i, j, k, m⟩ := w
  unfold Weitere.tatfrage Weitere.werte Weitere.keine
  simp only [h, List.foldl, Bool.false_eq_true, ite_false, Weitere.mk.injEq]
  have hz : ∀ x y : Wertung, Wertung.oder x y = .nein ↔ x = .nein ∧ y = .nein := by
    intro x y; cases x <;> cases y <;> simp [Wertung.oder]
  simp only [hz, true_and, and_assoc]

/-- Ab dem 4. 12. 2024 genügt ein bejahter Wert, auch wenn andere offen sind. Ausgewiesen: entfaltet `Weitere.tatfrage`. -/
theorem weitere_ja_gdw (w : Weitere) (t : Datum) (h : Datum.lt t fassungAb = false) :
    w.tatfrage t = .ja ↔ Wertung.ja ∈ w.werte := by
  have hz : ∀ (l : List Wertung) (x : Wertung), l.foldl Wertung.oder x = .ja ↔ x = .ja ∨ Wertung.ja ∈ l := by
    intro l
    induction l with
    | nil => simp
    | cons y ys ih =>
      intro x
      rw [List.foldl_cons, ih]
      cases x <;> cases y <;> simp [Wertung.oder]
  simp [Weitere.tatfrage, h, hz]

/-- lit. da: Genau 30 % sind nicht „weniger als 30 %“, gleichgültig, was sonst gilt. Ausgewiesen: entfaltet die Definition. -/
theorem litDa_genau_30_nein (a : AngabenDa) (h : 10 * a.anzahl12Monate = 3 * a.bereitsZugelassen) : litDa a = .nein := by
  have : ¬ (10 * a.anzahl12Monate < 3 * a.bereitsZugelassen) := by omega
  simp [litDa, this]

/-- lit. da: Weniger neue Wertpapiere machen aus einem `ja` nie etwas anderes. -/
theorem litDa_weniger_bleibt (a : AngabenDa) (n : Nat) (hn : n ≤ a.anzahl12Monate) (h : litDa a = .ja) :
    litDa { a with anzahl12Monate := n } = .ja := by
  unfold litDa at h ⊢
  split at h
  · rename_i hc
    have : 10 * n < 3 * a.bereitsZugelassen := by
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc; omega
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
    simp_all
  · simp at h

/-- lit. db: Unter 18 Monaten Zulassung gilt sie nicht. Ausgewiesen: entfaltet die Definition. -/
theorem litDb_grenze (a : AngabenDb) (h : a.monateZugelassen < 18) : litDb a = .nein := by
  have : ¬ (18 ≤ a.monateZugelassen) := by omega
  simp [litDb, this]

/-- lit. db: Ab 18 Monaten Zulassung befreit sie, wenn alle übrigen Voraussetzungen erfüllt sind. Ausgewiesen: entfaltet die Definition. -/
theorem litDb_ab_18 (a : AngabenDb) (h : 18 ≤ a.monateZugelassen) (h1 : a.fungibel = true) (h2 : a.uebernahmeVerschmelzungSpaltung = false)
    (h3 : a.restrukturierungOderInsolvenz = false) (h4 : a.dokumentHinterlegtUndVeroeffentlicht = true) (h5 : a.seiten ≤ 11) (h6 : a.formUndSprache = true) :
    litDb a = .ja := by
  simp [litDb, h, h1, h2, h3, h4, h5, h6]

/-- lit. f: Nie für Nichtdividendenwerte (Abs 6a). Ausgewiesen: entfaltet die Definition. -/
theorem litF_nur_dividendenwerte (a : AngabenF) (h : a.dividendenwert = false) : litF a = .nein := by
  simp [litF, h, Wertung.ofBool, Wertung.und]

/-- lit. g: Nie für Nichtdividendenwerte (Abs 6b). Ausgewiesen: entfaltet die Definition. -/
theorem litG_nur_dividendenwerte (a : AngabenG) (h : a.dividendenwert = false) : litG a = .nein := by
  simp [litG, h, Wertung.ofBool, Wertung.und]

/-- lit. j: Genau 150 000 000 Euro (und mehr) befreien nicht. Ausgewiesen: entfaltet die Definition. -/
theorem litJ_genau_150_mio_nein (a : AngabenJ) (h : 15000000000 ≤ a.gesamt12MonateCent) : litJ a = .nein := by
  have : ¬ (a.gesamt12MonateCent < 15000000000) := by omega
  simp [litJ, this, Wertung.ofBool]

/-! ## Beispiele (fiktive Zahlen) -/

/-- Kapitalerhöhung um 29,9 % mit kurzem Dokument. -/
def beispielDa : AngabenDa := ⟨true, 299, 1000, false, true, 11, true⟩

example : litDa beispielDa = .ja ∧ litDa { beispielDa with anzahl12Monate := 300 } = .nein ∧ litDa { beispielDa with seiten := 12 } = .offen ∧ litDa { beispielDa with formUndSprache := false } = .offen ∧
    litDa { beispielDa with restrukturierungOderInsolvenz := true } = .nein ∧ litDa { beispielDa with zulassungUndFungibel := false } = .nein ∧
    litDa { beispielDa with dokumentHinterlegtUndVeroeffentlicht := false, seiten := 12 } = .nein := by decide

example : litDa { beispielDa with anzahl12Monate := 100 } = .ja := litDa_weniger_bleibt beispielDa 100 (by decide) (by decide)

example : litDa { beispielDa with anzahl12Monate := 300 } = .nein := litDa_genau_30_nein _ (by decide)

def beispielDb : AngabenDb := ⟨true, 18, false, false, true, 11, true⟩

example : litDb beispielDb = .ja ∧ litDb { beispielDb with monateZugelassen := 17 } = .nein ∧ litDb { beispielDb with seiten := 12 } = .offen ∧ litDb { beispielDb with formUndSprache := false } = .offen ∧
    litDb { beispielDb with uebernahmeVerschmelzungSpaltung := true } = .nein ∧ litDb { beispielDb with restrukturierungOderInsolvenz := true } = .nein ∧
    litDb { beispielDb with fungibel := false } = .nein ∧ litDb { beispielDb with dokumentHinterlegtUndVeroeffentlicht := false } = .nein := by decide

example : litDb { beispielDb with monateZugelassen := 17 } = .nein := litDb_grenze _ (by decide)

example : litDb beispielDb = .ja := litDb_ab_18 _ (by decide) rfl rfl rfl rfl (by decide) rfl

example : litE true false = .ja ∧ litE true true = .nein ∧ litE false false = .nein := by decide

def beispielF : AngabenF := { tauschangebot := true, dokument := true, dividendenwert := true, vorherFungibel := true, vorherGebilligt := false }

example : litF beispielF = .offen ∧ litF { beispielF with umgekehrterErwerb := .nein } = .ja ∧ litF { beispielF with umgekehrterErwerb := .ja } = .nein ∧
    litF { beispielF with vorherGebilligt := true, umgekehrterErwerb := .ja } = .ja ∧ litF { beispielF with vorherFungibel := false } = .nein ∧
    litF { beispielF with dokument := false } = .nein ∧ litF { beispielF with tauschangebot := false } = .nein := by decide

example : litF { beispielF with dividendenwert := false } = .nein := litF_nur_dividendenwerte _ rfl

def beispielG : AngabenG :=
  { verschmelzungOderSpaltung := true, dokument := true, dividendenwert := true, uebernehmendeZugelassen := true, gespalteneZugelassen := false,
    umgekehrterErwerb := .nein }

example : litG beispielG = .ja ∧ litG { beispielG with uebernehmendeZugelassen := false } = .nein ∧
    litG { beispielG with uebernehmendeZugelassen := false, gespalteneZugelassen := true } = .ja ∧
    litG { beispielG with umgekehrterErwerb := .offen } = .offen ∧ litG { beispielG with umgekehrterErwerb := .ja } = .nein ∧
    litG { beispielG with dokument := false } = .nein ∧ litG { beispielG with verschmelzungOderSpaltung := false } = .nein := by decide

example : litG { beispielG with dividendenwert := false } = .nein := litG_nur_dividendenwerte _ rfl

example : litH true true = .ja ∧ litH true false = .nein ∧ litH false true = .nein ∧ litI true true = .ja ∧ litI true false = .nein ∧ litI false true = .nein ∧
    litK true false = .ja ∧ litK true true = .nein ∧ litK false false = .nein := by decide

def beispielJ : AngabenJ := ⟨true, 14999999999, false, false⟩

example : litJ beispielJ = .ja ∧ litJ { beispielJ with gesamt12MonateCent := 15000000000 } = .nein ∧
    litJ { beispielJ with nachrangigKonvertibelAustauschbar := true } = .nein ∧ litJ { beispielJ with bezugsrechtOderDerivat := true } = .nein ∧
    litJ { beispielJ with nichtdividendenwertKreditinstitutDauernd := false } = .nein := by decide

example : litJ { beispielJ with gesamt12MonateCent := 15000000000 } = .nein := litJ_genau_150_mio_nein _ (by decide)

example : Weitere.keine.tatfrage ⟨2024, 12, 4⟩ = .nein ∧ Weitere.keine.tatfrage ⟨2024, 12, 3⟩ = .offen ∧
    ({} : Weitere).tatfrage ⟨2026, 12, 24⟩ = .offen ∧ ({ i := .ja } : Weitere).tatfrage ⟨2026, 12, 24⟩ = .ja ∧
    ({ Weitere.keine with k := .offen } : Weitere).tatfrage ⟨2026, 12, 24⟩ = .offen := by decide

example : Weitere.keine.tatfrage ⟨2024, 12, 3⟩ = .offen := weitere_vor_fassung_offen _ _ (by decide)

example : Weitere.keine.tatfrage ⟨2026, 12, 24⟩ = .nein := (weitere_nein_gdw _ _ (by decide)).2 rfl

example : ({ i := .ja } : Weitere).tatfrage ⟨2026, 12, 24⟩ = .ja := (weitere_ja_gdw _ _ (by decide)).2 (by decide)

/-- Kombination nach Abs 6: Alle Buchstaben einzeln verneint, die Kombination bejaht, ergibt `ja`. -/
example : ({ Weitere.keine with kombination := .ja } : Weitere).tatfrage ⟨2026, 12, 24⟩ = .ja := by decide

/-- Anschluss an das KMG: Acht Millionen Euro, 300 Personen, alle übrigen Tatbestände verneint ergibt die Pflicht nach dem Wortlaut; mit einem Mitarbeiterangebot (lit. i) und offener Rechtsfrage den Vorbehalt. -/
example :
    let a : Prospektpflicht.Angebot := ⟨.wertpapier, 800000000, 0, 0, 800000000, false, 50000, 0, false, 300⟩
    Prospektpflicht.prospektpflichtWertpapierMitVO a .offen (Weitere.keine.tatfrage ⟨2026, 12, 24⟩) = .prospektAnlageD ∧
    Prospektpflicht.prospektpflichtWertpapierMitVO a .offen (({ Weitere.keine with i := litI true true } : Weitere).tatfrage ⟨2026, 12, 24⟩) =
      .anlageDVorbehaltlichVO := by decide

end AustrianLawLean.KMG.ProspektVO
