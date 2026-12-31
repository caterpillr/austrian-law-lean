import AustrianLawLean.BauprodukteLaender.Zulassung

/-!
# Vorarlberger Bauproduktegesetz: Verwendung, Bereitstellung, Registrierung und Bautechnische Zulassung

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000747` (RIS, Landesrecht Vorarlberg), Stand der Abfrage 30. Dezember 2026. Die gemeinsame Logik und die
Lesarten stehen in `BauprodukteLaender.Zulassung`. Die Strafbestimmungen sind in `VbgBauprodG.Strafen`.

Fassung: § 4 (`LVB40009551`, ab 22. 1. 2014), § 5 (`LVB40009552`, ab 22. 1. 2014), § 3 (`LVB40044884`, ab 25. 2. 2025), § 11 (`LVB40043578`, ab 11. 8. 2023), § 13 (`LVB40009560`, ab 22. 1. 2014), § 7 (`LVB40041746`, ab 13. 7. 2021), § 8 (`LVB40009555`, ab 22. 1. 2014), § 10 (`LVB40041747`, ab 13. 7. 2021), § 14 (`LVB40041748`, ab 13. 7. 2021).

Wortlaut zur Verwendung von Produkten der Baustoffliste ÖA: „und sie das Einbauzeichen ÜA (§ 10) tragen.“ (§ 5, Schlusssatz).

## Rechtsprechung

Die Suche nach dem Titel des Gesetzes (VwGH, LVwG, VfGH; Abruf 30. Dezember 2026) findet keinen Rechtssatz zu diesen
Bestimmungen.

## Geltungsbeginn

Jede Funktion, die von einer Fassung abhängt, hat einen `stichtag` oder Tag und sagt für einen Tag, der früher liegt als der Beginn der gelesenen Fassung, `nichtGeregelt` bzw. `none`.
Frühere Fassungen sind nicht gelesen.

## Befunde

Die Bautechnische Zulassung ist auf höchstens fünf Jahre befristet und vor Ablauf verlängerbar; vor der Fassung vom
13. Juli 2021 sagt das Modell nichts (`vbg_zulassung_grenze`, `vbg_stichtag_zulassung`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 3 Abs 2 nennt für die Bereitstellung kein Einbauzeichen, § 36 Abs 1 lit i bestraft die Bereitstellung ohne das Zeichen. `bereitstellungOeA` sagt für ein sonst entsprechendes Produkt ohne Zeichen `offen`.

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
* Dass Produkte mit Bautechnischer Zulassung ‚jedenfalls‘ bereitgestellt werden dürfen, ist nur für Produkte der
  Baustofflisten gerechnet, nicht für andere.
* Was einen ‚Bevollmächtigten‘ ausmacht (Verweis auf die Begriffe der Verordnung (EU) Nr. 305/2011), ist nicht geprüft.
* Die Baustofflisten ÖA und ÖE selbst (Verordnungen des Österreichischen Instituts für Bautechnik): ob ein Produkt dort
  steht, welche Regelwerke, Klassen und Geltungsdauern dort gelten, ist Eingabe.
* Ob eine Zulassung oder Registrierung eines anderen Landes vorliegt: Das Gesetz erkennt sie an; das steckt in den
  Eingaben `zulassung` und `vorgesehen`.
* Zusätzliche Anforderungen an bestimmte Produkte, die neben den hier modellierten Regeln gelten: Baustoffe mit Gammastrahlung (§ 22) und Produkte in Berührung mit Trinkwasser (§ 23).
* Ökodesign (Konformitätsbewertung, CE-Kennzeichnung), Marktüberwachung, Kosten, Behörden und Verfahrensvorschriften.
* Inhalt und Unterlagen der Zulassung, Vorschreibungen, Veröffentlichung der Liste.
-/

-- Modultabelle: §§ 5, 3, 11, 13, 7, 8, 10, 14 Vorarlberger Bauproduktegesetz (Verwendung, Bereitstellung, Zulassung; Fassungen im Kopf) | `vbg_stichtag_verwendung`, `vbg_zulassung_grenze`

namespace AustrianLawLean.VbgBauprodG.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauprodukteLaender.Zulassung

/-- Beginn der gelesenen Fassung von § 3. -/
def bereitstellungAb : Datum := ⟨2025, 2, 25⟩

/-- Beginn der gelesenen Fassung von § 11. -/
def harmonisiertAb : Datum := ⟨2023, 8, 11⟩

/-- Beginn der gelesenen Fassung von § 13. -/
def sonstigeAb : Datum := ⟨2014, 1, 22⟩

/-- Beginn der gelesenen Fassung von § 14. -/
def zulassungAb : Datum := ⟨2021, 7, 13⟩

/-- Beginn der gelesenen Fassung von § 10. -/
def zeichenAb : Datum := ⟨2021, 7, 13⟩

/-- Beginn der gelesenen Fassung von § 7. -/
def registrierungAb : Datum := ⟨2021, 7, 13⟩

/-- Beginn der gelesenen Fassung von §§ 4 und 5 (die spätere der beiden). -/
def verwendungAb : Datum := ⟨2014, 1, 22⟩

/-- § 5: Verwendung eines Produkts der Baustoffliste ÖA. Der Abschnitt gilt nur für Serienprodukte
    (§ 4).

@key 20000747/p5
@key 20000747/p4 -/
def verwendungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit verwendungAb stichtag (if p.serie then oeA .stets p else .nichtGeregelt)

/-- § 3: Bereitstellung eines Produkts der Baustoffliste ÖA auf dem Markt. Ohne Einbauzeichen ist ein sonst erfülltes Ergebnis `offen`, weil § 36 Abs 1 lit i die Bereitstellung ohne das Zeichen bestraft.

@key 20000747/p3/abs2
@key 20000747/p3/abs3
@nicht-modelliert 20000747/p3/abs4: Verhältnis zur Verordnung (EU) Nr. 305/2011 -/
def bereitstellungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit bereitstellungAb stichtag (marktOhneZeichen true p)

/-- § 3: Bereitstellung eines harmonisierten Produkts (Baustoffliste ÖE).

@key 20000747/p3/abs1 -/
def bereitstellungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit bereitstellungAb stichtag (bereitstellungHarmonisiert true p)

/-- § 11: Verwendung eines harmonisierten Produkts.

@key 20000747/p11 -/
def verwendungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit harmonisiertAb stichtag (harmonisiertKern p)

/-- § 13: Verwendung eines sonstigen Produkts; `baurecht` sagt, ob das Baurecht des Landes eingehalten ist.

@key 20000747/p13 -/
def sonstigeVerwendung (stichtag : Datum) (inListe zulassung : Bool) (baurecht : Wertung) : Pruefung :=
  seit sonstigeAb stichtag (sonstige inListe zulassung baurecht)

/-- § 10: Darf das Einbauzeichen angebracht werden? `registriert`: Für das Produkt liegt eine Registrierung vor. `serie`: in Serie oder
    serienähnlich hergestellt (sonst `nichtGeregelt`).

@key 20000747/p10/abs2
@nicht-modelliert 20000747/p10/abs1: Verweis auf den Anhang der Vereinbarung für die Form des Zeichens
@nicht-modelliert 20000747/p10/abs3: widerlegbare Vermutung der Verwendbarkeit -/
def zeichenAnbringen (stichtag : Datum) (serie registriert : Bool) (entsprichtGesetz : Wertung) : Pruefung :=
  seit zeichenAb stichtag (if serie then anbringen false registriert entsprichtGesetz else .nichtGeregelt)

/-- §§ 7 und 8: Liegen die Voraussetzungen der Registrierung vor? `vorgesehen`: Die Baustoffliste ÖA sieht für das
    Produkt eine Registrierung vor. Nur für Serienprodukte.

@key 20000747/p7/abs2
@key 20000747/p7/abs1
@nicht-modelliert 20000747/p7/abs3: Ausstellung durch die Registrierungsstelle
@nicht-modelliert 20000747/p7/abs4: Anerkennung anderer Länder (in den Eingaben)
@nicht-modelliert 20000747/p8/abs1: Prüfung durch die Registrierungsstelle
@key 20000747/p8/abs2
@key 20000747/p8/abs3
@nicht-modelliert 20000747/p8/abs4: formlose Mitteilung und Bescheid auf Verlangen -/
def registrierungVoraussetzungen (stichtag : Datum) (vorgesehen : Bool) (p : Produkt) : Pruefung :=
  seit registrierungAb stichtag (if p.serie then registrierung vorgesehen p else .nichtGeregelt)

/-- § 14 Abs 4: Höchstens fünf Jahre, ab Erteilung (`beginn`) bzw. ab dem bisherigen Ablauf. `none` vor der
    gelesenen Fassung oder bei einem Ende vor dem Beginn. Abs 1 (wer in welchen Fällen beantragen kann) und Abs 3
    (Zurückweisung) rechnet `antragVoraussetzungen`.

@key 20000747/p14/abs4/satz4 -/
def zulassungBefristung (beginn ende : Datum) : Option Bool :=
  if Datum.lt beginn zulassungAb then none else befristung beginn ende

/-- § 14 Abs 1 und 3: der Antrag auf eine Bautechnische Zulassung.

@key 20000747/p14/abs1
@key 20000747/p14/abs3
@nicht-modelliert 20000747/p14/abs4/satz1-3: Entscheidung mit Bescheid, Erteilung bei Vorliegen der Voraussetzungen für die Verwendung (ohne eigene Maßstäbe) und Vorschreibungen
@nicht-modelliert 20000747/p14/abs5: Inhalte, die die Zulassung enthalten muss
@nicht-modelliert 20000747/p14/abs6: Rechte Dritter bleiben unberührt
@nicht-modelliert 20000747/p14/abs7: Anerkennung von Zulassungen anderer Länder (in der Eingabe `zulassung`) -/
def antragVoraussetzungen (stichtag : Datum) (istHersteller sitzEwr : Bool) (einFall keineAuswirkung keineNotwendigkeit : Wertung) :
    Pruefung :=
  seit zulassungAb stichtag
    (match antragsberechtigt istHersteller sitzEwr with
     | .erfuellt => zulassungsantrag einFall keineAuswirkung keineNotwendigkeit
     | .nichtErfuellt => .nichtErfuellt
     | _ => if zulassungsantrag einFall keineAuswirkung keineNotwendigkeit = .nichtErfuellt then .nichtErfuellt else .offen)

/-- § 14 Abs 4: Ist der Antrag auf Verlängerung, der am Tag `tag` einlangt, noch vor Ablauf gestellt? `postAufgabe`: Tag der Übergabe an die Post. Ein freier letzter Tag
    rückt auf den nächsten Werktag (Lesart im gemeinsamen Modul). `none` vor der gelesenen Fassung.

@key 20000747/p14/abs4/satz5 -/
def verlaengerungRechtzeitig (erteilt ablauf tag : Datum) (postAufgabe : Option Datum) : Option Wertung :=
  if Datum.lt tag zulassungAb then none else some (antragRechtzeitig erteilt ablauf tag postAufgabe)

/-- § 14 Abs 2: Zurückweisung wegen unvollständiger oder mangelhafter Unterlagen.

@key 20000747/p14/abs2 -/
def unterlagenPruefung (stichtag : Datum) (mangelhaft : Bool) (nichtErgaenzt fristAngemessen : Wertung) : Pruefung :=
  seit zulassungAb stichtag (unterlagen mangelhaft nichtErgaenzt fristAngemessen)

/-! ## Sätze und Beispiele -/

/-- Verlängerungsantrag zum Ablauf Freitag, 27. Februar 2026: an diesem Tag rechtzeitig, am Samstag nicht. -/
example : verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 27⟩ none = some .ja ∧
    verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein := by
  decide +kernel

example : unterlagenPruefung ⟨2026, 3, 1⟩ true .ja .ja = .nichtErfuellt ∧
    unterlagenPruefung ⟨2026, 3, 1⟩ false .ja .ja = .erfuellt := by
  decide

/-- Am Tag vor Beginn der gelesenen Fassungen sagt das Modell nichts, ab dem Beginn antwortet es. -/
theorem vbg_stichtag_verwendung :
    verwendungOeA ⟨2014, 1, 21⟩ ⟨true, .ja, false, true⟩ = .nichtGeregelt ∧
    verwendungOeA ⟨2014, 1, 22⟩ ⟨true, .ja, false, true⟩ = .erfuellt ∧
    bereitstellungOeE ⟨2025, 2, 24⟩ ⟨true, .ja, false⟩ = .nichtGeregelt ∧
    bereitstellungOeE ⟨2025, 2, 25⟩ ⟨true, .ja, false⟩ = .erfuellt := by
  decide

/-- Zulassung am 1. 3. 2026: fünf Jahre halten die Grenze ein, ein Tag mehr nicht; vor der gelesenen Fassung `none`. -/
theorem vbg_zulassung_grenze :
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false ∧
    zulassungBefristung ⟨2021, 7, 12⟩ ⟨2031, 3, 1⟩ = none := by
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
    zeichenAnbringen ⟨2026, 3, 1⟩ true true .nein = .offen ∧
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

/-- Vor dem 13. Juli 2021 sagt das Modell zur Befristung nichts. -/
theorem vbg_stichtag_zulassung :
    zulassungBefristung ⟨2021, 7, 12⟩ ⟨2026, 7, 12⟩ = none ∧ zulassungBefristung ⟨2021, 7, 13⟩ ⟨2026, 7, 13⟩ = some true := by
  decide

end AustrianLawLean.VbgBauprodG.Zulassung
