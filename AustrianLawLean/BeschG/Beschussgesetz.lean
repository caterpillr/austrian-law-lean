import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Beschußgesetz: Erprobungspflicht, Beschußzeichen, erneuter Beschuß, Verwaltungsübertretung und Verfall (§§ 1, 5, 7, 8, 18)

Fassung: RIS, Bundesrecht, geltende Fassung am 30. Dezember 2026, Gesetzesnummer `10011273` (Texte aus dem Index der Familie).
Dokumentnummern: § 1 (`NOR12145401`, seit 9. 6. 1984), § 5 (`NOR12145405`, seit 8. 7. 1971), § 7 (`NOR12145407`, seit 9. 6. 1984),
§ 8 (`NOR12145408`, seit 1. 8. 1951), § 18 (`NOR40023541`, seit 1. 1. 2002; Fassung bis 31. 12. 2001 (ältere Fassung, nicht im Stand geführt)).

Zitate (Wortlaut des Gesetzes):
* **§ 1 Abs 1:** „Im Inland hergestellte Handfeuerwaffen und höchstbeanspruchte Teile von Handfeuerwaffen sind, bevor sie in den
  Verkehr gebracht werden, auf ihre Sicherheit zu erproben.“
* **§ 1 Abs 2:** „Ebenso sind Handfeuerwaffen und höchstbeanspruchte Teile von Handfeuerwaffen, die bereits im Verkehr stehen, aber kein
  gültiges Beschußzeichen aufweisen, zu erproben.“
* **§ 5 Abs 3:** „Hat die Erprobung nach Abs. 1 und 2 keine Beanstandung ergeben, so wird dies durch Anbringung von amtlichen
  Beschußzeichen an der Waffe kenntlich gemacht.“
* **§ 7 Abs 1:** „Zeigt die Waffe nach dem Endbeschuß die Sicherheit beeinträchtigende Mängel, so ist sie ohne Beschußzeichen, jedoch
  mit der Protokollnummer versehen, zurückzugeben.“
* **§ 8:** „Erprobte Waffen, die an ihren höchstbeanspruchten Teilen Veränderungen oder Instandsetzungen erfahren haben, müssen erneut
  zum Endbeschuß vorgelegt werden.“
* **§ 18 Abs 1:** „… werden … von der Bezirksverwaltungsbehörde als Verwaltungsübertretung mit Geld bis zu 218 € oder mit Arrest bis zu
  vier Wochen bestraft, auch wenn es beim Versuch geblieben ist.“ Die Kumulation: „so können beide Strafarten nebeneinander zur
  Anwendung kommen.“
* **§ 18 Abs 2:** „… können ohne Rücksicht darauf, wem sie gehören, für verfallen erklärt werden.“

## Geltungsbeginn

Die Geldstrafe des § 18 Abs 1 beträgt seit dem 1. Jänner 2002 höchstens 218 Euro (`NOR40023541`); davor sagt das Modell `none`:
die Fassung bis 2001 ist nicht gelesen. Die übrigen Funktionen gelten nach der Fassung von 2026.

## Annahmen

* **Erprobungspflicht (§ 1):** Die Gegenstände „Handfeuerwaffe“ und „höchstbeanspruchter Teil“ bestimmt eine Verordnung (§ 1 Abs 3); ein
  Ausschluss von der Erprobung nach § 1 Abs 4 ebenfalls. Beides ist eine Wertung ohne Voreinstellung: die Eingabe `erfasst`.
* **Verwaltungsübertretung (§ 18 Abs 1):** Die Zuwiderhandlungen des Satzes 1 betreffen „die obligatorische Vorlage“ und die Vorschriften
  über Patronen. Ob die Wiederholungsprüfung des § 9 zur „obligatorischen Vorlage“ gehört, sagt der Text nicht: das Modell nimmt sie als
  Eingabe `vorlagePflicht` auf und antwortet `offen`, wenn die Eingabe offen ist.
* **Beschußzeichen (§ 5 Abs 3, § 7 Abs 1):** Der Text verbindet Zeichen und Beanstandungsfreiheit. Das Modell verlangt die Freiheit von
  Mängeln als notwendige Bedingung; der Vorbeschuß (§ 5 Abs 2) und die Verordnung (§ 5 Abs 6) kommen dazu und sind nicht gerechnet.

## Rechtsprechung

Keine Entscheidung zu den hier modellierten Paragraphen gefunden (Abfragen im RIS am 30. Dezember 2026 nach der Norm „BeschG“ bei den
ordentlichen Gerichten, VwGH, VfGH und BVwG, keine Treffer). VwGH 18. 11. 2025, Ra 2025/03/0036 (ECLI:AT:VWGH:2025:RA2025030036.L04),
betrifft das Waffengesetz; das Beschußgesetz kommt darin nur als Zweck einer Fahrt vor.

## Befunde

* **Die Erprobungspflicht bindet nur die genannten Fälle (`beschg_erprobung_stufen`):** Eine inländische Waffe, die schon im Verkehr
  steht und ein gültiges Zeichen trägt, fällt nach § 1 Abs 1 und 2 nicht darunter; die fünf Beispiele des Satzes zeigen die Grenzen.
