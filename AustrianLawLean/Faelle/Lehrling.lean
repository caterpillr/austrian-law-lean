import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.ABGB.Testierfaehigkeit
import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.FSG.Mindestalter
import AustrianLawLean.JGG.Strafmuendigkeit
import AustrianLawLean.KJBG.Altersgrenzen
import AustrianLawLean.NRWO.Wahlrecht

/-!
# Fall 2.3: Lukas' Lehre und sein 16. Geburtstag

## Sachverhalt

Lukas ist am 15. Mai 2010 geboren und hat die allgemeine Schulpflicht abgeschlossen. Am 15. Mai 2026 —
genau an seinem 16. Geburtstag — will er eine Lehre als Elektriker beginnen (950 Euro Lehrlingsentschädigung
im Monat) und sich von seinem ersparten eigenen Einkommen ein gebrauchtes Moped (Klasse AM) um 1 400 Euro
kaufen. Seine Eltern sind gegen die Lehre und verweigern jede Zustimmung zum Mopedkauf.

Darf Lukas am 15. Mai 2026 den Lehrvertrag allein abschließen? Wie wäre es bei einem gewöhnlichen
Nebenjob? Wenn die Eltern der Lehre zugestimmt haben und er die 1 400 Euro aus seiner
Lehrlingsentschädigung anspart: Ist der Mopedkauf ohne Eltern wirksam? Darf er am selben Tag wählen,
einen Moped- oder A1-Führerschein erwerben, heiraten oder ein eigenhändiges Testament schreiben? Und
wie sah es genau zwei Jahre früher aus — an seinem 14. Geburtstag, dem 15. Mai 2024 — bei einer
gerichtlich strafbaren Handlung?

## Was der Fall zeigt

Ein einziger Lebenslauf durchquert acht Module des Bundesrechts: Lebensalter (§§ 902, 903 ABGB),
Geschäftsfähigkeit (§§ 170, 171 ABGB), Testierfähigkeit (§ 569 ABGB), Ehefähigkeit (§ 1 EheG),
Führerscheinrecht (§§ 6, 19 FSG), Kinder- und Jugendlichenbeschäftigung (§§ 2, 3 KJBG), Wahlrecht
(Art 26 B-VG, § 21 NRWO) und Jugendstrafrecht (§§ 1, 4 JGG samt OGH RS0103987).

Besonders deutlich wird ein doppelter Kontrast:
* **Lehrvertrag vs. gewöhnlicher Dienstvertrag (§ 171 ABGB):** Mit 16 darf Lukas einen gewöhnlichen
  Dienstvertrag selbst abschließen, einen Lehrvertrag aber *nicht* ohne seine Eltern. Über das
  Einkommen aus einer genehmigten Lehre darf er dann wieder ohne Eltern verfügen (§ 170 Abs 2 ABGB) —
  aber nur, solange die Befriedigung seiner Lebensbedürfnisse nicht gefährdet wird
  (`mopedkauf_entscheidet_lebensbeduerfnisse`).
* **Geburtstag im Zivilrecht vs. Jugendstrafrecht:** Am 15. Mai 2024 (14. Geburtstag) war Lukas nach
  § 903 Satz 1 ABGB schon 14 und zivilrechtlich mündig, nach OGH RS0103987 im JGG aber erst am
  16. Mai 2024 strafmündig (`vierzehnter_geburtstag_strafrecht`).

## Verwendete Normen

RIS, geltende Fassung am 3. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in den jeweils
importierten Modulen.

* §§ 902 Abs 2, 903 ABGB (NOR12018626, NOR12018627): Fristende und Rechtserwerb am Anfang des Tages.
* §§ 21 Abs 2, 170, 171, 865 ABGB (NOR40192976, NOR40146782, NOR40146783, NOR40193077): Mündigkeit,
  freie Verfügung über eigenes Einkommen, selbständiger Dienstvertrag mit Ausnahme von Lehrverträgen.
