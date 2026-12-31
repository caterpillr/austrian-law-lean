import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Spekulationsverbotsgesetz – K-SpvG (§§ 3 bis 17) mit der Durchführungsverordnung zum Vier-Augen-Prinzip

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026, Kärntner Spekulationsverbotsgesetz – K-SpvG (Gesetzesnummer `20000315`), Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Fassungen sind je Paragraph mit der Dokumentnummer genannt: § 3 (`LKT40020297`), § 4 (`LKT40012212`), § 5 (`LKT40012213`), § 6 (`LKT40020299`), § 7 (`LKT40012215`), § 9 (`LKT40012217`), § 12 (`LKT40020300`), § 16 (`LKT40012224`), § 17 (`LKT40012225`), Anlage 1 (`LKT40020298`). Die Fassungen von § 3, § 6 und § 12 gelten seit 1. Juli 2025; vorher galten die Fassungen vom 1. März 2018 (RIS-Abfrage mit Stand 1. Jänner 2024: § 3 Abs 2 ohne Jahresgrenze, § 6 mit fünf Formen, § 12 ohne Abs 7). Diese Vorfassungen sind als Stichtag in den Funktionen berücksichtigt, nicht als eigene Stand-Einträge. Dazu die Spekulationsverbotsgesetz-Durchführungsverordnung 2021 – K-SpvG-DV 2021 (Gesetzesnummer `20000521`): § 1 (`LKT40017592`), § 3 (`LKT40017594`), in Kraft seit 1. Mai 2021.

Zitate (Wortlaut der geltenden Fassung, gekürzt):
* **§ 4 Abs 1 K-SpvG:** „Darlehen oder Kredite dürfen nur aufgenommen werden, wenn sie auf Euro lauten. Dasselbe gilt für die Begebung von Anleihen und für den Abschluss von Leasingverträgen.“
* **§ 5 Abs 1 bis 3 K-SpvG:** „Ein derivatives Finanzgeschäft darf nur als Absicherungsgeschäft im Rahmen der Fremdfinanzierung abgeschlossen werden …“; „Das derivative Finanzgeschäft muss mit dem Grundgeschäft verbunden sein. Es darf zu keinem Zeitpunkt der entsprechenden Laufzeit einen höheren Nominalbetrag als das Grundgeschäft umfassen.“; „Die Laufzeit des derivativen Finanzgeschäfts darf jene des Grundgeschäfts nicht übersteigen …“
* **§ 7 K-SpvG:** „Fremdwährungsgeschäfte dürfen nicht abgeschlossen werden.“
* **§ 1 Abs 2 K-SpvG-DV 2021:** „Sicherzustellen ist weiters, dass kein Weisungszusammenhang zwischen den in Abs. 1 genannten Personen besteht.“
* **§ 3 Abs 1 K-SpvG-DV 2021:** „§ 9 Abs. 1 K-SpvG und § 1 dieser Verordnung gelten nicht für folgende Rechtsträger und Arten von Finanzgeschäften“
* **§ 12 Abs 1 K-SpvG:** „… haben jährlich einen Bericht … zu erstellen und bis zum 31. Mai des Folgejahres an die in den Abs. 3 bis 5 genannten Stellen zu übermitteln.“
* **§ 16 Abs 1 K-SpvG:** „… bis zum Ablauf des 30. Juni 2018 mitzuteilen ist …“ und „… spätestens bis zum Ablauf des 31. Dezember 2019 an die Bestimmungen dieses Gesetzes angepasst werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. 12. 2026 im RIS (Judikatur, Rechtssätze und Entscheidungstexte; Justiz, Vwgh, Lvwg, Vfgh): keine Treffer für ‚Spekulationsverbot‘ und ‚Finanzgebarung‘. Die Nachtabfrage zum Gesetzestitel ergab ebenfalls keinen Rechtssatz. Eine Rechtsprechung zu den Landesnormen ist damit nicht bekannt; Befunde zu den Lesarten sind Modelle, keine Auslegung durch ein Gericht.

## Geltungsbeginn

Das Gesetz ist seit 1. März 2018 in Kraft (RIS; § 15 Abs 1: Monatserster nach der Kundmachung) und gilt für Maßnahmen, die danach ergriffen
werden. Die Durchführungsverordnung 2021 ist seit 1. Mai 2021 in Kraft; eine frühere Verordnung zum Vier-Augen-Prinzip ist nicht gelesen.
Die Fassungen von § 3, § 6 und § 12 vom 1. Juli 2025 ergänzen die Jahresgrenze der Zwischenveranlagung, zwei Veranlagungsformen (Bundesschatz,
Pensionsdeckung) und Abs 7 des § 12 (Anlage 1 Art II Abs 2: erstmals für das Geschäftsjahr 2025). Die Funktionen, die davon abhängen, nehmen
einen Stichtag und antworten für Tage vor Inkrafttreten `offen`. Die übrigen Funktionen ohne Stichtag (§§ 4, 5, 7, 10) gelten für Geschäfte ab
dem 1. März 2018. Die Übergangsfristen der §§ 16 und 17 (30. Juni 2018, 31. Dezember 2019) sind abgelaufen; ein späterer Endtermin
(§ 16 Abs 2) oder eine Genehmigung mit Frist (§ 17 Abs 2) können weiterlaufen.

## Befunde

* **§ 4 Abs 1 (Euro):** Eine Fremdfinanzierung, die nicht auf Euro lautet, steht entgegen (`waehrungSteht`). Euro ist notwendig, nicht hinreichend.
* **§ 5 (Derivate):** Ein Derivat steht entgegen, wenn es nicht im Rahmen einer Fremdfinanzierung abgeschlossen ist, nicht mit dem Grundgeschäft verbunden ist, zu einem Zeitpunkt den Nominalbetrag übersteigt oder länger läuft als das Grundgeschäft (`derivatSteht`).
* **§ 6 (Veranlagungen):** Eine Form der Liste ist nur auf Euro zulässig; eine weitere Form braucht eine Verordnung und muss ebenfalls auf Euro lauten (`veranlagungSteht`).
* **§ 7 (Fremdwährung):** Fremdwährungsgeschäfte sind ausgeschlossen (`fremdwaehrungSteht`).
* **§ 9 mit der Verordnung 2021 (Vier-Augen):** Zwei Prüfer reichen nicht: Mindestens einer muss ausschließlich dem Front Office oder Back Office zugeordnet sein und es darf keinen Weisungszusammenhang geben. Ausgenommen sind, wenn sie ausschließlich die in § 3 Abs 1 der Verordnung genannten einfachen Geschäfte betreiben, Gemeinden unter 5 000 Einwohnern (Z 1) sowie Gemeinden, Gemeindeverbände und andere Rechtsträger außer dem Land (Z 2: Kapitalmarktdarlehen und Leasing höchstens drei im Jahr, genehmigt und berichtet) (`dvAusnahme`, `vierAugenSteht`).
* **§ 12 (Bericht):** Land, Rechtsträger nach § 1 Abs 1 Z 3 und sichergestellte Rechtsträger berichten bis 31. Mai des Folgejahres; Gemeinden weisen die Angaben als Beilage zum Rechnungsabschluss aus (`berichtRechtzeitig`).
* **§§ 16 und 17 (Übergang):** Nach dem 31. Dezember 2019 hängt eine Rollierung an einem späteren Endtermin mit Anhörung, eine nicht entsprechende Veranlagung an der Genehmigung; der Bestandsschutz gilt nur für Gemeinden und Rechtsträger nach § 1 Abs 1 Z 3 (`uebergangRollierung`, `fortsetzungVeranlagungSteht`).

