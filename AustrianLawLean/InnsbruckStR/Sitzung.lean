import AustrianLawLean.InnsbruckStR.Gemeinderat
import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Innsbrucker Stadtrecht 1975 (Tirol): Einberufung auf Verlangen und Tagesordnung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Innsbrucker Stadtrecht 1975, Gesetz, Gesetzesnummer `20000196`, Fassung vom 31. Dezember 2026, CC BY 4.0.
Fassung: Gesetzesnummer `20000196`, § 20 Abs 1 (`LTI40050665`), § 20a (`LTI40032714`).

Zitate (wörtlich, aus dem Volltext):

* **§ 20 Abs 1 Satz 3 und 4:** „Der Bürgermeister hat den Gemeinderat binnen einer Woche einzuberufen, wenn dies mindestens vierzehn
  seiner Mitglieder zur Behandlung eines bestimmten in die Zuständigkeit des Gemeinderates fallenden Gegenstandes schriftlich verlangen.
  Der Beginn einer solchen Sitzung ist auf einen Tag innerhalb von zwei Wochen nach dem Einlangen des Verlangens beim Stadtmagistrat
  festzusetzen.“
* **§ 20 Abs 1 Satz 2:** „In den Monaten August und September jedes Jahres findet keine Gemeinderatssitzung statt, es sei denn, dass die
  Abhaltung einer solchen aus einem wichtigen Grund im öffentlichen Interesse erforderlich wäre.“
* **§ 20a Abs 1 Satz 1:** „Er hat einen Verhandlungsgegenstand auf die Tagesordnung zu setzen, wenn dies wenigstens vierzehn Mitglieder
  des Gemeinderates spätestens zwei Wochen vor dem Sitzungstermin schriftlich bei ihm beantragen.“
* **§ 20a Abs 5 Satz 1 und 2:** „Gegenstände, die nicht auf der in der Einladung bekannt gegebenen Tagesordnung stehen, dürfen nur zur
  Abstimmung gebracht werden, wenn es der Gemeinderat mit einer Mehrheit von zwei Dritteln der anwesenden Mitglieder beschließt. Die
  Abstimmung über einen Antrag auf Auflösung des Gemeinderates ist nur dann zulässig, wenn er auf der in der Einladung bekannt gegebenen
  Tagesordnung steht.“

## Geltungsbeginn

Modelliert: § 20 Abs 1 in der Fassung seit 4. Mai 2024 (die Fassung von 1. Jänner 2020 bis 3. Mai 2024 ist nicht gelesen), § 20a seit
16. Mai 2012. Nur `verlangteEinberufung` gibt für einen Stichtag vor dem Beginn der Fassung `none`; die übrigen Funktionen rechnen den
Wortlaut der heutigen Fassung und sind für frühere Stichtage nicht zu verwenden.

## Rechtsprechung

Normabfragen `Innsbrucker Stadtrecht 1975` § 20 und § 20a (Vwgh, Lvwg, Vfgh, Justiz): ohne Rechtssatz zum Inhalt. Der Vfgh-Treffer zu § 20
(V55/2014) nennt die Vorschrift nur in der Normenliste einer Verordnung über Halte- und Parkverbote; er wird nicht als Quelle für eine
Lesart verwendet.

## Spannungen

Keine.

## Befunde

* Verlangen von 14 Mitgliedern (von 40) zwingt den Bürgermeister zur Einberufung binnen einer Woche, und der Sitzungstag ist innerhalb
  von zwei Wochen nach dem Einlangen festzusetzen (`verlangteEinberufung`). Die Woche hat sieben Tage (`binnenTagen`).
* Ein Sitzungstag im August oder September ist nach § 20 Abs 1 Satz 2 nur mit einem wichtigen Grund möglich; das Modell gibt dafür `offen`.
* Ein Gegenstand, der nicht auf der Tagesordnung steht, braucht die Zustimmung von zwei Dritteln der Anwesenden und Beschlussfähigkeit.
  Die Auflösung des Gemeinderates ist ohne Tagesordnungsstand ausgeschlossen, auch bei einstimmiger Zustimmung
  (`aufloesung_ohne_tagesordnung_trotz_einstimmig`).

## Annahmen

* ‚auf einen Tag innerhalb von zwei Wochen nach dem Einlangen des Verlangens beim Stadtmagistrat festzusetzen‘ (§ 20 Abs 1 Satz 4): der festgesetzte Sitzungstag liegt
  höchstens 14 Tage nach dem Einlangen. Gelesen wird der Sitzungstag, nicht der Tag der Festsetzung.
