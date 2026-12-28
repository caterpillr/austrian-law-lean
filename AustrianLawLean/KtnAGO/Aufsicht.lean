import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Allgemeine Gemeindeordnung: Aufsicht des Landes, Kundmachung, Prüfberichte

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Allgemeine Gemeindeordnung (K-AGO), Gesetzesnummer 10000276, Fassung vom 27. Dezember 2026, CC BY 4.0:

* **§ 15 Abs 3, 5 und 6** (`LKT40010145`): „Verordnungen der Gemeinde im eigenen Wirkungsbereich aus dem Bereich der
  Landesvollziehung, die einer aufsichtsbehördlichen Genehmigung bedürfen, sind erst nach der Erteilung dieser Genehmigung
  kundzumachen.“ Verordnungen treten, soweit nicht anderes bestimmt ist, „mit Ablauf des Tages der Freigabe zur Abfrage im
  Internet in Kraft“, bei Auflage zur Einsicht „mit Ablauf des Tages ihrer Auflage zur öffentlichen Einsicht“.
* **§ 93 Abs 3** (`LKT40017206`): Prüfungsberichte „spätestens auf die Tagesordnung der dem Beschluß des Ausschusses folgenden
  übernächsten Sitzung des Gemeinderates“.
* **§ 106 Abs 1** (`LKT40009161`): Die Gemeinde hat in den Aufsichtsverfahren Parteistellung und kann gegen Bescheide Beschwerde an das
  Landesverwaltungsgericht erheben.
* **§ 96 Abs 3** (`LKT12005057`): Aufsichtsmittel „unter möglichster Schonung der erworbenen Rechte Dritter“.
* **§ 98 Abs 1** (`LKT12005059`): Auf Verlangen der Landesregierung „binnen einer Woche“ einberufen; die Sitzung ist „innerhalb
  von drei Wochen anzuberaumen“.
* **§ 98a Abs 1** (`LKT40017163`): Feststellungsbescheid, wenn der Verstoß „gering ist“ und dies „notwendig scheint“.
* **§ 99 Abs 1 und 2** (`LKT40010183`): „Die Landesregierung hat gesetzwidrige Verordnungen nach Anhören des Organes, das sie
  erlassen hat, durch Verordnung aufzuheben“.
* **§ 100** (`LKT40009157`): Rechtskräftige Bescheide, Beschlüsse und Maßnahmen „können“ aufgehoben werden, wenn sie den
  Wirkungsbereich überschreiten oder Gesetze oder Verordnungen verletzen; „Nach Ablauf von drei Jahren“ nicht mehr wegen
  Unzuständigkeit oder unrichtiger Zusammensetzung. Die Frist beginnt „mit der Zustellung der schriftlichen Ausfertigung des
  Bescheides, im Fall bloß mündlicher Verkündung mit dieser.“ Nichtigerklärung: „Nach Ablauf von drei Jahren darf eine
  Nichtigerklärung nicht mehr erfolgen.“
* **§ 101 Abs 1, 3 und 4** (`LKT40009158`): Bei nicht erfüllter Aufgabe Auftrag mit Frist; danach Ersatzvornahme „in den Fällen
  unbedingter Notwendigkeit“.
* **§ 102 Abs 3** (`LKT40017207`): „innerhalb von drei Monaten der Landesregierung die auf Grund des Prüfungsergebnisses
  getroffenen Maßnahmen mitzuteilen.“
* **§ 103 Abs 1** (`LKT40015011`): vier Auflösungsgründe, „kann“.
* **§ 104a** (`LKT40017164`): Aufsichtsbeschwerde „schriftlich beim Amt der Landesregierung“, Antwort „spätestens aber sechs
  Monate nach dem Einlangen“; sieben Gründe, sie nicht weiter zu behandeln.

## Geltungsbeginn

