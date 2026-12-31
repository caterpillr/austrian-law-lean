import AustrianLawLean.StmkPSMG.Aufzeichnungen

/-!
# Salzburger Pflanzenschutzmittelgesetz 2014: Spritztagebuch (§ 3a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Pflanzenschutzmittelgesetz 2014 (Gesetzesnummer `20000878`), § 3a in der Fassung
`LSB40030718` (seit 1. Juli 2026). Die Fassung davor (`LSB40030303`, 1. Jänner bis 30. Juni 2026) unterscheidet sich in den
Abs 1 bis 4 nur in der Schreibweise der Personenbezeichnungen.

Zitate (wörtlich):
* **§ 3a Abs 1:** „Die beruflichen Verwender und Verwenderinnen von Pflanzenschutzmitteln haben Aufzeichnungen gemäß Art 67 Abs 1
  der Verordnung (EG) Nr 1107/2009 sowie der Durchführungsverordnung (EU) 2023/564 zu führen.“
* **§ 3a Abs 3:** „Die Aufzeichnungen sind für Verwendungen von Pflanzenschutzmitteln, die ab dem 1. Jänner 2027 stattfinden,
  elektronisch in einem maschinenlesbaren Format im Sinn des Art 2 Z 13 der Richtlinie (EU) 2019/1024 zu erstellen bzw in ein solches
  Format umzuwandeln.“
* **§ 3a Abs 4:** „Die Aufzeichnungen haben unverzüglich zu erfolgen. Werden die Aufzeichnungen nicht direkt im vorgeschriebenen
  elektronischen Format erstellt, hat die Umwandlung in ein solches Format spätestens 30 Tage nach dem Datum der Verwendung des
  Pflanzenschutzmittels stattzufinden. Abweichend davon gilt für Verwendungen von Pflanzenschutzmitteln, die vor dem 1. Jänner 2030
  stattfinden, dass die Umwandlung auch zu einem späteren Zeitpunkt, aber jedenfalls vor dem 31. Jänner des der Verwendung folgenden
  Jahres, erfolgen kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 3a gilt seit 1. Jänner 2026 (§ 29 Abs 13); für frühere Verwendungen geben die Funktionen `offen`.

## Rechtsprechung

Abgefragt im RIS (Titel „Salzburger Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026; Suchworte zu Aufzeichnungen, Bescheinigung und Beschlagnahme bei Lvwg und Vwgh,
31. 12. 2026): keine Entscheidung mit
diesem Gesetz als Fundstelle.

## Lesarten

* **„vor dem 31. Jänner“:** Der letzte Tag ist der 30. Jänner, wie in der Steiermark (`StmkPSMG.Aufzeichnungen.umwandlungsfrist`,
  hier mitverwendet). Fällt er oder der 30. Tag auf einen freien Tag, ist der nächste Werktag `offen`.
* **Ab 2030:** 30 Tage nach der Verwendung.

## Befunde

* **2026 keine Pflicht zur Umwandlung (`sbg_2026_umwandlung_gilt_als_erfuellt`).**

## Nicht modelliert

* **§ 3a Abs 4 Satz 1:** wann eine Aufzeichnung „unverzüglich“ erfolgt ist; das Gesetz nennt keine Zahl von Tagen.
* **Art 67 der Verordnung (EG) Nr 1107/2009 und Durchführungsverordnung (EU) 2023/564:** Inhalt und Format. Aus Art 67 Abs 1
  ist nur die Dauer von mindestens drei Jahren übernommen (`sbgAufzubewahren`); § 3a selbst nennt keine Aufbewahrungsdauer.
* **§ 29 Abs 7:** Spritztagebücher nach dem Gesetz von 1991 (vier Jahre; abgelaufen).
-/

-- Modultabelle: § 3a Sbg. PflSchMG 2014 (Spritztagebuch: wer, elektronisches Format, Fristen) | `sbg_2026_umwandlung_gilt_als_erfuellt`

namespace AustrianLawLean.SbgPSMG.Aufzeichnungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StmkPSMG.Aufzeichnungen (umwandlungsfrist)

/-- Beginn des § 3a (1. Jänner 2026). -/
def geltungsbeginn : Datum := ⟨2026, 1, 1⟩

/-- **Wer Aufzeichnungen führen muss** (§ 3a Abs 1 und 2): berufliche Verwender und wer als Unternehmer von beruflichen Verwendern
    anwenden lässt.

