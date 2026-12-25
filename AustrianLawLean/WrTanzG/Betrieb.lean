import AustrianLawLean.WrTanzG.Bewilligung

/-!
# Wiener Tanzschulgesetz 1996: Zuverlässigkeit, Befähigung, Geschäftsführung, Fortführung, Erlöschen, Strafen

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000174, Fassung vom 25. Dezember 2026 (LGBl. Nr. 12/1997 in der Fassung LGBl. Nr. 40/2024).
Die hier modellierten Paragraphen stehen in dieser Fassung seit 5. März 2025 (§ 32 Abs 3, LGBl. Nr. 40/2024).

Zitate (Dokumentnummern `LWI…`):
* **§ 4 Abs 1 Z 2** (`LWI40017088`, Auszug): „über ihr Vermögen das Insolvenzverfahren eröffnet oder mangels kostendeckenden Vermögens rechtskräftig
  nicht eröffnet oder aufgehoben wurde und der Zeitraum, in dem in der Insolvenzdatei gemäß § 256 Abs. 4 Bundesgesetz über das Insolvenzverfahren
  (Insolvenzordnung – IO), RGBl. Nr. 337/1914, in der Fassung BGBl. I Nr. 77/2023, Einsicht in den genannten Insolvenzfall gewährt wird, noch nicht
  abgelaufen ist.“
* **§ 4 Abs 2** (`LWI40017088`): „Abs. 1 Z 2 ist nicht anzuwenden, wenn es im Rahmen des Insolvenzverfahrens zum Abschluss eines Sanierungsplans kommt
  und dieser erfüllt worden ist.“
* **§ 4 Abs 3** (`LWI40017088`): „Juristische Personen oder eingetragene Personengesellschaften sind von der Erlangung einer Befugnis zur Erteilung von
  Tanzunterricht ausgeschlossen, wenn auf sie der Ausschlussgrund gemäß Abs. 1 Z 2 oder auf eine natürliche Person, der ein maßgebender Einfluss auf den
  Betrieb der Geschäfte des betreffenden Rechtsträgers zusteht, ein Ausschlussgrund gemäß Abs. 1 zutrifft.“
* **§ 5 Abs 1** (`LWI40017089`, Auszug): „Zeugnis über die erfolgreiche Absolvierung der Tanzlehrprüfung zur geprüften Tanzlehrerin bzw. zum geprüften
  Tanzlehrer (Ausbildungsstufe I), sowie das Zeugnis oder Zeugnisse über eine insgesamt mindestens dreijährige einschlägige berufsmäßige Verwendung“
  und „der Nachweis über eine mindestens zweijährige Tätigkeit als geprüfte Tanzlehrerin bzw. geprüfter Tanzlehrer.“
* **§ 10 Abs 1** (`LWI40017094`, Auszug): „Juristische Personen und eingetragene Personengesellschaften oder natürliche Personen, die die persönlichen
  Voraussetzungen des § 3 Z 1, 2 oder 4 nicht erfüllen, haben mindestens eine Geschäftsführerin bzw. einen Geschäftsführer zu bestellen.“
* **§ 12 Abs 2 Z 6** (`LWI40017096`, Auszug): „die Tanzlehrbefugnis während der letzten drei Jahre nicht ausgeübt hat.“
* **§ 12 Abs 3** (`LWI40017096`, Auszug): „wiederholt bestraft worden und ein weiteres vorschriftswidriges Verhalten zu befürchten ist.“
* **§ 13 Abs 2** (`LWI40017097`, Auszug): „Die Fortführung ist der Behörde unverzüglich anzuzeigen.“ und „hat die Behörde dies binnen einem Monat ab
  Einlangen der vollständigen Anzeige festzustellen und die Fortführung zu untersagen.“
* **§ 13 Abs 3** (`LWI40017097`, Auszug): „Dies ist jedoch ausgeschlossen, wenn eine Person wegen eines Verbrechens rechtskräftig verurteilt wurde und
  die Strafe noch nicht getilgt ist.“
* **§ 14 Abs 6** (`LWI40017098`, Auszug): „ist keine Eignungsfeststellung nach § 14 erforderlich, sofern für die Unterrichtsstätte eine entsprechende
  Betriebsanlagengenehmigung oder eine entsprechende Eignungsfeststellung nach dem Wiener Veranstaltungsgesetz 2020, LGBl. Nr. 53/2020, idgF besteht.“
* **§ 29 Abs 1, 2** (`LWI40017104`, Auszug): „mit einer Geldstrafe bis zu 3 500 Euro, im Nichteinbringungsfall mit Ersatzfreiheitsstrafe bis zu zwei
  Wochen“ und „mit einer Geldstrafe bis zu 2 100 Euro, im Nichteinbringungsfall mit Ersatzfreiheitsstrafe bis zu acht Tagen und zehn Stunden“.
