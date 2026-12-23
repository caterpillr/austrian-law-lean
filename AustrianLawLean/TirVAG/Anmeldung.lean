import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage

/-!
# Tiroler Veranstaltungsgesetz 2003: Anmeldepflicht, Anmeldefristen, Strafrahmen (§§ 4, 6, 32)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208, Dokumentnummer LTI30000209 (Kopf); Kundmachung
„LGBl.Nr. 86/2003“, zuletzt geändert durch LGBl. Nr. 39/2025; Inkrafttreten 1. Dezember 2003. Die Paragraphen wurden
am 23. Dezember 2026 je Dokumentnummer gelesen (§ 4: LTI40052286, § 6: LTI40052288, § 32: LTI40049217). CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 4 Abs 1: „Öffentliche Veranstaltungen sind bei der nach § 25 Abs. 1 zuständigen Behörde anzumelden, soweit im Abs. 2
nichts anderes bestimmt ist.“

§ 4 Abs 2 (Satz 1): „Sofern bei einer Veranstaltung nicht mehr als 1.000 Besucher erwartet werden und eine
Beeinträchtigung der Erfordernisse nach § 3 erfahrungsgemäß nicht zu erwarten ist, bedürfen keiner Anmeldung:“, danach
eine Aufzählung der Ausnahmen (lit a bis c und weitere; Spielautomaten nur mit Einschränkung). Die Aufzählung wird hier
nicht Wort für Wort modelliert (siehe „Nicht modelliert“).

§ 6 Abs 2: „Die Anmeldung muss spätestens vier Wochen vor dem geplanten Beginn bei der Behörde eingelangt sein;
abweichend davon beträgt die Anmeldefrist a) für Veranstaltungen, zu denen mehr als 1.000 Personen gleichzeitig
erwartet werden, sechs Wochen, b) für die Darbietung von Straßenmusik eine Woche.“

§ 32 Abs 1: „Wer eine Veranstaltung entgegen dem Verbot nach § 19 Abs. 1 lit. c durchführt, begeht eine
Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 22.000,– Euro zu
bestrafen.“

§ 32 Abs 2: Verwaltungsübertretung, wer unter anderem den Verpflichtungen nach den §§ 5 Abs. 5, 10 Abs. 4, 11 Abs. 1 und 2,
12 Abs. 1 und 4, 13 Abs. 1 und 2, 14, 16 oder 17 nicht nachkommt oder eine Veranstaltung „entgegen dem Verbot nach § 19
Abs. 1 lit. a, b oder d durchführt“; „mit einer Geldstrafe bis zu 15.000,– Euro zu bestrafen.“ Hier wird nur der Betrag der
Abs 2 festgehalten; die Aufzählung ist nicht vollständig modelliert.

Rechtsprechung: nicht abgefragt in dieser Sitzung; die Abfrage zum Tiroler Gesetz steht im Bericht des Lesers (noch
ausstehend). Keine Rechtsauskunft. Siehe README.
## Geltungsbeginn

Das Gesetz (Kopf des RIS-Dokuments) ist am 1. Dezember 2003 in Kraft getreten (LGBl. Nr. 86/2003). § 33 Abs 1 Satz 1 ordnet an, dass
dieses Gesetz auf öffentliche Veranstaltungen anzuwenden ist; Satz 2 bestimmt, dass die bei Inkrafttreten anhängigen Verfahren
weiterzuführen sind;
§ 33 Abs 2 und 3 lassen rechtskräftige Bewilligungen und rechtmäßige Anmeldungen nach dem Tiroler Veranstaltungsgesetz 1982
fortbestehen. Die Fassung der §§ 4, 6 und 32 ist die geltende (Stand 23. 12. 2026). `gilt` gibt ab dem 1. Dezember 2003 eine Antwort,
ohne früheren Fassungen der Paragraphen nachzugehen: ob für einen älteren Stichtag ein früherer Wortlaut gilt, ist nicht
geprüft und deshalb bei den Funktionen als Lesart zu verstehen.

-/

-- Modultabelle: §§ 4, 6, 32 Tiroler Veranstaltungsgesetz 2003 | `anmeldefrist_vier_wochen`, `anmeldefrist_sechs_wochen`, `anmeldung_fristgerecht_grenze`

namespace AustrianLawLean.TirVAG.Anmeldung

open AustrianLawLean.Grundlagen

