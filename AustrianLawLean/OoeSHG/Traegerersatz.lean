import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Sozialhilfegesetz 1998: Kostentragung und Kostenersatz zwischen regionalen Trägern (§§ 40 bis 44 Oö. SHG)

Fassung: RIS, Landesrecht Oberösterreich, CC BY 4.0, abgerufen am 28. Dezember 2026. Gesetzesnummer `10000617`. § 40 `LOO40025462`
(ab 1. Jänner 2025, LGBl. Nr. 91/2024), § 41 `LOO40025463` (ab 1. Jänner 2025, LGBl. Nr. 91/2024), § 42 `LOO12009175`, § 43 `LOO12009176`,
§ 44 `LOO12009177` (alle drei seit 1. Jänner 1999 unverändert).

Zitate (wörtlich):

* § 40 Abs 2: „Die regionalen Träger haben insgesamt 40% der nicht gedeckten Kosten sozialer Hilfe nach § 30 Abs. 1 Z 2 lit. a“ und „zur Hälfte
  nach der Einwohnerzahl der politischen Bezirke und zur Hälfte nach der Finanzkraft der regionalen Träger umzulegen“.
* § 40 Abs 3: „sie sind in vier gleich hohen Teilbeträgen am 1. März, 1. Juni, 1. September und 1. Dezember fällig.“
* § 41 Abs 1: „in dessen Bereich sich der Hilfeempfänger während der letzten sechs Monate vor Leistung der Hilfe an insgesamt mindestens
  150 Tagen aufgehalten hat.“
* § 41 Abs 3: „Bei Berechnung der Frist nach Abs. 1 bleiben außer Betracht:“
* § 41 Abs 4: „als der Wert der geleisteten Hilfe innerhalb von sechs Monaten das Zweifache des Netto-Ausgleichszulagen-Richtsatzes für
  Alleinstehende übersteigt.“
* § 43 Abs 2: „gebührt nur Kostenersatz für die innerhalb von sechs Monaten vor der Anzeige und nach Anzeigeerstattung erwachsenen Kosten.“
* § 43 Abs 3: „Wird keine Stellungnahme abgegeben, gilt der Kostenersatzanspruch des anzeigenden regionalen Trägers als anerkannt.“
* § 44 Abs 3: „Kostenersatzansprüche von regionalen Trägern gegeneinander verjähren innerhalb von drei Jahren ab dem Ende des Kalenderjahres,
  in dem die Hilfe geleistet wurde.“

## Geltungsbeginn

Funktionen, die einen Fall datieren (Ersatzpflicht, Fenster, Anzeige, Anerkennung, Antrag, Verjährung, Vorauszahlungen), nehmen den Tag,
das Jahr oder den Beginn der Hilfe und antworten vor dem ersten Tag der gerechneten Fassung mit `none` oder `offen`; die übrigen Rechenregeln
(Freibetrag, Aufenthaltsarten, Sonderfälle) haben keine Datumssperre und gelten für die genannten Fassungen:

* § 40 Abs 2 und 3 ab dem Verwaltungsjahr 2020 (die Kostenarten des Abs 2 gelten in dieser Form seit LGBl. Nr. 35/2020); § 40 Abs 4 (juristische
  Personen des Privatrechts) seit 1. Jänner 2025, ohne Übergangsregel.
* § 41 für Hilfen ab dem 1. Jänner 2018 (LGBl. Nr. 39/2018 fasste Abs 3 Z 3 neu; LGBl. Nr. 91/2024 änderte nur den Verweis in Abs 3 Z 8).
* §§ 42 bis 44 für Hilfen ab dem 1. Jänner 1999.
* Übergang aus LGBl. Nr. 74/2011: Für Leistungen der bedarfsorientierten Mindestsicherung, die vor dem 1. Jänner 2011 zuerkannt wurden, gelten
  die §§ 41 bis 44 weiter; für später zuerkannte Leistungen der Mindestsicherung entfiel der Kostenersatz zwischen den Trägern. Die
  Funktionen rechnen nur soziale Hilfe nach dem Oö. SHG.

## Lesarten

* **‚Außer Betracht‘ verlängert das Fenster (§ 41 Abs 3).** Die ausgenommenen Zeiten zählen nicht mit, und das Sechsmonatsfenster reicht um
  sie weiter zurück (`fensterBeginn`). Im festen Fenster wäre das Ergebnis, das der VwGH in Ro 2014/10/0012 bestätigt hat, nicht möglich
  (`neutrale_zeit_wels`). Der VwGH hat die Fensterrechnung nicht eigens erörtert. `hilfe` ist der Beginn der Hilfe (§ 41 Abs 2: ein
  späterer Aufenthaltswechsel ändert nichts).
* Aufenthalte außerhalb Oberösterreichs von genau zwei Jahren, die Hilfe genau drei oder sechs Monate später: `offen`.
* § 43 Abs 1 und Abs 3: Ende nach § 33 AVG und nach Art 5 EuFrÜb, bei Abweichung `offen`; Frühjahr 2020 nach den COVID-19-Regeln, deren
  Anwendung hier nicht entschieden ist.
* § 43 Abs 2 (Rückwärtsfrist) und § 44 Abs 3 (freier 31. Dezember): am Grenztag `offen`.
* § 44 Abs 2: Die vier Monate beginnen mit der Anerkennung.

## Rechtsprechung

* **VwGH 17. 12. 2014, Ro 2014/10/0012** (ECLI:AT:VWGH:2014:RO2014100012.J01): »Der sich aus den zitierten Materialien ergebende
  Regelungszweck spricht für die Qualifizierung solcher Aufenthalte als neutrale Zeit.« Die Unterbringung in einer Einrichtung für von Gewalt
  Betroffene bleibt außer Betracht, auch wenn nicht das zuständige Land, sondern ein regionaler Träger die Einrichtung herangezogen hat
  (`neutrale_zeit_gleich_wer`, `neutrale_zeit_wels`). Die Entscheidung erging zu § 41 Abs 3 Z 8 in der Fassung mit dem Verweis auf das
  Oö. BMSG und zu Kosten der vollen Erziehung nach dem Oö. Jugendwohlfahrtsgesetz (§§ 41 bis 44 kraft Verweisung).