* **§ 32 Abs 3** (`LWI40017106`): „Das Landesgesetz LGBl. Nr. 40/2024 tritt drei Monate nach dem Tag der Kundmachung in Kraft.“
* **§ 31 Abs 4** (`LWI40017105`): „Für im Zeitpunkt des Inkrafttretens des Landesgesetzes LGBl. Nr. 40/2024 anhängige Verfahren ist das Wiener
  Tanzschulgesetz 1996, LGBl. für Wien Nr. 12/1997, in der Fassung LGBl. für Wien Nr. 19/2013, weiter anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Alle Funktionen mit Stichtag antworten mit `none`, wenn der Stichtag vor dem 5. März 2025 liegt: Die frühere Fassung (LGBl. Nr. 19/2013) ist nicht modelliert. Für
ein Verfahren, das am 5. März 2025 anhängig war, gilt nach § 31 Abs 4 die frühere Fassung weiter (`verfahrenAltesRecht`); das muss der Aufrufer
zuerst prüfen. Vor Inkrafttreten des Gesetzes erteilte Bewilligungen gelten weiter (§ 31 Abs 1 und 2).

## Rechtsprechung

Abgefragt am 25. Dezember 2026: `ris.py judikatur --suchworte "TanzschulG Wr 1996"` (VwGH und LVwG: je 0 Treffer), `--suchworte Tanzschule
--gericht Vwgh` (9 Treffer: andere Gesetze, darunter VwGH 2386/63 zum früheren Wiener Tanzunterrichtsgesetz und 95/02/0255 zum
Tanzlehranstaltengesetz 1923) und `--suchworte Tanzunterricht --gericht Lvwg` (7 Treffer, andere Gesetze). Keine Entscheidung zu den hier
modellierten Stellen gefunden; die Modelle sind aus dem Wortlaut gebildet.

## Befunde

* **Auch wer als natürliche Person unzuverlässig ist, muss keinen Geschäftsführer bestellen; es liegt ein Entziehungsgrund vor
  (`gf_hilft_nicht_bei_unzuverlaessigkeit`):** § 10 Abs 1 nennt die Z 1, 2 und 4 des § 3, nicht die Z 3 (Zuverlässigkeit). Fehlt nur die
  Zuverlässigkeit, entsteht keine Pflicht zur Bestellung, und der Grund des § 12 Abs 2 Z 2 liegt auch dann vor, wenn ein Geschäftsführer bestellt ist
  (bei reiner Insolvenz kann die Behörde nach Abs 4 absehen).
* **Eine Verurteilung des Rechtsträgers selbst schließt nach § 4 Abs 3 nicht aus (`traeger_nur_insolvenz_und_personen`):** Gegen die juristische Person
  wirkt nur Abs 1 Z 2; die Verurteilung nach Z 1 zählt bei den natürlichen Personen mit maßgebendem Einfluss.
* **Sanierungsplan (`wr_tanz_insolvenz_grenze`):** Ein Sanierungsplan hebt den Ausschlussgrund nur auf, wenn er abgeschlossen und erfüllt ist.
* **Drei Jahre ohne Ausübung (`nichtausuebung_grenze`):** Am dritten Jahrestag der letzten Ausübung ist offen, ob schon drei Jahre vergangen sind.

**Annahmen und Lesarten:**
* *Lesart (§ 4 Abs 1 Z 2):* Der Halbsatz „und der Zeitraum … noch nicht abgelaufen ist“ gilt für alle drei Varianten (eröffnet, nicht eröffnet,
  aufgehoben). Er könnte auch nur die zweite Hälfte betreffen; `wr_tanz_insolvenz_grenze` rechnet die Lesart des Satzbaus.
* *Lesart (§ 5 Abs 1):* Die Unterlagen Z 1 und Z 2 werden gemeinsam verlangt (Z 1 endet mit ‚und‘); neben ihnen genügt nach Satz 1 die Berechtigung zum
  Titel „Tanzmeisterin“ bzw. „Tanzmeister“.
* *Offene Lesart (§ 13 Abs 3 Satz 2):* „eine Person“ sagt nicht, wer (die fortführende, die als Geschäftsführerin in Betracht kommende oder jede).
  Das Modell nimmt die Verurteilung als Tatsache an der Person, die nach dem Aufrufer gemeint ist.
* *Fristen:* Monats- und Jahresfristen nach `Grundlagen.Fristende` bzw. `Datum.plusJahre`; ob ein Ende an einem freien Tag verschoben wird (§ 33 Abs 2
  AVG bei Behördenfristen), bleibt offen, wo eine Handlung daran hängt.
* *Verjährung:* Für die Strafen gilt das VStG (§ 31: ein Jahr Verfolgungsverjährung, drei Jahre Strafbarkeitsverjährung; seit 1. Juli 2013);
  nicht modelliert.

## Nicht modelliert

