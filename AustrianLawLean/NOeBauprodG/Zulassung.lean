import AustrianLawLean.BauprodukteLaender.Zulassung
import AustrianLawLean.StmkBauprodG.Zulassung

/-!
# NÖ Bauprodukte- und Marktüberwachungsgesetz 2013: Verwendung, Bereitstellung, Registrierung und Bautechnische Zulassung

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000942` (RIS, Landesrecht Niederösterreich), Stand der Abfrage 30. Dezember 2026. Die gemeinsame Logik und die
Lesarten stehen in `BauprodukteLaender.Zulassung`. Die Strafbestimmungen sind in `NOeBauprodG.Strafen`.

Fassung: § 5 (`LNO40009392`, ab 12. 4. 2014), § 6 (`LNO40009393`, ab 12. 4. 2014), § 4 (`LNO40055892`, ab 4. 5. 2021), § 10 (`LNO40055898`, ab 4. 5. 2021), § 13 (`LNO40055901`, ab 4. 5. 2021), § 8 (`LNO40009395`, ab 12. 4. 2014), § 9 (`LNO40055897`, ab 4. 5. 2021), § 12 (`LNO40009399`, ab 12. 4. 2014), § 26 (`LNO40055914`, ab 4. 5. 2021).

Wortlaut zur Verwendung von Produkten der Baustoffliste ÖA: „und sie das Einbauzeichen (§ 9) tragen.“ (§ 6, Schlusssatz).

## Rechtsprechung

Die Suche nach dem Titel des Gesetzes (VwGH, LVwG, VfGH; Abruf 30. Dezember 2026) findet keinen Rechtssatz zu diesen
Bestimmungen. Zur Norm ‚Bauprodukte- und MarktüberwachungG NÖ 2013‘ führt das RIS eine Entscheidung des LVwG (LVwG-AV-639/001-2016 vom
8. Juli 2016, ECLI:AT:LVWGNI:2016:LVwG.AV.639.001.2016, mit Rechtssatz und Text). Sie betrifft vor allem, wer
Wirtschaftsakteur ist, und sagt in der rechtlichen Beurteilung auch, dass Produkte der Baustoffliste ÖA nur verwendet
werden durften, wenn sie ihr entsprachen und das Einbauzeichen ÜA trugen (im Sinn der Regel `verwendungOeA`).

## Geltungsbeginn

Jede Funktion, die von einer Fassung abhängt, hat einen `stichtag` oder Tag und sagt für einen Tag, der früher liegt als der Beginn der gelesenen Fassung, `nichtGeregelt` bzw. `none`.
Frühere Fassungen sind nicht gelesen.

## Befunde

Niederösterreich nennt anders als die Steiermark das Einbauzeichen schon in der Regel zur Bereitstellung: Ein nur durch
Zulassung gedecktes Produkt ohne Zeichen scheidet dort aus, in der Steiermark ist es wegen der Strafbestimmung offen
(`noe_markt_braucht_mehr`).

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
* Die Baustofflisten ÖA und ÖE selbst (Verordnungen des Österreichischen Instituts für Bautechnik): ob ein Produkt dort
  steht, welche Regelwerke, Klassen und Geltungsdauern dort gelten, ist Eingabe.
* Ob eine Zulassung oder Registrierung eines anderen Landes vorliegt: Das Gesetz erkennt sie an; das steckt in den
  Eingaben `zulassung` und `vorgesehen`.
* Zusätzliche Anforderungen an bestimmte Produkte, die neben den hier modellierten Regeln gelten: Baustoffe mit Gammastrahlung (§ 13f) und Produkte in Berührung mit Trinkwasser (§ 13g).
* Ökodesign (Konformitätsbewertung, CE-Kennzeichnung), Marktüberwachung, Kosten, Behörden und Verfahrensvorschriften.
* Inhalt und Unterlagen der Zulassung, Vorschreibungen, Veröffentlichung der Liste.
-/

-- Modultabelle: §§ 6, 4, 10, 13, 8, 9, 12 NÖ Bauprodukte- und Marktüberwachungsgesetz 2013 (Verwendung, Bereitstellung, Zulassung; Fassungen im Kopf) | `noe_stichtag_verwendung`, `noe_zulassung_grenze`

namespace AustrianLawLean.NOeBauprodG.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauprodukteLaender.Zulassung

/-- Beginn der gelesenen Fassung von § 4. -/
def bereitstellungAb : Datum := ⟨2021, 5, 4⟩

/-- Beginn der gelesenen Fassung von § 10. -/
def harmonisiertAb : Datum := ⟨2021, 5, 4⟩

/-- Beginn der gelesenen Fassung von § 13. -/
def sonstigeAb : Datum := ⟨2021, 5, 4⟩

/-- Beginn der gelesenen Fassung von § 12. -/
def zulassungAb : Datum := ⟨2014, 4, 12⟩

/-- Beginn der gelesenen Fassung von § 9. -/
def zeichenAb : Datum := ⟨2021, 5, 4⟩

/-- Beginn der gelesenen Fassung von § 8. -/
def registrierungAb : Datum := ⟨2014, 4, 12⟩

/-- Beginn der gelesenen Fassung von §§ 5 und 6 (die spätere der beiden). -/
def verwendungAb : Datum := ⟨2014, 4, 12⟩

/-- § 6: Verwendung eines Produkts der Baustoffliste ÖA. Der Abschnitt gilt nur für Serienprodukte
    (§ 5).

@key 20000942/p6
@key 20000942/p5 -/
def verwendungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit verwendungAb stichtag (if p.serie then oeA .stets p else .nichtGeregelt)

/-- § 4: Bereitstellung eines Produkts der Baustoffliste ÖA auf dem Markt.

@key 20000942/p4/abs1
 -/
def bereitstellungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit bereitstellungAb stichtag (oeA .beimRegelwerkUnklar p)

/-- § 4: Bereitstellung eines harmonisierten Produkts (Baustoffliste ÖE).

@key 20000942/p4/abs2 -/
def bereitstellungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit bereitstellungAb stichtag (bereitstellungHarmonisiert false p)

/-- § 10: Verwendung eines harmonisierten Produkts.

@key 20000942/p10 -/
def verwendungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit harmonisiertAb stichtag (harmonisiertKern p)

/-- § 13: Verwendung eines sonstigen Produkts; `baurecht` sagt, ob das Baurecht des Landes eingehalten ist.

@key 20000942/p13/abs1 -/
def sonstigeVerwendung (stichtag : Datum) (inListe zulassung : Bool) (baurecht : Wertung) : Pruefung :=
  seit sonstigeAb stichtag (sonstige inListe zulassung baurecht)

/-- § 4 Abs 3: Andere Produkte als jene der Baustofflisten mit Bautechnischer Zulassung dürfen jedenfalls bereitgestellt werden.
    Ohne Zulassung oder für ein Produkt einer Liste sagt der Absatz nichts.

@key 20000942/p4/abs3 -/
def bereitstellungAndere (stichtag : Datum) (inListe zulassung : Bool) : Pruefung :=
  seit bereitstellungAb stichtag (if !inListe && zulassung then .erfuellt else .nichtGeregelt)

/-- § 13 Abs 2: Gebrauchte Bauprodukte dürfen verwendet werden, wenn sie den Anforderungen des § 43 Abs 1 NÖ BauO 2014
    entsprechen.

@key 20000942/p13/abs2 -/
def verwendungGebraucht (stichtag : Datum) (entsprichtBauordnung : Wertung) : Pruefung :=
  seit sonstigeAb stichtag (ausWertung entsprichtBauordnung)

example : bereitstellungAndere ⟨2026, 3, 1⟩ false true = .erfuellt ∧ bereitstellungAndere ⟨2026, 3, 1⟩ false false = .nichtGeregelt ∧
    verwendungGebraucht ⟨2026, 3, 1⟩ .nein = .nichtErfuellt := by
  decide

/-- § 9: Darf das Einbauzeichen angebracht werden? `registriert`: Für das Produkt liegt eine Registrierung vor. `serie`: in Serie oder
    serienähnlich hergestellt (sonst `nichtGeregelt`).

@key 20000942/p9/abs1
@nicht-modelliert 20000942/p9/abs2: widerlegbare Vermutung der Verwendbarkeit
@nicht-modelliert 20000942/p9/abs3: Muster der Anlage
@key 20000942/p9/abs4 -/
def zeichenAnbringen (stichtag : Datum) (serie registriert : Bool) (entsprichtGesetz : Wertung) : Pruefung :=
  seit zeichenAb stichtag (if serie then anbringen true registriert entsprichtGesetz else .nichtGeregelt)

/-- § 8: Die Übereinstimmung mit der Baustoffliste ÖA ist durch Registrierung nachzuweisen; Registrierungen
    anderer Länder sind anzuerkennen. Die Voraussetzungen der Registrierung nennt das Gesetz nicht: Liegt keine
    Registrierung vor, ist der Nachweis nicht erbracht.

@key 20000942/p8 -/
def nachweisDurchRegistrierung (stichtag : Datum) (serie registriertIrgendwo : Bool) : Pruefung :=
  seit registrierungAb stichtag (if !serie then .nichtGeregelt else if registriertIrgendwo then .erfuellt else .nichtErfuellt)

/-- § 12 Abs 3: Höchstens fünf Jahre, ab Erteilung (`beginn`) bzw. ab dem bisherigen Ablauf. `none` vor der
    gelesenen Fassung oder bei einem Ende vor dem Beginn. Abs 1 (wer in welchen Fällen beantragen kann) und Abs 4
    (Zurückweisung) rechnet `antragVoraussetzungen`.

@key 20000942/p12/abs3/satz4 -/
def zulassungBefristung (beginn ende : Datum) : Option Bool :=
  if Datum.lt beginn zulassungAb then none else befristung beginn ende

/-- § 12 Abs 1 und 4: der Antrag auf eine Bautechnische Zulassung.

@key 20000942/p12/abs1
@nicht-modelliert 20000942/p12/abs2: Anschluss der Unterlagen und Vorlage von Probestücken; das Gesetz nennt hier keine Rechtsfolge
@nicht-modelliert 20000942/p12/abs3/satz1-3: Entscheidung mit Bescheid, Erteilung bei Vorliegen der Voraussetzungen für die Verwendung (ohne eigene Maßstäbe) und Vorschreibungen
@key 20000942/p12/abs4
@nicht-modelliert 20000942/p12/abs5: Inhalte, die die Zulassung enthalten muss
@nicht-modelliert 20000942/p12/abs6: Rechte Dritter bleiben unberührt
@nicht-modelliert 20000942/p12/abs7: Kosten des Verfahrens
@nicht-modelliert 20000942/p12/abs8: Veröffentlichung einer Liste durch die Behörde
@nicht-modelliert 20000942/p12/abs9: Anerkennung von Zulassungen anderer Länder (in der Eingabe `zulassung`) -/
def antragVoraussetzungen (stichtag : Datum) (istHersteller sitzEwr : Bool) (einFall keineAuswirkung keineNotwendigkeit : Wertung) :
    Pruefung :=
  seit zulassungAb stichtag
    (match antragsberechtigt istHersteller sitzEwr with
     | .erfuellt => zulassungsantrag einFall keineAuswirkung keineNotwendigkeit
     | .nichtErfuellt => .nichtErfuellt
     | _ => if zulassungsantrag einFall keineAuswirkung keineNotwendigkeit = .nichtErfuellt then .nichtErfuellt else .offen)

/-- § 12 Abs 3: Ist der Antrag auf Verlängerung, der am Tag `tag` einlangt, noch vor Ablauf gestellt? `postAufgabe`: Tag der Übergabe an die Post. Ein freier letzter Tag
    rückt auf den nächsten Werktag (Lesart im gemeinsamen Modul). `none` vor der gelesenen Fassung.

@key 20000942/p12/abs3/satz5 -/
def verlaengerungRechtzeitig (erteilt ablauf tag : Datum) (postAufgabe : Option Datum) : Option Wertung :=
  if Datum.lt tag zulassungAb then none else some (antragRechtzeitig erteilt ablauf tag postAufgabe)

/-- § 26 Abs 2: Österreichische technische Zulassungen und Übereinstimmungszeugnisse, die bei Inkrafttreten des Gesetzes
    (12. 4. 2014) erteilt waren, gelten bis zum Ablauf ihrer Geltungsdauer weiter.

@key 20000942/p26/abs2
@nicht-modelliert 20000942/p26/abs1: anhängige Verfahren
@nicht-modelliert 20000942/p26/abs3: Inkrafttreten zum Datenschutz
@nicht-modelliert 20000942/p26/abs4: Inkrafttreten, als Fassungsbeginn berücksichtigt
@nicht-modelliert 20000942/p26/abs5: anhängige Verfahren -/
def altzulassungGilt (erteilt ablauf tag : Datum) : Pruefung :=
  if Datum.lt ⟨2014, 4, 12⟩ erteilt || Datum.lt tag ⟨2014, 4, 12⟩ then .nichtGeregelt
  else if Datum.le tag ablauf then .erfuellt else .nichtErfuellt

/-! ## Sätze und Beispiele -/

/-- Verlängerungsantrag zum Ablauf Freitag, 27. Februar 2026: an diesem Tag rechtzeitig, am Samstag nicht. -/
example : verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 27⟩ none = some .ja ∧
    verlaengerungRechtzeitig ⟨2022, 2, 28⟩ ⟨2026, 2, 27⟩ ⟨2026, 2, 28⟩ none = some .nein := by
  decide +kernel

/-- Am Tag vor Beginn der gelesenen Fassungen sagt das Modell nichts, ab dem Beginn antwortet es. -/
theorem noe_stichtag_verwendung :
    verwendungOeA ⟨2014, 4, 11⟩ ⟨true, .ja, false, true⟩ = .nichtGeregelt ∧
    verwendungOeA ⟨2014, 4, 12⟩ ⟨true, .ja, false, true⟩ = .erfuellt ∧
    bereitstellungOeE ⟨2021, 5, 3⟩ ⟨true, .ja, false⟩ = .nichtGeregelt ∧
    bereitstellungOeE ⟨2021, 5, 4⟩ ⟨true, .ja, false⟩ = .erfuellt := by
  decide

/-- Zulassung am 1. 3. 2026: fünf Jahre halten die Grenze ein, ein Tag mehr nicht; vor der gelesenen Fassung `none`. -/
theorem noe_zulassung_grenze :
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false ∧
    zulassungBefristung ⟨2014, 4, 11⟩ ⟨2031, 3, 1⟩ = none := by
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

example : nachweisDurchRegistrierung ⟨2026, 3, 1⟩ true true = .erfuellt ∧
    nachweisDurchRegistrierung ⟨2026, 3, 1⟩ true false = .nichtErfuellt ∧
    nachweisDurchRegistrierung ⟨2026, 3, 1⟩ false true = .nichtGeregelt := by
  decide

/-- Altzulassung mit Ablauf am 30. Juni 2016: an diesem Tag gültig, am Tag danach nicht; eine nach Inkrafttreten erteilte
    ist kein Fall der Übergangsbestimmung. -/
theorem noe_altzulassung_grenze :
    altzulassungGilt ⟨2012, 1, 1⟩ ⟨2016, 6, 30⟩ ⟨2016, 6, 30⟩ = .erfuellt ∧
    altzulassungGilt ⟨2012, 1, 1⟩ ⟨2016, 6, 30⟩ ⟨2016, 7, 1⟩ = .nichtErfuellt ∧
    altzulassungGilt ⟨2015, 1, 1⟩ ⟨2016, 6, 30⟩ ⟨2016, 6, 30⟩ = .nichtGeregelt := by
  decide

/-- Ein Produkt ohne Einbauzeichen, das nur durch eine Zulassung gedeckt ist, scheidet in Niederösterreich für die
    Bereitstellung aus und ist in der Steiermark offen; entspricht es der Baustoffliste, ist es in beiden Ländern offen. -/
theorem noe_markt_braucht_mehr :
    bereitstellungOeA ⟨2026, 3, 1⟩ ⟨true, .nein, true, false⟩ = .nichtErfuellt ∧
    AustrianLawLean.StmkBauprodG.Zulassung.bereitstellungOeA ⟨2026, 3, 1⟩ ⟨true, .nein, true, false⟩ = .offen ∧
    bereitstellungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, false⟩ = .offen ∧
    AustrianLawLean.StmkBauprodG.Zulassung.bereitstellungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, false⟩ = .offen := by
  decide

end AustrianLawLean.NOeBauprodG.Zulassung