## Annahmen

* Die Funktionen gelten nur für Finanzgeschäfte, die unter das Gesetz fallen (§ 1; nach § 2 Abs 2 nicht die Bereitstellung von Mitteln an eigene Unternehmen mit mindestens 50 % Beteiligung aus strategischen Gründen).
* Die Tatsachen (Währung, Rating, Verbundenheit, Nominale, Laufzeit, Prüfer, Einwohnerzahl, Geschäfte) sind Eingaben. Wertungen sind `Wertung`, ohne Voreinstellung.
* Lesart zu § 3 Abs 2: Ob die Befugnis zur Zwischenveranlagung auch eine Kreditaufnahme zu diesem Zweck deckt, sagt der Text nicht; das Modell antwortet dort höchstens `offen`.
* Lesart zu § 4 Abs 2 („unbeschadet des § 5“): Eine derivative Komponente eines Darlehens ist nach § 5 zulässig, wenn § 5 erfüllt ist.
* Lesart zu § 5 Abs 3: Nur das Ende der Laufzeit wird verglichen, nicht der Beginn.
* Lesart zu § 12 Abs 1 und § 17 Abs 3: Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt, sagt das Gesetz nicht; bis zum rechnerischen Tag `ja`, nach dem verschobenen `nein`, dazwischen `offen`. Die Hemmung im Frühjahr 2020 (COVID-19-VwBG) betrifft behördliche Verfahren, nicht diese Berichtspflicht.
* Lesart zu § 3 Abs 1 Z 1 und 2 der Verordnung: „ausschließlich nachstehende Finanzgeschäfte“ meint alle Geschäfte des Rechtsträgers, jedes aus der Liste der Literae (auch gemischt).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 3 Abs 2 Satz 2 „Davon unberührt bleibt die Befugnis“ (siehe Annahmen).
* § 4 Abs 2 „unbeschadet des § 5“ (siehe Annahmen).

## Nicht modelliert

* § 1 (Anwendungsbereich: Teilsektoren nach ESVG) und § 1 Abs 2 (Pflicht zur Einwirkung auf Beteiligungen): Wertungen ohne Rechtsfolge im Modell.
* § 2 (Begriffe): Tatsachenfragen, Eingaben.
* § 3 Abs 1 (risikoavers): Grundsatz ohne Rechenregel.
* § 5 Abs 4 (Anzeige an die Landesregierung): Pflicht ohne Frist und Folge.
* § 8 (Qualifikation) und § 2 der Verordnung (Zuverlässigkeit): Wertungen; in `zweiQualifiziertUnabhaengig` enthalten.
* § 9 Abs 2 (Gemeindeverband darf Bedienstete der Gemeinden betrauen): Befugnis.
* § 10 Abs 1 (Heranziehung Dritter nur bei Gewähr: eine Wertung ohne Rechenregel), § 10 Abs 2 (Verordnung über Dritte), § 11 (strategische Jahresplanung), § 13 (Verordnungsermächtigung), § 14 (eigener Wirkungsbereich).
* § 12 Abs 2 bis 6 im Übrigen (Veröffentlichung, Übermittlung an Landtag und Rechnungshof): Pflichten ohne eigene Fristen.
* §§ 4 bis 10 der Verordnung (Risikoarten, Liquiditätsplanung, Vertragsmuster): Sorgfaltsmaßstäbe ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 6, 7, 9, 10, 12, 16, 17 K-SpvG, §§ 1 und 3 K-SpvG-DV 2021 (Kärnten) | `ktnspvg_bericht_gemeinde_ohne_datum`, `ktnspvg_dv_land_nie_ausgenommen`, `ktnspvg_nominal_ueberschreitung`

namespace AustrianLawLean.KtnSpvG.Gesetz

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Rechtsträger nach § 1 Abs 1 K-SpvG: das Land (Z 1), Gemeinden (Z 2), Gemeindeverbände (Z 2), sonstige Rechtsträger der Teilsektoren (Z 3) und
sonstige Rechtsträger, bei denen die Einhaltung der Vorgaben nach § 1 Abs 2 sichergestellt worden ist. -/
inductive Traeger where
  | land
  | gemeinde
  | gemeindeverband
  | sonstigerZ3
  | sichergestellt
  deriving DecidableEq, Repr

/-- § 15 Abs 1 K-SpvG: Inkrafttreten (RIS: 1. März 2018). -/
def inkraft : Datum := { jahr := 2018, monat := 3, tag := 1 }

/-- Inkrafttreten der K-SpvG-DV 2021 (§ 11: Monatserster nach der Kundmachung; RIS: 1. Mai 2021). -/
def inkraftDV : Datum := { jahr := 2021, monat := 5, tag := 1 }

/-! ## § 3 und § 4: Risikoaverse Finanzgebarung, Fremdfinanzierung -/

/-- § 4 Abs 1 Satz 1 und Satz 2 K-SpvG: Darlehen, Kredite, Anleihen und Leasingverträge dürfen nur in Euro begeben werden.
Die Vorschrift steht nicht entgegen (`ja`) oder steht entgegen (`nein`). Euro ist eine notwendige Bedingung: `ja`
bedeutet nur, dass diese Vorschrift nicht entgegensteht, nicht dass die Aufnahme zulässig ist.
@key 20000315/p4/abs1 -/
def waehrungSteht (euro : Bool) : Wertung := ofBool euro

/-- § 4 Abs 2 K-SpvG („unbeschadet des § 5“): Ein Darlehen oder Kredit darf keine derivative Komponente enthalten, außer das
Derivat erfüllt § 5. Lesart (Annahme des Modells): „unbeschadet“ lässt § 5 unberührt, es erlaubt die Komponente also nur im Rahmen des § 5.
Ohne derivative Komponente steht die Vorschrift nicht entgegen.
@key 20000315/p4/abs2 -/
def darlehenDerivatSteht (derivativ : Bool) (nachPara5 : Wertung) : Wertung :=
  if derivativ then nachPara5 else ja