* **VwGH 26. 2. 2002, 2001/11/0011** (ECLI:AT:VWGH:2002:2001110011.X01): Die Fristen des § 43 Abs 1 und des § 44 Abs 1 sind keine bloßen
  Ordnungsfristen. Sie bestätigt den Wortlaut, den `kostenErsatzfaehig` und `antrag44Rechtzeitig` rechnen.
  Ihr Rechtssatz spricht von Kosten, die »vor mehr als sechs Monaten vor der Anzeige erwachsen sind«; das spricht dafür, den Grenztag als
  ersatzfähig zu behandeln. Das Modell lässt ihn offen.
* Abfragen je Norm im Normfeld ‚SHG OÖ 1998‘ beim VwGH und LVwG, 28. Dezember 2026: zu §§ 41, 43 und 44 nur die beiden Entscheidungen
  des VwGH, zu §§ 40 und 42 keine Treffer; beim LVwG keine Treffer.

## Befunde

* **Verspätete Anzeige kostet nur die alten Monate (`verspaetete_anzeige`):** Wer später als sechs Monate nach Beginn der Hilfe anzeigt, bekommt
  noch die Kosten der sechs Monate vor der Anzeige und alle späteren.
* **Schweigen ist Anerkennung (`schweigen_ist_anerkennung`):** Lehnt der andere Träger erst nach sechs Monaten ab, gilt der Anspruch schon als
  anerkannt.
* **Neutrale Zeit (`neutrale_zeit_wels`):** Ein Frauenhausaufenthalt von vier Monaten zählt nicht; das Fenster reicht entsprechend weiter zurück.
* **Wohnform für pflegebedürftige chronisch Kranke (`chronisch_krank_zaehlt`):** Abs 3 Z 8 nennt lit c nicht. Ist sie nicht
  stationär, zählt der Aufenthalt mit; ist sie stationär, bleibt er nach Z 1 außer Betracht.

## Nicht modelliert

* § 70 Abs 6: Der nach dem Oö. SHG 1973 feststehende Kostenträger bleibt verpflichtet, bis die Hilfe drei Monate unterbrochen ist.
* § 40 Abs 1 und 1a (Kosten, Sozialberatungsstellen), welche Kostenarten zu den 40 % gehören, Rundung und Bescheid der Landesregierung.
* § 42 Abs 3 (Antragsteller bei Aufnahme nach § 31 Abs 4).
* Verweise anderer Gesetze auf §§ 41 bis 44 (etwa das frühere Oö. Jugendwohlfahrtsgesetz) mit eigenen Maßgaben.
* Die Höhe des Richtsatzes (Eingabe) und der Wert der Hilfe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40–44 Oö. SHG 1998 (Kostentragung und Kostenersatz zwischen regionalen Trägern) | `verspaetete_anzeige`, `schweigen_ist_anerkennung`, `neutrale_zeit_wels`, `umlage_geht_auf`

namespace AustrianLawLean.OoeSHG.Traegerersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender rechtzeitigAvgOderArt5 endeAvgOderArt5)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Geltungsbeginn -/

/-- § 41: Für Hilfen ab diesem Tag (LGBl. Nr. 39/2018). -/
def giltAb41 : Datum := ⟨2018, 1, 1⟩

/-- §§ 42 bis 44: unverändert seit diesem Tag. -/
def giltAb42 : Datum := ⟨1999, 1, 1⟩

/-- § 40 Abs 4: seit diesem Tag (LGBl. Nr. 91/2024). -/
def giltAb40Abs4 : Datum := ⟨2025, 1, 1⟩

/-! ## Kostentragung (§ 40 Abs 2 bis 4) -/

/-- § 40 Abs 4: Sind die Bestimmungen dieses Abschnitts anwendbar? `privatrechtlich`: eine juristische Person des Privatrechts im Sinn
    des § 54 Abs 2 oder 4. Vor 2025 regelte der Text das nicht (`none`).
    @key p40/abs4
    @nicht-modelliert p40/abs1: Kostentragung der Träger im Allgemeinen und Einordnung anderer Kosten.
    @nicht-modelliert p40/abs1a: Ersatz des Landes für die Sozialberatungsstellen; die Höhe sind die tatsächlichen Kosten. -/
def abschnittAnwendbar (privatrechtlich : Bool) (tag : Datum) : Option Bool :=
  if !privatrechtlich then some true
  else if Datum.lt tag giltAb40Abs4 then none else some false

example : abschnittAnwendbar true ⟨2025, 1, 1⟩ = some false ∧ abschnittAnwendbar true ⟨2024, 12, 31⟩ = none ∧
    abschnittAnwendbar false ⟨2024, 12, 31⟩ = some true := by decide +kernel

/-- § 40 Abs 2 Satz 1: Die regionalen Träger haben insgesamt 40 % der nicht gedeckten Kosten zu übernehmen. Zähler zum Nenner 5:
    Der Anteil ist `regionalanteilFuenftel kosten / 5` Cent; das Gesetz nennt keine Rundung.
    @key p40/abs2/satz1 -/
def regionalanteilFuenftel (kostenCent : Nat) : Nat := 2 * kostenCent

/-- Ein regionaler Träger mit seinen beiden Schlüsseln: Einwohnerzahl des Bezirks und Finanzkraft (Cent). -/
structure Traeger where
  einwohner : Nat
  finanzkraft : Nat
deriving DecidableEq