§ 15 ab 1. Jänner 2017, § 99 ab 1. Februar 2015, § 100 und § 101 ab 1. Jänner 2014, § 103 ab 8. Oktober 2020, §§ 93 Abs 3,
98a, 102 und 104a ab 1. Jänner 2023, §§ 96 und 98 ab 6. Oktober 1998. Die Funktionen nehmen den Tag der Maßnahme und geben für
einen früheren Tag `none`. § 99 Abs 1 (Mitteilung kundgemachter Verordnungen) hat LGBl. Nr. 72/2026, kundgemacht am 19. November 2026, neu
gefasst; das RIS zeigt am 28. Dezember 2026 noch die alte Fassung. Keine Funktion hängt daran. `innerhalbDreiJahre`, `unbedingtNotwendig` und `unbedeutend` prüfen den Beginn nicht. Ältere Fassungen sind nicht gelesen. Die K-AGO gilt nicht für Klagenfurt und Villach (eigene
Stadtrechte); die Funktionen setzen eine Gemeinde nach der K-AGO voraus.

## Annahme zum Anwendungsbereich

Die Funktionen setzen eine Angelegenheit des eigenen Wirkungsbereichs aus dem Bereich der Landesvollziehung voraus (§ 96 Abs 1).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen (VwGH, VfGH, LVwG) unter `GdO Allg Krnt 1998` §§ 15, 93, 98a, 99, 100, 101,
103, 104 und 104a. Ohne Treffer: §§ 93, 98a, 99, 101, 103, 104 und 104a. Zu § 15 zwei Entscheidungen des LVwG, nicht zum hier
umgesetzten Abs 3, 5 und 6. Zu § 100 zwei Entscheidungen des LVwG (nur Anfang gelesen) und vier Rechtssätze des VwGH: zwei zu
2005/05/0161 (siehe unten und `…X05`: die Ermessensübung wägt die Nachteile für das öffentliche Interesse gegen die für die
Rechtssicherheit ab), 2009/09/0104 (Zuständigkeit der Aufsichtsbehörde) und 2000/01/0111 (Vereinsauflösung). §§ 96, 98 und 102:
nicht abgefragt.

* **VwGH 20. November 2007, 2005/05/0161** (`ECLI:AT:VWGH:2007:2005050161.X04`, ein Stammrechtssatz zur Tiroler Gemeindeordnung,
  hier auf § 100 K-AGO angewandt): Das Ermessen dürfe nicht so geübt werden, »daß wegen jeder auch noch so geringfügigen
  Rechtswidrigkeit in rechtskräftige Bescheide eingegriffen wird«. Deshalb gibt `bescheidAufhebbar` die Verhältnismäßigkeit als
  Wertung an.

## Lesarten

* **Zwei Fristen in § 98 Abs 1:** Ob die drei Wochen ab dem Verlangen oder ab der Einberufung zählen, sagt der Satz nicht; das
  Modell gibt zwischen den beiden Lesarten `offen`.
* **Drei Jahre (§ 100):** Der letzte Tag ist der Jahrestag, wie ihn die Fristregel rechnet; fällt er auf einen freien Tag, ist
  der Zeitraum bis zum nächsten Werktag `offen`.
* **§ 101 Abs 5 (Kärntner Bauordnung):** Bei Bescheiden nach der Bauordnung gelten Abs 1 bis 3 nicht; dort gibt die Funktion
  `none`.

* **Drei Monate (§ 102 Abs 3):** Der Satz nennt keinen Beginn. Das Modell zählt ab der Übermittlung nach Abs 2 an die Gemeinde
  (Lesart); ab der Vorlage an den Gemeinderat wäre die Frist später zu Ende.

## Befunde

* **Ersatzvornahme ohne Dringlichkeit nie (`ersatzvornahme_ohne_notwendigkeit`).** Ein abgelaufener Auftrag allein genügt nicht.
* **Die Aufsichtsbeschwerde hat sieben Sperren (`anonym_nie_ktn_ago`, `genehmigungssache_nie`).** Unter anderem anonym und Angelegenheiten,
  die einer Genehmigung bedürfen.

## Nicht modelliert

