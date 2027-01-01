import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Gemeinde-Bezügegesetz: Verjährung der Bezüge (§ 16 Abs 1 mit § 11 NÖ Gemeindebeamtengehaltsordnung 1976)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000131 (NÖ Gemeinde-Bezügegesetz) und Gesetzesnummer 20000751
(NÖ Gemeindebeamtengehaltsordnung 1976, GBGO), Fassung vom 1. Jänner 2027, CC BY 4.0.
Fassung: § 16 (`LNO40002073`).
Fassung: § 11 (`LNO40006979`).

Wörtlich (§ 16 Abs 1): „Auf die Bezüge im Sinne des § 2 Abs. 1 finden, soweit nicht anderes bestimmt ist,die §§ 36 und 87 GBDO,
LGBl. 2400, und die §§ 10 und 11 GBGO, LGBl. 2440, sinngemäß Anwendung.“
Wörtlich (§ 11 Abs 1 GBGO): „Der Anspruch auf Leistungen verjährt, wenn er nicht innerhalb von drei Jahren geltend gemacht wird,
nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründete Aufwand entstanden ist.“
Wörtlich (§ 11 Abs 4 GBGO): „Die Bestimmungen des bürgerlichen Rechtes über die Hemmung und Unterbrechung der Verjährung sind mit
der Maßgabe anzuwenden, daß die Geltendmachung eines Anspruches im Verwaltungsverfahren einer Klage gleichzuhalten ist.“

## Annahmen

* **Welche Bezüge:** § 2 Abs 1 nennt Amtsbezug, Sonderzahlungen, Entschädigungen, Abfindung, Bürgermeisterpension und
  Hinterbliebenenpension. § 16 steht im Abschnitt III, der nach § 22 Abs 3 Z 2 lit a (ohne die §§ 11 und 15) auch für die
  Zeit nach dem 30. Juni 1998 gilt. Eine abweichende Bestimmung über die Verjährung im Gemeinde-Bezügegesetz wurde nicht
  gefunden; das nach § 22 Abs 3 Z 1 für Altfälle zusätzlich anwendbare NÖ Landes- und Gemeindebezügegesetz 1997 ist nicht
  darauf gelesen.
* **Fassung:** Gerechnet wird der heutige Wortlaut. Ältere Fassungen des § 11 GBGO sind nicht gelesen.
* **Drei Jahre:** derselbe Kalendertag drei Jahre später (`Datum.plusJahre`). Fällt er auf einen freien Tag, sagt § 11
  nicht, ob er auf den nächsten Werktag rückt: bis zum rechnerischen Ende ist rechtzeitig, nach dem verschobenen nicht,
  dazwischen `offen`.
* **Hemmung und Unterbrechung:** Ihre Wirkung (Dauer, Neubeginn) ist nicht gerechnet. Die Eingabe sagt, ob es eine gegeben
  hat; dann ist eine sonst abgelaufene Frist `offen`.
* **Raten oder Stammanspruch (Lesart und Gegenlesart):** Der Text sagt nur „Anspruch auf Leistungen“. Bei einer Pension kann
  die Frist für jede Monatsrate eigens laufen (Lesart) oder für den Anspruch im Ganzen (Gegenlesart). Wo beide verschieden
  ausgehen, ist das Ergebnis `offen` (`rueckstandVerjaehrt`). Auch welcher Tag bei einer Pension der der erbrachten Leistung
  ist, sagt der Text nicht; beide Tage sind Eingaben.

## Befunde

* Wer innerhalb von drei Jahren geltend macht, dem ist nichts verjährt (`noeGBezG_verjaehrt_rechtzeitig`).
* Ein Ausscheiden vor dem 1. Juli 1998 liegt so weit zurück, dass eine heute erstmals geltend gemachte Abfindung ohne
  Hemmung oder Unterbrechung verjährt ist (Beispiel).

## Rechtsprechung

Nicht abgefragt zu § 11 GBGO.

## Nicht modelliert

* § 16 Abs 1, soweit er auf die §§ 36 und 87 GBDO und auf § 10 GBGO (Ersatz zu Unrecht empfangener Leistungen: Ersatz,
  soweit nicht im guten Glauben empfangen; Abzug, Raten, Stundung) verweist.
* § 11 Abs 2 und 3 GBGO (Rückforderung zu Unrecht entrichteter Leistungen, Leistung trotz Verjährung).
-/

-- Modultabelle: § 16 Abs 1 NÖ GBezG, § 11 Abs 1 und 4 GBGO | `noeGBezG_verjaehrt_rechtzeitig`

namespace AustrianLawLean.NOeGBezG.Verjaehrung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende Grundlagen.Wertung

/-- Wurde am Tag `geltend` innerhalb der drei Jahre ab `ereignis` geltend gemacht (§ 11 Abs 1 GBGO)? `offen`, wenn das
    rechnerische Ende auf einen freien Tag fällt und `geltend` zwischen ihm und dem nächsten Werktag liegt. -/
def innerhalbDreiJahren (ereignis geltend : Datum) : Wertung :=
  (Ende.aus (Datum.plusJahre ereignis 3).toTag (endeAvgOderArt5 (Datum.plusJahre ereignis 3)).spaet).rechtzeitig geltend.toTag