/-- § 40 Abs 2 Satz 2: Anteil eines Trägers am Umlagebetrag, je zur Hälfte nach Einwohnerzahl und Finanzkraft. Zähler zum gemeinsamen
    Nenner `2 · einwohnerGesamt · finanzkraftGesamt`: Der Anteil ist `umlageZaehler … / (2 · E · F)`.
    @key p40/abs2/satz2
    @nicht-modelliert p40/abs2/satz3-6: Stichtag der Bevölkerungsstatistik und Berechnung der Finanzkraft (Eingaben der `Traeger`). -/
def umlageZaehler (betrag einwohnerGesamt finanzkraftGesamt : Nat) (t : Traeger) : Nat :=
  betrag * (t.einwohner * finanzkraftGesamt + t.finanzkraft * einwohnerGesamt)

private theorem summe_zaehler (betrag e f : Nat) (l : List Traeger) :
    (l.map (umlageZaehler betrag e f)).sum =
      betrag * ((l.map Traeger.einwohner).sum * f + (l.map Traeger.finanzkraft).sum * e) := by
  induction l with
  | nil => simp
  | cons t l ih =>
    simp only [List.map_cons, List.sum_cons, ih, umlageZaehler, Nat.add_mul, Nat.mul_add]
    omega

/-- **Die Umlage geht auf.** Sind `E` und `F` die Summen der Einwohner und der Finanzkraft aller Träger, dann ergeben die Anteile
    zusammen genau den Betrag (Zähler `betrag · 2 · E · F`). Für jede Liste von Trägern. -/
theorem umlage_geht_auf (betrag : Nat) (l : List Traeger) :
    (l.map (umlageZaehler betrag (l.map Traeger.einwohner).sum (l.map Traeger.finanzkraft).sum)).sum =
      betrag * (2 * (l.map Traeger.einwohner).sum * (l.map Traeger.finanzkraft).sum) := by
  rw [summe_zaehler]
  congr 1
  rw [Nat.mul_comm (l.map Traeger.finanzkraft).sum, Nat.mul_assoc, Nat.two_mul]

example : ([⟨100, 300⟩, ⟨300, 100⟩].map (umlageZaehler 1000 400 400)).sum = 1000 * (2 * 400 * 400) :=
  umlage_geht_auf 1000 [⟨100, 300⟩, ⟨300, 100⟩]

/-- Ein Viertel der Einwohner und drei Viertel der Finanzkraft ergeben die Hälfte: 500 von 1 000. -/
example : umlageZaehler 1000 400 400 ⟨100, 300⟩ = 500 * (2 * 400 * 400) := by decide

/-- § 40 Abs 3 Satz 1: Die vier Fälligkeitstage der Vorauszahlungen im Verwaltungsjahr; vor 2020 `none`.
    @key p40/abs3/satz1 -/
def vorauszahlungstage (jahr : Nat) : Option (List Datum) :=
  if jahr < 2020 then none else some [⟨jahr, 3, 1⟩, ⟨jahr, 6, 1⟩, ⟨jahr, 9, 1⟩, ⟨jahr, 12, 1⟩]

example : vorauszahlungstage 2019 = none ∧ (vorauszahlungstage 2026).map List.length = some 4 := by decide

/-- § 40 Abs 3 Satz 3 bis 5: Der Unterschied zwischen Abrechnung und Vorauszahlung wird im zweitfolgenden Verwaltungsjahr
    berücksichtigt. -/
inductive Ausgleich where
  /-- Nachzahlung, fällig am 1. März. -/
  | nachzahlung (cent : Nat) (faellig : Datum)
  /-- Aufrechnung gegen die fälligen Vorauszahlungen des Jahres. -/
  | aufrechnung (cent : Nat) (jahr : Nat)
  /-- Kein Unterschied. -/
  | keiner
deriving DecidableEq

/-- § 40 Abs 3 Satz 3 bis 5; vor 2020 `none`.
    @key p40/abs3/satz3-4
    @nicht-modelliert p40/abs3/satz2: Herkunft der Abrechnungsbeträge aus dem Rechnungsabschluss des Landes (Eingabe `abrechnungCent`). -/
def ausgleich (verwaltungsjahr vorauszahlungCent abrechnungCent : Nat) : Option Ausgleich :=
  if verwaltungsjahr < 2020 then none else some <|
  if vorauszahlungCent < abrechnungCent then .nachzahlung (abrechnungCent - vorauszahlungCent) ⟨verwaltungsjahr + 2, 3, 1⟩
  else if abrechnungCent < vorauszahlungCent then .aufrechnung (vorauszahlungCent - abrechnungCent) (verwaltungsjahr + 2)
  else .keiner

example : ausgleich 2026 1000 1500 = some (.nachzahlung 500 ⟨2028, 3, 1⟩) ∧ ausgleich 2026 1500 1000 = some (.aufrechnung 500 2028) ∧
    ausgleich 2026 1000 1000 = some .keiner ∧ ausgleich 2019 1000 1500 = none := by decide

/-! ## Gewöhnlicher Aufenthalt (§ 41 Abs 1 und 3) -/

