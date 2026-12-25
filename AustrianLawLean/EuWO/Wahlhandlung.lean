import AustrianLawLean.BPraesWG.Briefwahl

/-!
# Europawahl: Wahlort, Wahllokal und Wahlhandlung (§§ 39 bis 53 EuWO ohne § 46)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436): § 39 (`NOR40250922`), § 40 (`NOR12015694`), § 41 (`NOR40116101`), § 42 (`NOR12015696`),
§ 43 (`NOR12015697`), § 44 (`NOR40250924`), § 45 (`NOR40021133`), § 47 (`NOR40271268`), § 48 (`NOR40250927`),
§ 49 (`NOR40152896`), § 50 (`NOR40250928`), § 51 (`NOR40250929`), § 52 (`NOR40250930`), § 53 (`NOR12015707`).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 39 Abs 2: „Das Ende der Wahlzeit darf nicht später als auf 17.00 Uhr festgelegt werden.“ Die Wahlsprengel,
Wahllokale, Verbotszonen und die Wahlzeit sind „spätestens am achtundzwanzigsten Tag nach dem Stichtag
festzusetzen“.

§ 40 Abs 3: „Die Bildung von Wahlsprengeln mit weniger als 30 Wählern bedarf der Zustimmung der
Landeswahlbehörde, die nur gewährt werden darf, wenn das Wahlgeheimnis gewährleistet ist.“

§ 44 Abs 1: „Bei Wahlsprengeln von mehr als 500 Wahlberechtigten sind in den Wahllokalen mindestens zwei
Wahlzellen aufzustellen.“

§ 45 Abs 1: „Im Gebäude des Wahllokals und in einem von der Gemeindewahlbehörde, in Wien vom Magistrat, zu
bestimmenden Umkreis (Verbotszone) ist am Wahltag jede Art der Wahlwerbung, insbesondere auch durch Ansprachen an
die Wähler, durch Anschlag oder Verteilen von Wahlaufrufen oder von Kandidatenlisten, ferner jede Ansammlung sowie
das Tragen von Waffen jeder Art verboten.“ Abs 3: „mit Geldstrafe bis zu 218 Euro, im Fall der
Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen“.

§ 47 Abs 1: „von jeder Partei, deren Wahlvorschlag veröffentlicht wurde, zwei wahlberechtigte Wahlzeugen“; sie sind
„spätestens am zehnten Tag vor dem Wahltag“ namhaft zu machen; der Austausch ist „bis zum dritten Tag vor dem
Wahltag zulässig“. Abs 2: „Den Wahlzeugen ist keine Verpflichtung zur Geheimhaltung über ihnen aus ihrer Tätigkeit
bekanntgewordenen Tatsachen auferlegt.“

§ 53 Abs 3: Ohne Urkunde ist der Wähler zuzulassen, „wenn er der Mehrheit der Mitglieder der Wahlbehörde persönlich
bekannt ist und kein Einspruch gemäß § 57 Abs. 1 erhoben wird“.

## Geltungsbeginn

§§ 39 Abs 2, 5, 7 und 8, 44 Abs 4 und 6, 47 Abs 1, 48 Abs 3 und 4, 50 Abs 1 und 3, 51 Abs 1 und 52 gelten in der
Fassung des Wahlrechtsänderungsgesetzes 2023 seit 1. Jänner 2024 (§ 91 Abs 17). § 47 Abs 2 hat seine Fassung durch
das Informationsfreiheits-Anpassungsgesetz seit 1. September 2025 (§ 91 Abs 21). Die Funktionen mit Wahltag liefern
für Wahltage vor 2024 `none`, `geheimhaltungspflichtWahlzeugen` für Wahltage vor dem 1. September 2025; die früheren
Fassungen sind nicht modelliert. Funktionen ohne Wahltag geben die geltende Fassung wieder und sind nur für
Wahltage ab 2024 gedacht. § 39 Abs 7 in der ab 1. Jänner 2028 geltenden Fassung (§ 91
Abs 18) kennt `barrierefreiheit` über das Datum.

## Lesarten

