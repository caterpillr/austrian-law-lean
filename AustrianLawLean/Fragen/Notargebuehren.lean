import AustrianLawLean.GKTG.Tarif
import AustrianLawLean.GKTG.Amtshandlungen
import AustrianLawLean.GKTG.Zahlung
import AustrianLawLean.GKTG.Sonderfaelle

/-!
# Fragen: Gebühren des Notars als Gerichtskommissär

Beispielfragen an die Module zum Gerichtskommissionstarifgesetz (`GKTG/Tarif.lean`, `GKTG/Amtshandlungen.lean`,
`GKTG/Zahlung.lean`, `GKTG/Sonderfaelle.lean`). Beträge für
Amtshandlungen, die nach dem 30. April 2023 beendet werden (Verordnung BGBl. II Nr. 133/2023). Umsatzsteuer und Barauslagen
kommen nach § 10 GKTG dazu und sind in keiner Antwort enthalten. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Notargebuehren

/-! ## Notar im Verlassenschaftsverfahren -/

open GKTG.Tarif in
/-- **Frage:** Meine Mutter hat 100 000 Euro hinterlassen (Sparbuch und Wertpapiere, kein Hof, kein Unternehmen). Der Notar
    führt als Gerichtskommissär das ganze Verlassenschaftsverfahren durch. Kostet das mehr als 2 800 Euro? **Antwort:** Ja,
    2 810,80 Euro nach § 13 Abs 1 GKTG (Beträge für Amtshandlungen, die nach dem 30. 4. 2023 beendet werden), ohne Umsatzsteuer
    und Barauslagen und ohne Erhöhung nach § 5. Wäre das Verfahren zwischen August 2010 und April 2023 beendet worden, wären
    es 2 160,30 Euro gewesen. -/
theorem frage_100000 :
    2800 * 100 < gebuehr13 .vo2023 10000000 ∧ gebuehr13 .vo2023 10000000 = 281080 ∧
    gebuehr13 .vo2010 10000000 = 216030 := by decide

open GKTG.Tarif GKTG.Amtshandlungen in
/-- **Frage:** Ihr Vater hat in Österreich 20 000 Euro auf dem Konto und 50 000 Euro Schulden hinterlassen, kein Unternehmen.
    Der Notar wickelt den ganzen Nachlass ab. Ist seine Gebühr dann null?
    **Antwort:** Nein. Schulden werden nicht abgezogen, die Gebühr beträgt 1 394,30 Euro, ohne Steuer und Auslagen. Ist der
    Nachlass stark verschuldet und wäre die Gebühr für Sie eine besondere Härte, muss das Gericht sie senken, für Erwachsene
    ohne Schutzbedarf aber nicht unter die Hälfte, bei Ihnen als einzigem Erben also nicht unter 697,20 Euro. Ob beides zutrifft,
    entscheidet das Gericht. Für Minderjährige und andere schutzbedürftige Erben kann die Zahlung ganz entfallen. -/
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
/-- **Frage:** Nach dem Verlassenschaftsverfahren über 100 000 Euro taucht ein Sparbuch mit 5 000 Euro auf, das niemand
    kannte; den Notar trifft kein Verschulden, kein Hof. Zahlen wir für die Nachtragsabhandlung nur den Unterschied der
    Gebühr für 105 000 und 100 000 Euro, also 55,40 Euro? **Antwort:** Nein. Bemessungsgrundlage ist nach § 12 Abs 1 GKTG
    allein das neu hervorgekommene Vermögen: 585,50 Euro. Die „Differenzmethode“ ist nach dem LG Klagenfurt (RKL0000125)
    seit der Novelle BGBl I Nr. 111/2007 nicht mehr gedeckt; eine Entscheidung des OGH dazu ist nicht bekannt. Wäre dem Notar vorzuwerfen, das Sparbuch
    übersehen zu haben, dürften dem Erben nach dem LG Eisenstadt (RES0000064, zu einer Liegenschaft) keine Mehrkosten entstehen. -/
theorem frage_nachtrag :
    nachtrag .vo2023 false 10000000 500000 = 58550 ∧ differenzmethode .vo2023 10000000 500000 = 5540 := by decide

open GKTG.Amtshandlungen in
/-- **Frage:** Meine Tante hinterließ nur 4 800 Euro auf einem Konto, ein Testament setzt mich als Erben ein, ins Grundbuch
    muss nichts eingetragen werden. Fällt die volle Gebühr von 585,50 Euro an? **Antwort:** Nein. Die Abhandlung unterbleibt
    (§ 153 Abs 1 AußStrG, wenn niemand die Fortsetzung beantragt), und der Notar bekommt für die Vorbereitung dieses
    Beschlusses 30 vH der Gebühr (§ 18 GKTG): 175,70 Euro, oder 192 Euro, wenn die Todesfallaufnahme gesondert zu entlohnen
    ist. -/