* Ein Sitzungstag vor dem Tag der Einberufung ist eine unmögliche Reihenfolge: `offen`.
* „Binnen einer Woche einzuberufen“: die Einberufung liegt höchstens sieben Tage nach dem Einlangen. Endet die Frist an einem Samstag,
  Sonntag oder Feiertag, ist das Ende offen (`binnenTagen`, Lesart nach `GemeindeOrdnung.Sitzungsfristen`). Dasselbe gilt für den
  Sitzungstag am Ende der Zwei-Wochen-Frist.
* „Spätestens zwei Wochen vor dem Sitzungstermin“ (§ 20a Abs 1) wird wie eine Rückwärtsfrist gerechnet (`vorDemTagRueckwaerts`).
* Die Eingaben (Einlangen, Einberufung, Sitzungstag, Zahl der Verlangenden, Stimmen, Tagesordnungsstand, Befangenheit,
  Beschlussfähigkeit) sind Tatsachen; das Modell prüft nicht, ob der Gegenstand in die Zuständigkeit des Gemeinderates fällt.

## Nicht modelliert

* @nicht-modelliert 20000196/p20/abs1/satz1-2: Zusammentreten nach Bedarf und mindestens einmal im Kalendermonat. Die Sitzungsfreiheit
  im August und September ist nur als Gegenstand von `verlangteEinberufung` erfasst (dort `offen`), nicht als eigene Pflicht.
* @nicht-modelliert 20000196/p20/abs2: Einladung mindestens fünf Werktage vor dem Sitzungstermin. Der Begriff „Werktag“ ist im Stadtrecht
  nicht bestimmt (ob der Samstag dazugehört); deshalb nicht gerechnet. Die Verkürzung auf 24 Stunden und ihr Verbot für Voranschlag,
  Rechnungsabschluss und Wahlen sind ebenfalls nicht gerechnet, weil die Eingaben dazu fehlen.
* @nicht-modelliert 20000196/p20/abs3: Anzeige der Befangenheit und Vertretung.
* @nicht-modelliert 20000196/p20a/abs2: Absetzung und Zurückstellung eines Gegenstandes auf Verlangen (Zustimmung aller Antragsteller).
* @nicht-modelliert 20000196/p20a/abs3: Widerspruch gegen die Absetzung und Entscheidung des Gemeinderates.
* @nicht-modelliert 20000196/p20a/abs4: Anträge des Stadtsenates und der Ausschüsse innerhalb von acht Wochen auf die Tagesordnung.
-/

-- Modultabelle: §§ 20 Abs 1 und 20a Innsbrucker Stadtrecht 1975 | `aufloesung_ohne_tagesordnung_trotz_einstimmig`

namespace AustrianLawLean.InnsbruckStR.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen (seit binnenTagen vorDemTagRueckwaerts)
open AustrianLawLean.InnsbruckStR.Gemeinderat (mitglieder beginnNeu beschlussfaehigW)

/-- Verlangen von mindestens vierzehn Mitgliedern (§ 20 Abs 1 Satz 3 und § 20a Abs 1 Satz 1): `pruefeZahl` über die 40 Mitglieder.
    @key p20/abs1 @key p20a/abs1 -/
def verlangenW (verlangende : Nat) : Wertung :=
  pruefeZahl verlangende mitglieder (decide (14 ≤ verlangende))

/-- Einberufung nach einem Verlangen (§ 20 Abs 1 Satz 3): binnen einer Woche, also sieben Tage nach dem Einlangen.
    @key p20/abs1/satz3 -/
def einberufungFristW (einlangen einberufung : Datum) : Wertung :=
  binnenTagen einlangen einberufung 7

/-- Sitzungstag nach einem Verlangen (§ 20 Abs 1 Satz 4): höchstens zwei Wochen nach dem Einlangen.
    @key p20/abs1/satz4 -/
def sitzungstagFristW (einlangen sitzungstag : Datum) : Wertung :=
  binnenTagen einlangen sitzungstag 14

/-- Verlangte Einberufung ohne Geltungsbeginn: Verlangen von 14 Mitgliedern, Einberufung binnen einer Woche und Sitzungstag binnen
zwei Wochen, zusammen (`und`). Ein Sitzungstag im August oder September ist nur mit wichtigem Grund zulässig (§ 20 Abs 1 Satz 2):
das Modell gibt dafür `offen`. Ein Sitzungstag vor der Einberufung ist unmöglich: `offen`.
    @key p20/abs1/satz2 -/
def verlangteEinberufungW (verlangende : Nat) (einlangen einberufung sitzungstag : Datum) : Wertung :=
  if Datum.lt sitzungstag einberufung then .offen
  else Wertung.und (verlangenW verlangende)
    (Wertung.und (einberufungFristW einlangen einberufung)
      (Wertung.und (sitzungstagFristW einlangen sitzungstag)
        (if sitzungstag.monat = 8 ∨ sitzungstag.monat = 9 then .offen else .ja)))

