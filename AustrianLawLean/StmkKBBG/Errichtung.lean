import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: Räume, Bewilligung, Erlöschen, private Erhalter
(§§ 42, 43, 44, 59, 60, 62)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, abgerufen am 28. 12. 2026, CC BY 4.0. Dokumentnummern: § 42 LST40036589,
§ 43 LST40036590, § 44 LST40025121, § 59 LST40025136, § 60 LST40025137, § 62 LST40033190.

§ 42 Abs 1: je Gruppe einer Kinderkrippe „ein Gruppen- und ein Ruheraum mit insgesamt mindestens 70 Quadratmeter
Bodenfläche“, eines Kindergartens „ein Gruppenraum mit mindestens 60 Quadratmeter Bodenfläche“, eines Hortes ein Gruppenraum
mit 50 und ein Lernraum mit 45 Quadratmetern, eines Kinderhauses 60, 25 und 30 (Ruheraum), einer Alterserweiterten Gruppe 60,
der Heilpädagogischen Kindergärten und Horte 50; „für je vier Gruppen ein Bewegungsraum mit 60 Quadratmeter Bodenfläche“
(außer bei Kinderkrippen). Abs 2 lit. a: „für je drei Gruppen ein Kleingruppenraum“. Abs 3 Z 4: Freispielfläche „nach Maßgabe
der örtlichen Gegebenheiten 20 Quadratmeter je Kind, ab der vierten Gruppe zehn Quadratmeter je Kind, groß sein, wobei eine
Unterschreitung bis zu 25 Prozent zulässig ist“. Abs 6: „In begründeten Fällen ist ein Abgehen von den vorgegebenen Flächen
möglich“.

§ 43 Abs 6: Die Bewilligung kann „befristet bis zu maximal fünf Jahre erteilt werden. In begründeten Ausnahmefällen kann die
Bewilligung um bis zu maximal weitere fünf Jahre verlängert werden. Insgesamt darf die Gesamtdauer der Befristungen zehn Jahre
nicht übersteigen.“ Abs 8: Die Inbetriebnahme ist „vor Betriebsbeginn anzuzeigen.“ Abs 9: Bei unvorhersehbarer
Unbenützbarkeit Weiterführung in Ersatzräumen „längstens jedoch für vier Wochen“, sie „muss der Landesregierung gemeldet
werden.“

§ 44 Abs 2: Das Betriebsrecht erlischt „nach Ablauf von zwei Jahren, in denen trotz erteilter Errichtungsbewilligung der Betrieb
nicht aufgenommen wurde oder in denen eine Kinderbildungs- und -betreuungseinrichtung stillgelegt wurde“, mit der Überlassung
des Vermögens in der Absicht, die Erhaltung aufzugeben, und „mit dem Tode der Erhalterin/des Erhalters“, bei juristischen
Personen mit deren Auflösung.

§ 59 Abs 1: Private Einrichtungen kann errichten „jedermann, der voll handlungsfähig ist und durch die Beibringung einer
Strafregisterbescheinigung, die nicht älter als drei Monate sein darf, seine Verlässlichkeit nachweist“, sowie Körperschaften
öffentlichen Rechtes „mit Ausnahme von Bund, Land, Gemeindeverbänden und Gemeinden“, Kirchen und sonstige juristische Personen,
deren Organe die Voraussetzung erbringen. § 60: Verlassenschaft oder Erben können „die Kinderbildungs- und
-betreuungseinrichtung bis zum Ende des Betriebsjahres weiterführen“; die Weiterführung ist anzuzeigen.

§ 62 Abs 2: Modellversuche höchstens fünf Betriebsjahre, eine einmalige Verlängerung um weitere fünf ist zulässig.

## Geltungsbeginn