/-- Die Aufenthalte des § 41 Abs 3 Z 1 bis 8. -/
inductive Aufenthalt where
  /-- Z 1: stationäre Einrichtung. -/
  | stationaer
  /-- Z 2: Kranken- und Kuranstalt. -/
  | krankenanstalt
  /-- Z 3: Unterbringung Minderjähriger in fremder Pflege. -/
  | fremdePflege
  /-- Z 4: Maßnahme des Wohnens (§ 12 Oö. ChG). -/
  | wohnenChG
  /-- Z 5: Justizanstalt oder Anstalt für vorbeugende Maßnahmen. -/
  | justiz
  /-- Z 6: Einrichtung der vorübergehenden Grundversorgung. -/
  | grundversorgung
  /-- Z 7: anderes Bundesland oder Ausland, von `von` bis `bis`. -/
  | auswaerts (von bis : Datum)
  /-- Z 8 in Verbindung mit § 12 Abs 2 Z 2 lit a: Frauenhäuser u. Ä. (eine geeignete, notwendige Unterbringung);
      `vomLand`: ob das Land die Einrichtung herangezogen hat oder ein regionaler Träger. -/
  | gewaltschutzwohnen (vomLand : Bool)
  /-- Z 8 in Verbindung mit § 12 Abs 2 Z 2 lit b: Wohnform für Wohnungslose. -/
  | wohnungslosenwohnen
  /-- § 12 Abs 2 Z 2 lit c (pflegebedürftige chronisch Kranke): in Abs 3 Z 8 nicht genannt; `stationaer`: ob es eine stationäre
      Einrichtung im Sinn der Z 1 ist. -/
  | chronischKrankenwohnen (stationaer : Wertung)
  /-- Jeder andere Aufenthalt, etwa die eigene Wohnung. -/
  | sonstiger

/-- § 41 Abs 3: Bleibt der Aufenthalt bei der Berechnung außer Betracht? Z 7 gilt nur bis zu zwei Jahren; genau am zweiten
    Jahrestag ist die Zählweise offen (**Lesart**).
    @key p41/abs3 -/
def bleibtAusserBetracht : Aufenthalt → Wertung
  | .stationaer | .krankenanstalt | .fremdePflege | .wohnenChG | .justiz | .grundversorgung
  | .gewaltschutzwohnen _ | .wohnungslosenwohnen => .ja
  | .auswaerts von bis =>
    if Datum.lt bis (von.plusJahre 2) then .ja else if Datum.le bis (von.plusJahre 2) then .offen else .nein
  | .chronischKrankenwohnen s => s
  | .sonstiger => .nein

/-- **Z 8 nennt nur lit a und b:** Die Wohnform für pflegebedürftige chronisch Kranke zählt mit, wenn sie nicht stationär ist. -/
theorem chronisch_krank_zaehlt :
    bleibtAusserBetracht (.gewaltschutzwohnen true) = .ja ∧ bleibtAusserBetracht .wohnungslosenwohnen = .ja ∧
      bleibtAusserBetracht (.chronischKrankenwohnen .nein) = .nein ∧ bleibtAusserBetracht (.chronischKrankenwohnen .ja) = .ja := by
  decide

/-- **Zwei Jahre außerhalb Oberösterreichs:** Vom 1. März 2024 bis 28. Februar 2026 bleibt außer Betracht, bis 2. März 2026 nicht mehr. -/
example : bleibtAusserBetracht (.auswaerts ⟨2024, 3, 1⟩ ⟨2026, 2, 28⟩) = .ja ∧
    bleibtAusserBetracht (.auswaerts ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩) = .offen ∧
    bleibtAusserBetracht (.auswaerts ⟨2024, 3, 1⟩ ⟨2026, 3, 2⟩) = .nein := by decide +kernel

example : bleibtAusserBetracht .stationaer = .ja ∧ bleibtAusserBetracht .krankenanstalt = .ja ∧
    bleibtAusserBetracht .fremdePflege = .ja ∧ bleibtAusserBetracht .wohnenChG = .ja ∧ bleibtAusserBetracht .justiz = .ja ∧
    bleibtAusserBetracht .grundversorgung = .ja ∧ bleibtAusserBetracht .sonstiger = .nein := by decide

/-- **Gleich, wer die Einrichtung herangezogen hat** (Rechtsprechungssatz zu VwGH Ro 2014/10/0012,
    ECLI:AT:VWGH:2014:RO2014100012.J01). -/
theorem neutrale_zeit_gleich_wer : bleibtAusserBetracht (.gewaltschutzwohnen false) = bleibtAusserBetracht (.gewaltschutzwohnen true) := by
  rfl

/-- § 41 Abs 1 und 3: erster Tag des Fensters der ‚letzten sechs Monate vor Leistung der Hilfe‘, um die `neutraleTage`, die außer
    Betracht bleiben, weiter zurück (**Lesart**). `neutraleTage` zählt alle ausgenommenen Tage im so verlängerten Fenster. Für
    Hilfen ab 2018. -/
def fensterBeginn (hilfe : Datum) (neutraleTage : Nat) : Option Datum :=
  if Datum.lt hilfe giltAb41 then none
  else some (Datum.ofTag ((monateZurueck hilfe 6).toTag - neutraleTage))

/-- § 41 Abs 1: mindestens 150 Tage im Bereich des Trägers, gezählt im Fenster ab `fensterBeginn`.
    @key p41/abs1 -/
def aufenthaltErfuellt (tageImFenster : Nat) : Wertung := Wertung.ofBool (decide (150 ≤ tageImFenster))

example : aufenthaltErfuellt 150 = .ja ∧ aufenthaltErfuellt 149 = .nein := by decide

/-- **Die neutrale Zeit verlängert das Fenster** (Folgerung aus dem Ergebnis von VwGH Ro 2014/10/0012, ECLI:AT:VWGH:2014:RO2014100012.J01;
    die Fensterrechnung hat der VwGH nicht erörtert). Die Entscheidung betraf die Kosten voller Erziehung nach dem Oö.
    Jugendwohlfahrtsgesetz, für die die §§ 41 bis 44 kraft Verweisung galten. Ihre Daten, um sieben Jahre verschoben: im Bezirk bis
    9. März 2018, in der Einrichtung vom 10. März bis 15. Juli (127 Tage), Hilfe ab 15. Juli (die Entscheidung nennt auch den 11. Juli als
    Beginn des Pflegegeldes). Ohne Verlängerung lägen nur 54 Tage im Fenster; mit ihr beginnt es am 10. September 2017, und es sind
    181 Tage. -/