§ 96 Abs 1, 2 und 4, § 97 (Auskunftsrecht), § 98 Abs 2 (Tagesordnung), § 102 Abs 1, 2 und 4, § 103 Abs 1a bis 5 (Folgen der
Auflösung, Beirat, Sitzungsgeld), § 15 Abs 1, 2, 4, 7 bis 9 (Form der Kundmachung), § 106 (Rechtsschutz der Gemeinde: Parteistellung,
Beschwerde an das Landesverwaltungsgericht, Revision an den VwGH, Beschwerde an den VfGH). § 104 steht in `KtnAGO.Genehmigung`.
-/

-- Modultabelle: §§ 15, 93 Abs 3, 98, 98a, 99, 100, 101, 102 Abs 3, 103, 104a K-AGO | `bescheid_nach_drei_jahren_unzustaendig`, `ersatzvornahme_ohne_notwendigkeit`, `anonym_nie_ktn_ago`

namespace AustrianLawLean.KtnAGO.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 15: Inkrafttreten von Verordnungen; § 93 Abs 3: Prüfbericht -/

/-- § 15 Abs 5 und 6: Erster Tag der Geltung ohne ausdrückliche spätere Anordnung: der Tag nach der Freigabe im Internet oder
nach der Auflage. -/
def ersterGeltungstag (freigabeOderAuflage stichtag : Datum) : Option Datum :=
  seit ⟨2017, 1, 1⟩ stichtag (freigabeOderAuflage.plusTage 1)

example : ersterGeltungstag ⟨2027, 1, 29⟩ ⟨2027, 1, 29⟩ = some ⟨2027, 1, 30⟩ ∧
    ersterGeltungstag ⟨2027, 2, 28⟩ ⟨2027, 2, 28⟩ = some ⟨2027, 3, 1⟩ ∧
    ersterGeltungstag ⟨2016, 12, 31⟩ ⟨2016, 12, 31⟩ = none := by decide +kernel

/-- § 15 Abs 3: Darf eine Verordnung kundgemacht werden? Eine genehmigungspflichtige erst nach erteilter Genehmigung; der
Hinweis auf die Genehmigung gehört in die Verordnung. Fehlt bei einer genehmigungspflichtigen Verordnung eines davon, `nein`; sonst `offen`,
weil § 15 Abs 3 nur die Genehmigung regelt. -/
def kundmachungErlaubt (genehmigungspflichtig genehmigt hinweisEnthalten : Bool) (stichtag : Datum) : Option Wertung :=
  seit ⟨2017, 1, 1⟩ stichtag (if genehmigungspflichtig && !(genehmigt && hinweisEnthalten) then .nein else .offen)

example : kundmachungErlaubt true false true ⟨2027, 1, 4⟩ = some .nein ∧
    kundmachungErlaubt true true true ⟨2027, 1, 4⟩ = some .offen ∧
    kundmachungErlaubt true true false ⟨2027, 1, 4⟩ = some .nein ∧
    kundmachungErlaubt false false false ⟨2027, 1, 4⟩ = some .offen := by decide +kernel