§ 1 (Geltungsbereich; künstlerische Tänze und die Pflege traditioneller Volkstänze sind ausgenommen), § 12 Abs 1 (Erlöschensgründe),
§ 12 Abs 2 Z 4 und 5 als eigene Entziehungsprüfung (nur als Grund für Abs 4 und 5 geführt), § 2 Abs 2 und 3 (Umfang der Befugnis, Anwesenheitspflicht), § 5 Abs 2 bis 4 (Tanzlehrprüfung, Nachsicht, Anhörungen), § 6 (Prüfungskommission),
§ 8 (Inhalt der Anzeige), § 10 Abs 3 Satz 2 und 3 (Unterlagen, Stellungnahme) und Abs 4, § 11 (Standortverlegung; nur die Frist des Abs 3), § 14 Abs 1, 3 bis 5 und Abs 2 außer der Frist, §§ 15, 15a, §§ 16 bis 20,
§§ 21, 22, 24 bis 26 (Anerkennung im Einzelnen, Sprachkenntnisse), §§ 27, 28, § 29 Abs 1 und 2 im Wortlaut der Tatbestände, § 30 (Daten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 10, 11, 12, 13, 14, 23, 29, 31 Wiener Tanzschulgesetz 1996 | `wr_tanz_insolvenz_grenze`, `gf_hilft_nicht_bei_unzuverlaessigkeit`, `nichtausuebung_grenze`, `wr_strafrahmen_werte`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.WrTanzG.Betrieb

/-! ## Fassung -/

/-- Tag, ab dem die modellierten Fassungen gelten (§ 32 Abs 3, LGBl. Nr. 40/2024). -/
def fassungAb : Datum := ⟨2025, 3, 5⟩

/-- `some x`, wenn der Stichtag im Geltungszeitraum der modellierten Fassung liegt, sonst `none` („weiß das Modell nicht“). -/
def inFassung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le fassungAb stichtag then some x else none

/-- § 31 Abs 4: Gilt für ein Verfahren die frühere Fassung? Ja, wenn es vor dem 5. März 2025 eingeleitet und an diesem Tag noch nicht erledigt war
(`erledigt = none`: bis heute offen). -/
def verfahrenAltesRecht (eingeleitet : Datum) (erledigt : Option Datum) : Bool :=
  Datum.lt eingeleitet fassungAb &&
    match erledigt with
    | none => true
    | some e => Datum.le fassungAb e

/-- Grenzen: vor dem 5. 3. 2025 keine Antwort, am Tag selbst schon; ein am 4. 3. 2025 eingeleitetes, am 5. 3. noch offenes Verfahren läuft nach altem
Recht, ein am 4. 3. erledigtes oder am 5. 3. eingeleitetes nicht. -/
theorem wr_fassung_grenze :
    inFassung ⟨2025, 3, 4⟩ true = none ∧ inFassung ⟨2025, 3, 5⟩ true = some true ∧
    verfahrenAltesRecht ⟨2025, 3, 4⟩ none = true ∧ verfahrenAltesRecht ⟨2025, 3, 4⟩ (some ⟨2025, 3, 5⟩) = true ∧
    verfahrenAltesRecht ⟨2025, 3, 4⟩ (some ⟨2025, 3, 4⟩) = false ∧ verfahrenAltesRecht ⟨2025, 3, 5⟩ none = false := by decide

/-! ## Zuverlässigkeit (§ 4 Abs 1 Z 2, Abs 2 und 3) -/

/-- Tatsachen zu einer Insolvenz. -/
structure Insolvenz where
  /-- Ein Insolvenzverfahren wurde eröffnet oder mangels kostendeckenden Vermögens rechtskräftig nicht eröffnet oder aufgehoben. -/
  eingetreten : Bool
  /-- Der Zeitraum der Einsicht in der Insolvenzdatei ist abgelaufen. -/
  einsichtAbgelaufen : Bool
  /-- Im Insolvenzverfahren wurde ein Sanierungsplan abgeschlossen. -/
  sanierungsplanAbgeschlossen : Bool
  /-- Der Sanierungsplan ist erfüllt. -/
  sanierungsplanErfuellt : Bool
  deriving Repr, DecidableEq

/-- § 4 Abs 1 Z 2 mit Abs 2: Liegt der Ausschlussgrund der Insolvenz vor? -/
def insolvenzGrund (i : Insolvenz) : Bool :=
  i.eingetreten && !i.einsichtAbgelaufen && !(i.sanierungsplanAbgeschlossen && i.sanierungsplanErfuellt)

/-- Eine Insolvenz ohne Sanierungsplan, Einsicht noch offen. -/
def beispielInsolvenz : Insolvenz :=
  { eingetreten := true, einsichtAbgelaufen := false, sanierungsplanAbgeschlossen := false, sanierungsplanErfuellt := false }

/-- Grenzen: Mit offener Einsicht schließt die Insolvenz aus, nach Ablauf der Einsicht nicht; ein abgeschlossener, aber nicht erfüllter Sanierungsplan
hilft nicht, ein erfüllter schon; ohne Insolvenz kein Grund. -/
theorem wr_tanz_insolvenz_grenze :
    insolvenzGrund beispielInsolvenz = true ∧
    insolvenzGrund { beispielInsolvenz with einsichtAbgelaufen := true } = false ∧
    insolvenzGrund { beispielInsolvenz with sanierungsplanAbgeschlossen := true } = true ∧
    insolvenzGrund { beispielInsolvenz with sanierungsplanAbgeschlossen := true, sanierungsplanErfuellt := true } = false ∧
    insolvenzGrund { beispielInsolvenz with eingetreten := false } = false := by decide

/-- § 4 Abs 3: Ausschluss einer juristischen Person oder eingetragenen Personengesellschaft. Eingaben: der Insolvenzgrund beim Rechtsträger selbst und je
natürlicher Person mit maßgebendem Einfluss, ob auf sie ein Ausschlussgrund nach Abs 1 (Z 1 oder Z 2) zutrifft. -/
def traegerAusgeschlossen (traegerInsolvenzGrund : Bool) (einflussPersonen : List Bool) : Bool :=
  traegerInsolvenzGrund || einflussPersonen.any id

/-- Befund: Gegen den Rechtsträger selbst wirkt nach Abs 3 nur die Insolvenz (Abs 1 Z 2); eine Verurteilung des Rechtsträgers selbst ist keine Eingabe.
Ohne Insolvenz und ohne betroffene Person mit Einfluss ist er nicht ausgeschlossen, eine betroffene Person genügt. -/
theorem traeger_nur_insolvenz_und_personen :
    traegerAusgeschlossen false [] = false ∧ traegerAusgeschlossen false [false, true] = true ∧
    traegerAusgeschlossen true [false] = true := by decide

/-- Allgemein: Kommt eine betroffene Person hinzu, ist der Rechtsträger ausgeschlossen. -/
theorem traeger_ausgeschlossen_mit_person (t : Bool) (ps : List Bool) : traegerAusgeschlossen t (true :: ps) = true := by
  simp [traegerAusgeschlossen]

/-! ## Persönliche Voraussetzungen und Befähigung (§§ 3, 5) -/

/-- Tatsachen zu den persönlichen Voraussetzungen nach § 3. -/
structure Person where
  /-- Eigenberechtigung (Z 1). -/
  eigenberechtigt : Bool
  /-- Österreichische Staatsbürgerschaft oder Angehörigkeit eines Staates gemäß § 17 (Z 2). -/
  staatsangehoerigkeit : Bool
  /-- Zuverlässigkeit nach § 4 (Z 3). -/
  zuverlaessig : Bool
  /-- Nachweis der Befähigung (§ 5) oder Anerkennung der Berufsqualifikation (§§ 16 ff) (Z 4). -/
  befaehigt : Bool
  deriving Repr, DecidableEq

/-- § 3: Alle vier persönlichen Voraussetzungen. -/
def persoenlicheVoraussetzungen (p : Person) : Bool :=
  p.eigenberechtigt && p.staatsangehoerigkeit && p.zuverlaessig && p.befaehigt

/-- Eine Person, die alle Voraussetzungen erfüllt. -/
def geeignetePerson : Person :=
  { eigenberechtigt := true, staatsangehoerigkeit := true, zuverlaessig := true, befaehigt := true }

/-- Jede der vier Voraussetzungen ist nötig. -/
theorem wr_tanz_jede_voraussetzung_noetig :
    persoenlicheVoraussetzungen geeignetePerson = true ∧
    persoenlicheVoraussetzungen { geeignetePerson with eigenberechtigt := false } = false ∧
    persoenlicheVoraussetzungen { geeignetePerson with staatsangehoerigkeit := false } = false ∧
    persoenlicheVoraussetzungen { geeignetePerson with zuverlaessig := false } = false ∧
    persoenlicheVoraussetzungen { geeignetePerson with befaehigt := false } = false := by decide

/-- § 5 Abs 1: Befähigung. Entweder die Berechtigung zum Titel „Tanzmeisterin“ bzw. „Tanzmeister“, oder beide Nachweise: Tanzlehrprüfung Stufe I samt
mindestens 36 Monaten berufsmäßiger Verwendung in gewerbsmäßigen Tanzschulen und Tanzlehrprüfung Stufe II samt mindestens 24 Monaten Tätigkeit als
geprüfte Tanzlehrerin oder geprüfter Tanzlehrer. `stufe1`/`stufe2` erfassen auch eine gleichgestellte Ausbildung eines anderen Bundeslandes
(§ 16 Abs 2). Mit Nachsicht von der Tanzlehrprüfung (§ 5 Abs 3) sagt der Text nicht, ob die Praxiszeiten noch verlangt sind: `offen`. -/
def befaehigung (titel stufe1 : Bool) (verwendungMonate : Nat) (stufe2 : Bool) (lehrerMonate : Nat) (nachsicht : Bool) : Wertung :=
  if titel || (stufe1 && decide (36 ≤ verwendungMonate) && stufe2 && decide (24 ≤ lehrerMonate)) then .ja
  else if nachsicht then .offen else .nein

/-- Grenzen: 36 und 24 Monate genügen, 35 oder 23 nicht; Stufe I allein genügt nicht; der Titel genügt; mit Nachsicht bleibt der Rest offen. -/
theorem befaehigung_grenze :
    befaehigung false true 36 true 24 false = .ja ∧ befaehigung false true 35 true 24 false = .nein ∧
    befaehigung false true 36 true 23 false = .nein ∧ befaehigung false true 36 false 24 false = .nein ∧
    befaehigung false false 36 true 24 false = .nein ∧ befaehigung true false 0 false 0 false = .ja ∧
    befaehigung false false 0 false 0 true = .offen := by decide

/-! ## Geschäftsführung (§ 10) -/

/-- Wer die Befugnis innehat. -/
inductive Inhaber where
  /-- Juristische Person oder eingetragene Personengesellschaft. -/
  | rechtstraeger
  /-- Natürliche Person. -/
  | natuerlich (p : Person)
  deriving Repr

/-- § 10 Abs 1: Muss eine Geschäftsführerin oder ein Geschäftsführer bestellt werden? Bei natürlichen Personen nur, wenn § 3 Z 1, 2 oder 4 fehlt. -/
def gfPflicht (stichtag : Datum) (i : Inhaber) : Option Bool :=
  inFassung stichtag <|
    match i with
    | .rechtstraeger => true
    | .natuerlich p => !(p.eigenberechtigt && p.staatsangehoerigkeit && p.befaehigt)

/-- § 10 Abs 2: Bestellt werden darf nur, wer die persönlichen Voraussetzungen erfüllt. -/
def gfBestellbar (stichtag : Datum) (p : Person) : Option Bool :=
  inFassung stichtag (persoenlicheVoraussetzungen p)

/-- § 12 Abs 2 Z 1 und 2: Liegt bei einer natürlichen Person ein Entziehungsgrund wegen fehlender persönlicher Voraussetzungen vor? Beruht die
Unzuverlässigkeit allein auf der Insolvenz, kann die Behörde nach § 12 Abs 4 absehen (`absehenZulaessig`). -/
def entziehungsgrundWegenPerson (stichtag : Datum) (p : Person) (gfBestellt : Bool) : Option Bool :=
  inFassung stichtag <|
    (!(p.eigenberechtigt && p.staatsangehoerigkeit && p.befaehigt) && !gfBestellt) || !p.zuverlaessig

/-- § 10 Abs 1 und § 12 Abs 2: Die Unzuverlässigkeit führt nicht zur Pflicht zur Geschäftsführung, sondern zu einem Entziehungsgrund, auch wenn ein
Geschäftsführer bestellt ist; fehlt dagegen nur die Befähigung, heilt die Bestellung. -/
theorem gf_hilft_nicht_bei_unzuverlaessigkeit :
    gfPflicht ⟨2027, 1, 1⟩ (.natuerlich { geeignetePerson with zuverlaessig := false }) = some false ∧
    entziehungsgrundWegenPerson ⟨2027, 1, 1⟩ { geeignetePerson with zuverlaessig := false } true = some true ∧
    gfPflicht ⟨2027, 1, 1⟩ (.natuerlich { geeignetePerson with befaehigt := false }) = some true ∧
    entziehungsgrundWegenPerson ⟨2027, 1, 1⟩ { geeignetePerson with befaehigt := false } true = some false ∧
    entziehungsgrundWegenPerson ⟨2027, 1, 1⟩ { geeignetePerson with befaehigt := false } false = some true ∧
    entziehungsgrundWegenPerson ⟨2027, 1, 1⟩ { geeignetePerson with eigenberechtigt := false } false = some true ∧
    entziehungsgrundWegenPerson ⟨2027, 1, 1⟩ { geeignetePerson with staatsangehoerigkeit := false } false = some true := by decide

/-- Allgemein: Bei Unzuverlässigkeit liegt an jedem Tag ab Geltungsbeginn der Entziehungsgrund vor, mit und ohne Geschäftsführer (ein Absehen nach
Abs 4 ist davon unberührt). -/
theorem unzuverlaessig_ist_entziehungsgrund (s : Datum) (p : Person) (gf : Bool) (hs : Datum.le fassungAb s = true)
    (h : p.zuverlaessig = false) : entziehungsgrundWegenPerson s p gf = some true := by
  simp [entziehungsgrundWegenPerson, inFassung, hs, h]

/-! ## Entziehung wegen Nichtausübung und Bestrafung (§ 12 Abs 2 Z 6, Abs 3 bis 5) -/

/-- § 12 Abs 2 Z 6: „während der letzten drei Jahre nicht ausgeübt“. `ja`: nach dem dritten Jahrestag der letzten Ausübung; `nein`: davor; am Jahrestag
`offen`. -/
def nichtAusgeuebt (stichtag letzteAusuebung : Datum) : Option Wertung :=
  inFassung stichtag <|
    let ende := Datum.plusJahre letzteAusuebung 3
    if Datum.lt ende stichtag then .ja else if Datum.lt stichtag ende then .nein else .offen

/-- Grenzen (letzte Ausübung 10. 3. 2026, Jahrestag 10. 3. 2029): am 9. 3. 2029 `nein`, am 10. 3. `offen`, am 11. 3. `ja`. -/
theorem nichtausuebung_grenze :
    nichtAusgeuebt ⟨2029, 3, 9⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    nichtAusgeuebt ⟨2029, 3, 10⟩ ⟨2026, 3, 10⟩ = some .offen ∧
    nichtAusgeuebt ⟨2029, 3, 11⟩ ⟨2026, 3, 10⟩ = some .ja := by decide +kernel

/-- § 12 Abs 3: Entziehung wegen wiederholter Bestrafung nach diesem Gesetz, wenn ein weiteres vorschriftswidriges Verhalten zu befürchten ist
(Wertung). ‚Wiederholt‘ liest das Modell als mindestens zwei Bestrafungen (Lesart). -/
def entziehungWegenBestrafung (stichtag : Datum) (bestrafungen : Nat) (befuerchtung : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.und (Wertung.ofBool (decide (2 ≤ bestrafungen))) befuerchtung)

/-- Grenzen: eine Bestrafung genügt nie, zwei mit Befürchtung schon; ohne entschiedene Befürchtung `offen`. -/
theorem bestrafung_grenze :
    entziehungWegenBestrafung ⟨2027, 1, 1⟩ 1 .ja = some .nein ∧ entziehungWegenBestrafung ⟨2027, 1, 1⟩ 2 .ja = some .ja ∧
    entziehungWegenBestrafung ⟨2027, 1, 1⟩ 2 .offen = some .offen ∧ entziehungWegenBestrafung ⟨2027, 1, 1⟩ 2 .nein = some .nein := by decide

/-- Entziehungsgründe des § 12. -/
inductive Grund where
  | z1 | z2 | z3 | z4 | z5 | z6 | abs3
  deriving DecidableEq, Repr

/-- § 12 Abs 4: Absehen kann die Behörde nur bei Abs 2 Z 2 oder Z 3 „iVm § 4 Abs. 1 Z 2“ (Insolvenz), wenn die weitere Erteilung vorwiegend im
Gläubigerinteresse liegt (Wertung). `ja` heißt: Absehen ist zulässig (Ermessen), nicht geboten. -/
def absehenZulaessig (g : Grund) (nurInsolvenz : Bool) (glaeubigerinteresse : Wertung) : Wertung :=
  match g with
  | .z2 | .z3 => Wertung.und (Wertung.ofBool nurInsolvenz) glaeubigerinteresse
  | _ => .nein

/-- § 12 Abs 5: Eine Untersagung auf bestimmte Zeit statt der Entziehung ist nur in den Fällen Abs 2 Z 4 und 5 sowie Abs 3 möglich, und nur, wenn
erwartet werden kann, dass sie für ein künftig einwandfreies Verhalten ausreicht (`prognose`). -/
def zeitweiseUntersagbar (g : Grund) (prognose : Wertung) : Wertung :=
  match g with
  | .z4 | .z5 | .abs3 => prognose
  | _ => .nein

/-- Allgemein: Ohne den Insolvenzbezug ist ein Absehen nie zulässig. -/
theorem absehen_nur_insolvenz (g : Grund) (w : Wertung) : absehenZulaessig g false w ≠ .ja := by
  cases g <;> cases w <;> decide

/-- Allgemein: Bei den Gründen Z 1, Z 4, Z 5, Z 6 und Abs 3 gibt es kein Absehen nach Abs 4. -/
theorem absehen_nur_z2_z3 (g : Grund) (i : Bool) (w : Wertung) (h2 : g ≠ .z2) (h3 : g ≠ .z3) : absehenZulaessig g i w = .nein := by
  cases g <;> first | rfl | contradiction

/-- Beispiele: Absehen bei Insolvenz und Gläubigerinteresse, nicht bei Nichtausübung (Z 6); zeitweise Untersagung bei Z 5 mit Prognose, nicht bei
Z 2. -/
theorem wr_tanz_absehen_beispiele :
    absehenZulaessig .z2 true .ja = .ja ∧ absehenZulaessig .z3 true .offen = .offen ∧ absehenZulaessig .z6 true .ja = .nein ∧
    zeitweiseUntersagbar .z5 .ja = .ja ∧ zeitweiseUntersagbar .z4 .nein = .nein ∧ zeitweiseUntersagbar .abs3 .offen = .offen ∧
    zeitweiseUntersagbar .z2 .ja = .nein ∧ zeitweiseUntersagbar .z6 .ja = .nein := by decide

/-! ## Fortführung (§ 13) -/

/-- Fortführungsberechtigte nach § 13 Abs 1 Z 1 bis 5. -/
inductive Berechtigte where
  | verlassenschaft | ehegatte | nachkomme | insolvenzmasse | zwangsverwaltung
  deriving DecidableEq, Repr

/-- Ist die berechtigte eine natürliche Person? Verlassenschaft und Insolvenzmasse sind es nicht. Die Zwangsverwalterin kann eine natürliche Person
sein; der Aufrufer übergibt das für sie. -/
def istNatuerlich (b : Berechtigte) (zwangsverwalterNatuerlich : Bool) : Bool :=
  match b with
  | .verlassenschaft | .insolvenzmasse => false
  | .ehegatte | .nachkomme => true
  | .zwangsverwaltung => zwangsverwalterNatuerlich

/-- § 13 Abs 3 Satz 1: Ein Geschäftsführer ist zu bestellen, wenn das Recht nicht einer natürlichen Person zusteht, die die Voraussetzungen der §§ 3
bis 5 erfüllt. -/
def fortfuehrungGfPflicht (stichtag : Datum) (b : Berechtigte) (zwangsverwalterNatuerlich : Bool) (p : Person) : Option Bool :=
  inFassung stichtag (!(istNatuerlich b zwangsverwalterNatuerlich && persoenlicheVoraussetzungen p))

/-- § 13 Abs 3 Satz 2: Die Bestellung ist ausgeschlossen, wenn „eine Person wegen eines Verbrechens rechtskräftig verurteilt wurde und die Strafe noch
nicht getilgt ist“ (welche Person, sagt der Satz nicht; Tatsache des Aufrufers). -/
def fortfuehrungGfAusgeschlossen (stichtag : Datum) (verbrechen getilgt : Bool) : Option Bool :=
  inFassung stichtag (verbrechen && !getilgt)

/-- Beispiele: Die Verlassenschaft braucht immer eine Geschäftsführung, die geeignete Ehegattin nicht; eine Verurteilung wegen eines Verbrechens
schließt die Bestellung bis zur Tilgung aus. -/
theorem fortfuehrung_gf_beispiele :
    fortfuehrungGfPflicht ⟨2027, 1, 1⟩ .verlassenschaft true geeignetePerson = some true ∧
    fortfuehrungGfPflicht ⟨2027, 1, 1⟩ .insolvenzmasse true geeignetePerson = some true ∧
    fortfuehrungGfPflicht ⟨2027, 1, 1⟩ .ehegatte false geeignetePerson = some false ∧
    fortfuehrungGfPflicht ⟨2027, 1, 1⟩ .nachkomme false { geeignetePerson with befaehigt := false } = some true ∧
    fortfuehrungGfPflicht ⟨2027, 1, 1⟩ .zwangsverwaltung true geeignetePerson = some false ∧
    fortfuehrungGfPflicht ⟨2027, 1, 1⟩ .zwangsverwaltung false geeignetePerson = some true ∧
    fortfuehrungGfAusgeschlossen ⟨2027, 1, 1⟩ true false = some true ∧
    fortfuehrungGfAusgeschlossen ⟨2027, 1, 1⟩ true true = some false := by decide

/-! ## Behördenfristen (§§ 10 Abs 3, 11 Abs 3, 13 Abs 2, 14 Abs 2, 23) -/

/-- Fristen, die dieses Gesetz der Behörde setzt. -/
inductive Behoerdenfrist where
  /-- § 10 Abs 3: Untersagung der Geschäftsführerbestellung binnen einem Monat nach vollständiger Anzeige. -/
  | gfUntersagung
  /-- § 11 Abs 3: Feststellung und Untersagung am neuen Standort binnen einem Monat ab vollständiger Anzeige. -/
  | standort
  /-- § 13 Abs 2: Untersagung der Fortführung binnen einem Monat ab Einlangen der vollständigen Anzeige. -/
  | fortfuehrung
  /-- § 14 Abs 2: Eignungsfeststellung binnen drei Monaten nach Einlangen des vollständigen Antrags. -/
  | eignung
  /-- § 23 Abs 1: Empfangsbestätigung und Mitteilung fehlender Unterlagen innerhalb eines Monats. -/
  | empfang
  /-- § 23 Abs 3: Entscheidung über die Anerkennung innerhalb von vier Monaten ab vollständiger Einreichung. -/
  | anerkennung
  deriving DecidableEq, Repr

/-- Länge in Monaten. -/
def Behoerdenfrist.monate : Behoerdenfrist → Nat
  | .gfUntersagung | .standort | .fortfuehrung | .empfang => 1
  | .eignung => 3
  | .anerkennung => 4

/-- War die Erledigung der Behörde am `tag` noch fristgerecht (ab `einlangen`)? Bis zum rechnerischen Ende `ja`, nach dem verschobenen `nein`,
dazwischen `offen`. -/
def behoerdeFristgerecht (stichtag : Datum) (f : Behoerdenfrist) (einlangen tag : Datum) : Option Wertung :=
  inFassung stichtag (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate einlangen f.monate) tag)