§ 42 Abs 1 lit. b bis g, § 42 Abs 3 und § 43 Abs 6 gelten in der modellierten Fassung seit dem 14. September 2026
(§ 69a Abs 11), § 42 Abs 2 lit. a seit dem 11. September 2023 (Abs 4), § 42 Abs 1 lit. a, § 43 Abs 9 und §§ 44, 59 und 60
seit dem 14. September 2020 (§ 69 Abs 1), § 62 Abs 2 nach dem Dokument, das seit dem
1. September 2024 gilt (§ 69a Abs 8 ändert nur § 62 Abs 1; ob Abs 2 vorher gleich lautete, ist nicht verglichen). Für frühere
Stichtage antworten die Funktionen `none`; die früheren Fassungen sind nicht verglichen. § 68c Abs 3: Am 14. September 2026
anhängige Errichtungsverfahren werden nach den alten Bestimmungen beendet, Bewilligungen für 2026/27 bleiben aufrecht; die
Funktionen zu § 42 Abs 1 lit. b bis g, Abs 3 und § 43 Abs 6 gelten dafür nicht. § 68c Abs 1: Bewilligungen für
‚Saisonbetriebe‘ verlieren mit dem 14. September 2026 ihre Gültigkeit; `erloschen` kennt diesen Grund nicht und ist auf solche
Bewilligungen nicht anzuwenden.

## Lesarten

* **„Für je vier Gruppen“, „für je drei Gruppen“.** Ob eine angefangene Vierer- oder Dreiergruppe zählt, sagt der Text nicht. Bis
  zur abgerundeten Zahl ist es zu wenig, ab der aufgerundeten genug, dazwischen `offen`.
* **„Ab der vierten Gruppe“.** Ob die zehn Quadratmeter nur für die Kinder ab der vierten Gruppe gelten oder bei vier und mehr
  Gruppen für alle, sagt der Text nicht; zwischen den beiden Rechnungen `offen`.
* **Tod des Erhalters.** § 44 Abs 2 lit. c lässt das Recht mit dem Tod erlöschen, § 60 erlaubt Verlassenschaft und Erben die
  Weiterführung bis zum Ende des Betriebsjahres. Das Modell behandelt § 60 als Ausnahme von § 44 Abs 2 lit. c. Für Tageseltern ist
  § 60 nicht anzuwenden (§ 2 Abs 2).

## Rechtsprechung

Abgefragt am 28. 12. 2026: Norm ‚StKBBG‘ (LVwG Steiermark: nur 41.25-5860/2022 zu § 37; VwGH 0) und Entscheidungstexte (0). Keine
Entscheidung zu §§ 42 bis 44, 59, 60, 62.

## Befunde

* Fünf Jahre Befristung und fünf Jahre Verlängerung: über zehn Jahre hinaus ist keine Befristung zulässig.
* Eine Freispielfläche kann bis zu einem Viertel kleiner sein, ohne dass eine Abweichung bewilligt werden muss.

## Nicht modelliert

* § 42 Abs 1 lit. a bis g im Übrigen (Sanitäranlagen, Wickeltisch), Abs 2 (Garderobe, Küche, Büro, Abstellräume), Abs 3 Z 1
  bis 3 und 5 und Abs 5; § 41 (Lage, Keller, Multifunktion).
