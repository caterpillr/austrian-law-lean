import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UrhG.Schutzdauer
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Schallträger: Herstellerrecht, Vergütung, Schutzdauer, Auflösung und Zusatzvergütung der Künstler (§ 76 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 76 (`NOR40241417`).

Ergänzend gelesen: § 116 Abs 1, 5 bis 7 und § 76 in der Fassung vom 1. Jänner 2013 (`NOR40041643`, historisch).

* **Recht des Herstellers:** Vervielfältigen, verbreiten, abrufbar machen; für Sendung und öffentliche Wiedergabe nur Vergütung.
* **Dauer:** 70 Jahre ab Erscheinen, sonst 70 Jahre ab rechtmäßiger öffentlicher Wiedergabe, sonst 50 Jahre ab Aufnahme.
* **Künstler:** Nach 50 Jahren kann er den Vertrag lösen, wenn der Hersteller nicht verkauft und abrufbar macht; bei Pauschalhonorar jährlich Anteil an 20 % der Einnahmen.

* **Geltung:** Heutige Fassung; Abs 5 und 7 bis 9 seit 1. November 2013, für Schallträger, deren Frist damals noch lief (§ 116 Abs 5). Ältere Fälle sind sonst nicht geprüft; vor den Novellen 1953 und 1972
  galten kürzere Fristen, für sehr alte Aufnahmen ist ein gerechnetes Ende daher ein spätester Wert. Wer überhaupt geschützt ist (Staatsangehörigkeit, Erscheinungsort; §§ 97 bis 99c), ist nicht gerechnet.

Zitate:
* **§ 76 Abs 1 UrhG:** „Wer akustische Vorgänge zu ihrer wiederholbaren Wiedergabe auf einem Schallträger festhält (Hersteller), hat mit den vom Gesetz bestimmten
  Beschränkungen das ausschließliche Recht, den Schallträger zu vervielfältigen, zu verbreiten und der Öffentlichkeit zur Verfügung zu stellen.“
* **§ 76 Abs 3 Satz 3 UrhG:** „Dieser Anteil beträgt mangels Einigung der Berechtigten die Hälfte der dem Hersteller nach Abzug der Einhebungskosten verbleibenden Vergütung.“
* **§ 76 Abs 5 UrhG:** „Das Schutzrecht an Schallträgern erlischt 70 Jahre nach dem Erscheinen des Schallträgers. Ist der Schallträger innerhalb von 50 Jahren nach der
  Aufnahme nicht erschienen, aber rechtmäßig zur öffentlichen Wiedergabe (§§ 17, 18 und 18a) benutzt worden, so erlischt das Schutzrecht 70 Jahre nach dieser. Ist der
  Schallträger innerhalb dieser Frist weder erschienen noch rechtmäßig zur öffentlichen Wiedergabe benutzt worden, so erlischt das Schutzrecht 50 Jahre nach der Aufnahme.“
* **§ 76 Abs 7 Satz 1 und 2 UrhG:** „Bietet der Hersteller nach Ablauf von fünfzig Jahren nach dem Beginn des Laufs der Schutzfrist den Schallträger nicht in ausreichender
  Menge zum Verkauf an (§ 9) oder stellt er ihn nicht der Öffentlichkeit zur Verfügung (§ 18a), so hat die im § 66 Abs. 1 bezeichnete Person das unverzichtbare Recht, den
  Vertrag, mit dem sie ausschließliche Rechte an der Aufzeichnung ihrer Darbietung dem Hersteller eingeräumt hat, vorzeitig zu lösen. Die Auflösung wird wirksam, wenn der
  Hersteller nicht innerhalb eines Jahres ab dem Zugang der Auflösungserklärung den Schallträger in ausreichender Menge zum Verkauf anbietet und der Öffentlichkeit zur
  Verfügung stellt.“
* **§ 76 Abs 8 Satz 2 UrhG:** „Der Hersteller hat für die Vergütung aller betroffenen Personen insgesamt 20% der Einnahmen aus der Vervielfältigung, der Verbreitung und
  der öffentlichen Zurverfügungstellung des betreffenden Schallträgers bereit zu stellen, die der Hersteller während des Vorjahres erzielt hat.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §76"` (Justiz, 9 Treffer), nur als Rechtssatz:
* **RS0121111:** »Berechtigter iSd § 76 UrhG ist der Hersteller eines Schallträgers. Dies ist jene natürliche oder juristische Person, die die mit der
  Schallträgerherstellung verbundenen organisatorischen, wirtschaftlichen und technischen Leistungen erbringt.«
* **RS0121112:** »Die Rechtmäßigkeit der Schallträgerherstellung ist für die Entstehung des Herstellerrechts ohne Bedeutung.«
* **RS0077195:** »In Ansehung rechtmäßig hergestellter (verbreiteter) Schallträger ist deren Hersteller weder das ausschließliche Recht der öffentlichen Wiedergabe
  eingeräumt; anstelle solcher Ausschließungsrechte ist lediglich ein Vergütungsanspruch nach § 76 Abs 3 UrhG vorgesehen.«
* **RS0103577:** betrifft eine Vervielfältigung zum persönlichen Gebrauch in einem Geschäftslokal (deutsche Entscheidung), heutige Abs 4 verlangt den privaten Gebrauch.

## Spannungen

### Alte Frist: was zählt als Veröffentlichung?
**Art:** Unionsrecht
**Wortlaut:** § 76 Abs 5 in der Fassung 2013: fünfzig Jahre ab Aufnahme, bei vorheriger Veröffentlichung ab dieser (§ 8: Zugänglichmachen mit Einwilligung, also auch die öffentliche Wiedergabe).
**Rechtsprechung:** Keine dazu gelesen; Art 3 Abs 2 der Richtlinie 2006/116/EG (Fassung 2006) lässt die Veröffentlichung einer früheren öffentlichen Wiedergabe vorgehen.
**Modell:** `schutzEnde` rechnet beide Lesarten (früheres Ereignis; Erscheinen vor Wiedergabe) und gibt bei Unterschied eine Spanne aus.

## Befunde

* **Verweis auf „§ 66 Abs. 1“:** § 76 Abs 7 bis 9 und § 116 Abs 6 verweisen auf einen Absatz, den § 66 seit 2015 nicht mehr hat. Gelesen ist der ausübende Künstler nach § 66.

## Zweifel

* **Rundung:** Das Gesetz sagt genau die Hälfte und genau 20 %; die Beträge stehen exakt in halben beziehungsweise hundertstel Cent, ohne Rundungsregel.

## Nicht modelliert

* @nicht-modelliert 10001848/p76/abs1/satz2: Begriffsausdehnung der Vervielfältigung (Überspielen); Teil des Vervielfältigungsrechts ohne eigene Rechnung.
* @nicht-modelliert 10001848/p76/abs3/satz5: Vergütung für die Nutzung zugunsten von Menschen mit Sehbehinderung nach § 42d Abs 8; gerechnet ist § 42d in `UrhG.BarrierefreiUndDataMining`.
* @nicht-modelliert 10001848/p76/abs4/satz2: Entsprechende Geltung von § 42 Abs 2, 3, 6, 7, § 42a, § 42b und § 56a; Abs 5 des § 42 ist in `privatkopieSchalltraegerGreift` enthalten.
* @nicht-modelliert 10001848/p76/abs5/satz4: Berechnung nach § 64 ist in der Fristfunktion enthalten.
* @nicht-modelliert 10001848/p76/abs6: Liste der entsprechend geltenden Bestimmungen (§§ 5 bis 74 Abs 5 in Auswahl, darunter § 71 Abs 3).
* @nicht-modelliert 10001848/p76/abs7/satz3: In den Fällen des § 70 übt der gemeinsame Vertreter aus; die Vertretung ist in `UrhG.Darbietungen` gerechnet.
Mutation: die überlebenden Mutanten vertauschen die Argumente von `letztesJahr` und sind gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 76 UrhG: Herstellerrecht, Vergütungsanteil, Schutzdauer, Vertragsauflösung, Zusatzvergütung, OGH RS0121111, RS0121112, RS0077195 | `schalltraeger_dauer`, `schalltraeger_aufloesung`, `zusatzschalltraeger_verguetung`

namespace AustrianLawLean.UrhG.SchalltraegerHersteller

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.UrhG (allesErfuellt)
open AustrianLawLean.UrhG.Schutzdauer (letztesJahr Spanne)

/-- Wer als Hersteller gilt. -/
inductive Hersteller where
  /-- Die Person, die die akustischen Vorgänge festhält. -/
  | festhaltende
  | unternehmensinhaber
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Satz 1 und 3: Hersteller ist, wer festhält; bei gewerbsmäßig hergestellten Schallträgern der Inhaber des Unternehmens. Ihm sind Vervielfältigen, Verbreiten und
    Abrufbarmachen vorbehalten.
    * @key 10001848/p76/abs1/satz1
    * @key 10001848/p76/abs1/satz3 -/
def herstellerDes (gewerbsmaessigHergestellt : Bool) : Hersteller := if gewerbsmaessigHergestellt then .unternehmensinhaber else .festhaltende

/-- Sendung oder öffentliche Wiedergabe: was schuldet der Nutzer dem Hersteller? -/
inductive Wiedergabefolge where
  /-- Unrechtmäßig hergestellt oder verbreitet: nicht benutzen (Abs 2). -/
  | verboten
  /-- Angemessene Vergütung an den Hersteller (Abs 3). -/
  | verguetung
  /-- § 76 Abs 3 sieht nichts vor. -/
  | keineAus76
  | offen
  deriving DecidableEq, Repr

/-- § 76 Abs 2 und 3 Satz 1: Sendung oder öffentliche Wiedergabe eines Schallträgers. `handelsOderAbrufbar`: zu Handelszwecken hergestellt oder der Öffentlichkeit zur Verfügung gestellt; `schutzLaeuft`:
    das Schutzrecht besteht noch (`schutzEnde`). Die Vorbehalte der §§ 68 Abs 2 und 72 Abs 2 (Künstler und Veranstalter) bleiben. `keineAus76` heißt: § 76 sieht nichts vor.
    * @key 10001848/p76/abs2
    * @key 10001848/p76/abs3/satz1 -/
def wiedergabeFolge (rechtswidrigHergestelltOderVerbreitet handelsOderAbrufbar schutzLaeuft : Wertung) : Wiedergabefolge :=
  match schutzLaeuft with
  | .nein => .keineAus76
  | .offen => .offen
  | .ja => match rechtswidrigHergestelltOderVerbreitet with
    | .ja => .verboten
    | .offen => .offen
    | .nein => match handelsOderAbrufbar with
      | .ja => .verguetung
      | .nein => .keineAus76
      | .offen => .offen

/-- § 76 Abs 3 Satz 2 und 3: Anteil der ausübenden Künstler an der Vergütung, in halben Cent (Eingaben in Cent): mit Einigung der vereinbarte, sonst die Hälfte nach Abzug der Einhebungskosten.
    `none`: unmögliche Zahlen (Kosten über der Vergütung).
    * @key 10001848/p76/abs3/satz2
    * @key 10001848/p76/abs3/satz3 -/
def kuenstlerAnteilHalbcent (verguetungCent einhebungskostenCent : Nat) (vereinbartCent : Option Nat) : Option Nat :=
  match vereinbartCent with
  | some a => some (2 * a)
  | none => if einhebungskostenCent > verguetungCent then none else some (verguetungCent - einhebungskostenCent)

/-- § 76 Abs 3 Satz 4: Nur Verwertungsgesellschaften können die Ansprüche geltend machen.
    * @key 10001848/p76/abs3/satz4 -/
def anspruchDurchNutzer (anspruch : Wertung) (verwertungsgesellschaft : Bool) : Wertung :=
  AustrianLawLean.UrhG.nurUeberVerwertungsgesellschaft anspruch verwertungsgesellschaft

/-- § 76 Abs 4 Satz 1: Privatkopie einer Wiedergabe eines Schallträgers: natürliche Person, privat, nicht kommerziell, einzelne Stücke; § 42 Abs 5 gilt entsprechend (Satz 2).
    * @key 10001848/p76/abs4/satz1 -/
def privatkopieSchalltraegerGreift (natuerlichePerson privat kommerziell einzelne : Bool) (vorlageOffensichtlichRechtswidrig : Wertung) : Wertung :=
  allesErfuellt [ofBool (natuerlichePerson && privat && !kommerziell && einzelne), vorlageOffensichtlichRechtswidrig.nicht]

/-- § 76 Abs 5 mit § 116 Abs 5: letztes Jahr des Schutzrechts. `erschienen`: Jahr des Erscheinens; `benutzt`: Jahr der ersten rechtmäßigen öffentlichen Wiedergabe. Erschienen binnen 50 Jahren:
    70 Jahre ab Erscheinen; sonst benutzt binnen 50 Jahren: 70 Jahre ab Benutzung; sonst 50 Jahre ab Aufnahme. War nach der alten Regel (50 Jahre) schon vor dem 1. November 2013 Schluss, bleibt es dabei.
    Die alte Regel wird in zwei Lesarten gerechnet (früheres Ereignis oder Erscheinen vor Wiedergabe); führen sie zu verschiedenen Enden, steht eine Spanne. `none`: Ereignis vor der Aufnahme.
    * @key 10001848/p76/abs5/satz1
    * @key 10001848/p76/abs5/satz2
    * @key 10001848/p76/abs5/satz3
    * @key 10001848/p116/abs1
    * @key 10001848/p116/abs5
    * @key 10001848/p112/t1 -/
def schutzEnde (aufnahme : Nat) (erschienen benutzt : Option Nat) : Option Spanne :=
  let vorher := fun (o : Option Nat) => match o with | some j => decide (j < aufnahme) | none => false
  if vorher erschienen || vorher benutzt then none
  else
    let basis := letztesJahr aufnahme 50
    let binnen := fun (o : Option Nat) => match o with | some j => (if j ≤ basis then some j else none) | none => none
    let neu := match binnen erschienen with
      | some e => letztesJahr e 70
      | none => match binnen benutzt with
        | some b => letztesJahr b 70
        | none => basis
    let enden := fun (x : Option Nat) =>
      let alt := match x with | some j => letztesJahr j 50 | none => basis
      if alt < 2013 then alt else neu
    let frueheres : Option Nat := match binnen erschienen, binnen benutzt with
      | some e, some b => some (min e b)
      | some e, none => some e
      | none, some b => some b
      | none, none => none
    let erscheinenZuerst : Option Nat := match binnen erschienen with
      | some e => some e
      | none => binnen benutzt
    some ⟨min (enden frueheres) (enden erscheinenZuerst), max (enden frueheres) (enden erscheinenZuerst)⟩

/-- Das Jahr, mit dem die siebzigjährige Frist beginnt (Erscheinen, sonst Wiedergabe, jeweils binnen fünfzig Jahren ab Aufnahme). `none`: nur aufgenommen. -/
def fristEreignis (aufnahme : Nat) (erschienen benutzt : Option Nat) : Option Nat :=
  let binnen := fun (o : Option Nat) => match o with | some j => (if aufnahme ≤ j && j ≤ letztesJahr aufnahme 50 then some j else none) | none => none
  match binnen erschienen with
  | some e => some e
  | none => binnen benutzt

/-- **Tonbänder:** Aufnahme 1970, 1971 erschienen: bis 2041. Nur 1972 gesendet: bis 2042. Nie genutzt: bis 2020. 1962 erschienen: seit Ende 2012 frei. 1955 aufgenommen, 1960 gesendet, 1965 erschienen: nach
    der einen Lesart bis 2010, nach der anderen bis 2035. -/
theorem schalltraeger_dauer :
    schutzEnde 1970 (some 1971) none = some ⟨2041, 2041⟩ ∧ schutzEnde 1970 none (some 1972) = some ⟨2042, 2042⟩ ∧ schutzEnde 1970 none none = some ⟨2020, 2020⟩ ∧
    schutzEnde 1970 (some 1975) (some 1972) = some ⟨2045, 2045⟩ ∧ schutzEnde 1970 (some 2021) (some 1972) = some ⟨2042, 2042⟩ ∧ schutzEnde 1970 (some 2021) none = some ⟨2020, 2020⟩ ∧
    schutzEnde 1962 (some 1962) none = some ⟨2012, 2012⟩ ∧ schutzEnde 1963 (some 1963) none = some ⟨2033, 2033⟩ ∧ schutzEnde 1970 none (some 1969) = none ∧
    schutzEnde 1970 (some 1969) none = none ∧ schutzEnde 2000 none (some 2049) = some ⟨2119, 2119⟩ ∧ schutzEnde 1970 (some 2020) none = some ⟨2090, 2090⟩ ∧
    schutzEnde 1955 (some 1965) (some 1960) = some ⟨2010, 2035⟩ ∧ schutzEnde 1960 (some 1965) none = some ⟨2035, 2035⟩ ∧ schutzEnde 1960 none (some 1965) = some ⟨2035, 2035⟩ ∧
    schutzEnde 1955 (some 1960) (some 1965) = some ⟨2010, 2010⟩ ∧
    fristEreignis 1970 (some 1971) (some 1972) = some 1971 ∧ fristEreignis 1970 none (some 1972) = some 1972 ∧ fristEreignis 1970 (some 2021) (some 1972) = some 1972 ∧
    fristEreignis 1970 (some 2020) none = some 2020 ∧ fristEreignis 1970 (some 1969) none = none ∧ fristEreignis 1970 (some 1970) none = some 1970 ∧ fristEreignis 1970 none none = none := by decide

/-- **Radio und Vergütung:** Eine gekaufte CD im Radio: Vergütung; die Raubkopie ist verboten; nach dem Schutzende sieht § 76 nichts vor. Von 1001 Cent nach 100 Kosten bekommen die Künstler 450,5 Cent. -/
theorem schalltraeger_verguetung :
    wiedergabeFolge nein ja ja = .verguetung ∧ wiedergabeFolge ja ja ja = .verboten ∧ wiedergabeFolge nein nein ja = .keineAus76 ∧ wiedergabeFolge Wertung.offen ja ja = .offen ∧
    wiedergabeFolge nein Wertung.offen ja = .offen ∧ wiedergabeFolge ja ja nein = .keineAus76 ∧ wiedergabeFolge ja ja Wertung.offen = .offen ∧
    kuenstlerAnteilHalbcent 1000 100 none = some 900 ∧ kuenstlerAnteilHalbcent 1001 100 none = some 901 ∧ kuenstlerAnteilHalbcent 100 1000 none = none ∧ kuenstlerAnteilHalbcent 1000 100 (some 700) = some 1400 ∧
    kuenstlerAnteilHalbcent 100 100 none = some 0 ∧
    anspruchDurchNutzer ja true = ja ∧ anspruchDurchNutzer ja false = nein ∧
    privatkopieSchalltraegerGreift true true false true nein = ja ∧ privatkopieSchalltraegerGreift true true false true ja = nein ∧ privatkopieSchalltraegerGreift false true false true nein = nein ∧
    privatkopieSchalltraegerGreift true false false true nein = nein ∧ privatkopieSchalltraegerGreift true true true true nein = nein ∧ privatkopieSchalltraegerGreift true true false false nein = nein ∧
    herstellerDes true = .unternehmensinhaber ∧ herstellerDes false = .festhaltende := by decide

/-- Läuft der Schutz im Jahr `jahr` und ist die siebzigjährige Frist maßgebend? Ergebnis: Jahr des fristauslösenden Ereignisses und wie sicher der Schutz noch läuft. `none`: nie verlängerte
    (nur aufgenommene) oder unmögliche Daten. -/
def verlaengerung (aufnahme : Nat) (erschienen benutzt : Option Nat) (jahr : Nat) : Option (Nat × Wertung) :=
  match fristEreignis aufnahme erschienen benutzt, schutzEnde aufnahme erschienen benutzt with
  | some e, some s => some (e, s.laeuft jahr)
  | _, _ => none

/-- § 76 Abs 7 Satz 1 mit § 116 Abs 5: Darf der ausübende Künstler den Vertrag lösen? Ausschließliche Rechte eingeräumt, seit dem Beginn der Schutzfrist (1. Jänner nach dem Erscheinen oder der Wiedergabe)
    sind fünfzig Jahre verstrichen, die Frist läuft noch, und der Hersteller bietet nicht ausreichend zum Verkauf an oder stellt nicht zur Verfügung. Ohne Erscheinen oder Wiedergabe gibt es keine Verlängerung
    (`nein`). Für Schallträger, deren alte Frist vor dem 1. November 2013 abgelaufen war, gilt Abs 7 nicht.
    * @key 10001848/p76/abs7/satz1 -/
def aufloesungsrechtBesteht (aufnahme : Nat) (erschienen benutzt : Option Nat) (jahr : Nat) (ausschliesslichEingeraeumt verkaufsAngebotAusreichend oeffentlichVerfuegbar : Wertung) : Wertung :=
  match verlaengerung aufnahme erschienen benutzt jahr with
  | none => nein
  | some (e, laeuft) => allesErfuellt [ausschliesslichEingeraeumt, ofBool (decide (e + 51 ≤ jahr)), laeuft, (und verkaufsAngebotAusreichend oeffentlichVerfuegbar).nicht]

/-- § 76 Abs 7 Satz 2 und 4: Ist die Auflösung wirksam? Nur wenn das Auflösungsrecht besteht (`aufloesungsrechtBesteht`), und nicht, wenn der Hersteller binnen eines Jahres ab Zugang verkauft und zur Verfügung stellt
    (`nachgeholtAm`: Tag, an dem beides vorlag). Vor Ablauf der Frist ist sie noch nicht wirksam. Bei Fristende am Wochenende: beide Lesarten, dazwischen `offen`.
    `ja` = wirksam; dann erlöschen die Rechte des Herstellers am Schallträger (Satz 4).
    * @key 10001848/p76/abs7/satz2
    * @key 10001848/p76/abs7/satz4 -/
def aufloesungWirksam (aufloesungsrecht : Wertung) (zugang heute : Datum) (nachgeholtAm : Option Datum) : Wertung :=
  let rechtzeitig := fun d => Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (zugang.plusMonate 12) d
  und aufloesungsrecht (match nachgeholtAm with
    | some d => if d.lt zugang then Wertung.offen else (rechtzeitig d).nicht
    | none => if heute.lt zugang then Wertung.offen else (rechtzeitig heute).nicht)

/-- **Altes Album:** 1970 erschienen, 2021 erstmals Jahr 51. Ohne Angebot darf gelöst werden; das Jahr danach wirkt die Erklärung (Zugang 8. März 2027, ein Jahr bis 8. März 2028). Nach 2040 ist nichts mehr zu lösen. -/
theorem schalltraeger_aufloesung :
    aufloesungsrechtBesteht 1970 (some 1970) none 2021 ja nein ja = ja ∧ aufloesungsrechtBesteht 1970 (some 1970) none 2020 ja nein ja = nein ∧ aufloesungsrechtBesteht 1970 (some 1970) none 2027 ja ja ja = nein ∧
    aufloesungsrechtBesteht 1970 (some 1970) none 2027 ja ja nein = ja ∧ aufloesungsrechtBesteht 1970 (some 1970) none 2027 nein nein nein = nein ∧ aufloesungsrechtBesteht 1970 (some 1970) none 2027 ja Wertung.offen ja = Wertung.offen ∧
    aufloesungsrechtBesteht 1970 (some 1970) none 2040 ja nein ja = ja ∧ aufloesungsrechtBesteht 1970 (some 1970) none 2041 ja nein ja = nein ∧ aufloesungsrechtBesteht 1970 (some 1970) none 2050 ja nein ja = nein ∧
    aufloesungsrechtBesteht 1970 none none 2021 ja nein ja = nein ∧ aufloesungsrechtBesteht 1955 (some 1965) (some 1960) 2030 ja nein ja = Wertung.offen ∧
    aufloesungsrechtBesteht 1970 (some 1975) (some 1972) 2025 ja nein ja = nein ∧ aufloesungsrechtBesteht 1970 (some 1975) (some 1972) 2026 ja nein ja = ja ∧
    aufloesungWirksam ja ⟨2027, 3, 8⟩ ⟨2028, 3, 8⟩ none = nein ∧ aufloesungWirksam ja ⟨2027, 3, 8⟩ ⟨2028, 3, 9⟩ none = ja ∧ aufloesungWirksam ja ⟨2027, 3, 8⟩ ⟨2028, 6, 1⟩ (some ⟨2028, 3, 8⟩) = nein ∧
    aufloesungWirksam ja ⟨2027, 3, 8⟩ ⟨2028, 6, 1⟩ (some ⟨2028, 3, 9⟩) = ja ∧ aufloesungWirksam ja ⟨2027, 3, 8⟩ ⟨2027, 3, 7⟩ none = Wertung.offen ∧
    aufloesungWirksam ja ⟨2027, 3, 8⟩ ⟨2028, 6, 1⟩ (some ⟨2027, 3, 7⟩) = Wertung.offen ∧ aufloesungWirksam nein ⟨2027, 3, 8⟩ ⟨2028, 3, 9⟩ none = nein ∧
    aufloesungWirksam Wertung.offen ⟨2027, 3, 8⟩ ⟨2028, 3, 9⟩ none = Wertung.offen := by decide +kernel

/-- § 76 Abs 8 Satz 1: Steht für das Kalenderjahr `jahr` die jährliche Zusatzvergütung zu? Pauschalentgelt; volle Jahre ab dem 51. Jahr nach Beginn des Laufs, solange der Schutz läuft.
    * @key 10001848/p76/abs8/satz1 -/
def zusatzverguetungFuerJahr (aufnahme : Nat) (erschienen benutzt : Option Nat) (jahr : Nat) (pauschalesEntgelt : Wertung) : Wertung :=
  match verlaengerung aufnahme erschienen benutzt jahr with
  | none => nein
  | some (e, laeuft) => allesErfuellt [pauschalesEntgelt, ofBool (decide (e + 51 ≤ jahr)), laeuft]

/-- § 76 Abs 8 Satz 2: Der Topf, in hundertstel Cent: 20 % der Vorjahreseinnahmen (Cent).
    * @key 10001848/p76/abs8/satz2 -/
def zusatzTopfHundertstelCent (einnahmenVorjahrCent : Nat) : Nat := einnahmenVorjahrCent * 20

/-- § 76 Abs 8 Satz 3: Muss der Hersteller für die Nutzung im Jahr `nutzungsjahr` Auskunft geben? Wenn er den Schallträger ab dem 51. Jahr und solange der Schutz läuft nutzt und Auskunft verlangt wird.
    * @key 10001848/p76/abs8/satz3 -/
def auskunftGeschuldet (aufnahme : Nat) (erschienen benutzt : Option Nat) (nutzungsjahr : Nat) (nutztDenSchalltraeger verlangt : Wertung) : Wertung :=
  match verlaengerung aufnahme erschienen benutzt nutzungsjahr with
  | none => nein
  | some (e, laeuft) => allesErfuellt [nutztDenSchalltraeger, verlangt, ofBool (decide (e + 51 ≤ nutzungsjahr)), laeuft]

/-- § 76 Abs 8 Satz 4: Nur eine Verwertungsgesellschaft kann die Zusatzvergütung geltend machen.
    * @key 10001848/p76/abs8/satz4 -/
def zusatzAnspruchDurchNutzer (anspruch : Wertung) (verwertungsgesellschaft : Bool) : Wertung :=
  AustrianLawLean.UrhG.nurUeberVerwertungsgesellschaft anspruch verwertungsgesellschaft

/-- § 76 Abs 9: Dürfen Vorschüsse oder sonstige vereinbarte Abzüge ein nutzungsabhängiges Entgelt im Jahr `jahr` schmälern? `nein` = dürfen nicht (ab dem 50. Jahr nach Beginn des Laufs, solange der Schutz läuft,
    ab 2014). Sonst sagt Abs 9 nichts (`offen`).
    * @key 10001848/p76/abs9 -/
def abzugVomNutzungsentgeltErlaubt (aufnahme : Nat) (erschienen benutzt : Option Nat) (jahr : Nat) (nutzungsabhaengig : Bool) : Wertung :=
  match verlaengerung aufnahme erschienen benutzt jahr with
  | some (e, .ja) => if nutzungsabhaengig && decide (e + 50 ≤ jahr) && decide (2014 ≤ jahr) then nein else Wertung.offen
  | _ => Wertung.offen

/-- **Zusatzvergütung:** Für das Jahr 2021 bei einer 1970 erschienenen Aufnahme mit Pauschale, bis 2040; davon 20 % der Einnahmen. Eine 1962 erschienene Aufnahme war vor dem 1. November 2013 frei. -/
theorem zusatzschalltraeger_verguetung :
    zusatzverguetungFuerJahr 1970 (some 1970) none 2021 ja = ja ∧ zusatzverguetungFuerJahr 1970 (some 1970) none 2020 ja = nein ∧ zusatzverguetungFuerJahr 1970 (some 1970) none 2040 ja = ja ∧
    zusatzverguetungFuerJahr 1970 (some 1970) none 2041 ja = nein ∧ zusatzverguetungFuerJahr 1970 (some 1970) none 2030 nein = nein ∧ zusatzverguetungFuerJahr 1962 (some 1962) none 2013 ja = nein ∧
    zusatzverguetungFuerJahr 1970 none none 2021 ja = nein ∧
    zusatzTopfHundertstelCent 100000 = 2000000 ∧ zusatzTopfHundertstelCent 7 = 140 ∧
    auskunftGeschuldet 1970 (some 1970) none 2021 ja ja = ja ∧ auskunftGeschuldet 1970 (some 1970) none 2020 ja ja = nein ∧ auskunftGeschuldet 1970 (some 1970) none 2030 nein ja = nein ∧
    auskunftGeschuldet 1962 (some 1962) none 2013 ja ja = nein ∧ auskunftGeschuldet 1970 none none 2030 ja ja = nein ∧
    zusatzAnspruchDurchNutzer ja false = nein ∧ zusatzAnspruchDurchNutzer ja true = ja ∧
    abzugVomNutzungsentgeltErlaubt 1970 (some 1970) none 2020 true = nein ∧ abzugVomNutzungsentgeltErlaubt 1970 (some 1970) none 2019 true = Wertung.offen ∧
    abzugVomNutzungsentgeltErlaubt 1970 (some 1970) none 2030 false = Wertung.offen ∧ abzugVomNutzungsentgeltErlaubt 1970 (some 1970) none 2041 true = Wertung.offen ∧
    abzugVomNutzungsentgeltErlaubt 1963 (some 1963) none 2013 true = Wertung.offen ∧ abzugVomNutzungsentgeltErlaubt 1963 (some 1963) none 2014 true = nein ∧
    abzugVomNutzungsentgeltErlaubt 1970 none none 2030 true = Wertung.offen := by decide

end AustrianLawLean.UrhG.SchalltraegerHersteller