/-- Grenzen (vollständige Anzeige am Montag, 1. 3. 2027): ein Monat endet am Donnerstag, 1. 4., drei Monate am Dienstag, 1. 6., vier am Donnerstag,
1. 7.; der Folgetag ist verspätet. -/
theorem behoerdenfrist_grenze :
    behoerdeFristgerecht ⟨2027, 8, 1⟩ .fortfuehrung ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    behoerdeFristgerecht ⟨2027, 8, 1⟩ .gfUntersagung ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some .nein ∧
    behoerdeFristgerecht ⟨2027, 8, 1⟩ .eignung ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    behoerdeFristgerecht ⟨2027, 8, 1⟩ .eignung ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein ∧
    behoerdeFristgerecht ⟨2027, 8, 1⟩ .anerkennung ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    behoerdeFristgerecht ⟨2027, 8, 1⟩ .anerkennung ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = some .nein := by decide +kernel

/-! ## Unterrichtsstätte (§ 14 Abs 6) -/

/-- § 14 Abs 6: Für Unterricht in gewerblichen Betriebsanlagen oder Veranstaltungsstätten ist keine Eignungsfeststellung erforderlich, wenn für die
Unterrichtsstätte eine entsprechende Betriebsanlagengenehmigung oder Eignungsfeststellung nach dem Wiener Veranstaltungsgesetz 2020 besteht. -/
def eignungsfeststellungNoetig (stichtag : Datum) (inBetriebsanlageOderStaette genehmigungBesteht : Bool) : Option Bool :=
  inFassung stichtag (!(inBetriebsanlageOderStaette && genehmigungBesteht))