/-- Art der Veranstaltung für die Anmeldefrist nach § 6 Abs 2: die Grundfrist (vier Wochen), mehr als 1.000 gleichzeitig
erwartete Personen (lit a, sechs Wochen), Straßenmusik (lit b, eine Woche). Die Wahl zwischen lit a und lit b ist eine
Eingabe; wer sowohl Straßenmusik darbietet als auch mehr als 1.000 Personen erwartet, wird hier nicht unterschieden
(Lesart: die Frist des Gesetzes „abweichend davon“ hängt von einem der beiden Fälle ab; siehe Annahme 2). -/
inductive Art where
  | grund
  | strassenmusik
  deriving DecidableEq, Repr

/-- Nach § 4 Abs 2 Satz 1 ist eine Anmeldung nicht nötig, wenn höchstens 1.000 Besucher erwartet werden und eine
Beeinträchtigung der Erfordernisse nach § 3 nicht zu erwarten ist (Tatfragen als Eingaben); die Aufzählung der
Ausnahmen wird als Eingabe `ausnahmeListe` geführt. Lesart: Die Ausnahmen gelten nur innerhalb der Schwelle. -/
structure Veranstaltung where
  /-- Erwartete Besucher bzw. Teilnehmer gleichzeitig (Zahl, keine Rundung). -/
  besucher : Nat
  /-- Erwartete Beeinträchtigung der Erfordernisse nach § 3 (Tatfrage, Eingabe). -/
  beeintraechtigung : Bool
  /-- Trifft eine Ausnahme der Aufzählung des § 4 Abs 2 zu (Tatfrage, Eingabe, nicht modelliert). -/
  ausnahmeListe : Bool
  /-- Art für die Frist nach § 6 Abs 2. -/
  art : Art
  deriving Repr

/-- Die Anmeldefrist in Tagen (§ 6 Abs 2). Wochen zählt das Gesetz als Zeitraum von sieben Tagen. Für mehr als 1.000
erwartete Personen (lit a) sechs Wochen, sonst vier Wochen; Straßenmusik (lit b) eine Woche. Die Besucherzahl wird aus
`besucher` gelesen, nicht als eigene Eingabe. -/
def Veranstaltung.fristTage (v : Veranstaltung) : Nat :=
  match v.art with
  | .strassenmusik => 7
  | .grund => if 1000 < v.besucher then 42 else 28


/-- § 4 Abs 2 Satz 1 mit der Aufzählung als Eingabe: Die Anmeldung ist nötig, außer die Schwelle gilt und keine
Beeinträchtigung zu erwarten ist (dann ist die Anmeldung nur bei `ausnahmeListe = true` ausgenommen). -/
def anmeldepflichtig (v : Veranstaltung) : Bool :=
  !(v.besucher ≤ 1000 && !v.beeintraechtigung && v.ausnahmeListe)

/-- Geltung des Gesetzes: ab dem Inkrafttreten am 1. Dezember 2003 (Kopf). Davor gibt es keine Aussage des Modells. -/
def geltungsbeginn : Datum := { jahr := 2003, monat := 12, tag := 1 }

/-- Gilt das Modell für einen Stichtag? Ab 1. Dezember 2003 ja, sonst nicht. -/
def gilt (d : Datum) : Bool :=
  Datum.le geltungsbeginn d