theorem neutrale_zeit_wels :
    fensterBeginn ⟨2018, 7, 15⟩ 127 = some ⟨2017, 9, 10⟩ ∧
      (Datum.toTag ⟨2018, 3, 10⟩ - Datum.toTag (monateZurueck ⟨2018, 7, 15⟩ 6) = 54) ∧
      (Datum.toTag ⟨2018, 3, 10⟩ - Datum.toTag ⟨2017, 9, 10⟩ = 181) ∧
      aufenthaltErfuellt 54 = .nein ∧ aufenthaltErfuellt 181 = .ja := by decide +kernel

/-- § 41 Abs 1: Ersatzpflicht dem Grunde nach für eine am `hilfe` geleistete Hilfe. Nur für Hilfen mit Rechtsanspruch und für
    übernommene Bestattungskosten; vor 2018 `none`. -/
def ersatzpflicht41 (hilfe : Datum) (mitRechtsanspruch bestattungskosten : Bool) (aufenthalt : Wertung) : Option Wertung :=
  if Datum.lt hilfe giltAb41 then none
  else some (if mitRechtsanspruch || bestattungskosten then aufenthalt else .nein)

/-- **Für freiwillige Hilfen kein Ersatz zwischen den Trägern,** wie lange der Aufenthalt auch war. -/
theorem freiwillige_hilfe_ohne_ersatz (a : Wertung) : ersatzpflicht41 ⟨2026, 1, 1⟩ false false a = some .nein := by rfl

example : ersatzpflicht41 ⟨2026, 1, 1⟩ true false .ja = some .ja ∧ ersatzpflicht41 ⟨2026, 1, 1⟩ false true .offen = some .offen ∧
    ersatzpflicht41 ⟨2017, 12, 31⟩ true false .ja = none := by decide +kernel

/-- § 41 Abs 2 Satz 1: Die Pflicht dauert, solange die hilfesuchende Person Anspruch auf soziale Hilfe hat oder eine solche erhält;
    ein Aufenthaltswechsel nach Einsetzen der Hilfe berührt sie nicht. `erloschen`: Satz 2 (`pflichtErloschen`).
    @key p41/abs2/satz1 -/
def pflichtDauert (anspruch erhaelt _aufenthaltswechsel : Bool) (erloschen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (anspruch || erhaelt)) erloschen.nicht

/-- **Ein Umzug nach Beginn der Hilfe ändert nichts.** -/
theorem aufenthaltswechsel_unerheblich (a e : Bool) (x : Wertung) : pflichtDauert a e true x = pflichtDauert a e false x := by rfl

example : pflichtDauert true false true .nein = .ja ∧ pflichtDauert false true false .nein = .ja ∧
    pflichtDauert false false false .nein = .nein ∧ pflichtDauert true false false .ja = .nein ∧
    pflichtDauert true false false .offen = .offen := by decide

/-- § 41 Abs 2 Satz 2: Die Pflicht endet, wenn mindestens drei Monate keine Hilfe geleistet wurde. `letzteHilfe` ist der letzte
    Leistungstag, `tag` der Tag der nächsten Leistung. Genau drei Monate später ist die Zählweise offen (**Lesart**).
    @key p41/abs2/satz2 -/
def pflichtErloschen (letzteHilfe tag : Datum) : Wertung :=
  if Datum.lt tag (letzteHilfe.plusMonate 3) then .nein
  else if Datum.le tag (letzteHilfe.plusMonate 3) then .offen else .ja

example : pflichtErloschen ⟨2026, 1, 15⟩ ⟨2026, 4, 14⟩ = .nein ∧ pflichtErloschen ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .offen ∧
    pflichtErloschen ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .ja := by decide +kernel

/-- § 41 Abs 4: Ersatz nur, soweit der Wert der innerhalb von sechs Monaten geleisteten Hilfe das Zweifache des
    Netto-Ausgleichszulagen-Richtsatzes für Alleinstehende übersteigt (Cent; der Richtsatz ist Eingabe).
    @key p41/abs4 -/
def ersatzCent41 (wertSechsMonate richtsatz : Nat) : Nat := wertSechsMonate - 2 * richtsatz

/-- **Freibetrag, keine bloße Schwelle:** Bis zum Zweifachen nichts, darüber nur der übersteigende Teil, nie mehr als der Wert. -/
theorem freibetrag41 (w r : Nat) :
    (w ≤ 2 * r → ersatzCent41 w r = 0) ∧ (2 * r < w → ersatzCent41 w r + 2 * r = w) ∧ ersatzCent41 w r ≤ w := by
  unfold ersatzCent41; omega

/-- Mehr geleistete Hilfe mindert den Ersatz nie. -/
theorem ersatz41_monoton (w w' r : Nat) (h : w ≤ w') : ersatzCent41 w r ≤ ersatzCent41 w' r := by
  unfold ersatzCent41; omega

example : ersatzCent41 250000 130000 = 0 ∧ ersatzCent41 260000 130000 = 0 ∧ ersatzCent41 260001 130000 = 1 := by decide

/-! ## Sonderfälle (§ 42) -/

/-- § 42 Abs 1: Hilfe an ein Kind bei der Geburt oder in den ersten sechs Lebensmonaten. Am Tag sechs Monate nach der Geburt ist die
    Zählweise offen (**Lesart**).
    @key p42/abs1 -/
def inErstenSechsMonaten (geburt hilfe : Datum) : Wertung :=
  if Datum.lt hilfe geburt then .nein
  else if Datum.lt hilfe (geburt.plusMonate 6) then .ja
  else if Datum.le hilfe (geburt.plusMonate 6) then .offen else .nein

example : inErstenSechsMonaten ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = .ja ∧ inErstenSechsMonaten ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩ = .ja ∧
    inErstenSechsMonaten ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = .offen ∧ inErstenSechsMonaten ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = .nein ∧
    inErstenSechsMonaten ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = .nein := by decide +kernel