/-- § 3 Abs 2 K-SpvG: „Zum Zweck der Veranlagung sind die Aufnahme von Darlehen oder Krediten und die Begebung von Anleihen unzulässig.“
Satz 2 lässt die Befugnis zur Zwischenveranlagung liquider Mittel „unberührt“; ob damit eine Aufnahme zu diesem Zweck gedeckt ist, sagt der
Text nicht. Darum heißt es bei einem Veranlagungszweck `nein`, wenn die Ausnahme ausscheidet, sonst `offen`, nie `ja`.
@key 20000315/p3/abs2
@nicht-modelliert 20000315/p3/abs1: Grundsatz der Risikoaversion ohne Rechenregel (Minimierung der Risiken vor Ertrag). -/
def veranlagungszweckSteht (zumZweckVeranlagung : Bool) (zwischenveranlagung : Wertung) : Wertung :=
  if zumZweckVeranlagung then und zwischenveranlagung offen else ja

/-- § 3 Abs 2 Satz 2 K-SpvG: Zwischenveranlagung liquider Mittel, kurzfristig und nach Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit; seit
1. Juli 2025 zusätzlich „ein Jahr nicht übersteigend“ (Lesart: Ende spätestens am Jahrestag, `Datum.plusJahre`). Vor Inkrafttreten `offen`.
@key 20000315/p3/abs2 -/
def zwischenveranlagungSteht (liquid : Bool) (kurzfristig : Wertung) (beginn ende stichtag : Datum) (sparsam : Wertung) : Wertung :=
  let jahresgrenze : Bool :=
    if Datum.le ({ jahr := 2025, monat := 7, tag := 1 } : Datum) stichtag then
      Datum.le ende (Datum.plusJahre beginn 1)
    else true
  if Datum.lt stichtag inkraft then offen
  else und (ofBool liquid) (und kurzfristig (und (ofBool jahresgrenze) sparsam))

theorem ktnspvg_zwischen_ein_jahr :
    zwischenveranlagungSteht true ja ⟨2026, 1, 10⟩ ⟨2027, 1, 10⟩ ⟨2026, 1, 10⟩ ja = ja ∧
    zwischenveranlagungSteht true ja ⟨2026, 1, 10⟩ ⟨2027, 1, 11⟩ ⟨2026, 1, 10⟩ ja = nein ∧
    zwischenveranlagungSteht true ja ⟨2024, 1, 10⟩ ⟨2034, 1, 10⟩ ⟨2024, 1, 10⟩ ja = ja ∧
    zwischenveranlagungSteht true nein ⟨2024, 1, 10⟩ ⟨2034, 1, 10⟩ ⟨2024, 1, 10⟩ ja = nein ∧
    zwischenveranlagungSteht true ja ⟨2018, 1, 10⟩ ⟨2018, 3, 1⟩ ⟨2018, 2, 28⟩ ja = offen ∧
    veranlagungszweckSteht true ja = offen ∧ veranlagungszweckSteht true nein = nein ∧ veranlagungszweckSteht false nein = ja := by decide

/-! ## § 5: Derivative Finanzgeschäfte -/

/-- Tatsachen eines derivativen Finanzgeschäfts (§ 5 Abs 1 bis 3 K-SpvG). Jedes Feld ist Pflicht; es gibt keine Voreinstellung. -/
structure Derivat where
  /-- Abschluss als Absicherungsgeschäft im Rahmen der Fremdfinanzierung (§ 5 Abs 1 erster Teil). -/
  imRahmenFremdfinanzierung : Bool
  /-- Dient es dazu, Zinsänderungs- oder andere Marktrisiken eines Grundgeschäfts zu begrenzen (§ 5 Abs 1 zweiter Teil). Wertung. -/
  begrenztRisiko : Wertung
  /-- Ist das Derivat mit dem Grundgeschäft verbunden (§ 5 Abs 2 Satz 1). -/
  mitGrundgeschaeftVerbunden : Bool
  /-- Paare (Nominalbetrag des Derivats, Nominalbetrag des Grundgeschäfts) in Cent, je Zeitpunkt der Laufzeit (§ 5 Abs 2 Satz 2). -/
  nominale : List (Nat × Nat)
  /-- Ende der Laufzeit des Derivats (§ 5 Abs 3). -/
  derivatEnde : Datum
  /-- Ende der Laufzeit des Grundgeschäfts (§ 5 Abs 3). -/
  grundgeschaeftEnde : Datum

/-- § 5 Abs 2 Satz 2 K-SpvG: „zu keinem Zeitpunkt … einen höheren Nominalbetrag als das Grundgeschäft“. Alle Zeitpunkte müssen passen. -/
def nominalNichtHoeher (paare : List (Nat × Nat)) : Bool :=
  paare.all (fun p => decide (p.1 ≤ p.2))

/-- § 5 Abs 2 Satz 2 als Ergebnis: Eine leere Liste von Zeitpunkten belegt nichts (`offen`). -/
def nominalSteht (paare : List (Nat × Nat)) : Wertung :=
  if paare.isEmpty then offen else ofBool (nominalNichtHoeher paare)

/-- § 5 Abs 1 bis 3 K-SpvG: Das Derivat steht nicht entgegen, wenn alle Voraussetzungen erfüllt sind. Die Voraussetzungen sind
notwendig (`darf nur`), darum folgt aus ihrer Erfüllung nur `ja` für diese Vorschriften; der Zweck (Wertung) bleibt offen,
wo der Wortlaut ihn nicht selbst feststellt. Die Laufzeit wird nur am Ende verglichen (Lesart: Der Beginn ist nicht Teil der Regel).
@key 20000315/p5/abs1
@key 20000315/p5/abs2
@key 20000315/p5/abs3
@nicht-modelliert 20000315/p5/abs4: Anzeige an die Landesregierung; das Gesetz setzt weder Frist noch Folge. -/
def derivatSteht (d : Derivat) : Wertung :=
  und (ofBool d.imRahmenFremdfinanzierung)
    (und d.begrenztRisiko
      (und (ofBool d.mitGrundgeschaeftVerbunden)
        (und (nominalSteht d.nominale)
          (ofBool (Datum.le d.derivatEnde d.grundgeschaeftEnde)))))

/-- **Befund (§ 5 Abs 1):** Ohne Absicherung im Rahmen der Fremdfinanzierung steht das Derivat entgegen, welche Wertung auch zum Zweck und zu den übrigen Merkmalen besteht. -/
theorem ktnspvg_derivat_ohne_fremdfinanzierung_steht_entgegen (d : Derivat) (h : d.imRahmenFremdfinanzierung = false) :
    derivatSteht d = nein := by
  unfold derivatSteht
  rw [h]
  rfl