/-- § 93 Abs 3: Steht der Prüfbericht rechtzeitig auf der Tagesordnung? `sitzung` ist die wievielte Sitzung des Gemeinderates
nach dem Beschluss des Kontrollausschusses (1 = nächste, 2 = übernächste). -/
def pruefberichtRechtzeitig (sitzung : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2023, 1, 1⟩ stichtag (decide (1 ≤ sitzung ∧ sitzung ≤ 2))

/-- Die dritte Sitzung ist zu spät. -/
theorem dritte_sitzung_zu_spaet : pruefberichtRechtzeitig 3 ⟨2027, 1, 4⟩ = some false := by decide +kernel

example : pruefberichtRechtzeitig 1 ⟨2027, 1, 4⟩ = some true ∧ pruefberichtRechtzeitig 2 ⟨2027, 1, 4⟩ = some true ∧
    pruefberichtRechtzeitig 0 ⟨2027, 1, 4⟩ = some false ∧ pruefberichtRechtzeitig 1 ⟨2022, 12, 31⟩ = none := by decide +kernel

/-! ## §§ 98 bis 99: Verlangen, Feststellungsbescheid, Verordnungen -/

/-- § 98 Abs 1: Ist der Bürgermeister rechtzeitig nachgekommen? Einberufung binnen einer Woche nach dem Verlangen. -/
def einberufungRechtzeitig (verlangen einberufung stichtag : Datum) : Option Wertung :=
  seit ⟨1998, 10, 6⟩ stichtag (binnenTagen verlangen einberufung 7)

/-- § 98 Abs 1: Liegt die Sitzung innerhalb der drei Wochen? Lesart A zählt ab dem Verlangen, Lesart B ab der Einberufung. -/
def sitzungRechtzeitig (verlangen einberufung sitzung stichtag : Datum) : Option Wertung :=
  seit ⟨1998, 10, 6⟩ stichtag
    (if binnenTagen verlangen sitzung 21 = .ja then .ja
     else if binnenTagen einberufung sitzung 21 = .nein then .nein else .offen)

example : einberufungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    sitzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ ⟨2027, 1, 4⟩ = some .offen ∧
    sitzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 2, 2⟩ ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

/-- § 98a Abs 1: Darf die Landesregierung den Verstoß bloß mit Bescheid feststellen? Nur wenn er gering ist und dies notwendig
scheint, um weitere Verstöße gleicher Art abzuhalten („kann“). -/
def feststellungsbescheid (verstoss gering abhaltenNotwendig : Wertung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2023, 1, 1⟩ stichtag (verstoss.und (gering.und abhaltenNotwendig))

example : feststellungsbescheid .ja .ja .ja ⟨2027, 1, 4⟩ = some .ja ∧ feststellungsbescheid .ja .nein .ja ⟨2027, 1, 4⟩ = some .nein ∧
    feststellungsbescheid .ja .offen .ja ⟨2027, 1, 4⟩ = some .offen ∧ feststellungsbescheid .ja .ja .ja ⟨2022, 12, 31⟩ = none := by
  decide +kernel

/-- § 99 Abs 2: Ist die Verordnung aufzuheben? Gesetzwidrig und das erlassende Organ angehört. Ohne Anhören `nein`
(noch nicht); „hat aufzuheben“ ist eine Pflicht. -/
def verordnungAufzuheben (gesetzwidrig : Wertung) (organAngehoert : Bool) (stichtag : Datum) : Option Wertung :=
  seit ⟨2015, 2, 1⟩ stichtag (gesetzwidrig.und (Wertung.ofBool organAngehoert))

example : verordnungAufzuheben .ja true ⟨2027, 1, 4⟩ = some .ja ∧ verordnungAufzuheben .ja false ⟨2027, 1, 4⟩ = some .nein ∧
    verordnungAufzuheben .nein true ⟨2027, 1, 4⟩ = some .nein ∧ verordnungAufzuheben .offen true ⟨2027, 1, 4⟩ = some .offen := by
  decide +kernel

/-! ## § 100: Aufhebung und Nichtigerklärung -/

/-- Worauf die Aufhebung eines Bescheides gestützt ist. -/
inductive Aufhebungsgrund where
  /-- Erlassung durch eine unzuständige Behörde oder eine nicht richtig zusammengesetzte Kollegialbehörde. -/
  | zustaendigkeitOderZusammensetzung
  | andererRechtsverstoss
  deriving DecidableEq, Repr

/-- § 100 Abs 2: Liegt `tag` noch innerhalb von drei Jahren ab der Zustellung (bzw. Verkündung) `bescheidTag`? `ja` heißt:
innerhalb. Für Zustellungen vor 2000, die der Kalender nicht trägt, ist die Frist ab dem vierten Folgejahr sicher vorbei. -/
def innerhalbDreiJahre (bescheidTag tag : Datum) : Wertung :=
  if bescheidTag.jahr < 2000 ∧ bescheidTag.jahr + 4 ≤ tag.jahr then .nein else binnenMonaten bescheidTag tag 36

/-- § 100 Abs 1 und 2: Kann ein rechtskräftiger Bescheid am Tag `tag` aufgehoben werden? Rechtswidrig (`rechtsverstoss`,
einschließlich Überschreitung des Wirkungsbereichs), verhältnismäßig nach § 96 Abs 3 (VwGH 2005/05/0161) und, bei Unzuständigkeit
oder unrichtiger Zusammensetzung, noch keine drei Jahre nach der Zustellung. `ja` heißt: Aufhebung zulässig, nicht geboten. -/
def bescheidAufhebbar (g : Aufhebungsgrund) (rechtskraeftig : Bool) (rechtsverstoss verhaeltnismaessig : Wertung)
    (bescheidTag tag : Datum) : Option Wertung :=
  seit ⟨2014, 1, 1⟩ tag
    ((Wertung.ofBool rechtskraeftig).und (rechtsverstoss.und (verhaeltnismaessig.und
      (match g with
       | .zustaendigkeitOderZusammensetzung => innerhalbDreiJahre bescheidTag tag
       | .andererRechtsverstoss => .ja))))

/-- Sind die drei Jahre vorbei, ist ein Bescheid wegen Unzuständigkeit nie aufhebbar, wie auch die Wertungen ausgehen. -/
theorem bescheid_nach_drei_jahren_unzustaendig (r : Bool) (a b : Wertung) (z t : Datum)
    (h : innerhalbDreiJahre z t = .nein) : bescheidAufhebbar .zustaendigkeitOderZusammensetzung r a b z t ≠ some .ja := by
  unfold bescheidAufhebbar seit
  split
  · simp only [h]
    cases r <;> cases a <;> cases b <;> decide
  · simp

example : innerhalbDreiJahre ⟨2024, 1, 10⟩ ⟨2027, 2, 1⟩ = .nein := by decide +kernel

/-- Andere Rechtsverstöße binden keine drei Jahre. -/
example : bescheidAufhebbar .andererRechtsverstoss true .ja .ja ⟨2015, 1, 10⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    bescheidAufhebbar .zustaendigkeitOderZusammensetzung true .ja .ja ⟨2024, 1, 12⟩ ⟨2027, 1, 12⟩ = some .ja ∧
    bescheidAufhebbar .zustaendigkeitOderZusammensetzung true .ja .ja ⟨2024, 1, 12⟩ ⟨2027, 1, 13⟩ = some .nein ∧
    bescheidAufhebbar .zustaendigkeitOderZusammensetzung true .ja .ja ⟨2024, 1, 10⟩ ⟨2027, 1, 11⟩ = some .offen ∧
    bescheidAufhebbar .andererRechtsverstoss false .ja .ja ⟨2024, 1, 10⟩ ⟨2027, 1, 11⟩ = some .nein ∧
    bescheidAufhebbar .andererRechtsverstoss true .ja .nein ⟨2024, 1, 10⟩ ⟨2027, 1, 11⟩ = some .nein ∧
    bescheidAufhebbar .andererRechtsverstoss true .nein .ja ⟨2024, 1, 10⟩ ⟨2027, 1, 11⟩ = some .nein := by decide +kernel

/-- § 100 Abs 3: Ist eine Nichtigerklärung noch möglich? Nur innerhalb von drei Jahren ab Zustellung. Den Nichtigkeitsgrund
selbst regelt ein anderes Gesetz (Eingabe). -/
def nichtigerklaerbar (grundLiegtVor : Wertung) (bescheidTag tag : Datum) : Option Wertung :=
  seit ⟨2014, 1, 1⟩ tag (grundLiegtVor.und (innerhalbDreiJahre bescheidTag tag))

/-- Der 10. Jänner 2027 ist ein Sonntag: am 11. offen, am 12. vorbei. -/
example : nichtigerklaerbar .ja ⟨2024, 1, 10⟩ ⟨2027, 1, 10⟩ = some .ja ∧
    nichtigerklaerbar .ja ⟨2024, 1, 10⟩ ⟨2027, 1, 11⟩ = some .offen ∧
    nichtigerklaerbar .ja ⟨2024, 1, 10⟩ ⟨2027, 1, 12⟩ = some .nein ∧
    nichtigerklaerbar .nein ⟨2024, 1, 10⟩ ⟨2024, 2, 1⟩ = some .nein ∧
    nichtigerklaerbar .ja ⟨1999, 1, 10⟩ ⟨2027, 1, 10⟩ = some .nein := by decide +kernel

/-! ## § 101: Ersatzvornahme; § 102 Abs 3 -/

/-- Die Gründe der unbedingten Notwendigkeit nach § 101 Abs 3 und 4. -/
structure Notwendigkeit where
  /-- Abs 3 lit a bzw. Abs 4 lit a erster Teil: öffentlich-rechtliche Verpflichtung. Bei Bescheiden nur, soweit weder § 73 Abs 2 AVG noch
  Säumnisbeschwerde oder Fristsetzungsantrag in Betracht kommen. -/
  oeffentlicheVerpflichtung : Wertung := .offen
  lebenOderGesundheit : Wertung := .offen
  wirtschaftlicheNachteile : Wertung := .offen
  /-- Abs 4 lit b: Verordnung im Interesse der örtlichen Raumplanung zur Abwehr von Schäden. -/
  raumplanung : Wertung := .offen

/-- § 101 Abs 3 (Bescheide und Maßnahmen): lit a, b oder c. -/
def unbedingtNotwendig (n : Notwendigkeit) : Wertung :=
  n.oeffentlicheVerpflichtung.oder (n.lebenOderGesundheit.oder n.wirtschaftlicheNachteile)

/-- § 101 Abs 4 (Rechtsverordnungen): Verpflichtung samt Gefahr oder wirtschaftlichem Nachteil, oder Raumplanung. -/
def unbedingtNotwendigVerordnung (n : Notwendigkeit) : Wertung :=
  (n.oeffentlicheVerpflichtung.und (n.lebenOderGesundheit.oder n.wirtschaftlicheNachteile)).oder n.raumplanung

/-- § 101 Abs 1, 3 bis 5: Darf die Landesregierung an Stelle der Gemeinde handeln? Aufgabe nicht erfüllt, Auftrag mit Frist
fruchtlos abgelaufen und unbedingte Notwendigkeit. Für Bescheide nach der Kärntner Bauordnung 1996 gelten Abs 1 bis 3 nicht
(`none`). -/
def ersatzvornahme (bauordnungsBescheid rechtsverordnung fristFruchtlos : Bool) (n : Notwendigkeit) (stichtag : Datum) :
    Option Wertung :=
  if bauordnungsBescheid && !rechtsverordnung then none
  else seit ⟨2014, 1, 1⟩ stichtag
    ((Wertung.ofBool fristFruchtlos).und
      (if rechtsverordnung then unbedingtNotwendigVerordnung n else unbedingtNotwendig n))

/-- Fehlt die unbedingte Notwendigkeit (nach Abs 3 bzw. bei Verordnungen nach Abs 4), gibt es keine Ersatzvornahme, auch wenn
die Frist fruchtlos abgelaufen ist. -/
theorem ersatzvornahme_ohne_notwendigkeit (bo rv f : Bool) (n : Notwendigkeit) (s : Datum)
    (h : (if rv then unbedingtNotwendigVerordnung n else unbedingtNotwendig n) = .nein) :
    ersatzvornahme bo rv f n s ≠ some .ja := by
  unfold ersatzvornahme seit
  split
  · simp
  · split
    · rw [h]; cases f <;> decide
    · simp

example : unbedingtNotwendigVerordnung ⟨.ja, .nein, .nein, .nein⟩ = .nein := by decide

example : ersatzvornahme false false true ⟨.nein, .ja, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    ersatzvornahme false false true ⟨.nein, .nein, .ja, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    ersatzvornahme false false true ⟨.ja, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    ersatzvornahme false false false ⟨.ja, .ja, .ja, .ja⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    ersatzvornahme false true true ⟨.ja, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    ersatzvornahme false true true ⟨.ja, .nein, .ja, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    ersatzvornahme false true true ⟨.nein, .nein, .nein, .ja⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    ersatzvornahme true false true ⟨.ja, .ja, .ja, .ja⟩ ⟨2027, 1, 4⟩ = none ∧
    ersatzvornahme true true true ⟨.ja, .ja, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    ersatzvornahme false false true ⟨.ja, .nein, .nein, .nein⟩ ⟨2013, 12, 31⟩ = none := by decide +kernel

/-- § 102 Abs 3: Teilte der Bürgermeister die Maßnahmen innerhalb von drei Monaten nach Übermittlung des Prüfergebnisses mit? -/
def massnahmenRechtzeitig (uebermittlung mitteilung stichtag : Datum) : Option Wertung :=
  seit ⟨2023, 1, 1⟩ stichtag (binnenMonaten uebermittlung mitteilung 3)

example : massnahmenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 4, 2⟩ ⟨2027, 4, 2⟩ = some .ja ∧
    massnahmenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 4, 6⟩ ⟨2027, 4, 6⟩ = some .nein := by decide +kernel

/-! ## § 103: Auflösung des Gemeinderates -/

/-- Die vier Gründe des § 103 Abs 1. -/
structure Aufloesungsgruende where
  /-- lit a: Aufgaben nach begründetem Vorhalt in angemessener Frist nicht erfüllt. -/
  aufgabenNichtErfuellt : Wertung := .offen
  /-- lit a: die Ersatzvornahme führte nicht zum Ziel. -/
  ersatzvornahmeErfolglos : Wertung := .offen
  /-- lit b: wiederholt entgegen begründetem Vorhalt Gesetze offensichtlich verletzt. -/
  wiederholtOffensichtlichVerletzt : Wertung := .offen
  /-- lit c: in dem Jahr, für das kein Voranschlag beschlossen wurde, auch keinen für das nächste, der zu dessen Beginn wirksam
  werden kann. -/
  keinVoranschlagZweiJahre : Wertung := .offen
  /-- lit d: dauernd arbeits- oder beschlussunfähig. -/
  dauerndBeschlussunfaehig : Wertung := .offen

/-- § 103 Abs 1: Liegt ein Auflösungsgrund vor? `ja` heißt: die Landesregierung kann auflösen. -/
def aufloesungsgrund (g : Aufloesungsgruende) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 10, 8⟩ stichtag
    ((g.aufgabenNichtErfuellt.und g.ersatzvornahmeErfolglos).oder
      (g.wiederholtOffensichtlichVerletzt.oder (g.keinVoranschlagZweiJahre.oder g.dauerndBeschlussunfaehig)))

/-- Nichterfüllte Aufgaben allein reichen nicht: Die Ersatzvornahme muss erfolglos gewesen sein. -/
theorem aufgaben_allein_reichen_nicht :
    aufloesungsgrund ⟨.ja, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

example : aufloesungsgrund ⟨.ja, .ja, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    aufloesungsgrund ⟨.nein, .nein, .ja, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    aufloesungsgrund ⟨.nein, .nein, .nein, .ja, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    aufloesungsgrund ⟨.nein, .nein, .nein, .nein, .ja⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    aufloesungsgrund ⟨.nein, .nein, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    aufloesungsgrund ⟨.ja, .ja, .nein, .nein, .nein⟩ ⟨2020, 10, 7⟩ = none := by decide +kernel

/-! ## § 104a: Aufsichtsbeschwerde -/

/-- Eine Aufsichtsbeschwerde mit den Umständen der sieben Ausschlussgründe des § 104a Abs 2. -/
structure Beschwerde where
  schriftlich : Bool
  /-- Beim Amt der Landesregierung eingebracht. -/
  beimAmt : Bool
  anonym : Bool
  vonDemselbenErledigt : Bool
  genehmigungsbeduerftig : Bool
  gerichtsOderVerwaltungsverfahren : Bool
  offenbarMutwillig : Wertung := .offen
  wesentlicheRechtsverletzung : Wertung := .offen
  wesentlichesOeffentlichesInteresse : Wertung := .offen

/-- § 104a Abs 2 Z 6: keine wesentliche Rechtsverletzung und auch kein wesentliches öffentliches Interesse. -/
def unbedeutend (b : Beschwerde) : Wertung := b.wesentlicheRechtsverletzung.nicht.und b.wesentlichesOeffentlichesInteresse.nicht

/-- § 104a Abs 2: Ist die Beschwerde weiter zu behandeln? -/
def weiterBehandeln (b : Beschwerde) (stichtag : Datum) : Option Wertung :=
  seit ⟨2023, 1, 1⟩ stichtag
    ((Wertung.ofBool (b.schriftlich && b.beimAmt && !b.anonym && !b.vonDemselbenErledigt && !b.genehmigungsbeduerftig
        && !b.gerichtsOderVerwaltungsverfahren)).und (b.offenbarMutwillig.nicht.und (unbedeutend b).nicht))

/-- Eine anonyme Beschwerde wird nie weiter behandelt, gleich wie die übrigen Angaben sind. -/
theorem anonym_nie_ktn_ago (b : Beschwerde) (h : b.anonym = true) (s : Datum) : weiterBehandeln b s ≠ some .ja := by
  unfold weiterBehandeln seit
  split
  · simp [h, Wertung.ofBool, Wertung.und]
  · simp

/-- In Angelegenheiten, die einer Genehmigung bedürfen, ist die Aufsichtsbeschwerde nie weiter zu behandeln. -/
theorem genehmigungssache_nie (b : Beschwerde) (h : b.genehmigungsbeduerftig = true) (s : Datum) :
    weiterBehandeln b s ≠ some .ja := by
  unfold weiterBehandeln seit
  split
  · simp [h, Wertung.ofBool, Wertung.und]
  · simp

example : weiterBehandeln ⟨true, true, false, false, false, false, .nein, .ja, .nein⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    weiterBehandeln ⟨true, true, false, false, false, false, .nein, .nein, .ja⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    weiterBehandeln ⟨true, true, false, false, false, false, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, false, false, false, .ja, .ja, .ja⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    weiterBehandeln ⟨false, true, false, false, false, false, .nein, .ja, .ja⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    weiterBehandeln ⟨true, false, false, false, false, false, .nein, .ja, .ja⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, true, false, false, .nein, .ja, .ja⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, false, false, true, .nein, .ja, .ja⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    weiterBehandeln ⟨true, true, false, false, false, false, .nein, .ja, .ja⟩ ⟨2022, 12, 31⟩ = none := by decide +kernel

/-- § 104a Abs 1 Z 4: Ist die Antwort spätestens sechs Monate nach Einlangen erfolgt? -/
def antwortRechtzeitig (einlangen antwort stichtag : Datum) : Option Wertung :=
  seit ⟨2023, 1, 1⟩ stichtag (binnenMonaten einlangen antwort 6)

example : antwortRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ ⟨2027, 7, 5⟩ = some .offen ∧
    antwortRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 2⟩ ⟨2027, 7, 2⟩ = some .ja ∧
    antwortRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ ⟨2027, 7, 6⟩ = some .nein := by decide +kernel

/-- Erste Antwort am 1. Jänner 2017. -/
example : kundmachungErlaubt false false false ⟨2016, 12, 31⟩ = none ∧
    kundmachungErlaubt false false false ⟨2017, 1, 1⟩ = some .offen := by decide +kernel

end AustrianLawLean.KtnAGO.Aufsicht