/-- Der Tag `n` Tage vor `d` (kalendarisch rückwärts gezählt). -/
def rueckwaerts (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => Datum.vortag (rueckwaerts d n)

/-- Ein Tag, auf den eine Frist nach § 33 Abs 2 AVG verschoben werden kann: Samstag, Sonntag, Feiertag nach § 7 Abs 2
ARG, Karfreitag oder 24. Dezember. Für Daten ab dem Jahr 2000 gerechnet. -/
def fristendeNichtWerktag (d : Datum) : Bool :=
  d.jahr < 2000 || Datum.wochentag d == 5 || AustrianLawLean.ARG.Feiertage.istSonntag d
    || AustrianLawLean.ARG.Feiertage.istFeiertag d || (d.monat == 12 && d.tag == 24)
    || Datum.toTag d + 2 == AustrianLawLean.ARG.Feiertage.osterTag d.jahr

/-- Der erste Werktag ab `d` (höchstens `n` Schritte nach vorn). -/
def naechsterWerktag (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => if fristendeNichtWerktag d then naechsterWerktag (Datum.folgetag d) n else d

/-- § 6 Abs 2: Die Anmeldung ist rechtzeitig (`ja`), wenn sie spätestens am rechnerischen Tag `tage` Tage vor dem Beginn
eingelangt ist. Fällt der rechnerische Tag auf einen Nichtwerktag, kann eine Verschiebung nach § 33 Abs 2 AVG bis zum
nächsten Werktag reichen (Annahme 3): dann `offen`, sonst `nein`. Vor dem Jahr 2000 und ohne Geltung: `offen`. -/
def rechtzeitigStatus (tage : Nat) (beginn anmeldung : Datum) : Grundlagen.Wertung.Wertung :=
  if !gilt beginn then .offen
  else
    let rechnerisch := rueckwaerts beginn tage
    if Datum.le anmeldung rechnerisch then .ja
    else if fristendeNichtWerktag rechnerisch && Datum.le anmeldung (naechsterWerktag rechnerisch 14) then .offen
    else .nein

/-- Ist die Anmeldung für die Veranstaltung rechtzeitig (Art und Frist aus § 6 Abs 2)? -/
def rechtzeitig (v : Veranstaltung) (beginn anmeldung : Datum) : Grundlagen.Wertung.Wertung :=
  rechtzeitigStatus v.fristTage beginn anmeldung

/-- Strafrahmen in Cent nach § 32 Abs 1 (Verbot nach § 19 Abs 1 lit c). -/
def strafeAbs1Cent : Nat := 2200000

/-- Strafrahmen in Cent nach § 32 Abs 2. -/
def strafeAbs2Cent : Nat := 1500000

/-! ## Annahmen und Lesarten

1. **Lesart Schwelle (§ 4 Abs 2):** „nicht mehr als 1.000 Besucher“ heißt, dass 1.000 selbst noch unter die Schwelle
   fällt; 1.001 nicht mehr. § 6 Abs 2 lit a sagt „mehr als 1.000 Personen“, dasselbe Maß.
2. **Lesart abweichende Frist:** Der Satz „abweichend davon“ in § 6 Abs 2 gilt für lit a und lit b getrennt. Das Modell
   nimmt eine Art und nicht beide Fälle zugleich; eine Veranstaltung mit mehr als 1.000 Personen und Straßenmusik ist
   nicht modelliert (offen, welche Frist dann gilt).
3. **Verschiebung offen:** Die Frist wird rückwärts vom Beginn gerechnet (`rueckwaerts`). Fällt der rechnerische Tag auf einen
   Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, kann nach § 33 Abs 2 AVG bis zum nächsten Werktag verschoben
   werden; ob das hier gilt, ist offen. Anmeldungen bis zu diesem Werktag sind dann `offen`, spätere `nein`.
4. **Wochen zu sieben Tagen:** Wochen sind hier kalendarische Wochen von sieben Tagen.

## Befunde

* **Die Frist für eine Veranstaltung mit mehr als 1.000 Personen ist länger als die Grundfrist:** sechs statt vier Wochen,
  also 42 statt 28 Tage vor dem Beginn (`anmeldefrist_sechs_wochen`).
* **Die Schwelle ist eine Zahl, die genau auf 1.000 liegt:** Bei 1.000 Besuchern ist die Anmeldung nicht nötig, wenn
  die Ausnahmen zutreffen; bei 1.001 ist sie nötig (`schwelle_1000_1001`).

## Nicht modelliert

* Die Aufzählung der Ausnahmen des § 4 Abs 2 (lit a: Veranstaltungen in Gebäuden mit passendem Verwendungszweck, lit b:
  gemeinnützige und ähnliche Zwecke, lit c: Spielautomaten nur in den genannten Fällen, weitere) ist als Tatfrage eingegeben
  (`ausnahmeListe`), nicht ausgewertet.
* § 4 Abs 3 (Zweifelsfeststellung durch Bescheid), § 6 Abs 1, Abs 3 und Abs 4 (Form, Unterlagen, elektronische Anmeldung), § 6a
  (sicherheits- und rettungstechnisches Konzept ab mehr als 1.500 gleichzeitigen Besuchern, § 6a), § 6b und § 13 (Behebung von Mängeln). Nicht erfasst sind außerdem § 32 Abs 2 lit a (ohne Anmeldung oder trotz Untersagung, bis 15.000 €) und Abs 3 (Auffangrahmen bis 5.000 €); die Brauchtums-Ausnahme des § 4 Abs 2 lit e (Straßenmusik) ist nicht geprüft.
* § 19 (Verbote, etwa Glücksspielautomaten nach lit c) und § 32 Abs 2 im Einzelnen: nur die Strafbeträge sind festgehalten.
* § 25 (Zuständigkeit der Behörde): nicht geprüft; die Frist gilt für „die nach § 25 Abs. 1 zuständige Behörde“.
* § 33 Abs 2 und 3 (Übergangsrecht: Bewilligungen und Anmeldungen nach dem Tiroler Veranstaltungsgesetz 1982 gelten
  fort): das Modell gilt für Veranstaltungen nach der Fassung 2003, nicht für ältere Rechtsverhältnisse.

Keine Rechtsauskunft. Siehe README.
-/

/-- § 6 Abs 2: Grundfrist vier Wochen, eine Veranstaltung um 2027-06-15: die Anmeldung spätestens am 2027-05-18. -/
def beispielBeginn : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Vier Wochen vor dem 15. Juni 2027 ist der 18. Mai 2027: am 18. Mai rechtzeitig, am 19. Mai nicht mehr. -/
theorem anmeldefrist_vier_wochen :
    rechtzeitig { besucher := 200, beeintraechtigung := false, ausnahmeListe := false, art := .grund } beispielBeginn
      { jahr := 2027, monat := 5, tag := 18 } = .ja ∧
    rechtzeitig { besucher := 200, beeintraechtigung := false, ausnahmeListe := false, art := .grund } beispielBeginn
      { jahr := 2027, monat := 5, tag := 19 } = .nein := by
  decide +kernel

/-- § 6 Abs 2 lit a: bei mehr als 1.000 erwarteten Personen (1.500) sechs Wochen, also 42 Tage: am 4. Mai 2027 rechtzeitig,
am 5. Mai nicht mehr. -/
theorem anmeldefrist_sechs_wochen :
    rechtzeitig { besucher := 1500, beeintraechtigung := false, ausnahmeListe := false, art := .grund }
      beispielBeginn { jahr := 2027, monat := 5, tag := 4 } = .ja ∧
    rechtzeitig { besucher := 1500, beeintraechtigung := false, ausnahmeListe := false, art := .grund }
      beispielBeginn { jahr := 2027, monat := 5, tag := 5 } = .nein := by
  decide +kernel

/-- Die Grenze der Schwelle: bei genau 1.000 Besuchern, ohne Beeinträchtigung und in einer Ausnahme der Aufzählung, ist
keine Anmeldung nötig; bei 1.001 Besuchern schon. -/
theorem schwelle_1000_1001 :
    anmeldepflichtig { besucher := 1000, beeintraechtigung := false, ausnahmeListe := true, art := .grund } = false ∧
    anmeldepflichtig { besucher := 1001, beeintraechtigung := false, ausnahmeListe := true, art := .grund } = true := by
  decide +kernel

/-- Fällt der rechnerische Tag auf einen Samstag (12. Juni 2027, Beginn 10. Juli 2027), ist eine Anmeldung am
12. Juni rechtzeitig; am 13. Juni (Sonntag) und 14. Juni (Montag, nächster Werktag) ist sie offen; am 15. Juni nicht mehr
(ein Werktag nach dem Samstag, Verschiebung nur bis dorthin). -/
theorem frist_samstag_offen :
    rechtzeitig { besucher := 200, beeintraechtigung := false, ausnahmeListe := false, art := .grund }
      { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 12 } = .ja ∧
    rechtzeitig { besucher := 200, beeintraechtigung := false, ausnahmeListe := false, art := .grund }
      { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 13 } = .offen ∧
    rechtzeitig { besucher := 200, beeintraechtigung := false, ausnahmeListe := false, art := .grund }
      { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 14 } = .offen ∧
    rechtzeitig { besucher := 200, beeintraechtigung := false, ausnahmeListe := false, art := .grund }
      { jahr := 2027, monat := 7, tag := 10 } { jahr := 2027, monat := 6, tag := 15 } = .nein := by
  decide +kernel

/-- Grenzsatz: ein Tag vor der Frist ist rechtzeitig, der Tag nach der Frist nicht; für eine Straßenmusik (eine Woche)
gilt dasselbe bei sieben Tagen. -/
theorem anmeldung_fristgerecht_grenze :
    rechtzeitig { besucher := 5, beeintraechtigung := false, ausnahmeListe := false, art := .strassenmusik }
      beispielBeginn { jahr := 2027, monat := 6, tag := 8 } = .ja ∧
    rechtzeitig { besucher := 5, beeintraechtigung := false, ausnahmeListe := false, art := .strassenmusik }
      beispielBeginn { jahr := 2027, monat := 6, tag := 9 } = .nein := by
  decide +kernel

/-- Der Strafrahmen nach § 32 Abs 1 ist höher als nach Abs 2. -/
theorem strafe_abs1_hoeher : strafeAbs2Cent < strafeAbs1Cent := by
  decide +kernel

end AustrianLawLean.TirVAG.Anmeldung