* ‚spätestens am zehnten Tag vor dem Wahltag‘ und ‚bis zum dritten Tag vor dem Wahltag‘ zählen den genannten Tag
  mit. § 84 Abs 1 EuWO: Ein Ende an Samstag, Sonntag oder Feiertag verschiebt sich nicht.
* § 40 Abs 1 („durchschnittlich höchstens etwa siebzig Wähler in der Stunde“) ist ein Richtwert („etwa“) und wird
  nicht als Grenze gerechnet.
* § 45 Abs 1: „Gebäude des Wahllokals“ und „Verbotszone“ sind eine Eingabe (`inDerZone`); die Zone selbst bestimmt
  die Gemeindewahlbehörde.
* Die Strafdrohungen der §§ 45 Abs 3, 48 Abs 3, 50 Abs 2, 52 Abs 4 und 61 Abs 5 haben denselben Rahmen (§ 61 liegt in
  `EuWO/Stimmabgabe.lean`). Die Verfolgungsverjährung richtet sich nach § 31 VStG und ist nicht gerechnet.

## Befunde

* § 39 Abs 9 spricht von den „gemäß Abs. 7 übermittelten Daten“. Abs 7 regelt die Barrierefreiheit; die Übermittlung
  der gesammelten Daten an die Bundeswahlbehörde steht in Abs 8. Vor der Neunummerierung durch das
  Wahlrechtsänderungsgesetz 2022 (§ 91 Abs 16) stand die Übermittlung in Abs 7; der Verweis wurde offenbar nicht
  mitgezogen. Auch die Fassung ab 1. Jänner 2028 (`NOR40250923`) verweist noch auf Abs 7. Die Materialien sind nicht gelesen. `datenBisBundeswahlbehoerde` rechnet mit den Daten nach Abs 8
  (*Lesart*).

## Rechtsprechung

Die Abfrage der Rechtssätze beim VfGH und VwGH zu §§ 45, 47, 52, 53 und 57 EuWO ergab keinen Treffer (Stand
25. Dezember 2026); die Suche nach ‚Europawahlordnung UND Wahlzelle‘ nur VfGH W I 2/2014 (Briefwahl, Stimmzettel),
der diese Regeln nicht auslegt.

## Nicht modelliert

