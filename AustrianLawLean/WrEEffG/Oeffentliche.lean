import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Energieeffizienzgesetz 2026: Einsparziel, Renovierungsquote, Übertrag und Strafe für öffentliche Einrichtungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Wiener Energieeffizienzgesetz 2026 (Wr. EEffG 2026), Gesetzesnummer 20000752, Fassung
seit 17. Juli 2026 (RIS), abgerufen am 1. Jänner 2027 über das RIS (Volltext der Gesamtfassung, Stand 2. Jänner 2027).
Dokumentnummern (RIS) der gerechneten Bestimmungen: § 4 (`LWI40018259`), § 5 (`LWI40018260`), § 6 (`LWI40018261`),
§ 7 (`LWI40018262`), § 10 (`LWI40018265`), § 19 (`LWI40018274`), § 20 (`LWI40018275`), § 24 (`LWI40018279`). Eine spätere Fassung ab 1. Jänner 2031
ist nicht modelliert; § 20 tritt mit Ablauf des 31. Dezember 2030 außer Kraft (§ 24 Abs 2).
Gerechnet wird die Fassung vom 17. Juli 2026. Frühere Fassungen hat das Gesetz nicht.

Zitate (Wortlaut der Gesamtfassung):
* **§ 5 Abs 1:** „Der Gesamtendenergieverbrauch aller öffentlichen Einrichtungen zusammen ist gegenüber dem Basisjahr 2021 jährlich um mindestens 1,9 % zu senken.“
* **§ 6 Abs 1:** „Jährlich sind mindestens 3 % der Gesamtfläche konditionierter Gebäude, die sich im Eigentum öffentlicher Einrichtungen befinden, zu renovieren“
* **§ 6 Abs 2:** „deren Gesamtnutzfläche mehr als 250 m 2 beträgt und die per Stichtag 1. Januar 2024 keine Niedrigstenergiegebäude sind (Ausgangswert).“
* **§ 6 Abs 5 Z 3:** „das Vorliegen dieser Gründe ist nachweislich darzutun.“
* **§ 6 Abs 5 (Schlussteil):** „Werden an den in Z 3 genannten Gebäuden Renovierungen vorgenommen, sind diese nicht auf die Erfüllung der Renovierungspflicht des Abs. 1 anrechenbar.“
* **§ 6 Abs 6:** „Ab 1. Jänner 2027 können Übererfüllungen auf die folgenden zwei Jahre angerechnet werden, wenn in einem Jahr die Renovierungspflicht des Abs. 1 übererfüllt wird.“
* **§ 7 Abs 1:** „Anstelle der Renovierungspflicht gemäß § 6 kann bis 31. Dezember 2030 der alternative Ansatz“
* **§ 10 Abs 1 (Satz 2):** „Bei Renovierungen großer Nichtwohngebäude mit einer Gesamtnutzfläche von mehr als 750 m 2 ist zu prüfen, ob die Nutzung von Energieleistungsverträgen und sonstigen leistungsbasierten Energiedienstleistungen zweckmäßig durchführbar ist.“
* **§ 4 Abs 1:** „jeweils mehr als 100 Millionen Euro bzw. 175 Millionen Euro im Falle von Verkehrsinfrastrukturprojekten“
* **§ 19 Abs 1:** „Eine Verwaltungsübertretung, die mit einer Geldstrafe bis zu 10.000 Euro zu bestrafen ist, begeht wer als verantwortliche Person einer öffentlichen Einrichtung, die nicht Teil einer Gebietskörperschaft ist,“
* **§ 20 Abs 1:** „bis zum 11. Oktober 2027“
* **§ 20 Abs 2:** „Soweit bis 31. Dezember 2026 die Renovierungspflicht des § 6 Abs. 1 übererfüllt wird, kann diese Übererfüllung auf die folgenden drei Jahre angerechnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS nach dem Titel „Wiener Energieeffizienzgesetz“ (Vwgh, Lvwg, Vfgh): kein Treffer zu diesem Gesetz (Stand 1. Jänner 2027).
Das Gesetz ist neu (2026), deshalb gibt es noch keine Auslegung durch Gerichte. Jede Antwort ist eine Lesart des Wortlauts.