* §§ 566, 569 ABGB (NOR40172845, NOR40279765) samt OGH RS0021949: Testierfähigkeit Minderjähriger.
* § 1 EheG (NOR40270601, in Kraft seit 1. August 2025): Ehefähigkeit erst ab Volljährigkeit.
* §§ 6 Abs 1, 19 Abs 1 FSG (NOR40188561, NOR40277409): Mindestalter für AM (15), A1 (16), L17 (17,
  Ausbildung ab 15,5) und B (18).
* §§ 2, 3 KJBG 1987 (NOR40044558, NOR12113234): Kind vs. Jugendlicher.
* Art 26 Abs 1 und 4 B-VG (NOR40188240), § 21 NRWO 1992 (NOR40245532): aktives und passives Wahlrecht.
* §§ 1, 4 JGG 1988 (NOR40221713, NOR40093020) samt OGH RS0103987 (`ECLI:AT:OGH0002:1996:RS0103987`):
  Strafmündigkeit erst mit Ablauf des 14. Geburtstages.

## Nicht modelliert

* Ob der Kauf eines Mopeds um 1 400 Euro bei 950 Euro monatlicher Lehrlingsentschädigung die
  Befriedigung der Lebensbedürfnisse gefährdet (§ 170 Abs 2 ABGB): Wertung im Einzelfall, daher ein
  Parameter (`lebensbeduerfnisseNichtGefaehrdet`).
* Das vorzeitige Lösungsrecht der Eltern aus wichtigen Gründen (§ 171 Satz 2 ABGB) und die
  Bestimmungen des Berufsausbildungsgesetzes (BAG) zum Lehrvertrag.
* Eigentumserwerb am Moped, Anmeldung, Versicherung und Straßenverkehrsrecht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Lehrling

open Grundlagen ABGB.Geschaeftsfaehigkeit ABGB.Testierfaehigkeit

/-- Geburtsdatum von Lukas: 15. Mai 2010. -/
def geburtLukas : Datum := ⟨2010, 5, 15⟩

/-- Lukas' 16. Geburtstag: 15. Mai 2026. -/
def sechzehnterGeburtstag : Datum := ⟨2026, 5, 15⟩

/-- Lukas' 14. Geburtstag: 15. Mai 2024. -/
def vierzehnterGeburtstag : Datum := ⟨2024, 5, 15⟩

/-- Der Tag nach dem 14. Geburtstag: 16. Mai 2024. -/
def tagNachVierzehntem : Datum := ⟨2024, 5, 16⟩

/-- Lebensalter von Lukas am 15. Mai 2026 nach Zivilrecht (§ 903 Satz 1 ABGB). -/
def alterAm16 : Nat := Datum.lebensalter geburtLukas sechzehnterGeburtstag

/-- Offene Umstände beim Mopedkauf (1 400 Euro sind kein Alltagsgeschäft des täglichen Lebens). -/
structure Kaufumstaende where
  alter : Nat
  elternGenehmigen : Bool
  /-- Das Geld stammt aus eigenem Erwerb (Lehrlingsentschädigung), und der Kauf gefährdet die
      Befriedigung der Lebensbedürfnisse nicht (§ 170 Abs 2 ABGB). -/
  ausEigenemErwerbOhneGefaehrdung : Bool
  deriving DecidableEq, Repr

/-- Der Mopedkauf als Geschäft im Sinn der §§ 170, 865 ABGB. -/
def mopedkauf (u : Kaufumstaende) : Geschaeft :=
  { alter := u.alter, genehmigt := u.elternGenehmigen, nurVorteil := false,
    freieVerfuegung := u.ausEigenemErwerbOhneGefaehrdung,
    alltagsgeschaeft := false, erfuellt := false }

