import AustrianLawLean.GKTG.Tarif
import AustrianLawLean.GKTG.Amtshandlungen

/-!
# Fragen: Gebühren des Notars als Gerichtskommissär

Beispielfragen an die Module zum Gerichtskommissionstarifgesetz (`GKTG/Tarif.lean`, `GKTG/Amtshandlungen.lean`). Beträge für
Amtshandlungen, die nach dem 30. April 2023 beendet werden (Verordnung BGBl. II Nr. 133/2023). Umsatzsteuer und Barauslagen
kommen nach § 10 GKTG dazu und sind in keiner Antwort enthalten. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Notargebuehren

/-! ## Notar im Verlassenschaftsverfahren -/

open GKTG.Tarif in
/-- **Frage:** Meine Mutter hat 100 000 Euro hinterlassen (Sparbuch und Wertpapiere, kein Hof, kein Unternehmen). Der Notar
    führt als Gerichtskommissär das ganze Verlassenschaftsverfahren durch. Kostet das mehr als 2 800 Euro? **Antwort:** Ja,
    2 810,80 Euro nach § 13 Abs 1 GKTG (Beträge seit 1. 5. 2023), ohne Umsatzsteuer und Barauslagen. Vor Mai 2023 wären es
    2 160,30 Euro gewesen. -/
theorem frage_100000 :
    2800 * 100 < gebuehr13 .vo2023 10000000 ∧ gebuehr13 .vo2023 10000000 = 281080 ∧
    gebuehr13 .vo2010 10000000 = 216030 := by decide

open GKTG.Tarif GKTG.Amtshandlungen in
/-- **Frage:** Mein Vater hinterließ 20 000 Euro auf dem Konto und 50 000 Euro Schulden. Wird die Gebühr des Notars nach
    dem Saldo berechnet, also null? **Antwort:** Nein. Nach § 3 Abs 1 GKTG wird vom Vermögen „ohne Abzug von Schulden“
    ausgegangen; die Gebühr für das ganze Verfahren beträgt 1 394,30 Euro, als gäbe es keine Schulden. Nur bei besonderer
    Härte kann das Gericht sie nach § 6 bis auf die Hälfte (697,20 Euro) herabsetzen; ob das zutrifft, ist eine Wertung. -/
theorem frage_ueberschuldet :
    gebuehr13 .vo2023 (bemessungsgrundlage ⟨2000000, [], 5000000⟩) = 139430 ∧
    ermaessigung6 139430 .ja .ja = .spielraum ⟨69720, 139430⟩ := by decide

open GKTG.Tarif in
/-- **Frage:** Die Verlassenschaft ist 5 090,01 Euro wert, einen Cent mehr als 5 090 Euro. Macht der Cent bei der Gebühr
    einen Unterschied? **Antwort:** Ja, 202,10 Euro: 585,50 Euro bei 5 090 Euro, 787,60 Euro bei 5 090,01 Euro. § 13 Abs 1 Z 8
    erhöht die Gebühr über 5 090 Euro „um 93,20 Euro und 36,20 Euro“ (seit 2023 145,50 und 56,60 Euro) auf einmal. -/
theorem frage_ein_cent :
    gebuehr13 .vo2023 509000 = 58550 ∧ gebuehr13 .vo2023 509001 = 78760 := by decide

open GKTG.Amtshandlungen in
/-- **Frage:** Nach dem Verlassenschaftsverfahren über 100 000 Euro taucht ein Sparbuch mit 5 000 Euro auf. Zahlen wir für
    die Nachtragsabhandlung nur den Unterschied der Gebühr für 105 000 und 100 000 Euro, also 55,40 Euro? **Antwort:** Nein.
    Bemessungsgrundlage ist nach § 12 Abs 1 GKTG allein das neu hervorgekommene Vermögen: 585,50 Euro. Die
    „Differenzmethode“ ist nach dem LG Klagenfurt (RKL0000125) seit 2008 nicht mehr gedeckt; eine Entscheidung des OGH dazu
    ist nicht bekannt. -/
theorem frage_nachtrag :
    nachtrag .vo2023 500000 = 58550 ∧ differenzmethode .vo2023 10000000 500000 = 5540 := by decide

open GKTG.Amtshandlungen in
/-- **Frage:** Meine Tante hinterließ nur 4 800 Euro auf einem Konto, ein Testament setzt mich als Erben ein, ins Grundbuch
    muss nichts eingetragen werden. Fällt die volle Gebühr von 585,50 Euro an? **Antwort:** Nein. Die Abhandlung unterbleibt
    (§ 153 Abs 1 AußStrG, wenn niemand die Fortsetzung beantragt), und der Notar bekommt für die Vorbereitung dieses
    Beschlusses 30 vH der Gebühr (§ 18 GKTG): 175,70 Euro, oder 192 Euro, wenn die Todesfallaufnahme gesondert zu entlohnen
    ist. -/
theorem frage_kleine_verlassenschaft :
    AussStrG.Verlassenschaftsverfahren.abhandlungUnterbleibt 480000 false false false = true ∧
    gebuehrUnterbleiben .vo2023 480000 true = 17570 ∧ gebuehrUnterbleiben .vo2023 480000 false = 19200 := by decide

open GKTG.Tarif in
/-- **Frage:** Kann die Gebühr für das ganze Verlassenschaftsverfahren nach § 13 Abs 1 GKTG je über 30 300 Euro steigen,
    wie groß das Vermögen auch ist? **Antwort:** Nein. Sie steigt nur bis zu einer Bemessungsgrundlage von 3 633 640 Euro
    und beträgt höchstens 30 275,20 Euro (vorbehaltlich einer Erhöhung nach § 5 GKTG bis zum Doppelten). -/
theorem frage_hoechstgebuehr (b : Nat) : gebuehr13 .vo2023 b ≤ 3027520 := by
  have h := gebuehr13_monoton .vo2023 (Nat.le_max_left b obergrenze13)
  rw [gebuehr13_ab_obergrenze .vo2023 (Nat.le_max_right b obergrenze13)] at h
  have : gebuehr13 .vo2023 obergrenze13 = 3027520 := by decide
  omega

end AustrianLawLean.Fragen.Notargebuehren