/-- @key 20000131/p16@LNO40002073/abs1
    @key 20000751/p11@LNO40006979/abs1
    @key 20000751/p11@LNO40006979/abs4
    @nicht-modelliert 20000751/p11@LNO40006979/abs2: Rückforderung zu Unrecht entrichteter Leistungen, Folge: drei Jahre ab Entrichtung
    @nicht-modelliert 20000751/p11@LNO40006979/abs3: Leistung trotz Verjährung, Folge: keine Rückforderung
    Ist der Anspruch verjährt, der am `geltend` erstmals geltend gemacht wird? `ereignis` ist der Tag, an dem die
    anspruchsbegründende Leistung erbracht oder der Aufwand entstanden ist; `hemmung` sagt, ob nach bürgerlichem Recht eine
    Hemmung oder Unterbrechung eingetreten ist (§ 11 Abs 4 GBGO). -/
def verjaehrt (ereignis geltend : Datum) (hemmung : Wertung) : Wertung :=
  match innerhalbDreiJahren ereignis geltend, hemmung with
  | .ja, _ => .nein
  | .nein, .nein => .ja
  | _, _ => .offen

/-- Rechtzeitig geltend gemacht ist nicht verjährt, gleich ob gehemmt wurde. -/
theorem noeGBezG_verjaehrt_rechtzeitig (e g : Datum) (h : Wertung) (hr : innerhalbDreiJahren e g = .ja) :
    verjaehrt e g h = .nein := by
  unfold verjaehrt
  rw [hr]

/-- Rückstand aus einer laufenden Pension: Lesart je Monatsrate (`rate`) gegen Gegenlesart für den Anspruch im Ganzen
    (`stamm`). Gehen sie auseinander, ist das Ergebnis `offen`. -/
def rueckstandVerjaehrt (stamm rate geltend : Datum) (hemmung : Wertung) : Wertung :=
  if verjaehrt rate geltend hemmung = verjaehrt stamm geltend hemmung then verjaehrt rate geltend hemmung else .offen

/-- Beide Seiten der Dreijahresgrenze (Freitag, 15. März 2024, bis Montag, 15. März 2027). Eine Hemmung macht aus einem
    abgelaufenen Lauf `offen`, eine offene ebenso. -/
example : verjaehrt ⟨2024, 3, 15⟩ ⟨2027, 3, 15⟩ .nein = .nein ∧ verjaehrt ⟨2024, 3, 15⟩ ⟨2027, 3, 16⟩ .nein = .ja ∧
    verjaehrt ⟨2024, 3, 15⟩ ⟨2027, 3, 16⟩ .ja = .offen ∧ verjaehrt ⟨2024, 3, 15⟩ ⟨2027, 3, 16⟩ .offen = .offen ∧
    verjaehrt ⟨2024, 3, 15⟩ ⟨2027, 3, 15⟩ .ja = .nein := by
  decide +kernel

/-- Samstag, Sonntag, Feiertag: Das rechnerische Ende ist Samstag, 6. März 2027; bis dahin rechtzeitig, am Montag, 8. März,
    `offen`, am Dienstag verjährt. Der 1. Mai 2027 (Samstag) rückt auf Montag, 3. Mai. -/
example : verjaehrt ⟨2024, 3, 6⟩ ⟨2027, 3, 6⟩ .nein = .nein ∧ verjaehrt ⟨2024, 3, 6⟩ ⟨2027, 3, 8⟩ .nein = .offen ∧
    verjaehrt ⟨2024, 3, 6⟩ ⟨2027, 3, 9⟩ .nein = .ja ∧ verjaehrt ⟨2024, 5, 1⟩ ⟨2027, 5, 3⟩ .nein = .offen ∧
    verjaehrt ⟨2024, 5, 1⟩ ⟨2027, 5, 4⟩ .nein = .ja := by
  decide +kernel

/-- Abfindung nach Ausscheiden am 31. März 1997, erstmals 2027 geltend gemacht: ohne Hemmung oder Unterbrechung verjährt. -/
example : verjaehrt ⟨1997, 3, 31⟩ ⟨2027, 1, 4⟩ .nein = .ja := by
  decide +kernel

/-- Raten: eine alte Rate ist in beiden Lesarten verjährt (`ja`), eine junge bei altem Anspruch je nach Lesart (`offen`), bei
    jungem Anspruch in beiden nicht (`nein`). -/
example : rueckstandVerjaehrt ⟨2008, 2, 1⟩ ⟨2008, 2, 1⟩ ⟨2027, 1, 4⟩ .nein = .ja ∧
    rueckstandVerjaehrt ⟨2008, 2, 1⟩ ⟨2026, 12, 1⟩ ⟨2027, 1, 4⟩ .nein = .offen ∧
    rueckstandVerjaehrt ⟨2025, 2, 1⟩ ⟨2026, 12, 1⟩ ⟨2027, 1, 4⟩ .nein = .nein := by
  decide +kernel

end AustrianLawLean.NOeGBezG.Verjaehrung