/-- **Frage:** Wie alt ist Lukas an seinem 16. Geburtstag nach Zivilrecht, und gilt er nach dem KJBG
    schon als Jugendlicher (nicht mehr als Kind)?
    **Antwort:** Ja, er ist am 15. Mai 2026 nach § 903 Satz 1 ABGB bereits 16 Jahre alt. Da er 15
    vollendet und die Schulpflicht abgeschlossen hat, gilt er nach § 3 KJBG als Jugendlicher und nicht
    mehr als Kind. -/
theorem frage_alter_und_kjbg :
    alterAm16 = 16 ∧ KJBG.Altersgrenzen.status alterAm16 true = .jugendlicher := by
  decide

/-- **Frage:** Darf Lukas den Lehrvertrag als Elektriker mit 16 allein abschließen, ohne dass seine
    Eltern zustimmen?
    **Antwort:** Nein. § 171 ABGB erlaubt mündigen Minderjährigen zwar den selbständigen Abschluss
    eines Dienstvertrags, nimmt aber Lehr- und sonstige Ausbildungsverträge ausdrücklich aus. Für die
    Lehre braucht er bis 18 die Genehmigung seiner Eltern; einen gewöhnlichen Nebenjob dürfte er
    dagegen selbst vereinbaren. -/
theorem frage_lehrvertrag_vs_nebenjob :
    dienstvertragWirksam alterAm16 .lehrOderAusbildung false = false ∧
    dienstvertragWirksam alterAm16 .lehrOderAusbildung true = true ∧
    dienstvertragWirksam alterAm16 .dienstvertrag false = true := by
  decide

/-- **Frage:** Die Eltern haben der Lehre zugestimmt; Lukas spart 1 400 Euro aus seiner
    Lehrlingsentschädigung und kauft ohne Eltern das Moped. Ist der Kaufvertrag wirksam?
    **Antwort:** Genau dann, wenn der Kauf die Befriedigung seiner Lebensbedürfnisse nicht gefährdet
    (§ 170 Abs 2 ABGB). Das ist eine Wertung im Einzelfall. Gefährdet der Kauf seine Lebensbedürfnisse,
    bleibt er ohne Zustimmung der Eltern unwirksam. -/
theorem mopedkauf_entscheidet_lebensbeduerfnisse (ohneGefaehrdung : Bool) :
    (mopedkauf ⟨alterAm16, false, ohneGefaehrdung⟩).wirksam = ohneGefaehrdung := by
  cases ohneGefaehrdung <;> decide

/-- **Frage:** Was wäre, wenn Lukas denselben Mopedkauf ohne Eltern schon mit 13 aus erspartem Geld
    tätigen wollte?
    **Antwort:** Nein, auch dann nicht, wenn seine Lebensbedürfnisse nicht gefährdet sind: § 170 Abs 2
    ABGB gilt erst nach erreichter Mündigkeit (ab 14). -/
theorem variante_dreizehn_kein_170_abs2 :
    (mopedkauf ⟨13, false, true⟩).wirksam = false := by
  decide

/-- **Frage:** Welche Führerscheine darf Lukas mit 16 machen?
    **Antwort:** Mit 16 erreicht er das Mindestalter für Moped (Klasse AM, ab 15) und Leichtmotorrad
    (Klasse A1, ab 16), und er darf bereits die L17-Ausbildung für Klasse B beginnen (ab 15 Jahren und
    6 Monaten, § 19 Abs 1 FSG). Für den L17-Führerschein selbst (ab 17) und die reguläre Klasse B
    (ab 18) ist er noch zu jung. -/
theorem frage_fuehrerschein :
    FSG.Mindestalter.alterGenuegt .AM alterAm16 = true ∧
    FSG.Mindestalter.alterGenuegt .A1 alterAm16 = true ∧
    FSG.Mindestalter.ausbildungsbeginnMonate .B { l17 := true } ≤ alterAm16 * 12 ∧
    FSG.Mindestalter.alterGenuegt .B alterAm16 { l17 := true } = false ∧
    FSG.Mindestalter.alterGenuegt .B alterAm16 = false := by
  decide

