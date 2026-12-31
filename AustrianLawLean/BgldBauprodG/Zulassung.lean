import AustrianLawLean.BauprodukteLaender.Zulassung
import AustrianLawLean.StmkBauprodG.Zulassung

/-!
# Burgenländisches Bauprodukte- und Marktüberwachungsgesetz 2016: Verwendung, Bereitstellung, Registrierung und Bautechnische Zulassung

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20001084` (RIS, Landesrecht Burgenland), Stand der Abfrage 30. Dezember 2026. Die gemeinsame Logik und die
Lesarten stehen in `BauprodukteLaender.Zulassung`. Die Strafbestimmungen sind in `BgldBauprodG.Strafen`.

Fassung: § 5 (`LBG40018268`, ab 8. 11. 2016), § 6 (`LBG40018269`, ab 8. 11. 2016), § 2a (`LBG40026954`, ab 26. 9. 2024), § 12 (`LBG40026946`, ab 26. 9. 2024), § 14 (`LBG40018277`, ab 8. 11. 2016), § 8 (`LBG40018271`, ab 8. 11. 2016), § 9 (`LBG40018272`, ab 8. 11. 2016), § 11 (`LBG40018274`, ab 8. 11. 2016), § 15 (`LBG40018278`, ab 8. 11. 2016).

Wortlaut zur Verwendung von Produkten der Baustoffliste ÖA: „für sie eine Bautechnische Zulassung (§ 15) vorliegt und sie das Einbauzeichen ÜA (§ 11) tragen“ (§ 6 Z 2, Teil der Ziffer 2, nicht Schlusssatz).

## Rechtsprechung

Die Suche nach dem Titel des Gesetzes (VwGH, LVwG, VfGH; Abruf 30. Dezember 2026) findet keinen Rechtssatz zu diesen
Bestimmungen.

## Geltungsbeginn

Jede Funktion, die von einer Fassung abhängt, hat einen `stichtag` oder Tag und sagt für einen Tag, der früher liegt als der Beginn der gelesenen Fassung, `nichtGeregelt` bzw. `none`.
Frühere Fassungen sind nicht gelesen.

## Befunde

Burgenland fügt das Einbauzeichen in § 6 an den Fall der Bautechnischen Zulassung an: Für ein Produkt, das der
Baustoffliste ÖA entspricht und kein Zeichen trägt, ist `offen`, ob es verwendet werden darf; die Steiermark verlangt das
Zeichen dort für beide Fälle (`bgld_ohne_zeichen_offen`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 2a Abs 2 nennt für die Bereitstellung kein Einbauzeichen, § 26 Abs 1 Z 5 bestraft die Bereitstellung und die Verwendung ohne das erforderliche Zeichen. `bereitstellungOeA` sagt für ein sonst entsprechendes Produkt ohne Zeichen `offen`.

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
* Die Baustofflisten ÖA und ÖE selbst (Verordnungen des Österreichischen Instituts für Bautechnik): ob ein Produkt dort
  steht, welche Regelwerke, Klassen und Geltungsdauern dort gelten, ist Eingabe.
* Ob eine Zulassung oder Registrierung eines anderen Landes vorliegt: Das Gesetz erkennt sie an; das steckt in den
  Eingaben `zulassung` und `vorgesehen`.
* Zusätzliche Anforderungen an bestimmte Produkte, die neben den hier modellierten Regeln gelten: Baustoffe mit Gammastrahlung (§ 17 Abs 1 und 2; § 17 Abs 3 bis 5 wiederholen § 2a) und Produkte in Berührung mit Trinkwasser (§ 17a).
* Ökodesign (Konformitätsbewertung, CE-Kennzeichnung), Marktüberwachung, Kosten, Behörden und Verfahrensvorschriften.
* Inhalt und Unterlagen der Zulassung, Vorschreibungen, Veröffentlichung der Liste.
-/

-- Modultabelle: §§ 6, 2a, 12, 14, 8, 9, 11, 15 Burgenländisches Bauprodukte- und Marktüberwachungsgesetz 2016 (Verwendung, Bereitstellung, Zulassung; Fassungen im Kopf) | `bgld_stichtag_verwendung`, `bgld_zulassung_grenze`

namespace AustrianLawLean.BgldBauprodG.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauprodukteLaender.Zulassung

/-- Beginn der gelesenen Fassung von § 2a. -/
def bereitstellungAb : Datum := ⟨2024, 9, 26⟩

/-- Beginn der gelesenen Fassung von § 12. -/
def harmonisiertAb : Datum := ⟨2024, 9, 26⟩

/-- Beginn der gelesenen Fassung von § 14. -/
def sonstigeAb : Datum := ⟨2016, 11, 8⟩

/-- Beginn der gelesenen Fassung von § 15. -/
def zulassungAb : Datum := ⟨2016, 11, 8⟩

/-- Beginn der gelesenen Fassung von § 11. -/
def zeichenAb : Datum := ⟨2016, 11, 8⟩

/-- Beginn der gelesenen Fassung von § 8. -/
def registrierungAb : Datum := ⟨2016, 11, 8⟩

/-- Beginn der gelesenen Fassung von §§ 5 und 6 (die spätere der beiden). -/
def verwendungAb : Datum := ⟨2016, 11, 8⟩

/-- § 6: Verwendung eines Produkts der Baustoffliste ÖA. Der Abschnitt gilt nur für Serienprodukte
    (§ 5).

@key 20001084/p6
@key 20001084/p5 -/
def verwendungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit verwendungAb stichtag (if p.serie then oeA .beimRegelwerkUnklar p else .nichtGeregelt)

/-- § 2a: Bereitstellung eines Produkts der Baustoffliste ÖA auf dem Markt. Ohne Einbauzeichen ist ein sonst entsprechendes Serienprodukt `offen`, weil § 26 Abs 1 Z 5 die Bereitstellung ohne das als Nachweis
    der Verwendbarkeit erforderliche Zeichen bestraft.

@key 20001084/p2a/abs2
@key 20001084/p2a/abs3
@nicht-modelliert 20001084/p2a/abs4: Verhältnis zur Verordnung (EU) Nr. 305/2011 -/
def bereitstellungOeA (stichtag : Datum) (p : Produkt) : Pruefung :=
  seit bereitstellungAb stichtag (marktOhneZeichen p.serie p)

/-- § 2a: Bereitstellung eines harmonisierten Produkts (Baustoffliste ÖE).

@key 20001084/p2a/abs1 -/
def bereitstellungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit bereitstellungAb stichtag (bereitstellungHarmonisiert true p)

/-- § 12: Verwendung eines harmonisierten Produkts.

@key 20001084/p12 -/
def verwendungOeE (stichtag : Datum) (p : Harmonisiert) : Pruefung :=
  seit harmonisiertAb stichtag (harmonisiertKern p)

/-- § 14: Verwendung eines sonstigen Produkts; `baurecht` sagt, ob das Baurecht des Landes eingehalten ist.

@key 20001084/p14 -/
def sonstigeVerwendung (stichtag : Datum) (inListe zulassung : Bool) (baurecht : Wertung) : Pruefung :=
  seit sonstigeAb stichtag (sonstige inListe zulassung baurecht)

/-- § 11: Darf das Einbauzeichen angebracht werden? `registriert`: Für das Produkt liegt eine Registrierung vor. `serie`: in Serie oder
    serienähnlich hergestellt (sonst `nichtGeregelt`).

@key 20001084/p11/abs1
@nicht-modelliert 20001084/p11/abs2: widerlegbare Vermutung der Verwendbarkeit
@nicht-modelliert 20001084/p11/abs3: Muster der Anlage -/
def zeichenAnbringen (stichtag : Datum) (serie registriert : Bool) (entsprichtGesetz : Wertung) : Pruefung :=
  seit zeichenAb stichtag (if serie then anbringen false registriert entsprichtGesetz else .nichtGeregelt)

/-- §§ 8 und 9: Liegen die Voraussetzungen der Registrierung vor? `vorgesehen`: Die Baustoffliste ÖA sieht für das Produkt
    eine Registrierung vor. Nur für Serienprodukte. § 8 Abs 5: Eine in einem anderen Mitgliedstaat oder in der Türkei
    rechtmäßig hergestellte und/oder in Verkehr gebrachte oder in einem EFTA-Staat des EWR rechtmäßig hergestellte Ware
    (`rechtmaessigAusEuTuerkeiEfta`), die mehr als unwesentlich abweicht, wird auch ohne Zulassung registriert, wenn
    gleichwertige Prüfzeugnisse (Z 1) und die Anforderungen an die baulichen Anlagen (Z 2) vorliegen und für sie keine
    harmonisierte technische Spezifikation besteht (`ohneHarmonisierteSpezifikation`); die Vorsehung in der
    Baustoffliste bleibt nötig (§ 8 Abs 2, Lesart).

@key 20001084/p8/abs2
@key 20001084/p8/abs1
@nicht-modelliert 20001084/p8/abs3: Ausstellung durch die Registrierungsstelle
@nicht-modelliert 20001084/p8/abs4: Anerkennung anderer Länder (in den Eingaben)
@nicht-modelliert 20001084/p9/abs1: Prüfung durch die Registrierungsstelle
@key 20001084/p9/abs2
@nicht-modelliert 20001084/p9/abs4: formlose Mitteilung und Bescheid auf Verlangen
@key 20001084/p8/abs5
@key 20001084/p9/abs3 -/
def registrierungVoraussetzungen (stichtag : Datum) (vorgesehen rechtmaessigAusEuTuerkeiEfta ohneHarmonisierteSpezifikation : Bool) (p : Produkt)
    (gleichwertigBestaetigt anforderungenErfuellt : Wertung) : Pruefung :=
  seit registrierungAb stichtag
    (if !p.serie then .nichtGeregelt
    else if vorgesehen then
      ausWertung (Wertung.oder (grundlage p)
        (Wertung.und (Wertung.ofBool (rechtmaessigAusEuTuerkeiEfta && ohneHarmonisierteSpezifikation))
          (Wertung.und gleichwertigBestaetigt anforderungenErfuellt)))
    else .nichtErfuellt)

/-- § 15 Abs 4: Höchstens fünf Jahre, ab Erteilung (`beginn`) bzw. ab dem bisherigen Ablauf. `none` vor der
    gelesenen Fassung oder bei einem Ende vor dem Beginn. Abs 1 (wer in welchen Fällen beantragen kann) und Abs 3
    (Zurückweisung) rechnet `antragVoraussetzungen`.

@key 20001084/p15/abs4/satz4 -/
def zulassungBefristung (beginn ende : Datum) : Option Bool :=
  if Datum.lt beginn zulassungAb then none else befristung beginn ende

/-- § 15 Abs 1 und 3: der Antrag auf eine Bautechnische Zulassung.

@key 20001084/p15/abs1
@key 20001084/p15/abs3
@nicht-modelliert 20001084/p15/abs4/satz1-3: Entscheidung mit Bescheid, Erteilung bei Vorliegen der Voraussetzungen für die Verwendung (ohne eigene Maßstäbe) und Vorschreibungen
@nicht-modelliert 20001084/p15/abs5: Inhalte, die die Zulassung enthalten muss
@nicht-modelliert 20001084/p15/abs6: Rechte Dritter bleiben unberührt
@nicht-modelliert 20001084/p15/abs7: Anerkennung von Zulassungen anderer Länder (in der Eingabe `zulassung`) -/
def antragVoraussetzungen (stichtag : Datum) (istHersteller sitzEwr : Bool) (einFall keineAuswirkung keineNotwendigkeit : Wertung) :
    Pruefung :=
  seit zulassungAb stichtag
    (match antragsberechtigt istHersteller sitzEwr with
     | .erfuellt => zulassungsantrag einFall keineAuswirkung keineNotwendigkeit
     | .nichtErfuellt => .nichtErfuellt
     | _ => if zulassungsantrag einFall keineAuswirkung keineNotwendigkeit = .nichtErfuellt then .nichtErfuellt else .offen)

/-- § 15 Abs 4: Ist der Antrag auf Verlängerung, der am Tag `tag` einlangt, noch vor Ablauf gestellt? `postAufgabe`: Tag der Übergabe an die Post. Ein freier letzter Tag
    rückt auf den nächsten Werktag (Lesart im gemeinsamen Modul). `none` vor der gelesenen Fassung.

@key 20001084/p15/abs4/satz5 -/
def verlaengerungRechtzeitig (erteilt ablauf tag : Datum) (postAufgabe : Option Datum) : Option Wertung :=
  if Datum.lt tag zulassungAb then none else some (antragRechtzeitig erteilt ablauf tag postAufgabe)

/-- § 15 Abs 2: Zurückweisung wegen unvollständiger oder mangelhafter Unterlagen.

@key 20001084/p15/abs2 -/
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
theorem bgld_stichtag_verwendung :
    verwendungOeA ⟨2016, 11, 7⟩ ⟨true, .ja, false, true⟩ = .nichtGeregelt ∧
    verwendungOeA ⟨2016, 11, 8⟩ ⟨true, .ja, false, true⟩ = .erfuellt ∧
    bereitstellungOeE ⟨2024, 9, 25⟩ ⟨true, .ja, false⟩ = .nichtGeregelt ∧
    bereitstellungOeE ⟨2024, 9, 26⟩ ⟨true, .ja, false⟩ = .erfuellt := by
  decide

/-- Zulassung am 1. 3. 2026: fünf Jahre halten die Grenze ein, ein Tag mehr nicht; vor der gelesenen Fassung `none`. -/
theorem bgld_zulassung_grenze :
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧
    zulassungBefristung ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false ∧
    zulassungBefristung ⟨2016, 11, 7⟩ ⟨2031, 3, 1⟩ = none := by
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

/-- Ohne Einbauzeichen ist im Burgenland für ein der Baustoffliste entsprechendes Produkt offen, was in der Steiermark
    feststeht; ist es nur durch eine Zulassung gedeckt, fehlt ohne Zeichen die Voraussetzung. -/
theorem bgld_ohne_zeichen_offen :
    verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, false⟩ = .offen ∧
    AustrianLawLean.StmkBauprodG.Zulassung.verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .ja, false, false⟩ = .nichtErfuellt ∧
    verwendungOeA ⟨2026, 3, 1⟩ ⟨true, .nein, true, false⟩ = .nichtErfuellt := by
  decide

/-- Ohne die Herkunft des § 8 Abs 5 führt kein Prüfzeugnis zur Registrierung eines wesentlich abweichenden Produkts ohne
    Zulassung, mit ihr schon. -/
theorem bgld_eu_ware :
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true true true ⟨true, .nein, false, false⟩ .ja .ja = .erfuellt ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true false true ⟨true, .nein, false, false⟩ .ja .ja = .nichtErfuellt ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true true true ⟨true, .nein, false, false⟩ .offen .ja = .offen ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ false true true ⟨true, .ja, true, false⟩ .ja .ja = .nichtErfuellt ∧
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true true true ⟨false, .ja, false, false⟩ .ja .ja = .nichtGeregelt := by
  decide

/-- Gibt es eine harmonisierte technische Spezifikation, führt der Weg des § 8 Abs 5 nicht zur Registrierung. -/
theorem bgld_eu_ware_harmonisiert :
    registrierungVoraussetzungen ⟨2026, 3, 1⟩ true true false ⟨true, .nein, false, false⟩ .ja .ja = .nichtErfuellt := by
  decide

end AustrianLawLean.BgldBauprodG.Zulassung