@key p3a/abs1
@key p3a/abs2 -/
def sbgPflichtig (beruflicherVerwender alsUnternehmerAnwendenLassen : Bool) : Bool :=
  beruflicherVerwender || alsUnternehmerAnwendenLassen

/-- **Ist die Pflicht zur Umwandlung am Tag `t` noch nicht verletzt?** (§ 3a Abs 3 und 4)

@key p3a/abs3
@key p3a/abs4 -/
def sbgUmgewandeltRechtzeitig (direktElektronisch : Bool) (verwendung t : Datum) : Wertung :=
  if Datum.lt verwendung geltungsbeginn then .offen
  else if verwendung.jahr < 2027 then .ja
  else if direktElektronisch then .ja
  else match umwandlungsfrist verwendung with
    | none => .ja
    | some frist => Fristende.rechtzeitigMitOderOhneVerschiebung frist t

/-- **Muss am Tag `t` noch aufbewahrt werden?** § 3a Abs 1 verlangt die Aufzeichnungen gemäß Art 67 Abs 1 der Verordnung
(EG) Nr 1107/2009; danach führen berufliche Verwender sie „über mindestens drei Jahre“. Gerechnet ab der Verwendung bis zum
dritten Jahrestag. `nein` heißt: nach dieser Regel nicht mehr. Für Verwendungen vor dem Geltungsbeginn `offen`. -/
def sbgAufzubewahren (verwendung t : Datum) : Wertung :=
  if Datum.lt verwendung geltungsbeginn then .offen
  else if Datum.le t (verwendung.plusJahre 3) then .ja
  else .nein

/-- Für Verwendungen im Jahr 2026 ist nichts umzuwandeln. -/
theorem sbg_2026_umwandlung_gilt_als_erfuellt (v t : Datum) (h : v.jahr = 2026) (hb : Datum.lt v geltungsbeginn = false) :
    sbgUmgewandeltRechtzeitig false v t = .ja := by
  unfold sbgUmgewandeltRechtzeitig
  simp [hb, h]

example : sbgPflichtig false false = false ∧ sbgPflichtig true false = true ∧ sbgPflichtig false true = true := by decide

example : sbgUmgewandeltRechtzeitig false ⟨2026, 9, 1⟩ ⟨2028, 1, 1⟩ = .ja :=
  sbg_2026_umwandlung_gilt_als_erfuellt _ _ rfl (by decide)

/-- Verwendung 2027: 30. Jänner 2028 ist ein Sonntag, Montag, der 31., `offen`, danach `nein`. -/
example : sbgUmgewandeltRechtzeitig false ⟨2027, 5, 1⟩ ⟨2028, 1, 30⟩ = .ja ∧
    sbgUmgewandeltRechtzeitig false ⟨2027, 5, 1⟩ ⟨2028, 1, 31⟩ = .offen ∧
    sbgUmgewandeltRechtzeitig false ⟨2027, 5, 1⟩ ⟨2028, 2, 1⟩ = .nein ∧
    sbgUmgewandeltRechtzeitig true ⟨2027, 5, 1⟩ ⟨2028, 2, 1⟩ = .ja := by decide +kernel

/-- Ab 2030 zählen 30 Tage: Verwendung am Freitag, 1. März 2030. -/
example : sbgUmgewandeltRechtzeitig false ⟨2030, 3, 1⟩ ⟨2030, 3, 29⟩ = .ja ∧
    sbgUmgewandeltRechtzeitig false ⟨2030, 3, 1⟩ ⟨2030, 4, 2⟩ = .nein := by decide +kernel

example : sbgUmgewandeltRechtzeitig false ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ = .offen ∧
    sbgUmgewandeltRechtzeitig false ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = .ja := by decide +kernel

/-- Aufbewahrung: bis zum dritten Jahrestag der Verwendung `ja`, danach `nein`; vor dem Geltungsbeginn `offen`. -/
example : sbgAufzubewahren ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ = .ja ∧ sbgAufzubewahren ⟨2026, 1, 1⟩ ⟨2029, 1, 2⟩ = .nein ∧
    sbgAufzubewahren ⟨2026, 7, 1⟩ ⟨2028, 7, 2⟩ = .ja ∧ sbgAufzubewahren ⟨2025, 12, 31⟩ ⟨2026, 1, 2⟩ = .offen := by decide +kernel

end AustrianLawLean.SbgPSMG.Aufzeichnungen
