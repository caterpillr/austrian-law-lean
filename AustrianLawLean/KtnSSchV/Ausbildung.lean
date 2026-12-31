import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Schischulenverordnung (K-SSchV): Ausbildung, Dauer, Zulassung und Prüfung (§§ 1, 3, 5, 7b, 9, 10, 14, 16b, 16c, 17, 19, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Verordnung K-SSchV, Gesetzesnummer 20000696, Gesamtfassung am 31. Dezember 2026 (Abruf
im Zwischenspeicher). Eine frühere Fassung ist nicht modelliert.
Fassung: § 1 (`LKT40018466`), § 3 (`LKT40018469`), § 5 (`LKT40018471`), § 7b (`LKT40018475`), § 9 (`LKT40018479`),
§ 10 (`LKT40018480`), § 14 (`LKT40018484`), § 16b (`LKT40018488`), § 16c (`LKT40018489`), § 17 (`LKT40018491`),
§ 19 (`LKT40018493`), § 20 (`LKT40018494`), § 24 (`LKT40018498`), Gesetzesnummer 20000696.

Die Verordnung ergeht nach § 9 des Kärntner Schischulgesetzes (K-SSchG, eigenes Modul `KtnSSchG/`). Die Lehrgänge
führt der Interessenverband (Kärntner Schischulverband), § 1 Abs 1.

## Geltungsbeginn

Modelliert ist die Fassung vom 31. Dezember 2026. Die Verordnung tritt am Tag nach der Kundmachung in Kraft (§ 25 Abs 1,
`LKT40018499`); die Funktionen prüfen keinen Zeitpunkt und gelten nicht für Sachverhalte vor diesem Tag. Für Prüfungen davor gilt die Verordnung
LGBl Nr 147/1992 (§ 25 Abs 2), die nicht modelliert ist.

## Rechtsprechung

Abfrage im RIS am 31. Dezember 2026 (Vwgh, LVwG, VfGH, OGH; Stichworte Schilehrer, Schischulenverordnung, Wintersportarten, Landessportgesetz, Helmpflicht, Sportförderung): keine Entscheidung zu dieser Vorschrift gefunden. Zitiert wird nur VwGH 84/03/0354 (Lebensjahr, Strafmündigkeit), ein Entscheidungstext, der die Regel des Geburtstags stützt.

## Befunde

* Die Zulassung zu einem Lehrgang ist an Voraussetzungen gebunden, die der Text an derselben Stelle nennt (§ 1 Abs 3 lit a bis g).
  Fehlt eine davon, ist die Zulassung ausgeschlossen. Ein Alter nennt der Text nur für den Schilehrer-Anwärter (15 Jahre), nicht für
  den Snowboardlehrer-Anwärter.
* Das Mindestalter „vollendet haben“ gilt nach dem Modell ab Beginn des Geburtstags (Zivilrecht, § 903 ABGB, Regel des
  Grundlagenmoduls). Die VwGH-Lesart (84/03/0354: erst mit Ablauf des Tages) betrifft dort Strafmündigkeit und Rechtsverlust und
  wird hier nicht übernommen (Annahme unten).
* Eine Gesamtbeurteilung ist nur „mit Erfolg“, wenn kein Prüfungsgegenstand mit „nicht genügend“ bewertet wurde (§ 19 Abs 3). Die
  Wiederholung ohne neuen Lehrgang ist höchstens zweimal möglich und nur bei höchstens drei solchen Gegenständen (§ 20 Abs 1).
  Das Modell sagt `nein` für den Weg ohne Lehrgang, nicht „keine Wiederholung“.

## Annahmen

* „Mindestens zweiwöchige Tätigkeit als Lehrkraft“ (§ 10 Abs 1 und 2): `taetigkeitTage` ist die Dauer der Tätigkeit in Kalendertagen vom
  ersten bis zum letzten Tag (freie Tage dazwischen zählen mit). 14 Tage genügen; bis 9 Tage reichen nicht; dazwischen
  (10 bis 13 Tage, etwa zwei Arbeitswochen) ist die Zählweise nicht festgelegt, also `offen`.
* **Landessnowboardlehrer:** § 1 Abs 3 lit b verlangt den davorliegenden Lehrgang samt Abschlussprüfung (nach § 3 Abs 2
  die Alpinausbildung), § 16c Abs 1 nur die Absolvierung des Alpinkurses. Ohne feststehende Prüfung bleibt es `offen`.
* **Gesamtbeurteilung:** Eine leere Notenliste ist keine Prüfung; die Funktion setzt mindestens eine Note voraus.
* Die allgemeinen Voraussetzungen des § 1 Abs 3 (lit c bis g) sind Eingaben mit der Wertung `offen`, wenn der Sachverhalt sie nicht festgestellt hat.
* Die Zählung der Lehrgangstage folgt § 3 (Tabelle): Landesschilehrer 11 Tage. § 9 Abs 1 verlangt dafür
  „mit einer zusätzlichen Dauer von mindestens 10 Tagen“ nach dem ersten Teil; beides ist mit 11 verträglich.

## Nicht modelliert

* § 1 Abs 1 bis 2 (Interessenverband, Bundessportakademie): Zuständigkeit, kein Rechtsfolgeelement für den Einzelnen.
* § 2 (Pflichten der Teilnehmer, Ausschluss vom Lehrgang nach Abs 2 lit a bis e): Ausschlussgründe sind Wertungen des
  Ausbildungsleiters; nicht gerechnet.
* Die Zulassung zur Prüfung nur nach dem erfolgreichen Lehrgang (§ 7 Abs 1, § 7d Abs 1, § 12 Abs 1, § 15 Abs 1, § 16 Abs 1,
  § 16e Abs 1) und die Alpinausbildung als Zulassungsvoraussetzung (§ 15 Abs 1) sind nicht als Kette gerechnet; der Abschluss der
  Vorstufe steht als Eingabe in den Zulassungen (LS1, LS2, Landessnowboard) oder ist nicht geprüft.
* Befugnis (§ 22): die Stufe des Snowboardlehrer-Anwärters ist nicht geführt.
* § 2a, § 4, § 6 bis § 8, § 11 Abs 1, § 13 bis § 16 Abs 2 und § 16d: Lehrstoff und Bildungsziele (Katalog), kein Regelungsgehalt
  im Sinne des Projekts; die Stundenzahl steht in § 5, § 7b, § 9 Abs 2, § 14 Abs 1, § 16b Abs 2 (nicht gerechnet).
* § 17 Abs 1 und 2 (Ausschreibung, Mündlichkeit): Verfahrensregel ohne Frist.
* § 18 (Zusammensetzung der Prüfungskommission) und § 24 (Schischulbüro, Sammelplatz, Anfängerübungsgelände):
  „in unmittelbarer örtlicher Nähe“ ist eine Wertung, die der Text nicht festlegt.
* § 20 Abs 2 (Wiederholung zum nächsten Termin, Zulassung bei wichtigen Gründen): Termine stehen nicht im Text.
* § 21 (Zeugnisse): Das Zeugnis darf erst nach dem Abschluss aller Lehrgänge ausgestellt werden; die Ausstellung selbst ist
  eine Verwaltungshandlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 5, 9, 10, 19, 20 K-SSchV | `zulassungAnwaerter`, `zulassungLS1`, `zulassungLS2`, `gesamtbeurteilung`, `wiederholungOhneLehrgang`

namespace AustrianLawLean.KtnSSchV.Ausbildung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Lehrgänge der Schilauf- und Snowboard-Ausbildung (§ 3 Abs 1 und 2). Die Alpinausbildung gilt für beide Sparten als
    eine Stufe (§ 13 Abs 1); sie steht hier einmal. -/
inductive Lehrgang where
  | schilehrerAnwaerter
  | landesschilehrerErsterTeil
  | landesschilehrer
  | alpinausbildung
  | snowboardAnwaerter
  | landessnowboardlehrer
  deriving DecidableEq, Repr

/-- Dauer in Tagen: § 3 Abs 1 Z 1 bis 4 und Abs 2 Z 1 bis 3, Einzelheiten in § 5, § 7b, § 9 Abs 1, § 14 Abs 1 und § 16b Abs 1. -/
def dauerTage : Lehrgang → Nat
  | .schilehrerAnwaerter => 10
  | .landesschilehrerErsterTeil => 10
  | .landesschilehrer => 11
  | .alpinausbildung => 7
  | .snowboardAnwaerter => 10
  | .landessnowboardlehrer => 10

/-- Ein Lebensjahr ist am Stichtag als Wertung vollendet, für das Ende einer Pflicht („bis zum vollendeten …“): `ja`, wenn der
    Geburtstag vor dem Stichtag liegt; `offen`, wenn der Stichtag der Geburtstag selbst ist (Zivilrecht ab Beginn des Tages,
    VwGH 84/03/0354 erst mit Ablauf); `nein` davor. -/
def lebensjahrVollendet (geb stichtag : AustrianLawLean.Grundlagen.Datum) (n : Nat) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.vollendetNachAblauf geb stichtag n then ja
  else if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geb stichtag n then offen
  else nein

/-- Ein Mindestalter „vollendet haben“ (Zulassung): nach dem Grundlagenmodul ab Beginn des Geburtstags (§ 903 Satz 1 ABGB):
    `ja` ab dem Geburtstag, `nein` davor. -/
def lebensjahrErreicht (geb stichtag : AustrianLawLean.Grundlagen.Datum) (n : Nat) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geb stichtag n then ja else nein

/-- Mindestalter für die Zulassung nach § 1 Abs 3 lit a. Für den Snowboardlehrer-Anwärter nennt der Text kein Alter (`none`). -/
def mindestalter : Lehrgang → Option Nat
  | .schilehrerAnwaerter => some 15
  | _ => none

/-- Die Angaben über den Bewerber. Alle Tatsachen sind Pflichtangaben; die Wertungen haben keine Voreinstellung. -/
structure Bewerber where
  /-- Geburtsdatum. -/
  geburt : AustrianLawLean.Grundlagen.Datum
  /-- Tag, an dem die Zulassung zu beurteilen ist. -/
  stichtag : AustrianLawLean.Grundlagen.Datum
  /-- § 1 Abs 3 lit c: Staatsbürgerschaft eines EWR-Vertragsstaates. -/
  ewrStaatsbuerger : Wertung
  /-- § 1 Abs 3 lit d: Kenntnisse der deutschen Sprache für den theoretischen Unterricht. -/
  deutschKenntnisse : Wertung
  /-- § 1 Abs 3 lit e: Fertigkeiten im Schilauf bzw. Snowboarden und körperliche Eignung. -/
  koennen : Wertung
  /-- § 1 Abs 3 lit f: Kursgebühr entrichtet. -/
  gebuehrBezahlt : Wertung
  /-- § 1 Abs 3 lit g: Verlässlichkeit nachgewiesen. -/
  verlaesslich : Wertung
  /-- § 10 Abs 1 bis 3: Tage als Lehrkraft an einer Schischule, auch im EWR. -/
  taetigkeitTage : Nat
  /-- § 10 Abs 1: erfolgreicher Abschluss der Schilehrer-Anwärterprüfung. -/
  anwaerterPruefung : Wertung
  /-- § 10 Abs 2: erfolgreicher Abschluss des Lehrgangs Landesschilehrer erster Teil. -/
  ls1Pruefung : Wertung
  /-- § 10 Abs 2: Nachweis ausreichender Fertigkeiten im Geländefahren. -/
  gelaendefahren : Wertung
  /-- § 16c Abs 1: erfolgreicher Abschluss der Prüfung zum Snowboardlehrer-Anwärter. -/
  snowboardAnwaerterPruefung : Wertung
  /-- § 16c Abs 1: Absolvierung des Alpinkurses (Eingabe; der Verweis auf § 16 Abs 2 lit b wird hier nicht entschieden). -/
  alpinkurs : Wertung
  /-- § 1 Abs 3 lit b: Abschlussprüfung der Alpinausbildung (nur Landessnowboardlehrer, siehe Kopf). -/
  alpinPruefung : Wertung := .offen

/-- § 1 Abs 3 lit c bis g: die allgemeinen Voraussetzungen jedes Lehrgangs. Ein `nein` in einer Voraussetzung entscheidet. -/
def allgemein (b : Bewerber) : Wertung :=
  und (und (und (und b.ewrStaatsbuerger b.deutschKenntnisse) b.koennen) b.gebuehrBezahlt) b.verlaesslich

/-- § 10 Abs 1 und 2: mindestens zwei Wochen. Ab 14 Tagen `ja`; bis 9 Tage `nein`; dazwischen `offen`, weil die Zählweise
    nicht festgelegt ist (Annahme, siehe Kopf). -/
def taetigkeitZweiWochen (b : Bewerber) : Wertung :=
  if 14 ≤ b.taetigkeitTage then ja else if b.taetigkeitTage ≤ 9 then nein else offen

/-- Zulassung zum Schilehrer-Anwärter-Lehrgang: § 1 Abs 3 lit a bis g, Alter 15 Jahre als Wertung. -/
def zulassungAnwaerter (b : Bewerber) : Wertung :=
  und (lebensjahrErreicht b.geburt b.stichtag 15) (allgemein b)

/-- Zulassung zum Landesschilehrer erster Teil: Anwärterprüfung, zwei Wochen Tätigkeit, § 1 Abs 3. -/
def zulassungLS1 (b : Bewerber) : Wertung :=
  und (und b.anwaerterPruefung (taetigkeitZweiWochen b)) (allgemein b)

/-- Zulassung zum Landesschilehrer: erster Teil, zwei Wochen Tätigkeit, Geländefahren, § 1 Abs 3. -/
def zulassungLS2 (b : Bewerber) : Wertung :=
  und (und (und b.ls1Pruefung (taetigkeitZweiWochen b)) b.gelaendefahren) (allgemein b)

/-- Zulassung zum Landessnowboardlehrer: § 16c Abs 1 mit Snowboardlehrer-Anwärter-Prüfung, Tätigkeit und Alpinkurs. -/
def zulassungLandessnowboard (b : Bewerber) : Wertung :=
  und (und (und b.snowboardAnwaerterPruefung (taetigkeitZweiWochen b)) b.alpinkurs)
    (und (if b.alpinPruefung = ja then ja else offen) (allgemein b))

/-- Ergebnis der Gesamtbeurteilung (§ 19 Abs 2 und 3). -/
inductive Erfolg where
  | mitErfolg
  | nichtBestanden
  deriving DecidableEq, Repr

/-- Benotung eines Prüfungsgegenstandes (§ 19 Abs 1). -/
inductive Note where
  | sehrGut
  | gut
  | befriedigend
  | genuegend
  | nichtGenuegend
  deriving DecidableEq, Repr

/-- § 19 Abs 3: Die Prüfung gilt als mit Erfolg abgelegt, wenn die Leistung in keinem Gegenstand schlechter als genügend
    beurteilt worden ist. Eine einzige Note „nicht genügend“ entscheidet. -/
def gesamtbeurteilung (noten : List Note) : Erfolg :=
  if noten.all (fun n => n != Note.nichtGenuegend) then Erfolg.mitErfolg else Erfolg.nichtBestanden

/-- Die Gesamtbeurteilung ist genau dann „mit Erfolg“, wenn kein Gegenstand mit „nicht genügend“ bewertet ist. -/
theorem gesamt_mitErfolg_gdw (noten : List Note) :
    gesamtbeurteilung noten = Erfolg.mitErfolg ↔ ∀ n ∈ noten, n ≠ Note.nichtGenuegend := by
  unfold gesamtbeurteilung
  split
  · rename_i hall
    constructor
    · intro _ n hn
      have := List.all_eq_true.mp hall n hn
      simpa using this
    · intro _
      rfl
  · rename_i hall
    constructor
    · intro h
      cases h
    · intro h
      exfalso
      exact hall (List.all_eq_true.mpr (fun n hn => by simpa using h n hn))

/-- Beispiel: eine Note „nicht genügend“ genügt für „nicht bestanden“ (§ 19 Abs 3). -/
example : gesamtbeurteilung [Note.gut, Note.nichtGenuegend] = Erfolg.nichtBestanden := by decide

/-- Beispiel: „genügend“ ist noch mit Erfolg (keine Note schlechter als genügend). -/
example : gesamtbeurteilung [Note.genuegend, Note.sehrGut] = Erfolg.mitErfolg := by decide

/-- § 20 Abs 1: Ohne Wiederholung des Lehrgangs darf ein Prüfungswerber höchstens zweimal zu einer Wiederholungsprüfung antreten,
    wenn seine Leistungen in höchstens drei Gegenständen mit „nicht genügend“ beurteilt wurden. `bisherige` sind die schon
    erfolgten Wiederholungsprüfungen, `nichtGenuegend` die Zahl solcher Gegenstände.
    `ja`: Wiederholung ohne Lehrgang möglich. `nein`: nicht ohne Wiederholung des Lehrgangs; der Text regelt den Weg dann nicht.
    Ohne einen solchen Gegenstand (0) ist nichts zu wiederholen, auch dann `nein`. -/
def wiederholungOhneLehrgang (bisherige nichtGenuegend : Nat) : Wertung :=
  if bisherige < 2 ∧ 1 ≤ nichtGenuegend ∧ nichtGenuegend ≤ 3 then ja else nein

/-- Nach zwei Wiederholungsprüfungen gibt es keine weitere ohne Lehrgang (§ 20 Abs 1). -/
theorem wiederholung_nach_zwei (n : Nat) : wiederholungOhneLehrgang 2 n = nein := by
  unfold wiederholungOhneLehrgang
  simp

/-- Beispiel: vier Gegenstände mit „nicht genügend“ lassen die Wiederholung ohne Lehrgang nicht zu. -/
example : wiederholungOhneLehrgang 0 4 = nein := by decide

/-- § 17 Abs 3: Beim praktischen Teil müssen immer mindestens drei Prüfer anwesend sein. Tatsache, daher `Bool`. -/
def praktischBesetzt (anwesend : Nat) : Bool := decide (3 ≤ anwesend)

/-- Bei einer Tätigkeit von höchstens 9 Kalendertagen ist die Zulassung zum Landesschilehrer erster Teil `nein`, auch wenn alle anderen Eingaben offen sind
    (feststehend schlägt offen). -/
theorem taetigkeit_zu_kurz_nein (b : Bewerber) (h : b.taetigkeitTage ≤ 9) :
    zulassungLS1 b = nein := by
  have h14 : ¬ (14 ≤ b.taetigkeitTage) := by omega
  have hn : taetigkeitZweiWochen b = nein := by
    simp [taetigkeitZweiWochen, h14, h]
  unfold zulassungLS1
  rw [hn]
  cases b.anwaerterPruefung <;> cases allgemein b <;> rfl

/-- Muster: ein Bewerber, bei dem alle Voraussetzungen feststehen (Geburt vor dem Stichtag, zwei Wochen Tätigkeit). -/
def musterBewerber : Bewerber :=
  { geburt := ⟨2010, 6, 1⟩, stichtag := ⟨2025, 6, 2⟩,
    ewrStaatsbuerger := ja, deutschKenntnisse := ja, koennen := ja, gebuehrBezahlt := ja, verlaesslich := ja,
    taetigkeitTage := 14, anwaerterPruefung := ja, ls1Pruefung := ja, gelaendefahren := ja,
    snowboardAnwaerterPruefung := ja, alpinkurs := ja, alpinPruefung := ja }

/-- Ohne Abschlussprüfung der Alpinausbildung ist die Zulassung zum Landessnowboardlehrer offen (§ 1 Abs 3 lit b). -/
example : zulassungLandessnowboard { musterBewerber with alpinPruefung := offen } = offen := by decide
example : zulassungLandessnowboard musterBewerber = ja := by decide

/-- Beispiel (Ja): Der Muster-Bewerber ist 15 Jahre alt, am Tag nach dem Geburtstag. -/
example : zulassungAnwaerter musterBewerber = ja := by decide

/-- Beispiel (Ja am Geburtstag): das Mindestalter „vollendet haben“ gilt ab Beginn des Geburtstags (Zivilrecht). -/
example : zulassungAnwaerter { musterBewerber with stichtag := ⟨2025, 6, 1⟩ } = ja := by decide

/-- Beispiel (Offen): 12 Tage im Dienst, Zählweise nicht festgelegt. -/
example : zulassungLS1 { musterBewerber with taetigkeitTage := 12 } = offen := by decide

/-- Beispiel (Nein): vor dem Geburtstag ist das Mindestalter nicht erreicht. -/
example : zulassungAnwaerter { musterBewerber with stichtag := ⟨2025, 5, 31⟩ } = nein := by decide

/-- Grenztag (Schwelle 14 Tage, § 10 Abs 1): mit 14 Tagen im Dienst und allen anderen Voraussetzungen ist die Zulassung `ja`. -/
example : zulassungLS1 { musterBewerber with taetigkeitTage := 14 } = ja := by decide

/-- Beispiel: ist die Anwärterprüfung offen, bleibt die Zulassung zum Landesschilehrer erster Teil `offen`. -/
example : zulassungLS1 { musterBewerber with anwaerterPruefung := offen } = offen := by decide

/-- Beispiel: Die Lehrgangsdauer des Landesschilehrers nach § 3 Abs 1 Z 3 sind 11 Tage. -/
example : dauerTage Lehrgang.landesschilehrer = 11 := by decide

/-- Beispiel: Für den Snowboardlehrer-Anwärter nennt § 1 Abs 3 lit a kein Alter. -/
example : mindestalter Lehrgang.snowboardAnwaerter = none := by decide

end AustrianLawLean.KtnSSchV.Ausbildung