/-- Verlangte Einberufung mit Geltungsbeginn der Fassung; davor `none`. -/
def verlangteEinberufung (stichtag : Datum) (verlangende : Nat) (einlangen einberufung sitzungstag : Datum) : Option Wertung :=
  seit beginnNeu stichtag (verlangteEinberufungW verlangende einlangen einberufung sitzungstag)

/-- Gegenstand auf Antrag von mindestens vierzehn Mitgliedern auf die Tagesordnung (§ 20a Abs 1 Satz 1): spätestens zwei Wochen vor
dem Sitzungstermin. Die Rückwärtsfrist ist eine Lesart, siehe Dateikopf.
    @key p20a/abs1 -/
def tagesordnungAntragW (sitzungstag antrag : Datum) (antragsteller : Nat) : Wertung :=
  Wertung.und (verlangenW antragsteller) (vorDemTagRueckwaerts sitzungstag antrag 14)

/-- Abstimmung über einen Gegenstand (§ 20a Abs 5 Satz 1). Steht er auf der Tagesordnung, ist nur der übliche Beschluss nötig (`ja`
heißt: diese Vorschrift steht nicht entgegen). Sonst braucht es Beschlussfähigkeit und die Zustimmung von zwei Dritteln der anwesenden
Mitglieder. Ob angezeigte Enthaltungen (§ 22 Abs 2) mitzählen, bleibt offen: Gehen beide Rechnungen verschieden aus, `offen`.
    @key p20a/abs5/satz1 -/
def zusatzZurAbstimmungW (aufTagesordnung : Bool) (anwesend enthalten ja : Nat) : Wertung :=
  if aufTagesordnung then .ja
  else if anwesend < enthalten + ja then .offen
  else Wertung.und (Gemeinderat.beide (beschlussfaehigW anwesend) (beschlussfaehigW (anwesend - enthalten)))
    (Gemeinderat.beide (pruefeZahl ja anwesend (mindestensZweiDrittel ja anwesend))
      (pruefeZahl ja (anwesend - enthalten) (mindestensZweiDrittel ja (anwesend - enthalten))))

/-- Abstimmung über die Auflösung des Gemeinderates (§ 20a Abs 5 Satz 2): nur, wenn sie auf der Tagesordnung steht. Ohne
Tagesordnungsstand ist sie unzulässig, auch mit jeder Mehrheit; die Stimmen spielen dafür keine Rolle.
    @key p20a/abs5/satz2 -/
def aufloesungZurAbstimmungW (aufTagesordnung : Bool) : Wertung :=
  if aufTagesordnung then .ja else .nein

/-- **Satz:** Die Auflösung ohne Tagesordnungsstand ist unzulässig, auch wenn alle 30 Anwesenden zustimmen. Ein anderer Gegenstand ohne
Tagesordnungsstand braucht dagegen nur die Zustimmung von zwei Dritteln der Anwesenden. -/
theorem aufloesung_ohne_tagesordnung_trotz_einstimmig :
    zusatzZurAbstimmungW false 30 0 30 = .ja ∧ aufloesungZurAbstimmungW false = .nein := by
  decide +kernel

/-- Beispiel: Ein Verlangen von 14 Mitgliedern, eingelangt am Freitag, dem 8. Jänner 2027, wird am 15. Jänner 2027 eingeberufen
und auf den 22. Jänner 2027 festgesetzt: beides rechtzeitig. -/
example : verlangteEinberufung ⟨2027, 1, 8⟩ 14 ⟨2027, 1, 8⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 22⟩ = some .ja := by
  decide +kernel

/-- Beispiel: Bei 13 Verlangenden fehlt die Schwelle, auch wenn die Fristen stimmen. Ein Sitzungstag im August ist offen, und vor dem
Geltungsbeginn ist die Antwort `none`. -/
example : (verlangteEinberufung ⟨2027, 1, 8⟩ 13 ⟨2027, 1, 8⟩ ⟨2027, 1, 15⟩ ⟨2027, 1, 22⟩) = some .nein ∧
    verlangteEinberufung ⟨2027, 7, 30⟩ 14 ⟨2027, 7, 30⟩ ⟨2027, 8, 2⟩ ⟨2027, 8, 10⟩ = some .offen ∧
    verlangteEinberufung ⟨2027, 1, 8⟩ 14 ⟨2027, 1, 8⟩ ⟨2027, 1, 15⟩ ⟨2027, 8, 10⟩ = some .nein ∧
    verlangteEinberufung ⟨2024, 5, 3⟩ 14 ⟨2024, 5, 3⟩ ⟨2024, 5, 4⟩ ⟨2024, 5, 10⟩ = none := by
  decide +kernel

end AustrianLawLean.InnsbruckStR.Sitzung