/-- Entbehrlich nur in Anlage oder Veranstaltungsstätte mit Genehmigung. -/
theorem eignung_noetig_faelle :
    eignungsfeststellungNoetig ⟨2027, 1, 1⟩ true true = some false ∧ eignungsfeststellungNoetig ⟨2027, 1, 1⟩ false true = some true ∧
    eignungsfeststellungNoetig ⟨2027, 1, 1⟩ true false = some true := by decide

/-! ## Strafrahmen (§ 29) -/

/-- Höchststrafen: Geldstrafe in Cent und Ersatzfreiheitsstrafe in Stunden. -/
structure Rahmen where
  geldCent : Nat
  ersatzStunden : Nat
  deriving DecidableEq, Repr

/-- § 29 Abs 1 (unter anderem Unterricht ohne Befugnis, unbefugte Bezeichnung, fehlende Eignungsfeststellung nach Änderungen): bis 3 500 Euro und zwei Wochen;
Abs 2 (Geschäftsführung, Anzeigen, Rauchverbot, Auflagen, Überprüfung): bis 2 100 Euro und acht Tage und zehn Stunden. -/
def strafrahmen (stichtag : Datum) (abs2 : Bool) : Option Rahmen :=
  inFassung stichtag <|
    if abs2 then ⟨210000, 8 * 24 + 10⟩ else ⟨350000, 14 * 24⟩