## Geltungsbeginn

Die Fassung gilt seit 17. Juli 2026 (RIS). § 20 (Übergangsbestimmungen) tritt mit Ablauf des 31. Dezember 2030 außer Kraft (§ 24 Abs 2).
Der Übertrag aus 2026 reicht nur bis 2029, das Außerkrafttreten berührt also keinen Fall, den dieses Modul rechnet.

## Befunde

* Das Gesetz selbst bestraft das Verfehlen der Einsparung und der Renovierungsquote nicht: § 19 Abs 1 nennt nur die Auskunftspflicht
  (§ 18), unrichtige Angaben und das Unterlassen der Übermittlung zum Gebäudeinventar (§ 8 Abs 2), und nur für öffentliche Einrichtungen, die nicht Teil einer Gebietskörperschaft sind.
* Ob § 5 Abs 1 „jährlich“ gegenüber 2021 kumulativ (im Jahr j um j mal 1,9 %) oder je Jahr (immer 1,9 % gegenüber 2021) meint, sagt der Wortlaut nicht.
  Die kumulative Lesart ist ab dem zweiten Jahr strenger; jede Antwort nennt die Lesart, die sie nimmt.
* Übererfüllungen aus 2026 können nach § 20 Abs 2 drei Jahre angerechnet werden, ab 2027 nur zwei Jahre (§ 6 Abs 6).

## Nicht modelliert

* § 3 (Begriffe), § 4 Abs 2 und 3 (Kriterien und Dokumentation der Vorrangprüfung), § 5 Abs 3 bis 8 (Ausgangswert, Evaluierung, Mitteilung an die Behörde):
  Das Modul nimmt den anrechenbaren Verbrauch als Eingabe: ohne öffentlichen Verkehr (§ 5 Abs 2), Verkehrseinsparungen nach § 5 Abs 3 Satz 2 sind anrechenbar.
* Was eine öffentliche Einrichtung ist (§ 3), wird vorausgesetzt: Wer die Funktionen anwendet, muss das selbst geprüft haben.
* `gilt` beschreibt den Beginn der Fassung; die übrigen Funktionen rufen es nicht auf und setzen die Geltung voraus.
* § 6 Abs 3 (Auswahl nach Kosteneffizienz), Abs 7 (Ersatzbau), Abs 8 (Verhandlungspflicht bei fremden Gebäuden): Wertungen oder Pflichten ohne Zahl.
* § 7 Abs 2 (Renovierungspässe für mindestens 3 % der Fläche, Standardwerte, Abschluss bis 2040): Das Modul prüft nur den Wahlzeitraum.
* Verwandte Verordnungen des Landes Wien (nicht berührt): Die Sanierungs- und Dekarbonisierungsverordnung 2024 (Gesetzesnummer 20000703) regelt Förderungen
  für die Sanierung von Wohnhäusern (§ 2, § 6 dort), nicht Pflichten öffentlicher Einrichtungen. Die Energieausweisdatenbank-Verordnung (20000485)
  bestimmt die Indikatoren der Datenbank, auf die § 17 Abs 1 Z 3 verweist. Beide ändern keine gerechnete Bestimmung.
* § 8 (Gebäudeinventar), § 9 (Verweis auf das EEffG), § 11 (Erwerb und Anmietung: „hohe Energieeffizienz“ ist eine Wertung), § 12 (Programm),
  § 13 bis § 18 (Behörde, Monitoring, Datenschutz; § 17 Abs 5 lässt offen, ab wann die zehn Jahre laufen), § 19 Abs 2 (Hinweis und Auftrag: Ermessen),
  § 21 bis § 23 (Verweisungen, Unionsrecht, Gleichbehandlung), § 24 Abs 1 (Inkrafttreten am Tag nach der Kundmachung; die Kundmachung steht nicht im Text).

-/

namespace AustrianLawLean.WrEEffG

open AustrianLawLean.Grundlagen

-- Modultabelle: §§ 4, 5, 6, 7, 10, 19, 20 Wr. EEffG 2026 (Einsparziel, Renovierungsquote, Übertrag, alternativer Ansatz, Prüfpflicht, Strafe) | `wien_quote_monoton`, `wien_kumulativ_impliziert_je_jahr`