* **Die Verwaltungsübertretung des § 18 ist subsidiär (`beschg_strafe_gerichtlich_ausgeschlossen`):** Ist ein gerichtlich strafbarer Tatbestand
  erfüllt, bleibt die Verwaltungsübertretung aus.

## Nicht modelliert

* § 2 bis § 4 (Beschußämter, Einfuhr, Zuständigkeit): Organisation, Verordnung.
* § 5 Abs 1, 2, 4, 5 und 6 (Endbeschuß durch verstärkte Ladung, Vorbeschuß, Verzeichnis, Bestätigung, Verordnung).
* § 6 (Zulassung zum Endbeschuß nach Abmessungen und Kennzeichen): eine Frage der technischen Prüfung.
* § 9 (Zeitabstände der Wiederholungsprüfung): nach Verordnung, nicht im Gesetz gerechnet.
* § 10 bis § 17, § 19 bis § 24 (Proben, Patronen, Verfahren nach AVG, Zurückbehaltung, Überwachung, Altbestand vor dem 1. August 1951,
  Vergütung der Beschußämter): Verfahrens-, Organisations- und Gebührenregeln.

@nicht-modelliert p1/abs3: Begriffe „Handfeuerwaffe“ und „höchstbeanspruchter Teil“ nach Verordnung; Eingabe `erfasst`.
@nicht-modelliert p1/abs4: Ausschluss von der Erprobung durch Verordnung; Eingabe `erfasst`.
@nicht-modelliert p5/abs1: Endbeschuß durch verstärkte Ladung; Erprobungsverfahren ohne Rechenregel.
@nicht-modelliert p5/abs2: Vorbeschuß bei Flinten und mehrläufigen Gewehren; nicht gerechnet, siehe Annahmen.
@nicht-modelliert p5/abs4: Verzeichnis der Erprobungsergebnisse.
@nicht-modelliert p5/abs5: Auszug aus dem Verzeichnis auf Verlangen.
@nicht-modelliert p5/abs6: Durch Verordnung festgelegte Einzelheiten des Beschusses.
@nicht-modelliert p18/abs2: Verfall der Gegenstände ist eine Befugnis („können“), auch gegenüber fremdem Eigentum; keine Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 5, 7, 8, 18 Beschußgesetz (Erprobungspflicht, Beschußzeichen, erneuter Beschuß, Strafrahmen 218 Euro und Verfall) | `beschg_erprobung_stufen`, `beschg_strafe_gerichtlich_ausgeschlossen`, `beschg_strafrahmen_2002`

namespace AustrianLawLean.BeschG.Beschussgesetz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **§ 1 Abs 1 bis 3 (Erprobungspflicht, nur § 1):** Eine Waffe ist zu erproben, wenn sie eine erfasste Handfeuerwaffe oder ein erfasster
    höchstbeanspruchter Teil ist (§ 1 Abs 3 und 4, Eingabe `erfasst`) und (a) im Inland hergestellt, noch nicht im Verkehr und ohne gültiges
    Zeichen ist (Lesart: ein gültiges Zeichen zeigt die Erprobung schon), oder (b) im Verkehr steht ohne gültiges Zeichen (Lesart: das Zeichen
    umfasst ein gleichzuachtendes ausländisches), oder (c) eingeführt ist ohne gleichzuachtendes ausländisches Zeichen. §§ 8 und 9 sind nicht
    erfasst.
    @key p1/abs1
    @key p1/abs2 -/
def erprobungspflicht (erfasst inlandHergestellt imVerkehr gueltigesZeichen eingefuehrt gleichwertig : Wertung) : Wertung :=
  und erfasst (oder (oder (und inlandHergestellt (und (nicht imVerkehr) (nicht gueltigesZeichen)))
    (und imVerkehr (nicht gueltigesZeichen))) (und eingefuehrt (nicht gleichwertig)))

/-- **§ 5 Abs 3 und § 7 Abs 1 (Beschußzeichen):** Ein amtliches Beschußzeichen darf nur angebracht sein, wenn die Erprobung keine
    Beanstandung ergeben hat und der Vorbeschuß nach § 5 Abs 2 erfolgt ist oder nicht nötig war. `mangel` ist die Wertung, dass die Waffe nach
    dem Endbeschuß Mängel zeigt; `vorbeschuss` die Wertung für den Vorbeschuß. Beides ist notwendig; die Verordnung (§ 5 Abs 6) kommt dazu.
    @key p5/abs3
    @key p7/abs1 -/
def beschussZeichenMoeglich (mangel vorbeschuss : Wertung) : Wertung :=
  und (nicht mangel) vorbeschuss

/-- **§ 7 Abs 2:** Mängel, die ohne Gefahr für die Haltbarkeit nicht behoben werden können, machen die Teile unbrauchbar, bevor sie
    zurückgegeben werden. Beides ist nötig: ein Mangel und seine Nichtbehebbarkeit.
    @key p7/abs2 -/
def unbrauchbarMachen (mangel nichtBehebbar : Wertung) : Wertung :=
  und mangel nichtBehebbar