/-- **Befund (§ 5 Abs 2 Satz 2):** Übersteigt der Nominalbetrag des Derivats den des Grundgeschäfts auch nur zu einem Zeitpunkt, steht es entgegen. -/
theorem ktnspvg_nominal_ueberschreitung (d : Derivat) (h : nominalSteht d.nominale = nein)
    (hf : d.imRahmenFremdfinanzierung = true) (hz : d.begrenztRisiko = ja)
    (hv : d.mitGrundgeschaeftVerbunden = true) :
    derivatSteht d = nein := by
  unfold derivatSteht
  rw [hf, hz, hv, h]
  rfl

/-- **Befund (§ 5 Abs 3):** Endet das Derivat nach dem Grundgeschäft, steht es entgegen. -/
theorem laufzeit_ueber_grundgeschaeft_steht_entgegen (d : Derivat)
    (hf : d.imRahmenFremdfinanzierung = true) (hz : d.begrenztRisiko = ja)
    (hv : d.mitGrundgeschaeftVerbunden = true) (hn : nominalSteht d.nominale = ja)
    (hl : Datum.le d.derivatEnde d.grundgeschaeftEnde = false) :
    derivatSteht d = nein := by
  unfold derivatSteht
  rw [hf, hz, hv, hn, hl]
  rfl

/-- Nicht-Leerheit: Ein Zinsswap zur Absicherung eines Kredits, gleich hoher Nominalbetrag zu jedem Zeitpunkt, beide enden am 30. Juni 2030: steht nicht entgegen. Ein Derivat mit Nominale 101 gegen 100 an einem Zeitpunkt steht entgegen. -/
def beispielSwap : Derivat :=
  { imRahmenFremdfinanzierung := true, begrenztRisiko := ja, mitGrundgeschaeftVerbunden := true,
    nominale := [(100, 100), (80, 100)], derivatEnde := { jahr := 2030, monat := 6, tag := 30 },
    grundgeschaeftEnde := { jahr := 2030, monat := 6, tag := 30 } }

def beispielSwapUeberNominal : Derivat :=
  { beispielSwap with nominale := [(100, 100), (101, 100)] }

theorem ktnspvg_beispiel_swap_steht_nicht_entgegen : derivatSteht beispielSwap = ja := by decide

theorem ktnspvg_beispiel_swap_ueber_nominal : derivatSteht beispielSwapUeberNominal = nein := by decide

example : derivatSteht beispielSwapUeberNominal = nein :=
  ktnspvg_nominal_ueberschreitung _ (by decide) rfl rfl rfl

theorem ktnspvg_beispiel_swap_ohne_zeitpunkte : derivatSteht { beispielSwap with nominale := [] } = offen := by decide

/-! ## § 6: Veranlagungen -/

/-- Die Veranlagungsformen des § 6 Abs 1 Z 1 bis 7 K-SpvG sowie die übrigen Formen (Abs 2, Verordnung). -/
inductive Veranlagung where
  /-- Sicht- und Spareinlagen (Z 1). -/
  | sichtSpareinlagen
  /-- Termineinlagen (Z 2). -/
  | termineinlagen
  /-- Anleihen inländischer oder vergleichbarer ausländischer Gebietskörperschaften mit Mindestrating (Z 3 lit a). -/
  | anleiheGebietskoerperschaft
  /-- Anleihen inländischer Fonds und juristischer Personen öffentlichen Rechts mit Garantie (Z 3 lit b). -/
  | anleiheOeffentlichRechtlich
  /-- Pfandbriefe (Z 4). -/
  | pfandbrief
  /-- Kurzfristige Darlehen und Kredite an Rechtsträger im Sinne des § 1 (Z 5). -/
  | kurzfristigesDarlehen
  /-- Veranlagungen direkt bei der Republik, vertreten durch die Bundesfinanzierungsagentur (Z 6; seit 1. Juli 2025). -/
  | bundesfinanzagentur
  /-- Wertpapiere zur Deckung von Pensionsrückstellungen (Z 7; seit 1. Juli 2025). -/
  | pensionsdeckung
  /-- Jede andere Form; nur zulässig, wenn eine Verordnung nach Abs 2 sie erlaubt. -/
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen zu einer Veranlagung. Alle Felder sind Pflicht. -/
structure VeranlagungsFakten where
  /-- Lauten Anlage und Veranlagung auf Euro (Abs 1, Eingangssatz: „in Euro zulässig“). -/
  euro : Bool
  /-- Rückzahlung zum Nominale am Ende der Laufzeit (Abs 1 Z 3). -/
  nominale : Bool
  /-- Mindestrating „investment grade“ (Z 3 lit a und Z 4; Wertung, weil „vergleichbar“ und das Rating umstritten sein kann). -/
  investmentGrade : Wertung
  /-- Emittent nach Z 3 lit b: inländischer Fonds oder juristische Person öffentlichen Rechts oder Gesellschaft im Mehrheitseigentum einer
  inländischen Gebietskörperschaft. -/
  emittentLitB : Bool
  /-- Garantie der inländischen Gebietskörperschaft für die Anleihe (Z 3 lit b). -/
  garantie : Bool
  /-- Pfandbrief nach österreichischem Recht (Z 4). -/
  oesterreichischesRecht : Bool
  /-- Kurzfristigkeit des Darlehens oder Kredits (Z 5; Wertung). -/
  kurzfristig : Wertung
  /-- Darlehensnehmer ist ein Rechtsträger nach § 1 Abs 1 Z 3 (Z 5 erster Fall). -/
  nehmerZ3 : Bool
  /-- Darlehensnehmer ist ein sonstiger Rechtsträger mit Sitz in Kärnten (Z 5 zweiter Fall). -/
  nehmerSitzKaernten : Bool
  /-- Beim sonstigen Rechtsträger ist die Einhaltung der Vorgaben nach § 1 Abs 2 sichergestellt (Z 5). -/
  vorgabenSichergestellt : Wertung
  /-- Wertpapier im Sinn des § 14 Abs 7 Z 4 EStG 1988 (Z 7). -/
  wertpapierEStG : Bool
  /-- Zweck: erforderliche Wertpapierdeckung für Pensionsrückstellungen nach § 14 Abs 6 und 7 EStG 1988 (Z 7). -/
  pensionszweck : Bool

/-- Seit wann die Liste des § 6 Abs 1 Z 6 und 7 gilt (Fassung vom 1. Juli 2025). -/
def fassungListeAb : Datum := { jahr := 2025, monat := 7, tag := 1 }