/-- Gilt die Fassung am Tag `d`? § 24 Abs 1: das Gesetz tritt mit dem der Kundmachung folgenden Tag in Kraft. Das RIS nennt den 17. Juli 2026
als Beginn der Fassung (der Kundmachungstag steht nicht im Text). Davor gibt es diese Fassung nicht, also `nein`.
@key 20000752/p24@LWI40018279/abs1 @nicht-modelliert 20000752/p24@LWI40018279/abs2: Außerkrafttreten des § 20 am 31. Dezember 2030: berührt keinen Fall, den das Modul rechnet (der Übertrag aus 2026 endet 2029).
-/
def gilt (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag ⟨2026, 7, 17⟩ then .nein else .ja

/-- § 4 Abs 1: Bewertung von Energieeffizienzlösungen bei Entscheidungen „von jeweils mehr als 100 Millionen Euro bzw. 175 Millionen Euro
im Falle von Verkehrsinfrastrukturprojekten“. Beträge in ganzen Cent. Der Wortlaut „mehr als“ heißt: die Grenze selbst genügt nicht.
Nicht geprüft: ob die Entscheidung ein Planungs-, Politik- oder Investitionsentscheid in einem relevanten Sektor ist (Satz 1, Z 1 und 2): das ist vorausgesetzt.
@key 20000752/p4@LWI40018259/abs1 @nicht-modelliert 20000752/p4@LWI40018259/abs2: Kriterien der Vorrangprüfung (Lebenszyklus, Energiearmut): keine Rechenregel.
@nicht-modelliert 20000752/p4@LWI40018259/abs3: Dokumentation und Mitteilung der Ergebnisse: keine Zahl.
-/
def bewertungspflicht (verkehrsinfrastruktur : Bool) (betragCent : Nat) : Bool :=
  if verkehrsinfrastruktur then decide (17500000000 < betragCent) else decide (10000000000 < betragCent)

/-- Lesarten des Einsparziels in § 5 Abs 1. `kumulativ`: im Jahr j seit 2021 sinkt der Verbrauch um j mal 1,9 % gegenüber 2021.
`jeJahr`: in jedem Jahr genügen 1,9 % gegenüber 2021. Der Wortlaut lässt beides zu; das Modul setzt keine davon voraus. -/
inductive Einsparlesart where
  | kumulativ
  | jeJahr
  deriving DecidableEq, Repr

/-- § 5 Abs 1 (Lesart `l`): Verbrauch `verbrauch` im Jahr `j` seit 2021 gegenüber dem Basisjahr `basis` (ganze Kilowattstunden).
Der Verbrauch ist der für die Pflicht zählende Verbrauch: ohne öffentlichen Verkehr (§ 5 Abs 2); Einsparungen dort dürfen nach Abs 3 Satz 2 angerechnet werden, dann gehören sie in die Eingabe. Zahlen: 1,9 % sind 19 von 1000.
@key 20000752/p5@LWI40018260/abs1 @nicht-modelliert 20000752/p5@LWI40018260/abs2: Der Verbrauch wird ohne öffentlichen Verkehr als Eingabe übergeben; die Ausnahme selbst wird nicht geprüft.
@nicht-modelliert 20000752/p5@LWI40018260/abs3: Ausgangswert 2021 als Eingabe (Basis); Verkehrseinsparungen nach Satz 2 gehen in die Eingabe `verbrauch` ein, nicht geprüft.
@nicht-modelliert 20000752/p5@LWI40018260/abs4: Übermittlung des Ausgangswerts an den Bund: keine Rechenregel.
@nicht-modelliert 20000752/p5@LWI40018260/abs5: Laufende Evaluierung: keine Zahl.
@nicht-modelliert 20000752/p5@LWI40018260/abs6: Berücksichtigung von Lebenszyklus-CO2 und Nutzen: keine Zahl.
@nicht-modelliert 20000752/p5@LWI40018260/abs7: Austausch alter Heizungen prüfen und dokumentieren: keine Zahl.
@nicht-modelliert 20000752/p5@LWI40018260/abs8: Mitteilung des Verbrauchs alle zwei Jahre nach Sektoren: Meldepflicht ohne Rechtsfolge im Modell.
-/
def einsparzielErreicht (l : Einsparlesart) (basis verbrauch : Nat) (j : Int) : Bool :=
  match l with
  | .kumulativ => decide (1000 * (verbrauch : Int) ≤ (basis : Int) * (1000 - 19 * j))
  | .jeJahr => decide (1000 * (verbrauch : Int) ≤ (basis : Int) * 981)

/-- § 20 Abs 1: Bis zum 11. Oktober 2027 dürfen indikative Daten über den geschätzten Verbrauch verwendet werden.
Lesart: „bis zum“ schließt den 11. Oktober 2027 ein.
@key 20000752/p20@LWI40018275/abs1/satz1
@nicht-modelliert 20000752/p20@LWI40018275/abs1/satz2: Bis zum 11. Oktober 2027 sind Ausgangswert und geschätzter Verbrauch an den tatsächlichen Verbrauch anzugleichen: Pflicht ohne Zahl im Modell.
Die Funktion prüft nur das Ende des Zeitraums; ob die Fassung schon gilt (`gilt`), ist Voraussetzung. -/
def indikativDatenZulaessig (d : Datum) : Bool :=
  Datum.le d ⟨2027, 10, 11⟩

/-- Gebäude im Sinn von § 6 Abs 2: nur konditionierte Gebäude im Eigentum öffentlicher Einrichtungen werden eingegeben. Gesamtnutzfläche in ganzen m² (Bruchteile nicht eingegeben, Annahme) und die Tatsache, ob das Gebäude am 1. Jänner 2024
bereits Niedrigstenergiegebäude war. Beide Angaben sind Pflichtfelder, ohne Voreinstellung. -/
structure Gebaeude where
  gesamtnutzflaecheM2 : Nat
  niedrigstenergie2024 : Bool

/-- § 6 Abs 2: das Gebäude geht in den Ausgangswert ein, wenn die Gesamtnutzfläche „mehr als 250 m 2 beträgt“ und es am 1. Jänner 2024
„keine Niedrigstenergiegebäude“ war.
@key 20000752/p6@LWI40018261/abs2 -/
def imAusgangswert (g : Gebaeude) : Bool :=
  decide (250 < g.gesamtnutzflaecheM2) && !g.niedrigstenergie2024

/-- Ausgangswert der Renovierungsquote: Summe der Gesamtnutzflächen aller Gebäude, die nach § 6 Abs 2 eingehen.
@key 20000752/p6@LWI40018261/abs2 -/
def ausgangswertM2 : List Gebaeude → Nat
  | [] => 0
  | g :: gs => (if imAusgangswert g then g.gesamtnutzflaecheM2 else 0) + ausgangswertM2 gs

/-- § 6 Abs 1: mindestens 3 % des Ausgangswerts sind im Jahr zu renovieren, und zwar so, dass die Gebäude zu Niedrigstenergie- oder Nullemissionsgebäuden umgebaut werden. `renoviertM2` ist die insgesamt anrechenbare Fläche (Kreuzmultiplikation, ohne Rundung): neben den Umbauten auch anrechenbare Renovierungen
nach Abs 5 Z 1 und 2, Übererfüllungen nach Abs 6 und § 20 Abs 2 sowie Ersatzbauten nach Abs 7; diese Anrechnung rechnet das Modell nicht.
Gilt nicht, wenn stattdessen der alternative Ansatz nach § 7 gewählt ist.
@key 20000752/p6@LWI40018261/abs1 @nicht-modelliert 20000752/p6@LWI40018261/abs3: Auswahl der Gebäude, Kosteneffizienz als Kann-Regel.
@nicht-modelliert 20000752/p6@LWI40018261/abs7: Ersatzbau auf die Quote, Kriterien zum Stand der Technik: Wertung ohne Zahl.
@nicht-modelliert 20000752/p6@LWI40018261/abs8: Verhandlungspflicht bei fremden Gebäuden: keine Zahl im Modell.
@nicht-modelliert 20000752/p6@LWI40018261/abs9: Verweis auf die baurechtlichen Bestimmungen, keine eigene Regel.
-/
def renovierungsquoteErfuellt (ausgangswert renoviertM2 : Nat) : Bool :=
  decide (3 * ausgangswert ≤ 100 * renoviertM2)

/-- Kategorien des § 6 Abs 5. `regulaer` ist jedes Gebäude außerhalb der drei Z. -/
inductive Kategorie where
  | regulaer
  | geschuetzt
  | gottesdienst
  | technischNichtDurchfuehrbar
  deriving DecidableEq, Repr

/-- § 6 Abs 5 Z 3 und Schlussteil: Renovierungen an den Gebäuden nach Z 1 und 2 sind anrechenbar; an den Gebäuden nach Z 3 sind sie nicht anrechenbar.
@key 20000752/p6@LWI40018261/abs5 -/
def anrechenbar : Kategorie → Bool
  | .regulaer => true
  | .geschuetzt => true
  | .gottesdienst => true
  | .technischNichtDurchfuehrbar => false

/-- § 6 Abs 4: Ausnahme für Gebäude, die sozialen Wohnzwecken dienen, wenn Renovierungen nicht kostenneutral durchführbar sind oder wenn
anzunehmen ist, dass eine Mietzinserhöhung die Einsparung übersteigt. Ohne sozialen Wohnzweck gibt es diese Ausnahme nicht (`nein`).
@key 20000752/p6@LWI40018261/abs4 -/
def sozialAusnahme (sozialerWohnzweck : Bool) (nichtKostenneutral mietzinsUebersteigt : Wertung.Wertung) : Wertung.Wertung :=
  if sozialerWohnzweck then Wertung.Wertung.oder nichtKostenneutral mietzinsUebersteigt else .nein

/-- § 6 Abs 6 und § 20 Abs 2 (Geltung der Fassung vorausgesetzt): Zahl der Jahre, über die eine Übererfüllung im Jahr `jahr` angerechnet werden kann. Bis 31. Dezember 2026
drei Jahre (§ 20 Abs 2), ab 1. Jänner 2027 zwei Jahre (§ 6 Abs 6).
@key 20000752/p20@LWI40018275/abs2 -/
def uebertragJahre (jahr : Nat) : Nat :=
  if jahr ≤ 2026 then 3 else 2

/-- Gilt die Übererfüllung aus dem Jahr `uebererfuelltIm` im Jahr `t`? Nur in den folgenden Jahren, nicht im selben Jahr.
@key 20000752/p6@LWI40018261/abs6 -/
def uebertragGilt (uebererfuelltIm t : Nat) : Bool :=
  decide (uebererfuelltIm < t ∧ t ≤ uebererfuelltIm + uebertragJahre uebererfuelltIm)

/-- § 7 Abs 1: der alternative Ansatz kann „bis 31. Dezember 2030“ gewählt werden. Ein Wahltag danach ist ausgeschlossen; dass die Fassung schon gilt, ist vorausgesetzt.
@key 20000752/p7@LWI40018262/abs1 @nicht-modelliert 20000752/p7@LWI40018262/abs2: Renovierungspässe für mindestens 3 % der Fläche, Standardwerte, Abschluss bis 2040: nur der Wahlzeitraum wird gerechnet.
-/
def alternativWahlbar (d : Datum) : Bool :=
  Datum.le d ⟨2030, 12, 31⟩

/-- § 10 Abs 1 Satz 2: Bei Renovierung eines Nichtwohngebäudes mit „mehr als 750 m 2“ (Fläche in ganzen m²) ist zu prüfen, ob Energieleistungsverträge zweckmäßig
sind. Die Prüfung ist Pflicht; das Ergebnis ist nicht vorgegeben.
@key 20000752/p10@LWI40018265/abs1/satz2
@nicht-modelliert 20000752/p10@LWI40018265/abs1/satz1: Nutzung von Energieleistungsverträgen, soweit technisch und kosteneffizient durchführbar: eine Wertung, nicht gerechnet.
@nicht-modelliert 20000752/p10@LWI40018265/abs2: Energieleistungsverträge mit erweiterten Dienstleistungen: keine Rechtsfolge im Modell.
-/
def pruefpflichtNach10 (nichtWohngebaeude renoviert : Bool) (gesamtnutzflaecheM2 : Nat) : Bool :=
  nichtWohngebaeude && renoviert && decide (750 < gesamtnutzflaecheM2)

/-- Träger nach § 19 Abs 1: `uebrige` ist eine ‚öffentliche Einrichtung, die nicht Teil einer Gebietskörperschaft ist‘; Land und Gemeinde
selbst sind `gebietskoerperschaft`. -/
inductive Traeger where
  | gebietskoerperschaft
  | uebrige
  deriving DecidableEq, Repr

/-- Verstöße. `renovierung` und `einsparung` nennt § 19 Abs 1 nicht. -/
inductive Verstoss where
  | auskunft
  | unrichtigeAngaben
  | unterlassteUebermittlung
  | renovierung
  | einsparung
  deriving DecidableEq, Repr

/-- Ergebnis nach § 19: eine Geldstrafe bis zu einem Betrag in Cent (10.000 Euro sind 1000000 Cent), oder `keineUebertretung`: nach diesem
Gesetz ist das Verhalten keine Verwaltungsübertretung. Das ist nicht „erlaubt“.  -/
inductive Strafe where
  | hoechstens (betragCent : Nat)
  | keineUebertretung
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Geldstrafe bis zu 10.000 Euro für die verantwortliche Person einer öffentlichen Einrichtung, die nicht Teil einer
Gebietskörperschaft ist, bei Verletzung der Auskunftspflicht (§ 18), unrichtigen Angaben oder unterlassener Übermittlung nach § 8 Abs 2 (Z 2).
@key 20000752/p19@LWI40018274/abs1 @nicht-modelliert 20000752/p19@LWI40018274/abs2: Hinweis und Auftrag der Behörde (Ermessen): keine Geldstrafe, nicht modelliert.
-/
def strafe : Traeger → Verstoss → Strafe
  | .uebrige, .auskunft => .hoechstens 1000000
  | .uebrige, .unrichtigeAngaben => .hoechstens 1000000
  | .uebrige, .unterlassteUebermittlung => .hoechstens 1000000
  | _, _ => .keineUebertretung

/-! ## Beispiele und Sätze -/

example : gilt ⟨2026, 7, 16⟩ = .nein := by decide
example : gilt ⟨2026, 7, 17⟩ = .ja := by decide

example : bewertungspflicht false 10000000000 = false := by decide
example : bewertungspflicht false 10000000001 = true := by decide
example : bewertungspflicht true 10000000001 = false := by decide
example : bewertungspflicht true 17500000001 = true := by decide
example : bewertungspflicht true 17500000000 = false := by decide
example : bewertungspflicht false 17500000001 = true := by decide

example : einsparzielErreicht .kumulativ 1000 981 1 = true := by decide
example : einsparzielErreicht .kumulativ 1000 981 2 = false := by decide
example : einsparzielErreicht .jeJahr 1000 981 2 = true := by decide
example : einsparzielErreicht .jeJahr 1000 982 2 = false := by decide

example : indikativDatenZulaessig ⟨2027, 10, 11⟩ = true := by decide
example : indikativDatenZulaessig ⟨2027, 10, 12⟩ = false := by decide

example : imAusgangswert ⟨251, false⟩ = true := by decide
example : imAusgangswert ⟨250, false⟩ = false := by decide
example : imAusgangswert ⟨1000, true⟩ = false := by decide
example : ausgangswertM2 [⟨251, false⟩, ⟨250, false⟩, ⟨1000, true⟩] = 251 := by decide
example : ausgangswertM2 [⟨300, false⟩, ⟨400, false⟩] = 700 := by decide

example : renovierungsquoteErfuellt 1000 30 = true := by decide
example : renovierungsquoteErfuellt 1000 29 = false := by decide
example : renovierungsquoteErfuellt 101 3 = false := by decide

example : anrechenbar .technischNichtDurchfuehrbar = false := by decide
example : anrechenbar .geschuetzt = true := by decide
example : anrechenbar .regulaer = true := by decide
example : anrechenbar .gottesdienst = true := by decide

example : sozialAusnahme false .ja .ja = .nein := by decide
example : sozialAusnahme true .ja .nein = .ja := by decide

example : uebertragJahre 2026 = 3 := by decide
example : uebertragJahre 2027 = 2 := by decide
example : uebertragGilt 2026 2029 = true := by decide
example : uebertragGilt 2026 2030 = false := by decide
example : uebertragGilt 2027 2029 = true := by decide
example : uebertragGilt 2027 2030 = false := by decide
example : uebertragGilt 2026 2026 = false := by decide

example : alternativWahlbar ⟨2030, 12, 31⟩ = true := by decide
example : alternativWahlbar ⟨2031, 1, 1⟩ = false := by decide

example : pruefpflichtNach10 true true 750 = false := by decide
example : pruefpflichtNach10 true true 751 = true := by decide
example : pruefpflichtNach10 false true 800 = false := by decide

example : strafe .uebrige .auskunft = .hoechstens 1000000 := rfl
example : strafe .gebietskoerperschaft .auskunft = .keineUebertretung := rfl
example : strafe .uebrige .renovierung = .keineUebertretung := rfl
example : strafe .uebrige .unrichtigeAngaben = .hoechstens 1000000 := rfl
example : strafe .uebrige .unterlassteUebermittlung = .hoechstens 1000000 := rfl

/-- Ausgewiesen (entfaltet `strafe`): Renovierungsquote (§ 6 Abs 1) und Einsparung (§ 5 Abs 1) sind in diesem Gesetz nicht strafbewehrt: `strafe` gibt für sie nie eine
Geldstrafe. Der Satz gilt für dieses Gesetz, nicht für Strafen aus anderen Rechtsquellen. -/
theorem wien_renovierung_einsparung_ohne_strafe (t : Traeger) (v : Verstoss)
    (hv : v = .renovierung ∨ v = .einsparung) : strafe t v = .keineUebertretung := by
  rcases hv with rfl | rfl <;> cases t <;> rfl

example (t : Traeger) : strafe t .renovierung = .keineUebertretung :=
  wien_renovierung_einsparung_ohne_strafe t _ (Or.inl rfl)

/-- Ausgewiesen (entfaltet `uebertragJahre`): Ab 1. Jänner 2027 gilt die Übererfüllung zwei Jahre (§ 6 Abs 6), für alle Jahre ab 2027. -/
theorem wien_uebertrag_ab_2027 (j : Nat) (h : 2027 ≤ j) : uebertragJahre j = 2 := by
  have hn : ¬ (j ≤ 2026) := by omega
  simp [uebertragJahre, hn]

example : uebertragJahre 2027 = 2 := wien_uebertrag_ab_2027 _ (by decide)

/-- Eine höhere Renovierung erfüllt die Quote weiterhin (Monotonie von § 6 Abs 1). -/
theorem wien_quote_monoton (a r s : Nat) (hrs : r ≤ s)
    (h : renovierungsquoteErfuellt a r = true) : renovierungsquoteErfuellt a s = true := by
  simp only [renovierungsquoteErfuellt, decide_eq_true_eq] at h ⊢
  omega

example : renovierungsquoteErfuellt 1000 40 = true :=
  wien_quote_monoton 1000 30 40 (by decide) (by decide)

/-- Die kumulative Lesart ist ab dem ersten Jahr seit 2021 nicht milder als die Lesart je Jahr (Beweis über die Schranke 981). -/
theorem wien_kumulativ_impliziert_je_jahr (basis verbrauch : Nat) (j : Int) (hj : 1 ≤ j)
    (h : einsparzielErreicht .kumulativ basis verbrauch j = true) :
    einsparzielErreicht .jeJahr basis verbrauch j = true := by
  unfold einsparzielErreicht at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  have hb : (0 : Int) ≤ (basis : Int) := by omega
  have hk : (1000 - 19 * j) ≤ 981 := by omega
  have hmul : (basis : Int) * (1000 - 19 * j) ≤ (basis : Int) * 981 :=
    Int.mul_le_mul_of_nonneg_left hk hb
  exact Int.le_trans h hmul

example : einsparzielErreicht .jeJahr 10000 9620 2 = true :=
  wien_kumulativ_impliziert_je_jahr 10000 9620 2 (by decide) (by decide)

end AustrianLawLean.WrEEffG