/-- Welcher Träger nach § 42 Abs 1 und 2 zum Kostenersatz verpflichtet ist. -/
inductive Sonderfall where
  /-- Abs 1: der Träger, der die Kosten einer Hilfe für die Mutter im Zeitpunkt der Entbindung trägt oder zu tragen hätte. -/
  | traegerDerMutter
  /-- Abs 2: der Träger, aus dessen Bereich der Minderjährige untergebracht wurde. -/
  | herkunftsbereich
  /-- § 41 entscheidet. -/
  | nach41
  /-- Weder § 42 Abs 1 noch Abs 2 noch § 41: Der leistende Träger trägt die Kosten (§ 40 Abs 1). -/
  | leistender
  /-- Offen, ob Abs 1 greift. -/
  | offen
deriving DecidableEq

/-- § 42 Abs 1 und 2: `saeugling` nach Abs 1; `untergebracht`: Minderjähriger bei anderen Personen als den Eltern oder in einem Heim;
    `greift41`: § 41 ergibt eine Ersatzpflicht (§ 31 Abs 4, § 42 Abs 3 ist nicht berücksichtigt). Abs 2 gilt nur, wenn weder Abs 1 noch § 41 gilt. **Lesart:** Abs 1 geht § 41 vor
    (Sonderfall).
    @key p42/abs2
    @nicht-modelliert p42/abs3: Antragsteller bei Aufnahme nach § 31 Abs 4 (mit Verweis auf § 41). -/
def sonderfall (saeugling : Wertung) (untergebracht : Bool) (greift41 : Wertung) : Sonderfall :=
  match saeugling with
  | .ja => .traegerDerMutter
  | .offen => .offen
  | .nein =>
    match greift41 with
    | .ja => .nach41
    | .offen => .offen
    | .nein => if untergebracht then .herkunftsbereich else .leistender

/-- **Abs 2 tritt hinter Abs 1 und § 41 zurück.** -/
theorem unterbringung_nachrangig (s g : Wertung) (u : Bool) (h : sonderfall s u g = .herkunftsbereich) :
    s = .nein ∧ u = true ∧ g = .nein := by
  cases s <;> cases u <;> cases g <;> simp_all [sonderfall]

example : sonderfall .ja true .ja = .traegerDerMutter ∧ sonderfall .nein true .ja = .nach41 ∧
    sonderfall .nein true .nein = .herkunftsbereich ∧ sonderfall .nein false .nein = .leistender ∧
    sonderfall .offen true .ja = .offen ∧ sonderfall .nein true .offen = .offen := by decide

/-! ## Anzeige und Anerkennung (§ 43) -/

/-- § 43 Abs 1: Anzeige längstens innerhalb von sechs Monaten ab Beginn der Hilfeleistung. Gerechnet nach § 33 Abs 2 AVG und nach
    Art 5 EuFrÜb (stimmen sie nicht überein: `offen`), mit den im Frühjahr 2020 nicht eingerechneten Tagen. Für Hilfen ab 1999.
    @key p43/abs1/satz1
    @nicht-modelliert p43/abs1/satz2: Änderungen der Umstände innerhalb von sechs Monaten mitteilen. -/
def anzeigeRechtzeitig (beginn anzeige : Datum) : Wertung :=
  if Datum.lt beginn giltAb42 then .offen else
  Grundlagen.HemmungFruehjahr2020.beideEnden
    (Grundlagen.HemmungFruehjahr2020.endenMonate (argKalender .offen) beginn (fun d => d.plusMonate 6))
    (fun ende => rechtzeitigAvgOderArt5 ende anzeige)

/-- **Sechs Monate ab Beginn:** Hilfe ab 2. März 2026: Anzeige am 2. September rechtzeitig, am 3. nicht. Ab 1. August 2025 ist der
    1. Februar 2026 ein Sonntag: am 2. Februar noch rechtzeitig. -/
theorem anzeige_sechs_monate :
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein ∧
      anzeigeRechtzeitig ⟨2025, 8, 1⟩ ⟨2026, 2, 2⟩ = .ja ∧ anzeigeRechtzeitig ⟨2025, 8, 1⟩ ⟨2026, 2, 3⟩ = .nein := by
  decide +kernel

/-- § 43 Abs 1 und 2: Ist für Kosten, die am `kostentag` erwachsen sind, Ersatz zu leisten? Bei rechtzeitiger Anzeige ja; bei
    verspäteter nur für Kosten, die innerhalb von sechs Monaten vor der Anzeige oder danach erwachsen sind. Der Tag genau sechs
    Monate vor der Anzeige ist offen (**Lesart**: Rückwärtsfrist).
    @key p43/abs2 -/
def kostenErsatzfaehig (beginn anzeige kostentag : Datum) : Wertung :=
  -- Zurück oder vorwärts gezählt kann der Grenztag am Monatsende verschieden sein: dann offen.
  let vor : Wertung :=
    if Datum.lt anzeige (kostentag.plusMonate 6) then .ja
    else if Datum.le anzeige (kostentag.plusMonate 6) then .offen else .nein
  let zurueck : Wertung :=
    if Datum.lt (monateZurueck anzeige 6) kostentag then .ja
    else if Datum.le (monateZurueck anzeige 6) kostentag then .offen else .nein
  let spaet : Wertung := if vor = zurueck then vor else .offen
  if Datum.lt beginn giltAb42 then .offen else
  match anzeigeRechtzeitig beginn anzeige with
  | .ja => .ja
  | .nein => spaet
  | .offen => if spaet = .ja then .ja else .offen

/-- **Verspätete Anzeige:** Hilfe ab 2. Jänner 2026, Anzeige erst am 12. Oktober 2026: Kosten vom 13. April sind ersatzfähig, Kosten
    vom 12. April offen, vom 11. April nicht. Bei Anzeige am 2. Juli 2026 alle ab Beginn. -/