/-- § 6 Abs 1 und 2 K-SpvG: Die Veranlagung steht nicht entgegen, wenn sie zur Liste gehört und deren Voraussetzungen erfüllt sind. Eine
weitere Form braucht eine Verordnung nach Abs 2 („sofern diese … auf Euro lauten“); `verordnung` sagt, ob es eine gibt (nicht gelesen:
`offen`). Z 6 und Z 7 gibt es erst seit 1. Juli 2025. Vor Inkrafttreten des Gesetzes `offen`.
@key 20000315/p6/abs1
@key 20000315/p6/abs2 -/
def veranlagungSteht (v : Veranlagung) (f : VeranlagungsFakten) (verordnung : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag inkraft then offen else
  match v with
  | .sichtSpareinlagen => ofBool f.euro
  | .termineinlagen => ofBool f.euro
  | .anleiheGebietskoerperschaft => und (ofBool f.euro) (und (ofBool f.nominale) f.investmentGrade)
  | .anleiheOeffentlichRechtlich =>
      und (ofBool f.euro) (und (ofBool f.nominale) (und (ofBool f.emittentLitB) (ofBool f.garantie)))
  | .pfandbrief => und (ofBool f.euro) (oder (ofBool f.oesterreichischesRecht) f.investmentGrade)
  | .kurzfristigesDarlehen =>
      und (ofBool f.euro) (und f.kurzfristig
        (oder (ofBool f.nehmerZ3) (und (ofBool f.nehmerSitzKaernten) f.vorgabenSichergestellt)))
  | .bundesfinanzagentur =>
      if Datum.le fassungListeAb stichtag then ofBool f.euro else und (ofBool f.euro) verordnung
  | .pensionsdeckung =>
      if Datum.le fassungListeAb stichtag then
        und (ofBool f.euro) (und (ofBool f.wertpapierEStG) (ofBool f.pensionszweck))
      else und (ofBool f.euro) verordnung
  | .andere => und (ofBool f.euro) verordnung

/-- **Befund (§ 6 Abs 1 und 2):** Ab Inkrafttreten steht jede Veranlagung, die nicht auf Euro lautet, entgegen, in jeder Form und auch mit
einer Verordnung. -/
theorem ktnspvg_veranlagung_ohne_euro_nein (v : Veranlagung) (f : VeranlagungsFakten) (verordnung : Wertung) (s : Datum)
    (h : f.euro = false) (hs : Datum.lt s inkraft = false) : veranlagungSteht v f verordnung s = nein := by
  cases v <;> simp [veranlagungSteht, h, hs, ofBool, und]

/-- **Befund (§ 6 Abs 1 Z 6):** Vor dem 1. Juli 2025 war die Bundesfinanzierungsagentur keine eigene Listenform; die Form hing an der Verordnung. -/
theorem ktnspvg_bund_vor_2025_nur_verordnung (f : VeranlagungsFakten) (verordnung : Wertung) (h : f.euro = true) :
    veranlagungSteht .bundesfinanzagentur f verordnung { jahr := 2025, monat := 6, tag := 30 } = verordnung := by
  cases verordnung <;> simp [veranlagungSteht, h, ofBool, und, inkraft, fassungListeAb, Datum.lt, Datum.le]

/-- Nicht-Leerheit: Eine Sichteinlage in Euro steht nicht entgegen; eine Anleihe ohne Nominalrückzahlung steht entgegen; eine Anleihe einer Gemeinde mit Rating unbestimmt ist offen. -/
def beispielFakten : VeranlagungsFakten :=
  { euro := true, nominale := true, investmentGrade := ja, emittentLitB := true, garantie := false,
    oesterreichischesRecht := true, kurzfristig := ja, nehmerZ3 := false, nehmerSitzKaernten := true,
    vorgabenSichergestellt := ja, wertpapierEStG := true, pensionszweck := true }

example : veranlagungSteht .sichtSpareinlagen { beispielFakten with euro := false } ja ⟨2026, 1, 1⟩ = nein :=
  ktnspvg_veranlagung_ohne_euro_nein _ _ _ _ rfl (by decide)

theorem ktnspvg_beispiel_formen :
    veranlagungSteht .anleiheOeffentlichRechtlich { beispielFakten with garantie := true, nehmerSitzKaernten := false } nein ⟨2026, 1, 1⟩ = ja ∧
    veranlagungSteht .anleiheOeffentlichRechtlich beispielFakten nein ⟨2026, 1, 1⟩ = nein ∧
    veranlagungSteht .kurzfristigesDarlehen { beispielFakten with nehmerZ3 := true, vorgabenSichergestellt := nein } nein ⟨2026, 1, 1⟩ = ja ∧
    veranlagungSteht .kurzfristigesDarlehen { beispielFakten with vorgabenSichergestellt := nein } nein ⟨2026, 1, 1⟩ = nein ∧
    veranlagungSteht .pensionsdeckung beispielFakten nein ⟨2025, 7, 1⟩ = ja ∧
    veranlagungSteht .pensionsdeckung beispielFakten nein ⟨2025, 6, 30⟩ = nein ∧
    veranlagungSteht .sichtSpareinlagen beispielFakten nein ⟨2018, 2, 28⟩ = offen := by decide

theorem beispiel_sicht_ja :
    veranlagungSteht .sichtSpareinlagen beispielFakten offen { jahr := 2026, monat := 1, tag := 1 } = ja := by decide

theorem beispiel_andere_ohne_verordnung :
    veranlagungSteht .andere beispielFakten nein { jahr := 2026, monat := 1, tag := 1 } = nein := by decide

theorem beispiel_rating_offen :
    veranlagungSteht .anleiheGebietskoerperschaft { beispielFakten with investmentGrade := offen } offen
      { jahr := 2026, monat := 1, tag := 1 } = offen := by decide

/-! ## § 7: Fremdwährungsgeschäfte -/

/-- § 7 K-SpvG: „Fremdwährungsgeschäfte dürfen nicht abgeschlossen werden.“ Ein Geschäft in Fremdwährung ist ausgeschlossen, ohne Ausnahme im Gesetz. -/
def fremdwaehrungSteht (fremdwaehrungsGeschaeft : Bool) : Wertung :=
  ofBool (!fremdwaehrungsGeschaeft)

theorem fremdwaehrung_ausgeschlossen : fremdwaehrungSteht true = nein := rfl

/-! ## § 9 und K-SpvG-DV 2021: Vier-Augen-Prinzip -/

/-- Wie die Prüfung vor dem Abschluss organisiert ist. -/
structure Pruefung where
  /-- Mindestens zwei qualifizierte Personen (§ 8) prüfen und wählen unabhängig voneinander (§ 9 Abs 1 Satz 1). -/
  zweiQualifiziertUnabhaengig : Bool
  /-- Begründete und dokumentierte Empfehlung an das zuständige Organ (§ 9 Abs 1 Satz 2 und 3). -/
  empfehlungBegruendetDokumentiert : Bool
  /-- Mindestens eine Person ist ausschließlich dem Front Office oder dem Back Office zugeordnet (§ 1 Abs 1 K-SpvG-DV). -/
  eineFrontOderBackOffice : Bool
  /-- Kein Weisungszusammenhang zwischen den Personen (§ 1 Abs 2 K-SpvG-DV). -/
  keinWeisungszusammenhang : Bool

/-- Alle Anforderungen des § 9 Abs 1 K-SpvG und des § 1 K-SpvG-DV. -/
def Pruefung.erfuellt (p : Pruefung) : Bool :=
  p.zweiQualifiziertUnabhaengig && p.empfehlungBegruendetDokumentiert && p.eineFrontOderBackOffice && p.keinWeisungszusammenhang

/-- Die Finanzgeschäfte, nach denen § 3 Abs 1 K-SpvG-DV unterscheidet. -/
inductive Geschaeft where
  /-- Darlehen oder Kredit von der Republik Österreich oder einer sonstigen Körperschaft öffentlichen Rechts. -/
  | darlehenOeffentlich
  /-- Darlehen oder Kredit vom Kapitalmarkt oder Leasingvertrag. -/
  | darlehenMarktOderLeasing
  /-- Kurzfristiges Darlehen an einen Rechtsträger im Mehrheitseigentum der Gemeinde. -/
  | kurzDarlehenEigeneGesellschaft
  /-- Veranlagung nach § 6 Abs 1 Z 1, 2 oder 4 K-SpvG oder eine in einer Verordnung nach § 6 Abs 2 als risikoarm bezeichnete Form. -/
  | veranlagungRisikoarm
  /-- Jedes andere Finanzgeschäft (etwa Anleihen, Derivate). -/
  | sonstig
  deriving DecidableEq, Repr

/-- Tatsachen für die Ausnahme des § 3 Abs 1 K-SpvG-DV. -/
structure DVFakten where
  traeger : Traeger
  /-- Einwohnerzahl der Gemeinde. -/
  einwohner : Nat
  /-- Alle Arten von Finanzgeschäften, die der Rechtsträger betreibt. -/
  geschaefte : List Geschaeft
  /-- Transaktionen am Kapitalmarkt und Leasingverträge im Jahr. -/
  marktTransaktionenImJahr : Nat
  /-- Ein Aufsichtsorgan oder die Eigentümerversammlung genehmigt sie vor Abschluss. -/
  vorabGenehmigt : Bool
  /-- Diesen Gremien wird nach Abschluss zeitnah berichtet. -/
  zeitnahBerichtet : Bool

/-- § 3 Abs 1 Z 1 lit a bis c K-SpvG-DV (kleine Gemeinden). -/
def inZ1 : Geschaeft → Bool
  | .sonstig => false
  | _ => true

/-- § 3 Abs 1 Z 2 lit a bis c K-SpvG-DV (höchstens drei genehmigte und berichtete Transaktionen am Kapitalmarkt oder Leasingverträge). -/
def inZ2 (d : DVFakten) : Geschaeft → Bool
  | .darlehenOeffentlich => true
  | .darlehenMarktOderLeasing => decide (d.marktTransaktionenImJahr ≤ 3) && d.vorabGenehmigt && d.zeitnahBerichtet
  | .veranlagungRisikoarm => true
  | _ => false

/-- § 3 Abs 1 K-SpvG-DV: Gemeinden „mit weniger als 5.000 Einwohnern“ nach Z 1; Gemeinden, Gemeindeverbände, sonstige Rechtsträger nach Z 3 und
sichergestellte Rechtsträger nach Z 2; das Land nie. Gemeindeverbände haben die Ausnahme der Z 1 nicht. Vor dem 1. Mai 2021 und ohne genannte Geschäfte `offen`.
@key 20000521/p3/abs1
@key 20000315/p9/abs3
@nicht-modelliert 20000521/p3/abs2: In der Liste aller Geschäfte enthalten: ein anderes Geschäft schließt die Ausnahme aus. -/
def dvAusnahme (d : DVFakten) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag inkraftDV || d.geschaefte.isEmpty then offen
  else match d.traeger with
    | .land => nein
    | .gemeinde => ofBool ((decide (d.einwohner < 5000) && d.geschaefte.all inZ1) || d.geschaefte.all (inZ2 d))
    | _ => ofBool (d.geschaefte.all (inZ2 d))

/-- § 9 Abs 1 und 3 K-SpvG mit §§ 1 und 3 K-SpvG-DV: steht nicht entgegen, wenn die Prüfung alle Anforderungen erfüllt oder die Ausnahme
gilt. Vor dem 1. Mai 2021 `offen`, weil die damalige Verordnung nicht gelesen ist.
@key 20000315/p9/abs1
@key 20000521/p1/abs1
@key 20000521/p1/abs2
@nicht-modelliert 20000315/p9/abs2: Befugnis des Gemeindeverbands, Bedienstete zu betrauen (keine Pflicht). -/
def vierAugenSteht (p : Pruefung) (d : DVFakten) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag inkraftDV then offen else oder (ofBool p.erfuellt) (dvAusnahme d stichtag)

/-- **Befund (§ 3 Abs 1 K-SpvG-DV):** Das Land ist nie ausgenommen. -/
theorem ktnspvg_dv_land_nie_ausgenommen (d : DVFakten) (s : Datum) (h : d.traeger = .land)
    (hs : Datum.lt s inkraftDV = false) (hg : d.geschaefte.isEmpty = false) : dvAusnahme d s = nein := by
  simp [dvAusnahme, h, hs, hg]

/-- Eine Gemeinde mit 4 999 Einwohnern, die nur Darlehen aufnimmt. -/
def beispielGemeinde : DVFakten :=
  { traeger := .gemeinde, einwohner := 4999, geschaefte := [.darlehenMarktOderLeasing], marktTransaktionenImJahr := 10,
    vorabGenehmigt := false, zeitnahBerichtet := false }

example : dvAusnahme { beispielGemeinde with traeger := .land } ⟨2026, 1, 1⟩ = nein :=
  ktnspvg_dv_land_nie_ausgenommen _ _ rfl (by decide) rfl

theorem ktnspvg_dv_grenzen :
    dvAusnahme beispielGemeinde ⟨2026, 1, 1⟩ = ja ∧
    dvAusnahme { beispielGemeinde with einwohner := 5000 } ⟨2026, 1, 1⟩ = nein ∧
    dvAusnahme { beispielGemeinde with einwohner := 5000, marktTransaktionenImJahr := 3, vorabGenehmigt := true, zeitnahBerichtet := true } ⟨2026, 1, 1⟩ = ja ∧
    dvAusnahme { beispielGemeinde with einwohner := 5000, marktTransaktionenImJahr := 4, vorabGenehmigt := true, zeitnahBerichtet := true } ⟨2026, 1, 1⟩ = nein ∧
    dvAusnahme { beispielGemeinde with geschaefte := [.darlehenMarktOderLeasing, .sonstig] } ⟨2026, 1, 1⟩ = nein ∧
    dvAusnahme { beispielGemeinde with geschaefte := [] } ⟨2026, 1, 1⟩ = offen ∧
    dvAusnahme { beispielGemeinde with traeger := .gemeindeverband } ⟨2026, 1, 1⟩ = nein ∧
    dvAusnahme beispielGemeinde ⟨2021, 4, 30⟩ = offen ∧ dvAusnahme beispielGemeinde ⟨2021, 5, 1⟩ = ja := by decide

theorem ktnspvg_vier_augen_front_office :
    vierAugenSteht ⟨true, true, true, true⟩ { beispielGemeinde with traeger := .land } ⟨2026, 1, 1⟩ = ja ∧
    vierAugenSteht ⟨true, true, false, true⟩ { beispielGemeinde with traeger := .land } ⟨2026, 1, 1⟩ = nein ∧
    vierAugenSteht ⟨true, true, true, false⟩ { beispielGemeinde with traeger := .land } ⟨2026, 1, 1⟩ = nein ∧
    vierAugenSteht ⟨true, false, true, true⟩ { beispielGemeinde with traeger := .land } ⟨2026, 1, 1⟩ = nein ∧
    vierAugenSteht ⟨false, false, false, false⟩ beispielGemeinde ⟨2026, 1, 1⟩ = ja ∧
    vierAugenSteht ⟨true, true, true, true⟩ beispielGemeinde ⟨2020, 1, 1⟩ = offen := by decide

/-! ## § 12: Berichtspflicht -/

/-- § 12 Abs 1 K-SpvG: „bis zum 31. Mai des Folgejahres“. -/
def berichtFrist (geschaeftsjahr : Nat) : Datum :=
  { jahr := geschaeftsjahr + 1, monat := 5, tag := 31 }

/-- § 12 Abs 1 und 6 K-SpvG: Ist der Bericht am Tag `tag` rechtzeitig übermittelt? Die Frist des Abs 1 trifft nur die Rechtsträger nach § 1 Abs 1
Z 1 und 3 und die sichergestellten Rechtsträger; Gemeinden leiten die Angaben mit dem Rechnungsabschluss weiter (Abs 6), dafür nennt die
Bestimmung kein Datum (`none`). Für Geschäftsjahre vor 2018 (das Gesetz gilt seit 1. März 2018) `offen`. Zum freien Tag siehe die Annahmen (Lesart).
@key 20000315/p12/abs1
@key 20000315/p12/abs6
@nicht-modelliert 20000315/p12/abs2: Veröffentlichung auf der Homepage; Pflicht ohne eigene Frist.
@nicht-modelliert 20000315/p12/abs3: Übermittlung des Landesberichts an Landtag und Landesrechnungshof; Empfänger, keine Rechenregel.
@nicht-modelliert 20000315/p12/abs4: Empfänger des Berichts landesnaher Rechtsträger; keine eigene Frist.
@nicht-modelliert 20000315/p12/abs5: Empfänger des Berichts der übrigen Rechtsträger; keine eigene Frist. -/
def berichtRechtzeitig (t : Traeger) (geschaeftsjahr : Nat) (tag : Datum) : Option Wertung :=
  if t = .gemeinde ∨ t = .gemeindeverband then none
  else if geschaeftsjahr < 2018 then some offen
  else some (rechtzeitigMitOderOhneVerschiebung (berichtFrist geschaeftsjahr) tag)

/-- **Befund (§ 12 Abs 6):** Für Gemeinden nennt § 12 kein Datum. -/
theorem ktnspvg_bericht_gemeinde_ohne_datum (j : Nat) (tag : Datum) : berichtRechtzeitig .gemeinde j tag = none := by
  simp [berichtRechtzeitig]

example : berichtRechtzeitig .gemeinde 2025 ⟨2026, 5, 31⟩ = none := ktnspvg_bericht_gemeinde_ohne_datum _ _

/-- Der 31. Mai 2026 ist ein Sonntag, der 31. Mai 2029 ist Fronleichnam: Zwischen rechnerischem Tag und nächstem Werktag ist offen. -/
theorem ktnspvg_bericht_grenzen :
    berichtRechtzeitig .land 2025 ⟨2026, 5, 31⟩ = some ja ∧
    berichtRechtzeitig .land 2025 ⟨2026, 6, 1⟩ = some offen ∧
    berichtRechtzeitig .land 2025 ⟨2026, 6, 2⟩ = some nein ∧
    berichtRechtzeitig .sonstigerZ3 2028 ⟨2029, 6, 1⟩ = some offen ∧
    berichtRechtzeitig .land 2017 ⟨2019, 1, 1⟩ = some offen ∧
    berichtRechtzeitig .gemeindeverband 2025 ⟨2026, 1, 1⟩ = none ∧
    berichtRechtzeitig .sichergestellt 2023 ⟨2024, 6, 1⟩ = some nein := by decide

/-- § 12 Abs 7 K-SpvG (eingefügt durch LGBl. Nr. 39/2025; Anlage 1 Art II Abs 2: erstmals für das Geschäftsjahr 2025): Bestätigung der Einhaltung
durch den Abschlussprüfer, wenn der Jahresabschluss zwingend zu prüfen ist. Vor dem Geschäftsjahr 2025 gilt die Pflicht nicht. Lesart: „Geschäftsjahr 2025“ ist ein Geschäftsjahr, das ab dem 1. Jänner 2025 beginnt (bei abweichendem Geschäftsjahr sagt der Text das nicht).
@key 20000315/p12/abs7 -/
def abschlusspruefungBestaetigungFestgestellt (geschaeftsjahrBeginn : Datum) (pruefungspflicht : Bool) : Bool :=
  Datum.le { jahr := 2025, monat := 1, tag := 1 } geschaeftsjahrBeginn && pruefungspflicht

/-- Nicht-Leerheit für § 12 Abs 7: Ein Geschäftsjahr 2024 mit Prüfungspflicht verlangt die Bestätigung nicht; 2025 mit Pflicht schon. -/
theorem abschluss_bestaetigung_beispiele :
    abschlusspruefungBestaetigungFestgestellt { jahr := 2024, monat := 1, tag := 1 } true = false ∧
    abschlusspruefungBestaetigungFestgestellt { jahr := 2025, monat := 1, tag := 1 } true = true := by decide

/-! ## §§ 16 und 17: Übergangsbestimmungen -/

/-- Ende der Anpassungsfrist nach § 16 Abs 1 Z 3 und § 17 Abs 1 K-SpvG. -/
def anpassungsEnde : Datum := { jahr := 2019, monat := 12, tag := 31 }

/-- Ein späterer Endtermin der Abbaustrategie nach § 16 Abs 2 K-SpvG. -/
structure SpaeterEndtermin where
  datum : Datum
  /-- Vor der Festlegung angehört: Landesrechnungshof (Land) bzw. Landesregierung (§ 1 Abs 1 Z 2 und 3). -/
  angehoert : Bool
  /-- Entspricht der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit besser und das Risiko ist kaufmännisch vertretbar (Wertung). -/
  besserUndVertretbar : Wertung

/-- § 16 Abs 1 und 2 K-SpvG (Anschlussfinanzierung oder Absicherung zu einem Geschäft aus der Zeit vor Inkrafttreten, entgegen dem Gesetz): nur
mit Zusammenhang und rechtzeitig mitgeteilter Strategie (`strategie`; ob eine am Montag, 2. Juli 2018 eingelangte Mitteilung genügt, lässt der
Text offen, dann Eingabe `offen`). Bis 31. Dezember 2019 genügt das mit der Anpassung, danach nur ein späterer Endtermin
(Abs 2). Vor Inkrafttreten `offen`.
`anschlussZuAltgeschaeft`: Es ist eine Anschlussfinanzierung oder risikoreduzierende Absicherung im direkten Zusammenhang mit einem vor
Inkrafttreten abgeschlossenen Geschäft. Die Anhörung (`spaeter`) wird für jeden Träger verlangt; wo § 16 Abs 2 keine vorsieht
(sichergestellte Rechtsträger), ist `angehoert := true` einzugeben (Lesart). `anpassung`: Die widersprechenden Geschäfte werden nach der Strategie bis zum Endtermin angepasst.
@key 20000315/p16/abs1
@key 20000315/p16/abs2 -/
def uebergangRollierung (anschlussZuAltgeschaeft strategie anpassung : Wertung) (heute : Datum) (spaeter : Option SpaeterEndtermin) :
    Wertung :=
  if Datum.lt heute inkraft then offen else
  und anschlussZuAltgeschaeft (und strategie (und anpassung
    (if Datum.le heute anpassungsEnde then ja
     else match spaeter with
       | none => nein
       | some e => und (ofBool e.angehoert) (und e.besserUndVertretbar (ofBool (Datum.le heute e.datum))))))

/-- Stand der Genehmigung nach § 17 Abs 2 und 3 K-SpvG. -/
inductive Genehmigung where
  /-- Mit Bescheid erteilt, mit der Frist, innerhalb der anzupassen ist. -/
  | erteilt (frist : Datum)
  /-- Versagt; Tag der rechtskräftigen Entscheidung. -/
  | versagt (rechtskraft : Datum)
  /-- Nicht beantragt. -/
  | nichtBeantragt
  /-- Stand unbekannt oder Verfahren offen. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- § 17 Abs 1 bis 3 K-SpvG: Darf eine Veranlagungsform, die § 6 nicht entspricht, noch gehalten werden? Der Bestandsschutz gilt nur für
Rechtsträger nach § 1 Abs 1 Z 2 und 3; für das Land und sichergestellte Rechtsträger sagt § 17 nichts (`offen`). Bis 31. Dezember 2019 `ja`,
danach nach der Genehmigung: erteilt bis zum Ende der Bescheidfrist, versagt noch ein Jahr ab Rechtskraft (Abs 3). Vor Inkrafttreten `offen`.
@key 20000315/p17/abs1
@key 20000315/p17/abs2
@key 20000315/p17/abs3 -/
def fortsetzungVeranlagungSteht (t : Traeger) (entsprichtPara6 bestandBeiInkraft : Bool) (heute : Datum) (g : Genehmigung) : Wertung :=
  if Datum.lt heute inkraft then offen
  else if entsprichtPara6 then ja
  else if !bestandBeiInkraft then nein
  else match t with
    | .land | .sichergestellt => offen
    | _ =>
      if Datum.le heute anpassungsEnde then ja
      else match g with
        | .erteilt frist => ofBool (Datum.le heute frist)
        | .versagt rk => rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre rk 1) heute
        | .nichtBeantragt => nein
        | .unbekannt => offen