/-- **§ 8 (erneuter Endbeschuß):** Eine erprobte Waffe ist erneut vorzulegen, wenn ein höchstbeanspruchter Teil verändert oder
    instand gesetzt wurde. `erprobt`, `hoechstbeansprucht` und `veraendertOderInstandgesetzt` sind Wertungen.
    @key p8 -/
def erneuterEndbeschuss (erprobt hoechstbeansprucht veraendertOderInstandgesetzt : Wertung) : Wertung :=
  und erprobt (und hoechstbeansprucht veraendertOderInstandgesetzt)

/-- **§ 18 Abs 1 (Verwaltungsübertretung):** Eine Zuwiderhandlung gegen die Vorlagepflicht oder die Patronenvorschriften ist eine
    Verwaltungsübertretung, wenn sie kein gerichtlich strafbarer Tatbestand ist. `vorlagePflicht` ist die Wertung, dass die
    Zuwiderhandlung die obligatorische Vorlage betrifft (§ 9 als Lesart), `patronen` die Wertung für die Patronenvorschriften.
    @key p18/abs1 -/
def verwaltungsuebertretung (vorlagePflicht patronen gerichtlich : Wertung) : Wertung :=
  und (oder vorlagePflicht patronen) (nicht gerichtlich)

/-- **§ 18 Abs 1 (Kumulation):** Bei Vorsatz oder wiederholter Bestrafung „können beide Strafarten nebeneinander“ angewandt werden.
    Das ist eine Befugnis, keine Pflicht: `ja` heißt nur, dass Geld und Arrest zugleich möglich sind.
    @key p18/abs1 -/
def beideStrafartenMoeglich (vorsaetzlich wiederholt : Wertung) : Wertung :=
  oder vorsaetzlich wiederholt

/-- **§ 18 Abs 1 (Geldstrafe, Stichtag 1. 1. 2002):** Die Geldstrafe beträgt höchstens 218 Euro. Davor sagt das Modell nichts (`none`).
    @key p18/abs1 -/
def geldstrafeMaxEuro (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2002, 1, 1⟩ stichtag then some 218 else none

/-- **§ 18 Abs 1 (Arrest):** Arrest bis zu vier Wochen. -/
def arrestMaxWochen : Nat := 4

/-! ## Beispiele und Sätze -/

/-- **Frage (Erprobung):** Eine im Inland gefertigte Pistole, die noch nicht verkauft ist, muss vor dem Verkauf erprobt werden. -/
theorem beschg_erprobung_stufen : erprobungspflicht ja ja nein nein nein nein = ja ∧
    erprobungspflicht ja ja ja ja nein nein = nein ∧
    erprobungspflicht ja nein nein nein nein nein = nein ∧
    erprobungspflicht offen ja nein nein nein nein = offen ∧
    erprobungspflicht ja nein ja nein nein nein = ja := by
  decide

/-- Ein Beschußzeichen ist nur möglich, wenn die Waffe keine Mängel zeigt und der Vorbeschuß erfolgt ist. -/
theorem beschg_zeichen_mangel : beschussZeichenMoeglich ja ja = nein ∧ beschussZeichenMoeglich nein ja = ja ∧
    beschussZeichenMoeglich nein offen = offen ∧ beschussZeichenMoeglich nein nein = nein := by
  decide

/-- Die weiteren Regeln: erneuter Beschuß nur für erprobte, veränderte Waffen; die Kumulation ist eine Befugnis; unbrauchbar machen nur
    bei Mangel und Nichtbehebbarkeit (§ 7 Abs 2). -/
theorem beschg_weitere_regeln : erneuterEndbeschuss ja ja ja = ja ∧ erneuterEndbeschuss nein ja ja = nein ∧
    beideStrafartenMoeglich nein nein = nein ∧ beideStrafartenMoeglich ja nein = ja ∧
    unbrauchbarMachen ja nein = nein ∧ unbrauchbarMachen ja ja = ja := by
  decide

/-- **Frage (Strafe):** Kann in Österreich eine Strafe von bis zu 218 Euro oder Arrest bis zu vier Wochen drohen, wenn Sie eine
    Vorlagepflicht für Handfeuerwaffen verletzen? **Antwort:** Ja, seit dem 1. Jänner 2002 (§ 18 Abs 1 Beschußgesetz), sofern kein
    gerichtlich strafbarer Tatbestand vorliegt. Davor nennt das Modell keine Obergrenze. -/
theorem beschg_strafrahmen_2002 : geldstrafeMaxEuro ⟨2001, 12, 31⟩ = none ∧ geldstrafeMaxEuro ⟨2002, 1, 1⟩ = some 218 ∧
    arrestMaxWochen = 4 := by
  decide

/-- Eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung nach § 18 (Subsidiarität). -/
theorem beschg_strafe_gerichtlich_ausgeschlossen (vorlagePflicht patronen : Wertung) :
    verwaltungsuebertretung vorlagePflicht patronen ja = nein := by
  unfold verwaltungsuebertretung
  cases oder vorlagePflicht patronen <;> rfl

end AustrianLawLean.BeschG.Beschussgesetz