/-- Die beiden Rahmen. -/
theorem wr_strafrahmen_werte :
    strafrahmen ⟨2027, 1, 1⟩ false = some ⟨350000, 336⟩ ∧ strafrahmen ⟨2027, 1, 1⟩ true = some ⟨210000, 202⟩ := by decide

/-- Wer nach § 29 Abs 3 verantwortlich ist. -/
inductive Verantwortung where
  /-- Kein Geschäftsführer bestellt: die Befugte selbst. -/
  | befugte
  /-- Geschäftsführer bestellt: er allein. -/
  | gf
  /-- Geschäftsführer und daneben die Befugte. -/
  | gfUndBefugte
  deriving DecidableEq, Repr

/-- § 29 Abs 3: Ist ein Geschäftsführer rechtswirksam bestellt, treffen ihn Pflichten und Strafen; daneben ist die Befugte verantwortlich, wenn die
Übertretung mit ihrem Wissen begangen wurde oder sie es an Sorgfalt bei Auswahl oder Beaufsichtigung fehlen ließ. -/
def verantwortlich (stichtag : Datum) (gfBestellt wissen sorgfaltMangel : Bool) : Option Verantwortung :=
  inFassung stichtag (if !gfBestellt then .befugte else if wissen || sorgfaltMangel then .gfUndBefugte else .gf)

/-- Ohne Geschäftsführer die Befugte; mit ihm daneben nur bei Wissen oder Sorgfaltsmangel. -/
theorem verantwortung_faelle :
    verantwortlich ⟨2027, 1, 1⟩ false false false = some .befugte ∧ verantwortlich ⟨2027, 1, 1⟩ true false false = some .gf ∧
    verantwortlich ⟨2027, 1, 1⟩ true true false = some .gfUndBefugte ∧ verantwortlich ⟨2027, 1, 1⟩ true false true = some .gfUndBefugte := by decide

end AustrianLawLean.WrTanzG.Betrieb
