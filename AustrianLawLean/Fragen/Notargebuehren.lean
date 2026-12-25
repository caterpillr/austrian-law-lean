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
/-- **Frage:** Mein Vater hinterließ 20 000 Euro auf dem Konto und 50 000 Euro Schulden, kein Unternehmen. Der Notar führt
    das ganze Verfahren durch. Wird seine Gebühr nach dem Saldo berechnet, also null? **Antwort:** Nein. Nach § 3 Abs 1 GKTG
    wird vom Vermögen „ohne Abzug von Schulden“ ausgegangen; die Gebühr nach § 13 Abs 1 beträgt 1 394,30 Euro, als gäbe es
    keine Schulden. Ist das Vermögen schwer belastet und wäre die Gebühr für einen Zahlungspflichtigen eine besondere Härte,
    hat sie das Gericht nach § 6 für ihn auf Antrag oder von amtswegen niedriger festzusetzen, höchstens bis auf die Hälfte (bei mir als einzigem Erben bis auf 697,20 Euro, die
    aufgerundete Hälfte, *wenn* beide Wertungen, schwere Belastung und besondere Härte, zu bejahen sind); ob das zutrifft, sind
    Wertungen. Das gilt für einen volljährigen, nicht schutzberechtigten Erben; für die anderen erlaubt § 11 GKG mehr
    (`frage_kind_ueberschuldet`). -/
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
/-- **Frage:** Mein Kind ist Alleinerbe einer überschuldeten Verlassenschaft, und die Gebühr wäre eine besondere Härte. Muss es
    mindestens die Hälfte der Gebühr zahlen? **Antwort:** Nein. Für minderjährige und sonst schutzberechtigte Erben oder
    Pflichtteilsberechtigte muss das Gericht dann nach § 11 Abs 1 Z 1 GKG weniger festsetzen oder von der Zahlung absehen, also
    notfalls bis auf null; § 24 Abs 3 GKTG lässt
    das neben § 6 GKTG stehen. Vorausgesetzt ist, dass die schwere Belastung und die besondere Härte bejaht werden; wie viel das
    Gericht festsetzt, ist offen. -/
theorem frage_kind_ueberschuldet :
    spielraumPerson ⟨2026, 3, 2⟩ 139430 .ja true ⟨.ja, true⟩ = some (.spielraum ⟨0, 139430⟩) := by decide

open GKTG.Zahlung in
/-- **Frage:** Meine Schwester bekommt wegen besonderer Härte die Hälfte ihres Anteils erlassen. Zahle ich dann trotzdem die
    ganze Gebühr? **Antwort:** Offen. § 6 Abs 2 Z 2 GKTG lässt die nicht Begünstigten „für die gesamte Gebühr“ haften. Ist damit die volle
    Gebühr gemeint, haften Sie bei 1 000 Euro für 1 000 Euro; ist die Summe der festgesetzten Beträge gemeint, für 750 Euro
    (bei zwei gleichen Anteilen). Der Gesetzestext lässt beides zu. -/
theorem frage_haftung_geschwister :
    haftungUebrige 100000 (anteil 100000 1 2) 25000 = ⟨75000, 100000⟩ := by decide

open GKTG.Sonderfaelle GKTG.Tarif in
/-- **Frage:** Der Notar hat die Verlassenschaft bearbeitet, aber eine Liegenschaft vergessen, und das war sein Fehler. Darf
    ihm die Nachtragsabhandlung mehr Gebühr bringen, als beim richtigen Vorgehen angefallen wäre? **Antwort:** Nein, jedenfalls
    nach dem LG Eisenstadt (RES0000064, Landesgericht): Dem Erben dürfen daraus keine Mehrkosten entstehen. Verglichen wird mit
    der Gebühr, die damals nach dem damaligen Tarif angefallen wäre; davon wird die schon bestimmte Gebühr abgezogen. So hat das
    Gericht gerechnet, und zusätzliche Barauslagen hat es nicht zugesprochen. -/
theorem frage_vergessene_liegenschaft (alt neu : Nat) :
    gebuehr13 .vo2010 alt + nachtragVerschuldet .vo2010 .vo2023 alt neu (gebuehr13 .vo2010 alt) ≤
      gebuehr13 .vo2010 (alt + neu) :=
  (verschuldeter_nachtrag_deckelt .vo2010 .vo2023 alt neu _ (gebuehr13_monoton .vo2010 (by omega))).1

open GKTG.Sonderfaelle in
/-- **Frage:** Der Notar ist mit dem Inventar nicht fertig geworden, ohne Verschulden. Bekommt er dann nichts? **Antwort:** Nein.
    § 8 Abs 1 GKTG gibt ihm eine seiner Tätigkeit und dem Wert entsprechende Gebühr; wie hoch sie ist, sagt das Gesetz nicht
    (Tätigkeit im Jahr 2026). -/
theorem frage_unvollendet :
    paragraph8 ⟨2026, 3, 2⟩ true .unvollendet .nein = some .entsprechend := by decide

open GKTG.Sonderfaelle in
/-- **Frage:** Der Gerichtskommissär hat die Liegenschaften von anderen Notaren im Rechtshilfeweg schätzen lassen, ihre Werte
    machen genau ein Drittel der Masse aus. Wird seine Gebühr gekürzt? **Antwort:** Nach § 20 GKTG nicht, der erst bei „mehr als
    ein Drittel“ kürzt. Dann gilt aber § 19: Alle beteiligten Notare zusammen bekommen (ohne Erhöhung nach § 5) höchstens die
    Gebühr für das ganze Verfahren. Wem davon wie viel abgezogen wird, sagt das Gesetz nicht (Tätigkeit seit 2008). -/
theorem frage_rechtshilfe_drittel :
    paragraph20 ⟨2026, 3, 2⟩ 397420 30000000 10000000 60000 = some 397420 ∧
    mehrereKommissaere ⟨2026, 3, 2⟩ false false [397420, 60000] 397420 = some 397420 := genau_drittel_deckelt

open GKTG.Sonderfaelle in
/-- **Frage:** Eine Amtshandlung wurde am 31. März 1971 beendet, die Gebühr war damals noch nicht bestimmt. Gilt dafür schon das
    GKTG? **Antwort:** Nein, nach § 25 Abs 2 GKTG gilt der Tarif der Verordnung von 1947. -/
theorem frage_uebergang_1971 : recht25 ⟨1971, 3, 31⟩ false = .verordnung1947 := by decide

end AustrianLawLean.Fragen.Notargebuehren