theorem ktnspvg_rollierung_grenzen :
    uebergangRollierung ja nein ja ⟨2019, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja ja ⟨2019, 12, 31⟩ none = ja ∧
    uebergangRollierung ja ja ja ⟨2020, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja ja ⟨2021, 12, 31⟩ (some ⟨⟨2021, 12, 31⟩, true, ja⟩) = ja ∧
    uebergangRollierung ja ja ja ⟨2022, 1, 1⟩ (some ⟨⟨2021, 12, 31⟩, true, ja⟩) = nein ∧
    uebergangRollierung ja ja ja ⟨2020, 1, 1⟩ (some ⟨⟨2021, 12, 31⟩, false, ja⟩) = nein ∧
    uebergangRollierung nein ja ja ⟨2019, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja ja ⟨2018, 2, 28⟩ none = offen ∧
    uebergangRollierung ja ja nein ⟨2019, 1, 1⟩ none = nein := by decide

theorem ktnspvg_fortsetzung_grenzen :
    fortsetzungVeranlagungSteht .gemeinde false true ⟨2019, 12, 31⟩ .nichtBeantragt = ja ∧
    fortsetzungVeranlagungSteht .gemeinde false true ⟨2020, 1, 1⟩ .nichtBeantragt = nein ∧
    fortsetzungVeranlagungSteht .land false true ⟨2019, 1, 1⟩ .nichtBeantragt = offen ∧
    fortsetzungVeranlagungSteht .sonstigerZ3 false true ⟨2022, 6, 30⟩ (.erteilt ⟨2022, 6, 30⟩) = ja ∧
    fortsetzungVeranlagungSteht .sonstigerZ3 false true ⟨2022, 7, 1⟩ (.erteilt ⟨2022, 6, 30⟩) = nein ∧
    fortsetzungVeranlagungSteht .gemeinde false true ⟨2021, 3, 10⟩ (.versagt ⟨2020, 3, 10⟩) = ja ∧
    fortsetzungVeranlagungSteht .gemeinde false true ⟨2021, 3, 11⟩ (.versagt ⟨2020, 3, 10⟩) = nein ∧
    fortsetzungVeranlagungSteht .gemeinde false false ⟨2026, 1, 1⟩ .unbekannt = nein ∧
    fortsetzungVeranlagungSteht .land true true ⟨2026, 1, 1⟩ .unbekannt = ja := by decide

/-! ## Schlussbestimmungen (§§ 14, 15, Anlage 1) -/

end AustrianLawLean.KtnSpvG.Gesetz

/-
Keine Rechtsauskunft. Siehe README.
-/