theorem frage_kleine_verlassenschaft :
    AussStrG.AbhandlungUnterbleiben.unterbleiben153 ⟨2026, 1, 1⟩ 480000 false false false = some .ja ∧
    gebuehrUnterbleiben .vo2023 false 480000 true = 17570 ∧ gebuehrUnterbleiben .vo2023 false 480000 false = 19200 := by decide

open GKTG.Tarif GKTG.Amtshandlungen in
/-- **Frage:** Zur Verlassenschaft gehören 35,01 Euro auf dem Konto und zwei Gesellschaftsanteile, jeder 69,97 Euro wert, mit
    Schulden in gleicher Höhe. Liegt die Bemessungsgrundlage über 70 Euro, sodass die Gebühr nach § 13 Abs 1 Z 2 statt Z 1
    gilt? **Antwort:** Nein. Nach § 3 Abs 1 Satz 3 GKTG zählt jeder Anteil mit einem Viertel seines Werts, zusammen mit dem Konto
    genau 69,995 Euro; das ist nicht über 70 Euro, also Z 1 (seit 2023: 17,10 Euro statt 25,70 Euro). Das Modell rundet erst die
    Summe auf den Cent (**Lesart**: das Gesetz nennt keine Rundung der Bemessungsgrundlage). -/
theorem frage_viertel_summe :
    bemessungsgrundlage ⟨3501, [⟨6997, 6997⟩, ⟨6997, 6997⟩], 0⟩ ≤ 7000 ∧
    bemessungViertelcent ⟨3501, [⟨6997, 6997⟩, ⟨6997, 6997⟩], 0⟩ = 27998 ∧
    gebuehr13 .vo2023 (bemessungsgrundlage ⟨3501, [⟨6997, 6997⟩, ⟨6997, 6997⟩], 0⟩) = 1710 ∧
    gebuehr13 .vo2023 7001 = 2570 := by decide

open GKTG.Tarif in
/-- **Frage:** Kann die tarifmäßige Gebühr für das ganze Verlassenschaftsverfahren nach § 13 Abs 1 GKTG (Beträge seit
    1. 5. 2023) je über 30 275,20 Euro steigen, wie groß das Vermögen auch ist? **Antwort:** Nein, höchstens 30 275,20 Euro,
    erreicht schon über 3 627 590 Euro (die Höchstgrenze der Bemessungsgrundlage liegt bei 3 633 640 Euro). Das gilt für den
    Tarif: Bei einer ungewöhnlich aufwendigen Amtshandlung ist die Gebühr auf Antrag des Notars nach § 5 Abs 1 höher
    festzusetzen, höchstens auf das Doppelte, und für Amtshandlungen zu ungewöhnlichen Zeiten im Zug des Verfahrens kommt
    unter den Voraussetzungen des § 5 Abs 2 der Zuschlag nach § 21 dazu. -/
theorem frage_hoechstgebuehr (b : Nat) : gebuehr13 .vo2023 b ≤ 3027520 := by
  have h := gebuehr13_monoton .vo2023 (Nat.le_max_left b obergrenze13)
  rw [gebuehr13_ab_obergrenze .vo2023 (Nat.le_max_right b obergrenze13)] at h
  have : gebuehr13 .vo2023 obergrenze13 = 3027520 := by decide
  omega

open GKTG.Zahlung GKTG.Amtshandlungen in
/-- **Frage:** Ihr minderjähriges Kind erbt in Österreich allein einen stark verschuldeten Nachlass, und die Gebühr des Notars
    wäre eine besondere Härte. Muss es mindestens die Hälfte bezahlen?
    **Antwort:** Nein. Bei minderjährigen Erben muss das Gericht dann weniger festsetzen oder von der Zahlung ganz absehen. Die
    Grenze bei der Hälfte gilt für sie nicht. Voraussetzung ist, dass das Gericht die starke Verschuldung und die besondere
    Härte bejaht. Wie viel es dann festsetzt, ist offen. -/
theorem frage_kind_ueberschuldet :
    spielraumPerson ⟨2026, 3, 2⟩ 139430 .ja true ⟨.ja, true⟩ = some (.spielraum ⟨0, 139430⟩) := by decide