theorem verspaetete_anzeige :
    kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 10, 12⟩ ⟨2026, 4, 13⟩ = .ja ∧
      kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 10, 12⟩ ⟨2026, 4, 12⟩ = .offen ∧
      kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 10, 12⟩ ⟨2026, 4, 11⟩ = .nein ∧
      kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 7, 2⟩ ⟨2026, 1, 2⟩ = .ja ∧
      kostenErsatzfaehig ⟨2026, 1, 2⟩ ⟨2026, 8, 31⟩ ⟨2026, 2, 28⟩ = .offen := by decide +kernel

/-- Die Antwort des angezeigten Trägers. -/
inductive Antwort where
  | anerkannt
  | abgelehnt
deriving DecidableEq

/-- Stand des Anspruchs nach § 43 Abs 3. -/
inductive Anspruchsstand where
  /-- Schriftlich anerkannt. -/
  | anerkannt
  /-- Schriftlich abgelehnt. -/
  | abgelehnt
  /-- Keine Stellungnahme in sechs Monaten: gilt als anerkannt. -/
  | giltAlsAnerkannt
  /-- Die sechs Monate laufen noch. -/
  | schwebend
  /-- Offen, ob die Frist schon abgelaufen war. -/
  | offen
deriving DecidableEq

/-- § 43 Abs 3: `einlangen` der Anzeige, `antwort` mit ihrem Tag, beurteilt am `tag`. Eine Stellungnahme nach Fristablauf ändert die
    Anerkennung durch Schweigen nicht. Vor 1999 und für Anzeigen, deren sechs Monate im Frühjahr 2020 begannen oder liefen, wird nach
    den COVID-19-Regeln oder `offen` gerechnet.
    @key p43/abs3 -/
def stand (einlangen : Datum) (antwort : Option (Antwort × Datum)) (tag : Datum) : Anspruchsstand :=
  if Datum.lt einlangen giltAb42 || (Datum.lt ⟨2019, 9, 20⟩ einlangen && Datum.lt einlangen ⟨2020, 5, 1⟩) then .offen else
  let frist := einlangen.plusMonate 6
  let erklaert : Option (Antwort × Wertung) :=
    antwort.bind fun (a, am) => if Datum.le am tag then some (a, rechtzeitigAvgOderArt5 frist am) else none
  match erklaert with
  | some (.anerkannt, .ja) => .anerkannt
  | some (.abgelehnt, .ja) => .abgelehnt
  -- Rechtzeitig oder nicht: anerkannt ist der Anspruch in beiden Fällen (erklärt oder durch Schweigen).
  | some (.anerkannt, .offen) => .anerkannt
  | some (_, .offen) => .offen
  | _ =>
    match rechtzeitigAvgOderArt5 frist tag with
    | .ja => .schwebend
    | .nein => .giltAlsAnerkannt
    | .offen => .offen

/-- **Schweigen gilt als Anerkennung:** Anzeige eingelangt am 15. Jänner 2026: am 15. Juli läuft die Frist noch, am 16. Juli gilt der
    Anspruch als anerkannt, auch wenn danach noch abgelehnt wird. -/
theorem schweigen_ist_anerkennung :
    stand ⟨2026, 1, 15⟩ none ⟨2026, 7, 15⟩ = .schwebend ∧ stand ⟨2026, 1, 15⟩ none ⟨2026, 7, 16⟩ = .giltAlsAnerkannt ∧
      stand ⟨2026, 1, 15⟩ (some (.abgelehnt, ⟨2026, 7, 16⟩)) ⟨2026, 8, 1⟩ = .giltAlsAnerkannt ∧
      stand ⟨2026, 1, 15⟩ (some (.abgelehnt, ⟨2026, 7, 15⟩)) ⟨2026, 8, 1⟩ = .abgelehnt ∧
      stand ⟨2026, 1, 15⟩ (some (.anerkannt, ⟨2026, 2, 1⟩)) ⟨2026, 8, 1⟩ = .anerkannt := by decide +kernel

/-! ## Entscheidung und Verjährung (§ 44) -/

/-- § 44 Abs 1: Antrag des anzeigenden Trägers bei der Landesregierung innerhalb von zwei Monaten nach Ablauf der Sechsmonatsfrist
    des § 43 Abs 3, wenn schriftlich abgelehnt wurde. Ob die erste Frist auf einen Werktag rückt, verschiebt auch das Ende der zwei
    Monate: beide Ketten werden gerechnet. Ein Antrag vor Ablauf der Sechsmonatsfrist ist `offen` (der Text sagt ‚nach Ablauf‘).
    Vor 1999 und für Anzeigen rund um das Frühjahr 2020 `offen`.
    @key p44/abs1/satz1
    @nicht-modelliert p44/abs1/satz2: Zuständigkeit der Landesregierung für sonstige Streitigkeiten, ohne weitere Voraussetzung. -/
def antrag44Rechtzeitig (einlangen antrag : Datum) : Wertung :=
  if Datum.lt einlangen giltAb42 || (Datum.lt ⟨2019, 7, 20⟩ einlangen && Datum.lt einlangen ⟨2020, 5, 1⟩) then .offen else
  let erste := endeAvgOderArt5 (einlangen.plusMonate 6)
  let frueh := rechtzeitigAvgOderArt5 ((Datum.ofTag erste.frueh).plusMonate 2) antrag
  let spaet := rechtzeitigAvgOderArt5 ((Datum.ofTag erste.spaet).plusMonate 2) antrag
  if Datum.le antrag (einlangen.plusMonate 6) then .offen
  else if frueh = spaet then frueh else .offen

/-- **Zwei Monate danach:** Anzeige eingelangt am 15. Jänner 2026: Antrag am 15. September rechtzeitig, am 16. nicht; ein Antrag im
    Juni, vor Ablauf der Sechsmonatsfrist, ist offen. -/