* § 43 Abs 1 bis 5, 7, 10 und 11 (Bewilligungspflicht, Unterlagen, Verhandlung, Abweichungen, Anzeige baulicher Maßnahmen).
* § 44 Abs 1 (Untersagung), §§ 45 bis 49 (Auflassung, Stilllegung, Meldungen, Aufsicht, Mängelbehebung), §§ 63 bis 65
  (Widmung, Abgabenfreiheit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42 bis 44, 59, 60 und 62 StKBBG 2019 (Steiermark): Mindestflächen je Gruppenart, Bewegungs- und Kleingruppenräume, Freispielfläche, Befristung 5 plus 5 Jahre, Ersatzräume vier Wochen, Erlöschen nach zwei Jahren | `stmk_flaechen`, `stmk_befristung`, `stmk_erloeschen`

namespace AustrianLawLean.StmkKBBG.Errichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Gruppenarten nach § 42 Abs 1. -/
inductive Art where
  | krippe
  | kindergarten
  | hort
  | kinderhaus
  | alterserweitert
  | heilpaedKindergarten
  | heilpaedHort
  deriving DecidableEq, Repr

/-- § 42 Abs 1: Mindestfläche (Quadratmeter) des Gruppenraums; bei der Kinderkrippe Gruppen- und Ruheraum zusammen. -/
def gruppenraumM2 : Art → Nat
  | .krippe => 70
  | .kindergarten | .kinderhaus | .alterserweitert => 60
  | .hort | .heilpaedKindergarten | .heilpaedHort => 50

/-- § 42 Abs 1: Mindestfläche des Lernraums (`none`: keiner vorgeschrieben). -/
def lernraumM2 : Art → Option Nat
  | .hort => some 45
  | .kinderhaus => some 25
  | _ => none

/-- § 42 Abs 1 lit. d: Mindestfläche des Ruheraums des Kinderhauses. -/
def ruheraumM2 : Art → Option Nat
  | .kinderhaus => some 30
  | _ => none

/-- § 42 Abs 1: Halten die Räume einer Gruppe die Mindestflächen ein? `gruppenraum`, `lernraum` und `ruheraum` in Quadratmetern.
Zu kleine Räume sind nur mit einem Abgehen nach Abs 6 zulässig, deshalb ist die Antwort „eingehalten“, nicht „zulässig“.
`none` vor dem 14. September 2026, bei der Kinderkrippe (lit. a, seither nicht geändert) vor dem 14. September 2020.
@key 20001503/p42/abs1 -/
def raeumeEingehalten (stichtag : Datum) (a : Art) (gruppenraum lernraum ruheraum : Nat) : Option Bool :=
  if Datum.lt stichtag (if a = .krippe then ⟨2020, 9, 14⟩ else ⟨2026, 9, 14⟩) then none
  else if a = .krippe then
    some (decide (0 < gruppenraum) && decide (0 < ruheraum) && decide (gruppenraumM2 a ≤ gruppenraum + ruheraum))
  else some (decide (gruppenraumM2 a ≤ gruppenraum) && decide ((lernraumM2 a).getD 0 ≤ lernraum) &&
    decide ((ruheraumM2 a).getD 0 ≤ ruheraum))

/-- § 42 Abs 1 und 2: Reicht die Zahl `vorhanden` von Räumen, von denen je `je` Gruppen einer verlangt ist? Zwischen ab- und
aufgerundeter Zahl `offen`. -/
def raumzahl (je gruppen vorhanden : Nat) : Wertung :=
  if (gruppen + (je - 1)) / je ≤ vorhanden then .ja
  else if vorhanden < gruppen / je then .nein
  else .offen

/-- § 42 Abs 1: Reichen die Bewegungsräume (je vier Gruppen einer mit mindestens 60 Quadratmetern, nicht bei
Kinderkrippen)? `none` vor dem 14. September 2026.
@key 20001503/p42/abs1 -/
def bewegungsraeume (stichtag : Datum) (a : Art) (gruppen vorhanden : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none
  else if a = .krippe then some .ja
  else some (raumzahl 4 gruppen vorhanden)

/-- § 42 Abs 2 lit. a: je drei Gruppen ein Kleingruppenraum (alle Gruppen am Standort zusammen), in Heilpädagogischen
Einrichtungen mindestens zwei Therapieräume. Ob die zwei an die Stelle der Zahl je drei Gruppen treten, sagt der Text nicht:
unter zwei „nein“, mit genug für jede Lesart „ja“, dazwischen `offen`. `vorhanden` zählt Kleingruppen- und Therapieräume.
`none` vor dem 11. September 2023.
@key 20001503/p42/abs2 -/
def kleingruppenraeume (stichtag : Datum) (heilpaedagogisch : Bool) (gruppen vorhanden : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 9, 11⟩ then none
  else if heilpaedagogisch then
    some (if vorhanden < 2 then .nein else if raumzahl 3 gruppen vorhanden = .ja then .ja else .offen)
  else some (raumzahl 3 gruppen vorhanden)

/-- Ergebnis der Prüfung der Freispielfläche. -/
inductive Freiflaeche where
  /-- Die vorgeschriebene Größe ist erreicht. -/
  | voll
  /-- Kleiner, aber innerhalb der zulässigen Unterschreitung von 25 Prozent. -/
  | imViertel
  /-- Zu klein; nur mit Abgehen nach Abs 6. -/
  | zuKlein
  /-- Die Lesarten zur vierten Gruppe gehen auseinander. -/
  | offen
  deriving DecidableEq, Repr

/-- Bewertung einer Fläche gegen einen Sollwert in Quadratmetern (25 Prozent Unterschreitung). -/
def gegenSoll (soll flaeche : Nat) : Freiflaeche :=
  if soll ≤ flaeche then .voll
  else if 3 * soll ≤ 4 * flaeche then .imViertel
  else .zuKlein

/-- § 42 Abs 3 Z 4: `ersteDrei` Kinder in den ersten drei Gruppen, `abVierter` in den weiteren. Die eine Lesart rechnet 20 und 10
Quadratmeter getrennt, die andere bei vier und mehr Gruppen 10 Quadratmeter je Kind. Gerechnet ist ohne Abweichung „nach Maßgabe der örtlichen Gegebenheiten“. Kinder ab der vierten Gruppe
bei weniger als vier Gruppen sind widersprüchlich (`none`); `none` vor dem 14. September 2026.
@key 20001503/p42/abs3 -/
def freispielflaeche (stichtag : Datum) (gruppen ersteDrei abVierter flaeche : Nat) : Option Freiflaeche :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ || (decide (gruppen < 4) && decide (0 < abVierter)) then none
  else
    let getrennt := 20 * ersteDrei + 10 * abVierter
    let alle := if 4 ≤ gruppen then 10 * (ersteDrei + abVierter) else getrennt
    if gegenSoll getrennt flaeche = gegenSoll alle flaeche then some (gegenSoll getrennt flaeche) else some .offen

/-- § 43 Abs 6: Ist die Befristung mit Abs 6 vereinbar? `erst` und `verlaengerung` in Jahren; `zweck` ist die Überbrückung bis zu einer
Einrichtung mit vollständigem Raumprogramm oder ein akuter, begründeter vorübergehender Betreuungsbedarf; die Verlängerung nur
in begründeten Ausnahmefällen. „Ja“ heißt nur, dass Abs 6 nicht entgegensteht, „nein“, dass er entgegensteht; Teile eines Jahres sind nicht abgebildet. `none` vor dem 14. September 2026.
@key 20001503/p43/abs6 -/
def befristung (stichtag : Datum) (erst verlaengerung : Nat) (zweck ausnahme : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none
  else if decide (5 < erst) || decide (5 < verlaengerung) || decide (10 < erst + verlaengerung) then some .nein
  else if verlaengerung = 0 then some zweck
  else some (Wertung.und zweck ausnahme)

/-- § 43 Abs 9: Weiterführung in Ersatzräumen am `tag` (Kalendertag, 1 = erster Tag in den Ersatzräumen) bei Unbenützbarkeit: nur unvorhersehbar,
geeignete, sichere Ersatzräume, bis zum Abschluss der Sanierung, höchstens vier Wochen (28 Tage). Die Meldung „muss“
erfolgen, eine Folge ihres Fehlens nennt der Text nicht (`offen`). `none` vor dem 14. September 2020 (Abs 9 seither nicht
geändert).
@key 20001503/p43/abs9 -/
def ersatzraum (stichtag : Datum) (unvorhersehbar geeignetUndSicher gemeldet sanierungAbgeschlossen : Bool) (tag : Nat) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none
  else if !(unvorhersehbar && geeignetUndSicher && !sanierungAbgeschlossen && decide (tag ≤ 28)) then some .nein
  else some (if gemeldet then .ja else .offen)

/-- Gründe des Erlöschens nach § 44 Abs 2. -/
inductive Erloeschen where
  /-- Seit diesem Tag trotz Bewilligung nicht aufgenommen oder stillgelegt (lit. a). -/
  | ruhtSeit (beginn : Datum)
  /-- Vermögen überlassen in der Absicht, die Erhaltung aufzugeben (lit. b). -/
  | ueberlassung
  /-- Tod der Erhalterin oder des Erhalters (lit. c). Führen Verlassenschaft oder Erben nach § 60 weiter, steht hier das Ende
  des Betriebsjahres. -/
  | tod (weiterfuehrungBis : Option Datum)
  /-- Auflösung der juristischen Person (lit. c). -/
  | aufloesung
  deriving DecidableEq, Repr

/-- § 44 Abs 2: Ist das Betriebsrecht am Stichtag erloschen? Die Zweijahresfrist ist ein bloßer Zeitablauf; erloschen ist das
Recht erst nach dem Jahrestag (Lesart: die Frist läuft bis zum Ende des Jahrestags, § 902 Abs 2 ABGB; die Gegenlesart lässt
das Recht schon am Jahrestag erlöschen). `none` vor dem 14. September 2020.
@key 20001503/p44/abs2 -/
def erloschen (stichtag : Datum) : Erloeschen → Option Bool
  | g => if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else
    some (match g with
      | .ruhtSeit b => Datum.lt (Datum.plusJahre b 2) stichtag
      | .tod (some ende) => Datum.lt ende stichtag
      | _ => true)

/-- § 60: Dürfen Verlassenschaft oder Erben am Stichtag weiterführen? Bis zum Ende des Betriebsjahres, in dem die Erhalterin
oder der Erhalter gestorben ist. Für Tageseltern gilt § 60 nicht (§ 2 Abs 2). `none` vor dem 14. September 2020. Die Anzeige ist Pflicht ohne genannte Folge.
@key 20001503/p60 -/
def erbenWeiterfuehrung (stichtag betriebsjahrEnde : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else some (Datum.le stichtag betriebsjahrEnde)

/-- Wer eine private Einrichtung errichten will (§ 59 Abs 1). -/
inductive Erhalter where
  /-- Natürliche Person: volle Handlungsfähigkeit und Ausstellungstag der Strafregisterbescheinigung. -/
  | person (handlungsfaehig verlaesslich : Bool) (strafregister : Datum)
  /-- Gebietskörperschaft oder Gemeindeverband. -/
  | gebietskoerperschaft
  /-- Andere juristische Person: die Voraussetzung ihrer vertretungsbefugten Organe. Lesart: Der Nachsatz zu den Organen in
  lit. b gilt für alle dort genannten Träger. -/
  | juristisch (organeHandlungsfaehig organeVerlaesslich : Bool) (strafregister : Datum)
  deriving DecidableEq, Repr

/-- § 59 Abs 1: Erfüllt die Person die persönlichen Voraussetzungen am Stichtag? Verlässlichkeit ist durch eine
Strafregisterbescheinigung nachgewiesen (`verlaesslich`), die nicht älter als drei Monate sein darf; Gebietskörperschaften sind nach § 59 ausgenommen (sie sind öffentliche Erhalter). `none` vor dem 14. September 2020.
@key 20001503/p59/abs1 -/
def privatBerechtigt (stichtag : Datum) : Erhalter → Option Bool
  | e => if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else
    some (match e with
      | .person h v s | .juristisch h v s => h && v && Datum.le stichtag (Datum.plusMonate s 3)
      | .gebietskoerperschaft => false)

/-- § 62 Abs 2: Sind die Zeiträume `erst` und `verlaengerung` (Betriebsjahre) mit Abs 2 vereinbar? Die Verlängerung ist
nur ausnahmsweise zulässig (`ausnahme`); die Voraussetzungen des Abs 1 sind nicht geprüft. `none` vor dem 1. September 2024.
@key 20001503/p62/abs2 -/
def modellversuch (stichtag : Datum) (erst verlaengerung : Nat) (ausnahme : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 9, 1⟩ then none
  else if decide (5 < erst) || decide (5 < verlaengerung) then some .nein
  else if verlaengerung = 0 then some .ja
  else some ausnahme

/-! ## Beispiele -/

/-- Ein Stichtag nach Inkrafttreten.
@nicht-modelliert 20001503/p42/abs5: Verordnungsermächtigung.
@nicht-modelliert 20001503/p42/abs6: Abgehen von den Flächen in begründeten Fällen: Ermessen ohne Maß; `raeumeEingehalten` sagt nur „eingehalten“.
@nicht-modelliert 20001503/p43/abs1: Bewilligungspflicht ohne Rechenregel.
@nicht-modelliert 20001503/p43/abs2: Antrag und Beilagen.
@nicht-modelliert 20001503/p43/abs3: Bewilligung bei Übereinstimmung der Pläne mit §§ 41 und 42 im Ganzen; modelliert sind nur die Flächen.
@nicht-modelliert 20001503/p43/abs4: Verhandlung, Bedingungen und Auflagen.
@nicht-modelliert 20001503/p43/abs5: Abweichungen aus wichtigen Gründen: Ermessen.
@nicht-modelliert 20001503/p43/abs7: Sollvorschrift zur Reihenfolge mit der Baubewilligung.
@nicht-modelliert 20001503/p43/abs8: Anzeige der Inbetriebnahme vor Betriebsbeginn, ohne Frist in Tagen.
@nicht-modelliert 20001503/p43/abs10: Anzeige baulicher Maßnahmen.
@nicht-modelliert 20001503/p43/abs11: Allgemeine Pflicht zur Einhaltung.
@nicht-modelliert 20001503/p44/abs1: Untersagung mit Bescheid wegen fehlender Bedingungen oder Gefährdung.
@nicht-modelliert 20001503/p59/abs2: Anzeige von Veränderungen.
@nicht-modelliert 20001503/p62/abs1: Modellversuche, Verordnung und Zuständigkeit ohne Rechenregel. -/
def beispielStichtag : Datum := ⟨2027, 3, 1⟩

/-! ## Sätze -/

/-- Mindestflächen und Raumzahlen: je Grenze auf beiden Seiten; vier Gruppen brauchen einen Bewegungsraum, fünf nach der
Lesart einen oder zwei. -/
theorem stmk_flaechen :
    raeumeEingehalten beispielStichtag .krippe 45 0 25 = some true ∧
    raeumeEingehalten beispielStichtag .krippe 45 0 24 = some false ∧
    raeumeEingehalten beispielStichtag .krippe 70 0 0 = some false ∧
    raeumeEingehalten beispielStichtag .kindergarten 59 0 0 = some false ∧
    raeumeEingehalten beispielStichtag .hort 50 45 0 = some true ∧
    raeumeEingehalten beispielStichtag .hort 50 44 0 = some false ∧
    raeumeEingehalten beispielStichtag .kinderhaus 60 25 30 = some true ∧
    raeumeEingehalten beispielStichtag .kinderhaus 60 25 29 = some false ∧
    raeumeEingehalten ⟨2026, 9, 13⟩ .krippe 45 0 25 = some true ∧
    raeumeEingehalten ⟨2020, 9, 13⟩ .krippe 45 0 25 = none ∧
    bewegungsraeume beispielStichtag .kindergarten 4 1 = some .ja ∧
    bewegungsraeume beispielStichtag .kindergarten 4 0 = some .nein ∧
    bewegungsraeume beispielStichtag .kindergarten 5 1 = some .offen ∧
    bewegungsraeume beispielStichtag .kindergarten 5 2 = some .ja ∧
    bewegungsraeume beispielStichtag .kindergarten 1 0 = some .offen ∧
    bewegungsraeume beispielStichtag .krippe 8 0 = some .ja ∧
    kleingruppenraeume beispielStichtag false 3 1 = some .ja ∧
    kleingruppenraeume beispielStichtag false 3 0 = some .nein ∧
    kleingruppenraeume beispielStichtag false 4 1 = some .offen ∧
    kleingruppenraeume beispielStichtag true 1 1 = some .nein ∧
    kleingruppenraeume beispielStichtag true 1 2 = some .ja ∧
    kleingruppenraeume beispielStichtag true 9 2 = some .offen ∧
    raeumeEingehalten ⟨2026, 9, 13⟩ .kindergarten 60 0 0 = none ∧
    kleingruppenraeume ⟨2023, 9, 10⟩ false 3 1 = none := by
  decide

/-- Freispielfläche: 50 Kinder in zwei Gruppen brauchen 1000 Quadratmeter, 750 sind noch im Viertel, 749 nicht; ab vier Gruppen
gehen die Lesarten auseinander. -/
theorem stmk_freispielflaeche :
    freispielflaeche beispielStichtag 2 50 0 1000 = some .voll ∧
    freispielflaeche beispielStichtag 2 50 0 999 = some .imViertel ∧
    freispielflaeche beispielStichtag 2 50 0 750 = some .imViertel ∧
    freispielflaeche beispielStichtag 2 50 0 749 = some .zuKlein ∧
    freispielflaeche beispielStichtag 4 75 25 1750 = some .voll ∧
    freispielflaeche beispielStichtag 4 75 25 1749 = some .offen ∧
    freispielflaeche beispielStichtag 4 75 25 1000 = some .offen ∧
    freispielflaeche beispielStichtag 4 75 25 749 = some .zuKlein ∧
    freispielflaeche beispielStichtag 2 50 10 1000 = none ∧
    freispielflaeche ⟨2026, 9, 13⟩ 2 50 0 1000 = none := by
  decide

/-- Befristung bis fünf Jahre nur für den genannten Zweck, Verlängerung um bis zu fünf nur ausnahmsweise; Ersatzräume höchstens
28 Tage, geeignet, gemeldet und nur bis zum Ende der Sanierung; Modellversuche fünf plus ausnahmsweise fünf Jahre. -/
theorem stmk_befristung :
    befristung beispielStichtag 5 0 .ja .offen = some .ja ∧
    befristung beispielStichtag 5 0 .offen .ja = some .offen ∧
    befristung beispielStichtag 5 0 .nein .ja = some .nein ∧
    befristung beispielStichtag 6 0 .ja .ja = some .nein ∧
    befristung beispielStichtag 5 5 .ja .ja = some .ja ∧
    befristung beispielStichtag 5 5 .ja .offen = some .offen ∧
    befristung beispielStichtag 4 6 .ja .ja = some .nein ∧
    ersatzraum beispielStichtag true true true false 28 = some .ja ∧
    ersatzraum beispielStichtag true true true false 29 = some .nein ∧
    ersatzraum beispielStichtag false true true false 1 = some .nein ∧
    ersatzraum beispielStichtag true false true false 1 = some .nein ∧
    ersatzraum beispielStichtag true true false false 1 = some .offen ∧
    ersatzraum beispielStichtag true true true true 1 = some .nein ∧
    modellversuch beispielStichtag 5 0 .offen = some .ja ∧
    modellversuch beispielStichtag 5 5 .ja = some .ja ∧
    modellversuch beispielStichtag 5 5 .offen = some .offen ∧
    modellversuch beispielStichtag 6 0 .ja = some .nein ∧
    modellversuch beispielStichtag 5 6 .ja = some .nein ∧
    modellversuch ⟨2024, 8, 31⟩ 1 0 .ja = none := by
  decide

/-- Erlöschen nach zwei Jahren Ruhe (erst nach dem Jahrestag), durch Überlassung, Auflösung oder Tod; führen die Erben weiter,
erst nach dem Ende des Betriebsjahres; private Erhalter brauchen volle Handlungsfähigkeit, Verlässlichkeit und eine höchstens
drei Monate alte Bescheinigung. -/
theorem stmk_erloeschen :
    erloschen ⟨2027, 3, 1⟩ (.ruhtSeit ⟨2025, 3, 1⟩) = some false ∧
    erloschen ⟨2027, 3, 2⟩ (.ruhtSeit ⟨2025, 3, 1⟩) = some true ∧
    erloschen beispielStichtag .ueberlassung = some true ∧
    erloschen beispielStichtag .aufloesung = some true ∧
    erloschen beispielStichtag (.tod none) = some true ∧
    erloschen ⟨2027, 9, 12⟩ (.tod (some ⟨2027, 9, 12⟩)) = some false ∧
    erloschen ⟨2027, 9, 13⟩ (.tod (some ⟨2027, 9, 12⟩)) = some true ∧
    erloschen ⟨2020, 9, 13⟩ .ueberlassung = none ∧
    erbenWeiterfuehrung ⟨2027, 9, 12⟩ ⟨2027, 9, 12⟩ = some true ∧
    erbenWeiterfuehrung ⟨2027, 9, 13⟩ ⟨2027, 9, 12⟩ = some false ∧
    privatBerechtigt ⟨2027, 3, 1⟩ (.person true true ⟨2026, 12, 1⟩) = some true ∧
    privatBerechtigt ⟨2027, 3, 2⟩ (.person true true ⟨2026, 12, 1⟩) = some false ∧
    privatBerechtigt beispielStichtag (.person false true ⟨2027, 2, 1⟩) = some false ∧
    privatBerechtigt beispielStichtag (.person true false ⟨2027, 2, 1⟩) = some false ∧
    privatBerechtigt beispielStichtag (.juristisch true true ⟨2027, 2, 1⟩) = some true ∧
    privatBerechtigt beispielStichtag (.juristisch true false ⟨2027, 2, 1⟩) = some false ∧
    privatBerechtigt beispielStichtag .gebietskoerperschaft = some false := by
  decide

end AustrianLawLean.StmkKBBG.Errichtung