/-- **Frage:** Darf Lukas an seinem 16. Geburtstag (als österreichischer Staatsbürger ohne
    Wahlausschluss) den Nationalrat wählen — und darf er kandidieren oder heiraten?
    **Antwort:** Wählen darf er (Art 26 Abs 1 B-VG, § 21 NRWO). Kandidieren (Art 26 Abs 4 B-VG) und
    heiraten (§ 1 EheG, seit 1. August 2025 ohne Ausnahme) darf er erst mit 18. -/
theorem frage_wahl_und_ehe :
    NRWO.Wahlrecht.wahlberechtigt ⟨true, alterAm16, false⟩ = true ∧
    NRWO.Wahlrecht.waehlbar ⟨true, alterAm16, false⟩ = false ∧
    EheG.Ehefaehigkeit.ehefaehig alterAm16 true = false := by
  decide

/-- **Frage:** Darf Lukas mit 16 zu Hause ein eigenhändiges Testament schreiben?
    **Antwort:** Nein. Als mündiger Minderjähriger kann er außerhalb eines Notfalls (§ 584) nur
    mündlich vor einem Notar testieren, und der Notar muss seine Prüfung im Protokoll festhalten
    (§ 569 ABGB, OGH RS0021949). -/
theorem frage_testament :
    Testament.wirksam ⟨alterAm16, true, .eigenhaendig, false, false⟩ = false ∧
    Testament.wirksam ⟨alterAm16, true, .muendlichNotar, false, false⟩ = false ∧
    Testament.wirksam ⟨alterAm16, true, .muendlichNotar, true, false⟩ = true := by
  decide

/-- **Frage:** Rückblick: Hätte Lukas genau an seinem 14. Geburtstag (15. Mai 2024) eine gerichtlich
    strafbare Handlung begangen, wäre er nach dem JGG schon strafmündig gewesen?
    **Antwort:** Nein. Zivilrechtlich galt das 14. Lebensjahr nach § 903 Satz 1 ABGB schon am Anfang
    des 15. Mai 2024 als vollendet. Im Jugendstrafrecht beginnt die Strafmündigkeit nach OGH RS0103987
    aber erst mit Ablauf des 14. Geburtstages — also am 16. Mai 2024. -/
theorem vierzehnter_geburtstag_strafrecht :
    Datum.vollendetAmAnfang geburtLukas vierzehnterGeburtstag 14 = true ∧
    JGG.Strafmuendigkeit.strafmuendigAmTag geburtLukas vierzehnterGeburtstag = false ∧
    JGG.Strafmuendigkeit.strafmuendigAmTag geburtLukas tagNachVierzehntem = true := by
  decide

/-- **Frage:** Satz über alle Varianten des Mopedkaufs: Wann ist der Kauf ohne Genehmigung der Eltern
    überhaupt wirksam?
    **Antwort:** Genau dann, wenn Lukas entweder schon volljährig ist (ab 18) oder mündig (ab 14) und
    der Kauf aus eigenem Erwerb seine Lebensbedürfnisse nicht gefährdet (§ 170 Abs 2 ABGB). -/
theorem kauf_ohne_eltern_charakterisierung (u : Kaufumstaende) (hg : u.elternGenehmigen = false) :
    (mopedkauf u).wirksam = true ↔
      18 ≤ u.alter ∨ (14 ≤ u.alter ∧ u.ausEigenemErwerbOhneGefaehrdung = true) := by
  cases hf : u.ausEigenemErwerbOhneGefaehrdung
  · simp only [mopedkauf, Geschaeft.wirksam, hg, hf, minderjaehrig, Bool.or_false, Bool.and_false,
      Bool.not_eq_true', decide_eq_false_iff_not, Bool.false_eq_true, and_false, or_false]
    omega
  · simp only [mopedkauf, Geschaeft.wirksam, hg, hf, minderjaehrig, unmuendig, Bool.or_false,
      Bool.and_false, Bool.and_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not,
      and_true]
    omega

end AustrianLawLean.Faelle.Lehrling