theorem antrag44_zwei_monate :
    antrag44Rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ = .ja ∧ antrag44Rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 9, 16⟩ = .nein ∧
      antrag44Rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ = .offen := by decide +kernel

/-- § 44 Abs 2: Feststellungsbescheid, wenn ein anerkannter Anspruch nicht innerhalb von vier Monaten erfüllt wird. Den Beginn nennt
    der Satz nicht; er ist deshalb Eingabe (`fristbeginn`). Wer den Tag der Anerkennung einsetzt, folgt einer **Lesart**; für Kosten, die
    erst später erwachsen oder verlangt werden, kann die Frist später beginnen. Vor 1999 `offen`.
    @key p44/abs2 -/
def feststellungsantragMoeglich (fristbeginn : Datum) (erfuellt : Bool) (tag : Datum) : Wertung :=
  if Datum.lt fristbeginn giltAb42 then .offen else
  if erfuellt then .nein else (rechtzeitigAvgOderArt5 (fristbeginn.plusMonate 4) tag).nicht

example : feststellungsantragMoeglich ⟨2026, 3, 2⟩ false ⟨2026, 7, 2⟩ = .nein ∧
    feststellungsantragMoeglich ⟨2026, 3, 2⟩ false ⟨2026, 7, 3⟩ = .ja ∧
    feststellungsantragMoeglich ⟨2026, 3, 2⟩ true ⟨2026, 7, 3⟩ = .nein := by decide +kernel

/-- § 44 Abs 3: Ansprüche der Träger gegeneinander verjähren innerhalb von drei Jahren ab dem Ende des Kalenderjahres der Hilfe.
    `entschieden`: rechtskräftig nach Abs 1 oder 2 entschieden (dann keine Verjährung nach diesem Satz); `antrag`: Tag eines Antrags
    nach Abs 1 (unterbricht; die neue Frist nennt das Gesetz nicht: `offen`). `anerkannt`: der Anspruch ist anerkannt, auch durch Schweigen nach
    § 43 Abs 3; ob das die Verjährung unterbricht (etwa nach § 1497 ABGB), nennt § 44 nicht und ist nicht geprüft, deshalb statt `ja` `offen`. Ob der 31. Dezember an einem freien Tag auf den
    nächsten Werktag rückt, ist offen. Vor 1999 `offen`; für Hilfe 2017 bis 2019, deren Frist im Frühjahr 2020 lief, ist bis 40 Tage nach
    dem 31. Dezember `offen` (COVID-19, ob anwendbar, nicht entschieden).
    @key p44/abs3 -/
def verjaehrt44 (hilfejahr : Nat) (entschieden anerkannt : Bool) (antrag : Option Datum) (tag : Datum) : Wertung :=
  let frist : Datum := ⟨hilfejahr + 3, 12, 31⟩
  if hilfejahr < 1999 then .offen
  else if entschieden then .nein
  else if decide (2017 ≤ hilfejahr ∧ hilfejahr ≤ 2019) && Datum.lt frist tag && Datum.le tag (frist.plusTage 40) then .offen
  else match (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung frist tag) with
    | .ja => .nein
    | ueber =>
      if anerkannt then .offen else
      match antrag with
      | some a =>
        if Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung frist a = .nein then ueber.nicht else .offen
      | none => ueber.nicht

/-- **Drei Jahre ab Jahresende:** Hilfe aus 2026 verjährt am 1. Jänner 2030; ein rechtzeitiger Antrag unterbricht, ein verspäteter
    nicht; rechtskräftig Entschiedenes verjährt nach diesem Satz nicht. Für 2030 ist der 31. Dezember 2033 ein Samstag. -/
theorem verjaehrung44 :
    verjaehrt44 2026 false false none ⟨2029, 12, 31⟩ = .nein ∧ verjaehrt44 2026 false false none ⟨2030, 1, 1⟩ = .ja ∧
      verjaehrt44 2026 false false (some ⟨2029, 5, 2⟩) ⟨2031, 1, 1⟩ = .offen ∧
      verjaehrt44 2026 false false (some ⟨2030, 5, 2⟩) ⟨2031, 1, 1⟩ = .ja ∧
      verjaehrt44 2026 true false none ⟨2040, 1, 1⟩ = .nein ∧ verjaehrt44 2030 false false none ⟨2034, 1, 2⟩ = .offen ∧
      verjaehrt44 2030 false false none ⟨2034, 1, 3⟩ = .ja ∧ verjaehrt44 2018 false false none ⟨2022, 1, 20⟩ = .offen ∧
      verjaehrt44 2016 false false none ⟨2020, 1, 2⟩ = .ja ∧
      verjaehrt44 2026 false true none ⟨2029, 12, 31⟩ = .nein ∧ verjaehrt44 2026 false true none ⟨2030, 1, 1⟩ = .offen := by decide +kernel

/-- Grenzen: Hilfe vor 1999 ist offen; die COVID-19-Unsicherheit betrifft nur die Hilfejahre 2017 bis 2019 und 40 Tage nach dem
    31. Dezember. -/
theorem verjaehrung44_grenzen :
    verjaehrt44 1998 false false none ⟨2002, 1, 2⟩ = .offen ∧ verjaehrt44 1999 false false none ⟨2002, 12, 31⟩ = .nein ∧
      verjaehrt44 1999 false false none ⟨2003, 1, 2⟩ = .ja ∧ verjaehrt44 2017 false false none ⟨2021, 1, 4⟩ = .offen ∧
      verjaehrt44 2019 false false none ⟨2023, 2, 9⟩ = .offen ∧ verjaehrt44 2019 false false none ⟨2023, 2, 10⟩ = .ja ∧
      verjaehrt44 2020 false false none ⟨2024, 1, 20⟩ = .ja ∧ verjaehrt44 2018 false false none ⟨2021, 12, 31⟩ = .nein := by
  decide +kernel

end AustrianLawLean.OoeSHG.Traegerersatz
