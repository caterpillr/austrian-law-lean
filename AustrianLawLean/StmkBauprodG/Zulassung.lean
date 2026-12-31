import AustrianLawLean.BauprodukteLaender.Zulassung

/-!
# Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013: Verwendung, Bereitstellung, Registrierung und Bautechnische Zulassung

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000036` (RIS, Landesrecht Steiermark), Stand der Abfrage 30. Dezember 2026. Die gemeinsame Logik und die
Lesarten stehen in `BauprodukteLaender.Zulassung`. Die Strafbestimmungen sind in `StmkBauprodG.Strafen`.

Fassung: § 4 (`LST40031075`, ab 15. 7. 2023), § 5 (`LST40000378`, ab 24. 8. 2013), § 3 (`LST40000376`, ab 24. 8. 2013), § 10 (`LST40000383`, ab 24. 8. 2013), § 13 (`LST40024867`, ab 30. 10. 2019), § 7 (`LST40031076`, ab 15. 7. 2023), § 8 (`LST40000381`, ab 24. 8. 2013), § 9 (`LST40000382`, ab 24. 8. 2013), § 12 (`LST40000385`, ab 24. 8. 2013), § 24 (`LST40000403`, ab 1. 1. 2014).

Wortlaut zur Verwendung von Produkten der Baustoffliste ÖA: „und sie das Einbauzeichen gemäß § 9 tragen.“ (§ 5, Schlusssatz).

## Rechtsprechung

Die Suche nach dem Titel des Gesetzes (VwGH, LVwG, VfGH; Abruf 30. Dezember 2026) findet keinen Rechtssatz zu diesen
Bestimmungen.

## Geltungsbeginn

Jede Funktion, die von einer Fassung abhängt, hat einen `stichtag` oder Tag und sagt für einen Tag, der früher liegt als der Beginn der gelesenen Fassung, `nichtGeregelt` bzw. `none`.
Frühere Fassungen sind nicht gelesen.

## Befunde

In der Steiermark fehlt ohne Einbauzeichen die Voraussetzung der Verwendung, bei der Bereitstellung ist wegen der
Strafbestimmung offen (`stmk_markt_ohne_zeichen`). Nur ihr Gesetz nennt eine Entscheidungsfrist für die Registrierung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 3 Abs 1 nennt für die Bereitstellung kein Einbauzeichen, § 23 Abs 1 Z 2 bestraft die Bereitstellung ohne das erforderliche Zeichen. `bereitstellungOeA` sagt für ein sonst entsprechendes Produkt ohne Zeichen `offen`.

## Annahmen

* **Verordnung (EU) 2024/3110** (EUR-Lex, gelesen am 31. Dezember 2026: Art 3, 94 bis 96). Die neue Bauprodukteverordnung gilt
  seit 8. Jänner 2026 (einzelne Teile seit 7. Jänner 2025, Art 92 ab 8. Jänner 2027) und hebt die Verordnung (EU) Nr. 305/2011
  auf; ein Teil davon (unter anderem die Art 4 bis 9 und 11 bis 18) gilt bis 8. Jänner 2040 für Produkte unter fortgeltenden
  harmonisierten Normen und Europäischen Bewertungsdokumenten weiter (Art 95 Abs 3, 4 und 8). Verweise auf die alte Verordnung
  gelten als Verweise auf die neue (Art 94). Die Pflichten der neuen Verordnung gelten für eine Produktfamilie erst ein Jahr nach
  dem Durchführungsrechtsakt (Art 95 Abs 9). Angenommen wird: Ob ein Produkt harmonisiert ist, nach welcher der beiden
  Verordnungen und mit welcher CE-Kennzeichnung, ist Tatsache (Eingabe).

## Nicht modelliert

* Angenommen wird: Das Einbauzeichen bringt der Hersteller bzw. die Herstellerin an (`zeichenAnbringen` prüft das nicht).
* Angenommen wird: Der Antrag auf Zulassung und der auf Verlängerung sind schriftlich gestellt (`antragVoraussetzungen`,
  `verlaengerungRechtzeitig` prüfen die Schriftform nicht).
* Dass Produkte mit Bautechnischer Zulassung ‚jedenfalls‘ bereitgestellt werden dürfen, ist nur für Produkte der
  Baustofflisten gerechnet, nicht für andere.
* Die Baustofflisten ÖA und ÖE selbst (Verordnungen des Österreichischen Instituts für Bautechnik): ob ein Produkt dort
  steht, welche Regelwerke, Klassen und Geltungsdauern dort gelten, ist Eingabe.
* Ob eine Zulassung oder Registrierung eines anderen Landes vorliegt: Das Gesetz erkennt sie an; das steckt in den
  Eingaben `zulassung` und `vorgesehen`.
* Zusätzliche Anforderungen an bestimmte Produkte, die neben den hier modellierten Regeln gelten: Baustoffe mit Gammastrahlung (§ 13f) und Produkte in Berührung mit Trinkwasser (§ 13g).
* Ökodesign (Konformitätsbewertung, CE-Kennzeichnung), Marktüberwachung, Kosten, Behörden und Verfahrensvorschriften.
* Inhalt und Unterlagen der Zulassung, Vorschreibungen, Veröffentlichung der Liste.
-/

-- Modultabelle: §§ 5, 3, 10, 13, 7, 8, 9, 12 Steiermärkisches Bauprodukte- und Marktüberwachungsgesetz 2013 (Verwendung, Bereitstellung, Zulassung; Fassungen im Kopf) | `stmk_stichtag_verwendung`, `stmk_zulassung_grenze`

namespace AustrianLawLean.StmkBauprodG.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauprodukteLaender.Zulassung

/-- Beginn der gelesenen Fassung von § 3. -/
def bereitstellungAb : Datum := ⟨2013, 8, 24⟩

/-- Beginn der gelesenen Fassung von § 10. -/
def harmonisiertAb : Datum := ⟨2013, 8, 24⟩

/-- Beginn der gelesenen Fassung von § 13. -/
def sonstigeAb : Datum := ⟨2019, 10, 30⟩

/-- Beginn der gelesenen Fassung von § 12. -/
def zulassungAb : Datum := ⟨2013, 8, 24⟩

/-- Beginn der gelesenen Fassung von § 9. -/
def zeichenAb : Datum := ⟨2013, 8, 24⟩

/-- Beginn der gelesenen Fassung von § 7. -/
def registrierungAb : Datum := ⟨2023, 7, 15⟩

/-- Beginn der gelesenen Fassung von §§ 4 und 5 (die spätere der beiden). -/
def verwendungAb : Datum := ⟨2023, 7, 15⟩

/-- § 5: Verwendung eines Produkts der Baustoffliste ÖA. Der Abschnitt gilt nur für Serienprodukte
    (§ 4).

@key 20000036/p5
@key 20000036/p4 -/
def verwendungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit verwendungAb stichtag (if p.serie then oeA .stets p else .nichtGeregelt)

/-- § 3: Bereitstellung eines Produkts der Baustoffliste ÖA auf dem Markt. Ohne Einbauzeichen ist ein sonst entsprechendes Serienprodukt `offen`, weil § 23 Abs 1 Z 2 die Bereitstellung ohne das als Nachweis der
    Verwendbarkeit erforderliche Zeichen bestraft.

@key 20000036/p3/abs1
@key 20000036/p3/abs3 -/
def bereitstellungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit bereitstellungAb stichtag (marktOhneZeichen p.serie p)

/-- § 3: Bereitstellung eines harmonisierten Produkts (Baustoffliste ÖE).

@key 20000036/p3/abs2 -/
def bereitstellungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit bereitstellungAb stichtag (bereitstellungHarmonisiert true p)

/-- § 10: Verwendung eines harmonisierten Produkts.

@key 20000036/p10 -/
def verwendungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit harmonisiertAb stichtag (harmonisiertKern p)

/-- § 13: Verwendung eines sonstigen Produkts; `baurecht` sagt, ob das Baurecht des Landes eingehalten ist.

@key 20000036/p13 -/
def sonstigeVerwendung (stichtag : Datum) (inListe zulassung : Bool) (baurecht : Wertung) : Pruefung :=
  seit sonstigeAb stichtag (sonstige inListe zulassung baurecht)

/-- § 9: Darf das Einbauzeichen angebracht werden? `registriert`: Für das Produkt liegt eine Registrierung vor. `serie`: in Serie oder
    serienähnlich hergestellt (sonst `nichtGeregelt`).

@key 20000036/p9/abs1
@nicht-modelliert 20000036/p9/abs2: widerlegbare Vermutung der Verwendbarkeit
@nicht-modelliert 20000036/p9/abs3: Muster der Anlage
@key 20000036/p9/abs4 -/
def zeichenAnbringen (stichtag : Datum) (serie registriert : Bool) (entsprichtGesetz : Wertung) : Pruefung :=
  seit zeichenAb stichtag (if serie then anbringen true registriert entsprichtGesetz else .nichtGeregelt)

/-- §§ 7 und 8: Liegen die Voraussetzungen der Registrierung vor? `vorgesehen`: Die Baustoffliste ÖA sieht für das
    Produkt eine Registrierung vor. Nur für Serienprodukte.

@key 20000036/p7/abs2
@key 20000036/p7/abs1
@nicht-modelliert 20000036/p7/abs3: Anerkennung von Registrierungen anderer Länder (in den Eingaben)
@nicht-modelliert 20000036/p8/abs1: Form und Unterlagen des Antrags
@key 20000036/p8/abs2
@nicht-modelliert 20000036/p8/abs3: formlose Mitteilung und Bescheid auf Verlangen -/
def registrierungVoraussetzungen (stichtag : Datum) (vorgesehen : Bool) (p : Produkt) : Pruefung :=
  seit registrierungAb stichtag (if p.serie then registrierung vorgesehen p else .nichtGeregelt)

/-- § 12 Abs 4: Höchstens fünf Jahre, ab Erteilung (`beginn`) bzw. ab dem bisherigen Ablauf. `none` vor der
    gelesenen Fassung oder bei einem Ende vor dem Beginn. Abs 1 (wer in welchen Fällen beantragen kann) und Abs 3
    (Zurückweisung) rechnet `antragVoraussetzungen`.

@key 20000036/p12/abs4/satz4 -/
def zulassungBefristung (beginn ende : Datum) : Option Bool :=
  if Datum.lt beginn zulassungAb then none else befristung beginn ende

/-- § 12 Abs 1 und 3: der Antrag auf eine Bautechnische Zulassung.

@key 20000036/p12/abs1
@nicht-modelliert 20000036/p12/abs2: Anschluss der Unterlagen und Vorlage von Probestücken; das Gesetz nennt hier keine Rechtsfolge
@key 20000036/p12/abs3
@nicht-modelliert 20000036/p12/abs4/satz1-3: Entscheidung mit Bescheid, Erteilung bei Vorliegen der Voraussetzungen für die Verwendung (ohne eigene Maßstäbe) und Vorschreibungen
@nicht-modelliert 20000036/p12/abs5: Inhalte, die die Zulassung enthalten muss
@nicht-modelliert 20000036/p12/abs6: Rechte Dritter bleiben unberührt
@nicht-modelliert 20000036/p12/abs7: Veröffentlichung einer Liste durch die Behörde
@nicht-modelliert 20000036/p12/abs8: Anerkennung von Zulassungen anderer Länder (in der Eingabe `zulassung`) -/
def antragVoraussetzungen (stichtag : Datum) (istHersteller sitzEwr : Bool) (einFall keineAuswirkung keineNotwendigkeit : Wertung) :
    Pruefung :=
  seit zulassungAb stichtag
    (match antragsberechtigt istHersteller sitzEwr with
     | .erfuellt => zulassungsantrag einFall keineAuswirkung keineNotwendigkeit
     | .nichtErfuellt => .nichtErfuellt
     | _ => if zulassungsantrag einFall keineAuswirkung keineNotwendigkeit = .nichtErfuellt then .nichtErfuellt else .offen)

/-- § 12 Abs 4: Ist der Antrag auf Verlängerung, der am Tag `tag` einlangt, noch vor Ablauf gestellt? `postAufgabe`: Tag der Übergabe an die Post. Ein freier letzter Tag
    rückt auf den nächsten Werktag (Lesart im gemeinsamen Modul). `none` vor der gelesenen Fassung.

@key 20000036/p12/abs4/satz5 -/
def verlaengerungRechtzeitig (erteilt ablauf tag : Datum) (postAufgabe : Option Datum) : Option Wertung :=
  if Datum.lt tag zulassungAb then none else some (antragRechtzeitig erteilt ablauf tag postAufgabe)

/-- § 24 Abs 2: Österreichische technische Zulassungen und Übereinstimmungszeugnisse, die bei Inkrafttreten des Gesetzes
    (24. 8. 2013) erteilt waren, gelten bis zum Ablauf ihrer Geltungsdauer weiter.

@key 20000036/p24/abs2
@nicht-modelliert 20000036/p24/abs1: anhängige Verfahren
@nicht-modelliert 20000036/p24/abs3: entfallen
@nicht-modelliert 20000036/p24/abs4: entfallen -/
def altzulassungGilt (erteilt ablauf tag : Datum) : Pruefung :=
  if Datum.lt ⟨2013, 8, 24⟩ erteilt || Datum.lt tag ⟨2013, 8, 24⟩ then .nichtGeregelt
  else if Datum.le tag ablauf then .erfuellt else .nichtErfuellt

/-! ## Sätze und Beispiele -/

/-- Verlängerungsantrag zum Ablauf Freitag, 27. Februar 2026: an diesem Tag rechtzeitig, am Samstag nicht. -/
example : verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 27⟩ none = some .ja ∧
    verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein := by
  decide +kernel

/-- Am Tag vor Beginn der gelesenen Fassungen sagt das Modell nichts, ab dem Beginn antwortet es. -/
theorem stmk_stichtag_verwendung :
    verwendungOeA ⟨2023, 7, 14⟩ ⟨true, .ja, false, true⟩ = .nichtGeregelt ∧
    verwendungOeA ⟨2023, 7, 15⟩ ⟨true, .ja, false, true⟩ = .erfuellt ∧
    bereitstellungOeE ⟨2013, 8, 23⟩ ⟨true, .ja, false⟩ = .nichtGeregelt ∧
    bereitstellungOeE ⟨2013, 8, 24⟩ ⟨true, .ja, false⟩ = .erfuellt := by
  decide

/-- Zulassung am 1. 3. 2026: fünf Jahre halten die Grenze ein, ein Tag mehr nicht; vor der gelesenen Fassung `none`. -/
theorem stmk_zulassung_grenze :
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false ∧
    zulassungBefristung ⟨2013, 8, 23⟩ ⟨2031, 3, 1⟩ = none := by
  decide

/-- Beispiele zu allen Funktionen am 1. März 2026. -/
example :
    verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .nein, false, true⟩ = .nichtErfuellt ∧
    verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .offen, false, true⟩ = .offen ∧
    verwendungOeA ⟨2026, 3, 1⟩ ⟨false, .ja, false, true⟩ = .nichtGeregelt ∧
    bereitstellungOeA ⟨2026, 3, 1⟩ ⟨true, .nein, false, true⟩ = .nichtErfuellt ∧
    verwendungOeE ⟨2026, 3, 1⟩ ⟨false, .ja, false⟩ = .nichtErfuellt ∧
    verwendungOeE ⟨2026, 3, 1⟩ ⟨true, .offen, false⟩ = .offen ∧
    sonstigeVerwendung ⟨2026, 3, 1⟩ false false .nein = .nichtErfuellt ∧
    zeichenAnbringen ⟨2026, 3, 1⟩ true false .ja = .nichtErfuellt ∧
    zeichenAnbringen ⟨2026, 3, 1⟩ true true .ja = .erfuellt ∧
    zeichenAnbringen ⟨2026, 3, 1⟩ true true .nein = .nichtErfuellt ∧
    antragVoraussetzungen ⟨2026, 3, 1⟩ true true .ja .nein .nein = .erfuellt ∧
    antragVoraussetzungen ⟨2026, 3, 1⟩ false false .ja .nein .nein = .nichtErfuellt ∧
    antragVoraussetzungen ⟨2026, 3, 1⟩ true false .ja .nein .nein = .offen ∧
    antragVoraussetzungen ⟨2026, 3, 1⟩ true true .ja .ja .nein = .nichtErfuellt := by
  decide

example :
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true ⟨true, .ja, false, false⟩ = .erfuellt ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true ⟨true, .nein, false, false⟩ = .nichtErfuellt ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true ⟨true, .nein, true, false⟩ = .erfuellt ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ false ⟨true, .ja, true, false⟩ = .nichtErfuellt ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true ⟨false, .ja, false, false⟩ = .nichtGeregelt := by
  decide

/-- Altzulassung mit Ablauf am 30. Juni 2016: an diesem Tag gültig, am Tag danach nicht; eine nach Inkrafttreten erteilte
    ist kein Fall der Übergangsbestimmung. -/
theorem stmk_altzulassung_grenze :
    altzulassungGilt ⟨2012, 1, 1⟩ ⟨2016, 6, 30⟩ ⟨2016, 6, 30⟩ = .erfuellt ∧
    altzulassungGilt ⟨2012, 1, 1⟩ ⟨2016, 6, 30⟩ ⟨2016, 7, 1⟩ = .nichtErfuellt ∧
    altzulassungGilt ⟨2015, 1, 1⟩ ⟨2016, 6, 30⟩ ⟨2016, 6, 30⟩ = .nichtGeregelt := by
  decide

/-- § 8 Abs 4: Über den Registrierungsantrag ist spätestens zwei Monate nach Einlangen der mängelfreien Unterlagen zu
    entscheiden. `some .ja`: Die Höchstfrist läuft am Tag `tag` noch; daneben ist unverzüglich zu entscheiden (nicht modelliert). `none` vor der gelesenen Fassung.

@key 20000036/p8/abs4 -/
def registrierungsfristLaeuft (eingang tag : Datum) : Option Wertung :=
  if Datum.lt eingang ⟨2013, 8, 24⟩ then none
  else some (AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist eingang (Datum.plusMonate eingang 2) tag)

/-- Eingang Montag, 2. März 2026: Der 2. Mai ist ein Samstag; am 5. Mai läuft die Frist nicht mehr;
    am 2. Mai läuft sie sicher, am 3. und 4. Mai ist es `offen`, ob sie auf den Montag rückt. -/
theorem stmk_registrierungsfrist :
    registrierungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some .ja ∧
    registrierungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    registrierungsfristLaeuft ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    registrierungsfristLaeuft ⟨2012, 3, 2⟩ ⟨2012, 4, 2⟩ = none := by
  decide +kernel

/-- Ohne Einbauzeichen fehlt einem Serienprodukt die Voraussetzung der Verwendung; bei der Bereitstellung ist ein sonst
    entsprechendes Serienprodukt offen, ein Einzelstück erfüllt die Regel. -/
theorem stmk_markt_ohne_zeichen :
    verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, false⟩ = .nichtErfuellt ∧
    bereitstellungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, false⟩ = .offen ∧
    bereitstellungOeA ⟨2026, 3, 1⟩ ⟨false, .ja, false, false⟩ = .erfuellt := by
  decide

end AustrianLawLean.StmkBauprodG.Zulassung