* Die Einrichtung der Wahllokale und Wahlzellen im Einzelnen (§§ 41, 42, 44 Abs 2 bis 5).
* Das Einvernehmen bei Wahllokalen in der Nachbargemeinde (§ 39 Abs 5) als Verfahren.
* Ausführung der Ordnungsgewalt durch die Organe des öffentlichen Sicherheitsdienstes (§ 48 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39 bis 45, 47 bis 53 EuWO | `wahlzeit_grenze`, `zeugen_grenzen`, `verbot_dienstwaffe`, `ohne_ausweis`

namespace AustrianLawLean.EuWO.Wahlhandlung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BPraesWG.Briefwahl (inkrafttreten siebzehnUhr)

/-! ## Wahlort und Wahlzeit (§§ 39 und 43) -/

/-- § 39 Abs 2: Ist das festgesetzte Ende der Wahlzeit zulässig? `ende` in Minuten nach Mitternacht.
    @key 10001436/p39/abs2/satz3
    @nicht-modelliert 10001436/p39/abs1: Jede Gemeinde ist Wahlort.
    @nicht-modelliert 10001436/p39/abs2/satz1: Befugnis der Gemeindewahlbehörde zur Sprengeleinteilung.
    @nicht-modelliert 10001436/p39/abs2/satz2: Zuständigkeit für die Festsetzung.
    @nicht-modelliert 10001436/p39/abs3: Sicherung der Ausübung des Wahlrechts, ohne Maß.
    @nicht-modelliert 10001436/p39/abs4: Kundmachung „unverzüglich“.
    @nicht-modelliert 10001436/p39/abs5: Wahllokale in der Nachbargemeinde: Wertung „wesentlich erleichtert“, Einvernehmen.
    @nicht-modelliert 10001436/p39/abs6: Zahl der besonderen Wahlbehörden durch Verfügung. -/
def wahlzeitEndeZulaessig (wahltag ende : Nat) : Option Bool :=
  if wahltag < inkrafttreten then none else some (decide (ende ≤ siebzehnUhr))

theorem wahlzeit_grenze (w : Nat) (h : inkrafttreten ≤ w) :
    wahlzeitEndeZulaessig w (17 * 60) = some true ∧ wahlzeitEndeZulaessig w (17 * 60 + 1) = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [wahlzeitEndeZulaessig, h', siebzehnUhr]

example : wahlzeitEndeZulaessig (AVG.Fristen.tagNr 2029 6 10) (16 * 60) = some true := by decide

/-- § 39 Abs 2 letzter Satz: Letzter Tag, um Wahlsprengel, Wahllokale, Verbotszonen und Wahlzeit festzusetzen.
    @key 10001436/p39/abs2/satz4 -/
def festsetzungBis (wahltag stichtag : Nat) : Option Nat :=
  if wahltag < inkrafttreten then none else some (stichtag + 28)

/-- Barrierefreiheit der Wahllokale eines Gebäudes (§ 39 Abs 7). -/
inductive Barrierefrei where
  | erfuellt | verletzt
  deriving DecidableEq, Repr

/-- § 39 Abs 7: In jedem Gebäude mit Wahllokalen ist mindestens eines barrierefrei erreichbar; „bis spätestens
    1. Jänner 2028“ sind alle barrierefrei. `lokale` und `frei` zählen die Wahllokale eines Gebäudes. Vor 2028 gilt die
    Mindestanforderung, ab 1. Jänner 2028 alle. Die Soll-Vorschrift des ersten Satzes („nach Maßgabe der technischen
    Möglichkeiten“) ist kein Maßstab der Funktion.
    @key 10001436/p39/abs7/satz2
    @key 10001436/p39/abs7/satz4
    @nicht-modelliert 10001436/p39/abs7/satz1: Soll-Vorschrift „nach Maßgabe der technischen Möglichkeiten“.
    @nicht-modelliert 10001436/p39/abs7/satz3: Leitsysteme „oder gleichwertige Lösungen“ als Sachfrage. -/
def barrierefreiheit (wahltag lokale frei : Nat) : Option Barrierefrei :=
  if wahltag < inkrafttreten ∨ lokale = 0 ∨ lokale < frei then none
  else if wahltag < AVG.Fristen.tagNr 2028 1 1 then some (if 1 ≤ frei then .erfuellt else .verletzt)
  else some (if lokale ≤ frei then .erfuellt else .verletzt)

theorem barrierefrei_2028 :
    barrierefreiheit (AVG.Fristen.tagNr 2027 12 31) 3 1 = some .erfuellt ∧
    barrierefreiheit (AVG.Fristen.tagNr 2028 1 1) 3 2 = some .verletzt ∧
    barrierefreiheit (AVG.Fristen.tagNr 2028 1 1) 3 3 = some .erfuellt ∧
    barrierefreiheit (AVG.Fristen.tagNr 2027 12 31) 3 0 = some .verletzt ∧
    barrierefreiheit (AVG.Fristen.tagNr 2029 6 10) 0 0 = none := by decide

/-- § 39 Abs 8 Satz 2: Letzter Tag, an dem die Landeswahlbehörden die Daten an die Bundeswahlbehörde übermitteln
    (dreizehnter Tag vor der Wahl).
    @key 10001436/p39/abs8/satz2
    @nicht-modelliert 10001436/p39/abs8/satz1: Weiterleitung „unverzüglich“. -/
def datenBisLandeswahlbehoerden (wahltag : Nat) : Option Nat :=
  if wahltag < inkrafttreten then none else some (wahltag - 13)

/-- § 39 Abs 9: Letzter Tag, an dem die Bundeswahlbehörde die Daten zusammenfasst und übermittelt (neunter Tag vor
    der Wahl). Der Text verweist auf Abs 7, gemeint sind nach dem Zusammenhang die Daten nach Abs 8 (*Lesart*, siehe
    „Befunde“).
    @key 10001436/p39/abs9 -/
def datenBisBundeswahlbehoerde (wahltag : Nat) : Option Nat :=
  if wahltag < inkrafttreten then none else some (wahltag - 9)

example :
    let w := AVG.Fristen.tagNr 2029 6 10
    festsetzungBis w 100 = some 128 ∧ datenBisLandeswahlbehoerden w = some (w - 13) ∧
    datenBisBundeswahlbehoerde w = some (w - 9) ∧ datenBisBundeswahlbehoerde 100 = none := by decide

/-- § 40 Abs 3: Ist das Zustimmungserfordernis für einen Sprengel mit `waehler` Wählern gewahrt? Nur Abs 3 ist
    geprüft; `ja` heißt nicht, dass der Sprengel sonst zulässig ist. Ab 30 Wählern braucht es keine
    Zustimmung; darunter nur mit Zustimmung der Landeswahlbehörde, die nur bei gewahrtem Wahlgeheimnis gewährt werden
    darf.
    @key 10001436/p40/abs3
    @nicht-modelliert 10001436/p40/abs1: Richtwert „etwa siebzig Wähler in der Stunde“.
    @nicht-modelliert 10001436/p40/abs2: Befugnis bei Streulage. -/
def zustimmungGewahrt (waehler : Nat) (zustimmung : Bool) (geheimnisGewahrt : Wertung) : Wertung :=
  if 30 ≤ waehler then .ja else if zustimmung then geheimnisGewahrt else .nein

example : zustimmungGewahrt 30 false .nein = .ja ∧ zustimmungGewahrt 29 false .ja = .nein ∧
    zustimmungGewahrt 29 true .ja = .ja ∧ zustimmungGewahrt 29 true .offen = .offen := by decide

/-- § 43: Wahlkartenwähler können in jedem Wahllokal wählen, wenn sie die Wahlkarte der Behörde übergeben (§ 56
    Abs 2). Wem eine Wahlkarte ausgestellt ist, der kann ohne sie auch im eigenen Sprengel nicht wählen.
    @key 10001436/p43
    @nicht-modelliert 10001436/p41: Ausstattung des Wahllokals.
    @nicht-modelliert 10001436/p42: Lage der Wahllokale, „ohne besondere Schwierigkeiten“. -/
def wahlkartenwaehlerDarfHier (karteAusgestellt karteUebergeben eingetragenHier : Bool) : Bool :=
  if karteAusgestellt then karteUebergeben else eingetragenHier

example : wahlkartenwaehlerDarfHier true true false = true ∧ wahlkartenwaehlerDarfHier true false true = false ∧
    wahlkartenwaehlerDarfHier false false false = false := by decide

/-- § 44 Abs 1: Mindestzahl der Wahlzellen.
    @key 10001436/p44/abs1
    @key 10001436/p44/abs6
    @nicht-modelliert 10001436/p44/abs2: Herstellung der Zelle.
    @nicht-modelliert 10001436/p44/abs3: Ersatzvorrichtungen.
    @nicht-modelliert 10001436/p44/abs4: Ausstattung der Zelle.
    @nicht-modelliert 10001436/p44/abs5: Beleuchtung. -/
def mindestZellen (wahlberechtigte : Nat) : Nat := if 500 < wahlberechtigte then 2 else 1

/-- § 44 Abs 1 und 6: Erfüllt das Wahllokal die Zellenzahl? In einem barrierefrei erreichbaren Wahllokal muss
    mindestens eine Zelle barrierefrei benutzbar sein. Mehr barrierefreie als vorhandene Zellen gibt es nicht: `none`. -/
def zellenGenuegen (wahlberechtigte zellen barrierefreieZellen : Nat) (barrierefreiesLokal : Bool) : Option Bool :=
  if zellen < barrierefreieZellen then none
  else some (decide (mindestZellen wahlberechtigte ≤ zellen) && (!barrierefreiesLokal || decide (1 ≤ barrierefreieZellen)))

theorem zellen_grenze : mindestZellen 500 = 1 ∧ mindestZellen 501 = 2 := by decide

example : zellenGenuegen 500 1 0 false = some true ∧ zellenGenuegen 501 1 0 false = some false ∧
    zellenGenuegen 200 1 0 true = some false ∧ zellenGenuegen 200 1 1 true = some true ∧
    zellenGenuegen 200 1 2 true = none := by decide

/-! ## Verbotszone (§ 45) und Strafrahmen -/

/-- Was in der Zone oder im Gebäude geschieht. -/
inductive Handlung where
  | wahlwerbung | ansammlung | waffeTragen
  deriving DecidableEq, Repr

/-- § 45 Abs 1 und 2: Ist die Handlung am Wahltag im Gebäude des Wahllokals oder in der Verbotszone verboten?
    Die Ausnahme des Abs 2 gilt nur für Waffen, die Organe des öffentlichen Sicherheitsdienstes und
    Justizwachebeamte im Dienst nach ihren Vorschriften tragen müssen (`dienstpflicht`). Am Vortag und außerhalb der
    Zone ordnet § 45 nichts an (`some false` heißt nur: § 45 verbietet es nicht).
    @key 10001436/p45/abs1
    @key 10001436/p45/abs2 -/
def verbotenNachP45 (wahltag tag : Nat) (inDerZone : Bool) (h : Handlung) (dienstpflicht : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none
  else some (tag == wahltag && inDerZone && !(h == .waffeTragen && dienstpflicht))

/-- Die Ausnahme für die Dienstwaffe wirkt nur bei Waffen, nicht bei Werbung oder Ansammlung. -/
theorem verbot_dienstwaffe (w : Nat) (h : inkrafttreten ≤ w) :
    verbotenNachP45 w w true .waffeTragen true = some false ∧
    verbotenNachP45 w w true .wahlwerbung true = some true ∧
    verbotenNachP45 w w true .ansammlung true = some true ∧
    verbotenNachP45 w w true .waffeTragen false = some true := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [verbotenNachP45, h']

example : verbotenNachP45 (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 6 9) true .wahlwerbung false =
      some false ∧
    verbotenNachP45 (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 6 10) false .wahlwerbung false =
      some false := by decide

/-- Verwaltungsübertretungen der Wahlhandlung. -/
inductive Uebertretung where
  | verbotszone | anordnungNichtBefolgt | kuvertBeschriftet | falscheBehinderung
  deriving DecidableEq, Repr

/-- Strafrahmen: Höchstgeldstrafe in Cent und Höchstmaß der Ersatzfreiheitsstrafe in Tagen. -/
structure Rahmen where
  geldCent : Nat
  ersatzTage : Nat
  deriving DecidableEq, Repr

/-- §§ 45 Abs 3, 48 Abs 3, 50 Abs 2, 52 Abs 4: bis zu 218 Euro, Ersatzfreiheitsstrafe bis zu zwei Wochen. Bei § 50
    Abs 2 nur, wenn die Tat nicht strenger strafbar ist (`strengerStrafbar`); dann `none` (diese Norm ordnet nichts
    an).
    @key 10001436/p45/abs3
    @key 10001436/p48/abs3
    @key 10001436/p50/abs2
    @nicht-modelliert 10001436/p50/abs1: Farbe und Aufdruck der Wahlkuverts.
    @nicht-modelliert 10001436/p50/abs3: Kostentragung.
    @key 10001436/p52/abs4 -/
def strafrahmen (wahltag : Nat) (u : Uebertretung) (strengerStrafbar : Bool) : Option Rahmen :=
  if wahltag < inkrafttreten then none
  else if u = .kuvertBeschriftet ∧ strengerStrafbar then none
  else some ⟨21800, 14⟩

theorem strafrahmen_kuvert_subsidiaer (w : Nat) (h : inkrafttreten ≤ w) :
    strafrahmen w .kuvertBeschriftet true = none ∧ strafrahmen w .kuvertBeschriftet false = some ⟨21800, 14⟩ ∧
    strafrahmen w .anordnungNichtBefolgt true = some ⟨21800, 14⟩ := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [strafrahmen, h']

example : strafrahmen (AVG.Fristen.tagNr 2029 6 10) .verbotszone false = some ⟨21800, 14⟩ := by decide

/-! ## Wahlzeugen (§ 47) -/

/-- Ergebnis der Namhaftmachung oder des Austauschs eines Wahlzeugen. -/
inductive Zeugenstand where
  | zulaessig | zuVieleZeugen | verspaetet | nichtWahlberechtigt | ohneVeroeffentlichtenVorschlag
  deriving DecidableEq, Repr

/-- § 47 Abs 1: Zwei wahlberechtigte Wahlzeugen je Partei mit veröffentlichtem Wahlvorschlag je örtliche und
    besondere Wahlbehörde, namhaft zu machen spätestens am zehnten Tag vor dem Wahltag. `bereits` zählt die für diese
    Behörde schon namhaft gemachten. Vorausgesetzt (Annahmen): örtliche oder besondere Wahlbehörde, schriftliche
    Namhaftmachung bei der Bezirkswahlbehörde durch den zustellungsbevollmächtigten Vertreter oder eine von ihm
    bevollmächtigte Person. `tag` ist der Tag des Einlangens (§ 84 Abs 2). Nach § 5 Abs 4 kann die
    Bundeswahlbehörde eine Überschreitung der Termine des § 47 für zulässig erklären; das ist nicht gerechnet.
    @key 10001436/p47/abs1/satz1
    @key 10001436/p47/abs1/satz2
    @nicht-modelliert 10001436/p47/abs1/satz4: Eintrittsschein. -/
def zeugeNamhaft (wahltag tag bereits : Nat) (veroeffentlicht wahlberechtigt : Bool) : Option Zeugenstand :=
  if wahltag < inkrafttreten then none
  else some (if !veroeffentlicht then .ohneVeroeffentlichtenVorschlag
    else if !wahlberechtigt then .nichtWahlberechtigt
    else if 2 ≤ bereits then .zuVieleZeugen
    else if tag + 10 ≤ wahltag then .zulaessig else .verspaetet)

/-- § 47 Abs 1 Satz 3: Austausch bis zum dritten Tag vor dem Wahltag, durch die für die Namhaftmachung befugten
    Personen (Annahme). `tag` ist der Tag des Einlangens (§ 84 Abs 2); § 5 Abs 4 ist nicht gerechnet.
    @key 10001436/p47/abs1/satz3 -/
def austauschRechtzeitig (wahltag tag : Nat) : Option Bool :=
  if wahltag < inkrafttreten then none else some (decide (tag + 3 ≤ wahltag))

theorem zeugen_grenzen (w : Nat) (h : inkrafttreten ≤ w) (h10 : 11 ≤ w) :
    zeugeNamhaft w (w - 10) 1 true true = some .zulaessig ∧
    zeugeNamhaft w (w - 9) 1 true true = some .verspaetet ∧
    zeugeNamhaft w (w - 10) 2 true true = some .zuVieleZeugen ∧
    austauschRechtzeitig w (w - 3) = some true ∧ austauschRechtzeitig w (w - 2) = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  have a : w - 10 + 10 ≤ w := by omega
  have b : ¬ w - 9 + 10 ≤ w := by omega
  have c : w - 3 + 3 ≤ w := by omega
  have d : ¬ w - 2 + 3 ≤ w := by omega
  simp [zeugeNamhaft, austauschRechtzeitig, h', a, b, c, d]

example : zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 5 31) 0 true true = some .zulaessig ∧
    zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 5 31) 0 false true =
      some .ohneVeroeffentlichtenVorschlag ∧
    zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 5 31) 0 true false =
      some .nichtWahlberechtigt := by decide

/-- § 47 Abs 2: Sind Wahlzeugen zur Geheimhaltung verpflichtet? Nach der Fassung seit 1. September 2025 nicht;
    vorher sagt das Modell nichts.
    @key 10001436/p47/abs2 -/
def geheimhaltungspflichtWahlzeugen (wahltag : Nat) : Option Bool :=
  if wahltag < AVG.Fristen.tagNr 2025 9 1 then none else some false

example : geheimhaltungspflichtWahlzeugen (AVG.Fristen.tagNr 2029 6 10) = some false ∧
    geheimhaltungspflichtWahlzeugen (AVG.Fristen.tagNr 2024 6 9) = none := by decide

/-! ## Wahlleitung, Beginn, Betreten (§§ 48 bis 51) -/

/-- § 48 Abs 1: Wer leitet die Wahlhandlung?
    @key 10001436/p48/abs1
    @nicht-modelliert 10001436/p48/abs2: Sorgepflichten des Wahlleiters.
    @nicht-modelliert 10001436/p48/abs4: Mitwirkung der Sicherheitsorgane. -/
def leitung (inSprengelEingeteilt : Bool) : String :=
  if inSprengelEingeteilt then "Sprengelwahlbehörde" else "Gemeindewahlbehörde"

example : leitung true = "Sprengelwahlbehörde" ∧ leitung false = "Gemeindewahlbehörde" := by decide

/-- § 49 Abs 3: Die Mitglieder der Wahlbehörde, Hilfskräfte, Vertrauenspersonen und Wahlzeugen stimmen zuerst ab;
    wer im Verzeichnis eines anderen Sprengels steht, braucht eine Wahlkarte. Für Wahlkartenwähler gelten die §§ 54 und 56
    (Satz 3): Wem eine Karte ausgestellt ist, der braucht sie auch im eigenen Sprengel (`wahlkartenwaehlerDarfHier`).
    @key 10001436/p49/abs3/satz2
    @key 10001436/p49/abs3/satz3
    @nicht-modelliert 10001436/p49/abs1: Eröffnung und Übergabe der Unterlagen.
    @nicht-modelliert 10001436/p49/abs2: Prüfung der leeren Urne.
    @nicht-modelliert 10001436/p49/abs3/satz1: Reihenfolge der Stimmabgabe, Ordnungsregel ohne Rechtsfolge. -/
def dienstGibtStimmeAb (eingetragenHier karteAusgestellt karteUebergeben : Bool) : Bool :=
  wahlkartenwaehlerDarfHier karteAusgestellt karteUebergeben eingetragenHier

example : dienstGibtStimmeAb false false false = false ∧ dienstGibtStimmeAb false true true = true ∧
    dienstGibtStimmeAb true false false = true ∧ dienstGibtStimmeAb true true false = false := by decide

/-- Wer das Wahllokal betreten will (§ 51 Abs 1). -/
inductive Person where
  | wahlbehoerde | hilfskraft | vertrauensperson | wahlzeuge | waehler | begleitperson | wahlkartenBote
  | ordnungsorgan | akkreditiert | sonstige
  deriving DecidableEq, Repr

/-- § 51 Abs 1: Wer darf ins Wahllokal? `zumZweck` ist der Zweck der Anwesenheit (Stimmabgabe beim Wähler,
    erforderlich bei Begleit- und Ordnungspersonen). Beim Wahlzeugen ist der Eintrittschein (§ 47 Abs 1) vorausgesetzt.
    @key 10001436/p51/abs1/satz1
    @nicht-modelliert 10001436/p51/abs1/satz2: Verhaltenspflicht nach der Stimmabgabe ohne Rechtsfolge in diesem
      Paragraphen.
    @nicht-modelliert 10001436/p51/abs2: Legitimation und Niederschrift für Wahlbeobachter.
    @nicht-modelliert 10001436/p51/abs3: Befugnis zum Einzeleinlass. -/
def darfBetreten (p : Person) (zumZweck : Bool) : Bool :=
  match p with
  | .wahlbehoerde | .hilfskraft | .vertrauensperson | .wahlzeuge | .akkreditiert => true
  | .waehler | .begleitperson | .wahlkartenBote | .ordnungsorgan => zumZweck
  | .sonstige => false

example : darfBetreten .wahlzeuge false = true ∧ darfBetreten .waehler false = false ∧
    darfBetreten .waehler true = true ∧ darfBetreten .sonstige true = false := by decide

/-! ## Persönliche Ausübung und Begleitperson (§ 52) -/

/-- § 52 Abs 1 bis 3: Darf eine Begleitperson mit in die Wahlzelle? Nur bei Körper-, Sinnes- oder kognitiver
    Behinderung im Sinn des Abs 2 (`ausfuellenUnzumutbar`), mit selbst gewählter und gegenüber dem Wahlleiter
    bestätigter Person. Ein Vertreter (etwa Erwachsenenvertreter) ohne Auswahl und Bestätigung ist nicht zulässig; die
    Behörde entscheidet im Zweifel (Eingabe `.offen`).
    @key 10001436/p52/abs1/satz2
    @key 10001436/p52/abs2
    @key 10001436/p52/abs3/satz3
    @nicht-modelliert 10001436/p52/abs1/satz1: Persönliche Ausübung und Stimmzettel-Schablonen.
    @nicht-modelliert 10001436/p52/abs3/satz1: Entscheidung im Zweifelsfall; Eingabe `.offen`.
    @nicht-modelliert 10001436/p52/abs3/satz2: Festhalten in der Niederschrift.
    @nicht-modelliert 10001436/p52/abs5: Verweis auf § 58.
    @nicht-modelliert 10001436/p52/abs6: Information in leicht lesbarer Form. -/
def begleitpersonZulaessig (wahltag : Nat) (ausfuellenUnzumutbar : Wertung)
    (selbstGewaehlt bestaetigt : Bool) : Option Wertung :=
  if wahltag < inkrafttreten then none
  else if !(selbstGewaehlt && bestaetigt) then some .nein
  else some ausfuellenUnzumutbar

/-- § 52 Abs 1 Satz 3: Wie viele Personen dürfen die Zelle zugleich betreten?
    @key 10001436/p52/abs1/satz3 -/
def personenInZelle (begleitet : Wertung) : Option Nat :=
  match begleitet with | .ja => some 2 | .nein => some 1 | .offen => none

theorem begleitperson_ohne_bestaetigung (w : Nat) (h : inkrafttreten ≤ w) (u : Wertung) (s : Bool) :
    begleitpersonZulaessig w u s false = some .nein := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [begleitpersonZulaessig, h']

example : begleitpersonZulaessig (AVG.Fristen.tagNr 2029 6 10) .ja true true = some .ja ∧
    begleitpersonZulaessig (AVG.Fristen.tagNr 2029 6 10) .offen true true = some .offen ∧
    begleitpersonZulaessig (AVG.Fristen.tagNr 2029 6 10) .ja false true = some .nein ∧
    personenInZelle .ja = some 2 ∧ personenInZelle .nein = some 1 := by decide

/-! ## Identitätsfeststellung (§ 53) -/

/-- § 53: Ist der Wähler zur Stimmabgabe zuzulassen? Mit einer Urkunde oder amtlichen Bescheinigung, aus der die
    Identität einwandfrei ersichtlich ist (`urkunde`), ja. Ohne Urkunde nur, wenn er der Mehrheit der Mitglieder
    persönlich bekannt ist und niemand nach § 57 Abs 1 Einspruch erhebt. Ohne beides sagt § 53 nichts Weiteres; bei
    Zweifeln entscheidet die Behörde (§ 57), deshalb `offen` statt `nein`. Für Wähler mit `wahlkarte` gilt § 56 Abs 1
    (`EuWO.Stimmabgabe.wahlkartenZulassung`), hier `none`. Die Eintragung im Wählerverzeichnis wird vorausgesetzt.
    @key 10001436/p53/abs1
    @key 10001436/p53/abs3/satz1
    @nicht-modelliert 10001436/p53/abs2: Beispiele amtlicher Lichtbildausweise („insbesondere“).
    @nicht-modelliert 10001436/p53/abs3/satz2: Vermerk in der Niederschrift. -/
def zulassung (wahltag : Nat) (wahlkarte urkunde persoenlichBekannt einspruch : Bool) : Option Wertung :=
  if wahltag < inkrafttreten ∨ wahlkarte then none
  else if urkunde then some .ja
  else if persoenlichBekannt && !einspruch then some .ja
  else some .offen

theorem ohne_ausweis (w : Nat) (h : inkrafttreten ≤ w) :
    zulassung w false false true false = some .ja ∧ zulassung w false false true true = some .offen ∧
    zulassung w false false false false = some .offen ∧ zulassung w false true false true = some .ja := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [zulassung, h']

example : zulassung (AVG.Fristen.tagNr 2029 6 10) false false true false = some .ja ∧
    zulassung (AVG.Fristen.tagNr 2029 6 10) true true false false = none := by decide

end AustrianLawLean.EuWO.Wahlhandlung