open GKTG.Zahlung in
/-- **Frage:** Sie erben in Österreich zu gleichen Teilen mit Ihrer Schwester einen stark verschuldeten Nachlass. Ihr wird wegen
    besonderer Härte die Hälfte ihres Anteils an der Notargebühr erlassen. Müssen Sie dann für die ganze Gebühr einstehen?
    **Antwort:** Offen. Das Gesetz lässt Sie „für die gesamte Gebühr“ haften. Damit kann die volle Gebühr gemeint sein, bei
    1 000 Euro also 1 000 Euro. Es kann auch nur die Summe der festgesetzten Beträge gemeint sein, hier 750 Euro. -/
theorem frage_haftung_geschwister :
    haftungUebrige 100000 (anteil 100000 1 2) 25000 = ⟨75000, 100000⟩ := by decide

open GKTG.Sonderfaelle GKTG.Tarif in
/-- **Frage:** Der Notar, der in Österreich einen Nachlass abwickelt, hat durch eigenen Fehler Ihr geerbtes Grundstück vergessen.
    Dürfen Ihnen für die Nachholung zusätzliche Kosten entstehen?
    **Antwort:** Nein, so hat es jedenfalls das Landesgericht Eisenstadt 2005 entschieden. Der Notar bekommt höchstens, was beim
    richtigen Vorgehen zusätzlich angefallen wäre, nach den damals geltenden Sätzen. An Auslagen kamen dort nur etwas höhere
    Kosten für Grundbuchsauszüge dazu, die auch beim richtigen Vorgehen entstanden wären. Die Regel für später gefundenes
    Vermögen wurde 2007 geändert, und eine neuere Entscheidung zu diesem Fall ist hier nicht bekannt. -/
theorem frage_vergessene_liegenschaft (alt neu : Nat) :
    gebuehr13 .vo2010 alt + nachtragVerschuldet .vo2010 .vo2023 alt neu (gebuehr13 .vo2010 alt) ≤
      gebuehr13 .vo2010 (alt + neu) :=
  (verschuldeter_nachtrag_deckelt .vo2010 .vo2023 alt neu _ (gebuehr13_monoton .vo2010 (by omega))).1

open GKTG.Sonderfaelle in
/-- **Frage:** Ein Notar in Österreich wickelt 2026 Ihren Nachlass ab und wird ohne eigenes Verschulden mit dem
    Vermögensverzeichnis (Inventar) nicht fertig. Bekommt er dann nichts?
    **Antwort:** Nein. Er bekommt eine Gebühr, die seiner Arbeit und dem Wert entspricht. Wie hoch sie ist, sagt das Gesetz
    nicht. -/
theorem frage_unvollendet :
    paragraph8 ⟨2026, 3, 2⟩ true .unvollendet .nein = some .entsprechend := by decide

open GKTG.Sonderfaelle in
/-- **Frage:** Ein Notar in Österreich wickelt 2026 Ihren Nachlass ab und lässt andere Notare Grundstücke schätzen, die genau
    ein Drittel des Nachlasses wert sind. Wird seine Gebühr gekürzt?
    **Antwort:** Offen. Die eigene Kürzung für solche Schätzungen greift erst bei „mehr als ein Drittel“. Unklar ist aber, ob
    dann die gemeinsame Obergrenze für mehrere Notare gilt, weil das Gesetz den davon ausgenommenen Fall nicht klar abgrenzt.
    Gilt sie, bekommen alle zusammen höchstens die Gebühr für das ganze Verfahren, wenn keine Gebühr wegen besonderen Aufwands
    erhöht wurde. -/
theorem frage_rechtshilfe_drittel :
    paragraph20 ⟨2026, 3, 2⟩ 397420 30000000 10000000 60000 = some 397420 ∧
    mehrereKommissaere ⟨2026, 3, 2⟩ .bisEinDrittel false [397420, 60000] 397420 = some (.offen 397420 457420) :=
  genau_drittel_offen

open GKTG.Sonderfaelle in
/-- **Frage:** Ein Notar in Österreich hat am 31. März 1971 eine Aufgabe in einem Nachlassverfahren abgeschlossen, und die Gebühr
    war noch nicht festgesetzt. Gilt dafür schon das heutige Gesetz über die Notargebühren?
    **Antwort:** Nein. Es gilt noch der Tarif aus der Verordnung von 1947. -/
theorem frage_uebergang_1971 : recht25 ⟨1971, 3, 31⟩ false = .verordnung1947 := by decide

end AustrianLawLean.Fragen.Notargebuehren
