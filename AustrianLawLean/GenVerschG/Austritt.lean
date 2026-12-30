import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GenVerschG.Beschluss

/-!
# Genossenschaftsverschmelzung: Mitglieder, Kündigung, Auszahlung und Verjährung (§§ 7 bis 12 GenVG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Genossenschaftsverschmelzungsgesetz (Gesetzesnummer `10002491`), geltende Fassung am 30. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 7 (`NOR12035613`, seit 1. Jänner 1991), § 8 (`NOR40263718`, seit 1. Jänner 2025), § 9 (`NOR12035615`, seit 1. Jänner 1991),
§ 10 (`NOR40263719`, seit 1. Jänner 2025), § 11 (`NOR12032187`, seit 1980), § 12 (`NOR12035616`, seit 1. Jänner 1991).
Vergleichsfassungen: § 8 und § 10 bis 31. Dezember 2024 (`NOR12035614`, `NOR12032186`). Die Fassung des § 10 Abs 3 vor 2025 begrenzte den Fehlbetrag nur bei beschränkter Haftung.

## Geltungsbeginn

* § 8 Abs 2 Z 2 und § 10 Abs 3 gelten in dieser Fassung seit 1. Jänner 2025 (§ 18a, BGBl. I Nr. 133/2024).
* §§ 7, 9 und 12 gelten in dieser Fassung seit 1. Jänner 1991; § 11 ist seit 1980 unverändert. Vor 1991 sind diese Bestimmungen nicht geprüft: Die Funktionen rechnen den heutigen Wortlaut auch für ältere Vorgänge, und das Ergebnis gilt dafür nur, wenn der Wortlaut damals gleich war.
* Die Fristen rechnet das Modell ab dem Ereignis, das sie auslöst (Eintragung, Zugang, Kündigung, Veröffentlichung).

## Befunde

* **Die Frist für die Kündigung läuft zweimal** (`kuendigungRechtzeitig`): Ein Monat seit dem Zugang der Mitteilung und sechs Monate seit der Eintragung. Die Kündigung muss beide einhalten; wer die Mitteilung spät erhält, hat weniger als einen Monat (`genvg_kuendigung_beispiel`). Kündigen kann nur, wer die Mitgliedschaft durch die Verschmelzung erworben hat (§ 9 Abs 1).
* **Ein Gläubiger kann die Auszahlung aufhalten** (`auszahlungZulaessig`): Die Auszahlung nach §§ 7 Abs 3 und 10 Abs 2 braucht den Ablauf von sechs Monaten seit der Veröffentlichung und die Befriedigung oder Sicherstellung der Gläubiger. Die Gläubiger sind eine Tatsachenfrage und gehen als Eingabe ein. Ob die sechsmonatige Wartefrist an einem freien Tag bis zum nächsten Werktag dauert, sagt der Text nicht (`offen`). War die Auszahlung innerhalb der sechs Monate seit der Kündigung noch nicht erlaubt, ist auch eine spätere Befriedigung nicht sicher verspätet (`befriedigungRechtzeitig`).
* **Der Fehlbetrag hat seit 2025 eine Obergrenze, wo ein Haftungsbetrag besteht** (`fehlbetragZahlung`): Vor 2025 galt die Obergrenze nur bei beschränkter Haftung. Ohne Haftungsbetrag gibt es bei beschränkter Haftung keine Zahl (`none`). Der Text sagt nicht, wessen Haftungsbetrag gemeint ist: Beide sind Eingaben, und führen sie zu verschiedenen Beträgen, gibt es kein Ergebnis (`none`).
* **Verjährung ist nur eine Richtung sicher** (`nichtVerjaehrt`, `schadenersatzNichtVerjaehrt`): Bis zum berechneten Ende der Frist sind Ansprüche nicht verjährt (`ja`). Nach dem Ende ist die Verjährung nicht sicher: Hemmung und Unterbrechung nach dem ABGB sind nicht geprüft (`offen`).

## Rechtsprechung

Abfrage nach Norm „GenVG“ (Justiz, VwGH): Zu §§ 7 bis 12 keine Rechtssätze gefunden. Die Rechtssätze zu § 5 und § 13 stehen im Abschnitt „Nicht modelliert“.

## Nicht modelliert

* @nicht-modelliert p7/abs1: Der Erwerb der Mitgliedschaft mit der Eintragung ist eine Rechtsfolge ohne Zahl.
* @nicht-modelliert p7/abs2: Die Zahl der Geschäftsanteile beim Übergang hängt von Einzahlungen, Gewinn und Abschreibungen ab; das Gesetz sagt nicht eindeutig, wie aus dem Betrag eine Anzahl wird. Lesart offen, nicht gerechnet.
* @nicht-modelliert p7/abs4: Die Schlussbilanz als Maßstab für die Geschäftsanteile ist Tatsache der Eingabe.
* @nicht-modelliert p5/abs2: Das Gericht übersendet die Urkunden nach der Eintragung von Amts wegen; kein Fristenrechnen.
* @nicht-modelliert p8/abs1: Eintragung der Mitglieder ins Register „unverzüglich“; ohne Zahl.
* @nicht-modelliert p8/abs2/z2: Der Haftungsbetrag der übernehmenden Genossenschaft ist bei unbeschränkter Haftung nicht bestimmt; die Mitteilungspflicht ist für diesen Fall offen.
* @nicht-modelliert p8/abs2: „unverzüglich“ hat keine Zahl. Gerechnet ist nur die Obergrenze von drei Monaten (`obergrenzeGewahrt`).
* @nicht-modelliert p9/abs1: Das Recht, im Widerspruch zu Protokoll zu gehen, ist eine Tatsache; die Versammlung wird im Modell nur als Eingabe geführt (`Versammlung`). Die Schriftform der Kündigung (Satz 1) und die Zustellung der Mitteilung sind nicht geprüft; `kuendigungRechtzeitig` setzt voraus, dass die Mitteilung zugegangen ist.
* @nicht-modelliert p10/abs1: Die Mitgliedschaft gilt bei Kündigung als nicht erworben; die Vermerkpflicht im Register ist eine Verfahrensfrage.
* @nicht-modelliert p10/abs2: Die Schlussbilanz als Maßstab der Auseinandersetzung ist Tatsache der Eingabe. Der Anspruch auf den Geschäftsanteil ist nicht berechnet; auf Reservefonds und sonstiges Vermögen besteht ohne Vertragsregel kein Anspruch.
* @nicht-modelliert p10/abs3: Ob die Geschäftsanteile und Rücklagen den Verlust nicht decken und wie sich der anteilige Fehlbetrag errechnet (nach Köpfen oder Geschäftsanteilen), ist nicht modelliert; `fehlbetragZahlung` nimmt den anteiligen Betrag als Eingabe und wendet nur die Obergrenze an.
* @nicht-modelliert p12/abs1: Haftung der Organe als Gesamtschuldner und die Sorgfaltsfrage sind Tatsachen- und Wertungsfragen; das Modell rechnet nur die Verjährung.
* @nicht-modelliert p12/abs2: Zuständigkeit des Gerichts.
* Frühjahr 2020: § 2 1. COVID-19-JuBG rechnet bestimmte Zeiten in Fristen zur Klageerhebung nicht ein; das kann §§ 11 und 12 Abs 3 betreffen. Das Modell gibt nach dem gewöhnlichen Fristende `offen` und verlängert nichts selbst. Die übrigen Fristen dieses Moduls sind nicht am Wortlaut der COVID-19-Gesetze geprüft.
* @nicht-modelliert p6: Gläubigerschutz sinngemäß nach § 226 AktG 1965; die Veröffentlichung nach § 6 ist Eingabe (`veroeffentlicht`).
* @nicht-modelliert p3: Schriftform des Vertrags; Formfrage ohne Rechtsfolge im Modell.
* @nicht-modelliert p8/abs2/z1: Inhalt der Benachrichtigung Z 1 bis 5 (Beträge der Anteile) ist Tatsache der Eingabe.
* @nicht-modelliert p13/abs4: Verschmelzung durch Neubildung. Zur Haftung der neuen Genossenschaft für die Verbindlichkeiten der verschmolzenen gibt es OGH RS0059302 (9 ObA 131/91): Gesamtrechtsnachfolge, auch für vertragliche Verbindlichkeiten.
* @nicht-modelliert p5/abs1: Übergang des Vermögens samt Schulden und Erlöschen der übertragenden Genossenschaft, eine Rechtsfolge ohne Zahl.
  Rechtsprechung dazu: Die Verschmelzung ist Gesamtrechtsnachfolge (OGH RS0035032, 1 Ob 757/83, Norm § 5: die Parteibezeichnung ist auf die
  aufnehmende Genossenschaft richtigzustellen; VwGH 83/08/0179, Norm § 1); ein Vorkaufsrecht geht mit über (OGH RS0134059, 5 Ob 215/21k).
  Zur Mitgliedschaft sagen diese Entscheidungen nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 12 Genossenschaftsverschmelzungsgesetz (Geschäftsanteile und Auszahlung, Benachrichtigung, Kündigung der Mitglieder, Befriedigung, Fehlbetrag, Verjährung) | `genvg_kuendigung_beispiel`, `auszahlung_beispiel`, `genvg_fehlbetrag_beispiel`

namespace AustrianLawLean.GenVerschG.Austritt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.GenVerschG.Beschluss (Haftung neueFassungAb monatsGrenze)

/-! ## Fristen in Monaten -/

/-- Das Ende einer Frist von `n` Monaten ab dem Tag `beginn` (der Tag selbst zählt nicht): der Tag im `n`-ten Monat, der dem Anfangstag entspricht.
    Ohne Klemme wird er nach der Zivilrechtsregel der Grundlagen verschoben (`Regel.zivilrecht`, Art 5 EuFrÜb als Lesart; § 903 ABGB ist dort offen).
    Liegt der Anfangstag über den Tagen des Zielmonats (29. bis 31.), ist das Ende zwischen Monatsletztem und Überlauf `offen` (`monatsGrenze`).
    Vor 2000 rechnet der Kalenderbaustein nicht: `none`. -/
def monatsfristEnde (beginn : Datum) (n : Nat) : Option Ende :=
  if beginn.jahr < 2000 then none
  else
    let (f, s) := monatsGrenze beginn n
    if f = s then some (Regel.zivilrecht.ende (argKalender .offen) f.toTag)
    else some (Ende.offen f.toTag s.toTag)

/-- Ist eine Handlung am Tag `tag` innerhalb von `n` Monaten nach `beginn` rechtzeitig? Vor dem Beginn `offen`, weil der Text dazu schweigt.
    Ein Monatsende ohne Ergebnis ist ebenfalls `offen`. -/
def innerhalbMonate (beginn tag : Datum) (n : Nat) : Wertung :=
  if Datum.lt tag beginn || tag.jahr < 2000 then .offen
  else match monatsfristEnde beginn n with
    | none => .offen
    | some e => e.rechtzeitig tag.toTag

/-- **§ 8 Abs 2 (Obergrenze):** Ist die Benachrichtigung der Genossenschafter am Tag `tag` innerhalb von drei Monaten seit der Eintragung? `ja` heißt nur, dass die Obergrenze
    gewahrt ist. Ob die Benachrichtigung „unverzüglich“ war, ist eine Tatfrage, die das Modell nicht entscheidet.
    * @key p8/abs2 -/
def obergrenzeGewahrt (eintragung tag : Datum) : Wertung :=
  innerhalbMonate eintragung tag 3

/-! ## Auszahlung und Befriedigung -/

/-- Nach Ablauf von `n` Monaten ab `beginn`: `ja`, wenn der Tag `tag` auch nach dem verschobenen Ende liegt; `nein` bis zum rechnerischen Tag
(`monatsGrenze`). Dazwischen `offen`: Ob eine Wartefrist wie eine Handlungsfrist auf den nächsten Werktag rückt, sagt der Text nicht.
Vor dem Beginn `nein`; vor 2000 rechnet der Kalenderbaustein nicht (`offen`). -/
def nachMonaten (beginn tag : Datum) (n : Nat) : Wertung :=
  if Datum.lt tag beginn then .nein
  else if tag.jahr < 2000 then .offen
  else match monatsfristEnde beginn n with
    | none => .offen
    | some e => if e.spaet < tag.toTag then .ja else if tag.toTag ≤ (monatsGrenze beginn n).1.toTag then .nein else .offen

/-- **§ 7 Abs 3 und § 10 Abs 2 Satz 4 (Auszahlung):** Darf der Betrag am Tag `tag` ausgezahlt werden? Nach Ablauf von sechs Monaten seit der Veröffentlichung (§ 6)
    und erst, wenn die Gläubiger, die sich gemeldet haben, befriedigt oder sichergestellt sind (Eingabe `glaeubiger`).
    * @key p7/abs3
    * @key p10/abs2 -/
def auszahlungZulaessig (veroeffentlicht tag : Datum) (glaeubiger : Wertung) : Wertung :=
  Wertung.und (nachMonaten veroeffentlicht tag 6) glaeubiger

/-- **§ 7 Abs 3 Satz 1:** Der übersteigende Betrag sind die Geschäftsanteile bei der übertragenden Genossenschaft minus die bei der übernehmenden (in Cent). Ist der
    Unterschied nicht positiv, gibt es nichts auszuzahlen (`0`).
    * @key p7/abs3/satz1 -/
def ueberschuss (bei_uebertragender bei_uebernehmender : Nat) : Nat :=
  bei_uebertragender - bei_uebernehmender

/-! ## Kündigung durch die Mitglieder -/

/-- Eine Versammlung der Genossenschaft, aus Sicht eines Mitglieds: Tatsachen, keine Wertung. -/
structure Versammlung where
  /-- Die Mitgliedschaft bei der übernehmenden Genossenschaft wurde durch die Verschmelzung erworben (§ 9 Abs 1). -/
  erworbeneMitgliedschaft : Bool
  /-- Das Mitglied ist selbst abgeordneter Genossenschafter (Delegierter) dieser Versammlung. -/
  istAbgeordneter : Bool
  /-- Das Mitglied ist in der Versammlung erschienen. -/
  erschienen : Bool
  /-- Es hat in der Versammlung zu Protokoll Widerspruch erklärt. -/
  widerspruchZuProtokoll : Bool
  /-- Es wurde zu Unrecht nicht zur Versammlung zugelassen. -/
  nichtZugelassen : Bool
  /-- Die Versammlung war nicht gehörig berufen oder der Gegenstand nicht gehörig angekündigt. -/
  mangelBerufung : Bool
  /-- Die Versammlung ist eine aus abgeordneten Genossenschaftern (§ 9 Abs 2). -/
  abgeordnetenVersammlung : Bool

/-- **§ 9 Abs 1 und 2 (wer die Mitgliedschaft kündigen kann):** Nur die durch die Verschmelzung erworbene Mitgliedschaft ist kündbar. Erschienen und Widerspruch zu Protokoll (Z 1), oder nicht erschienen und zu Unrecht nicht
    zugelassen oder ein Mangel bei der Einberufung oder Ankündigung (Z 2). Bei einer Versammlung aus abgeordneten Genossenschaftern kann jeder Genossenschafter
    kündigen (Abs 2 Satz 1); die abgeordneten Genossenschafter selbst unterliegen Abs 1 (Abs 2 Satz 2). Die Aufzählung ist vollständig, daher `false` nur bei
    Tatsachen, die vollständig eingegeben sind.
    * @key p9/abs1
    * @key p9/abs2 -/
def kuendigungsrecht (v : Versammlung) : Bool :=
  v.erworbeneMitgliedschaft &&
    ((v.abgeordnetenVersammlung && !v.istAbgeordneter) || (v.erschienen && v.widerspruchZuProtokoll)
      || (!v.erschienen && (v.nichtZugelassen || v.mangelBerufung)))

/-- **§ 9 Abs 3 (Kündigungsfrist):** Die Kündigung muss innerhalb eines Monats seit Zugang der Mitteilung (§ 8 Abs 2) und längstens innerhalb sechs Monaten
    seit der Eintragung erklärt werden. Beide Fristen müssen gewahrt sein: die Lesart „längstens“ heißt, dass die kürzere gilt.
    * @key p9/abs3 -/
def kuendigungRechtzeitig (zugang eintragung tag : Datum) : Wertung :=
  Wertung.und (innerhalbMonate zugang tag 1) (innerhalbMonate eintragung tag 6)

/-- **§ 10 Abs 2 Satz 4 (Befriedigung):** Die Ansprüche des kündigenden Mitglieds sind binnen sechs Monaten seit der Kündigung zu befriedigen;
ausgezahlt werden darf aber nicht vor der Befriedigung oder Sicherstellung der Gläubiger (`glaeubiger`: bis zum Ende der sechs Monate geschehen)
und nicht vor Ablauf von sechs Monaten seit der Veröffentlichung. Innerhalb der Frist: `ja`. Danach `nein` nur, wenn die Auszahlung innerhalb der
Frist erlaubt war; sonst `offen`, weil der Text nicht sagt, wie spät dann noch rechtzeitig ist.
    * @key p10/abs2 -/
def befriedigungRechtzeitig (kuendigung veroeffentlicht tag : Datum) (glaeubiger : Wertung) : Wertung :=
  match innerhalbMonate kuendigung tag 6 with
  | .nein =>
    match glaeubiger, monatsfristEnde kuendigung 6, monatsfristEnde veroeffentlicht 6 with
    | .ja, some k, some v => if v.spaet < k.frueh then .nein else .offen
    | _, _, _ => .offen
  | w => w

/-- Die Obergrenze nach § 10 Abs 3 mit einem der beiden Haftungsbeträge: seit 2025 immer, davor nur bei beschränkter Haftung. -/
def gedeckelt (neu : Bool) (haftung : Haftung) (anteil : Nat) (haftungsbetrag : Option Nat) : Option Nat :=
  if !neu && haftung = .unbeschraenkt then some anteil else haftungsbetrag.map (min anteil)

/-- **§ 10 Abs 3 (Fehlbetrag):** Der anteilige Fehlbetrag (in Cent) ist höchstens der Haftungsbetrag. Der Text sagt nicht, ob der der übertragenden
oder der der übernehmenden Genossenschaft gemeint ist: Ergeben die beiden verschiedene Beträge oder fehlt einer, wo er gebraucht wird, ist das
Ergebnis `none`. Bis 2024 galt die Grenze nur bei beschränkter Haftung. Welcher Tag über die Fassung entscheidet, sagt § 18a nicht: Liegen
Eintragung und Kündigung auf verschiedenen Seiten des 1. Jänners 2025 und weichen die Fassungen ab, ist das Ergebnis `none`; ebenso bei einer
Kündigung vor der Eintragung.
    * @key p10/abs3 -/
def fehlbetragZahlung (eintragung kuendigung : Datum) (haftung : Haftung) (anteil : Nat)
    (betragUebertragend betragUebernehmend : Option Nat) : Option Nat :=
  let je (neu : Bool) : Option Nat :=
    let a := gedeckelt neu haftung anteil betragUebertragend
    if a = gedeckelt neu haftung anteil betragUebernehmend then a else none
  if Datum.lt kuendigung eintragung then none
  else
    let x := je (!Datum.lt eintragung neueFassungAb)
    if x = je (!Datum.lt kuendigung neueFassungAb) then x else none

/-! ## Verjährung -/

/-- **§ 11 (Verjährung der Ansprüche nach § 10):** Drei Jahre, die mit dem Schluss des Kalenderjahres beginnen, in dem die Ansprüche fällig wurden.
    Das Ende fällt auf den 31. Dezember des dritten Jahres danach (Lesart: der Beginn ist der Schluss des Kalenderjahres, die Zählung wie in § 903 ABGB).
    Bis zum Ende ist nicht verjährt (`ja`). Danach ist nicht sicher, ob eine Hemmung oder Unterbrechung nach dem ABGB die Frist verlängert hat (`offen`).
    * @key p11 -/
def nichtVerjaehrt (faellig tag : Datum) : Wertung :=
  if Datum.le tag ⟨faellig.jahr + 3, 12, 31⟩ then .ja else .offen

/-- **§ 12 Abs 3 (Ersatzansprüche):** Die Ansprüche verjähren in fünf Jahren seit der Eintragung. Bis zum gleichen Tag fünf Jahre später ist nicht verjährt (`ja`).
    Danach ist die Verjährung nicht sicher (`offen`, Hemmung nicht geprüft). Bei einer Eintragung am 29. Februar gilt bis zum 28. Februar fünf Jahre später `ja`, danach `offen`.
    * @key p12/abs3 -/
def schadenersatzNichtVerjaehrt (eintragung tag : Datum) : Wertung :=
  if eintragung.monat = 2 && eintragung.tag = 29 then
    if Datum.le tag ⟨eintragung.jahr + 5, 2, 28⟩ then .ja else .offen
  else if Datum.le tag (eintragung.plusJahre 5) then .ja
  else .offen

/-! ## Beispiele und Sätze -/

/-- Beispiele für die Kündigungsfrist: ein Monat genau nach dem Zugang gilt noch, einen Tag später nicht. Bei spätem Zugang (1. August) entscheidet
die Sechsmonatsfrist ab der Eintragung. -/
theorem genvg_kuendigung_beispiel :
    kuendigungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 15⟩ = .ja ∧
    kuendigungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 16⟩ = .nein ∧
    kuendigungRechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 8, 15⟩ = .nein ∧
    innerhalbMonate ⟨2026, 8, 1⟩ ⟨2026, 8, 15⟩ 1 = .ja ∧
    innerhalbMonate ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ 1 = .offen := by
  decide +kernel

/-- Beispiele für die Obergrenze der Benachrichtigung (§ 8 Abs 2): drei Monate seit der Eintragung. -/
theorem obergrenze_beispiel :
    obergrenzeGewahrt ⟨2026, 2, 2⟩ ⟨2026, 5, 4⟩ = .ja ∧ obergrenzeGewahrt ⟨2026, 2, 2⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide +kernel

/-- Beispiel: Die Auszahlung ist erst nach Ablauf von sechs Monaten zulässig. Endet die Wartefrist am Samstag (11. Juli 2026), ist der Montag
`offen`. Die Gläubiger sind eine Eingabe; vor 2000 rechnet das Modell nicht. -/
theorem auszahlung_beispiel :
    auszahlungZulaessig ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩ .ja = .ja ∧
    auszahlungZulaessig ⟨2026, 1, 10⟩ ⟨2026, 7, 10⟩ .ja = .nein ∧
    auszahlungZulaessig ⟨2026, 1, 11⟩ ⟨2026, 7, 13⟩ .ja = .offen ∧
    auszahlungZulaessig ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩ .offen = .offen ∧
    auszahlungZulaessig ⟨1995, 1, 10⟩ ⟨1999, 1, 10⟩ .ja = .offen ∧
    ueberschuss 500 300 = 200 ∧ ueberschuss 300 500 = 0 := by
  decide +kernel

/-- Beispiele für § 10 Abs 2: binnen sechs Monaten seit der Kündigung; danach verspätet nur, wenn die Auszahlung in der Frist erlaubt war. -/
theorem befriedigung_beispiel :
    befriedigungRechtzeitig ⟨2026, 2, 10⟩ ⟨2025, 11, 3⟩ ⟨2026, 8, 10⟩ .ja = .ja ∧
    befriedigungRechtzeitig ⟨2026, 2, 10⟩ ⟨2025, 11, 3⟩ ⟨2026, 8, 11⟩ .ja = .nein ∧
    befriedigungRechtzeitig ⟨2026, 2, 10⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ .ja = .offen ∧
    befriedigungRechtzeitig ⟨2026, 2, 10⟩ ⟨2025, 11, 3⟩ ⟨2026, 8, 11⟩ .nein = .offen := by
  decide +kernel

/-- Beispiele für den Fehlbetrag: Gleiche Beträge aus beiden Haftungsbeträgen geben eine Zahl, verschiedene keine. Vor 2025 ohne Grenze bei
unbeschränkter Haftung; über den Jahreswechsel kein Ergebnis, wenn die Fassungen abweichen. -/
theorem genvg_fehlbetrag_beispiel :
    fehlbetragZahlung ⟨2024, 3, 1⟩ ⟨2024, 12, 31⟩ .beschraenkt 1000 (some 800) (some 800) = some 800 ∧
    fehlbetragZahlung ⟨2024, 3, 1⟩ ⟨2024, 12, 31⟩ .unbeschraenkt 1000 none none = some 1000 ∧
    fehlbetragZahlung ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ .unbeschraenkt 1000 none none = none ∧
    fehlbetragZahlung ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ .unbeschraenkt 1000 (some 800) (some 800) = some 800 ∧
    fehlbetragZahlung ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ .beschraenkt 500 (some 800) (some 900) = some 500 ∧
    fehlbetragZahlung ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ .beschraenkt 1000 (some 500) (some 800) = none ∧
    fehlbetragZahlung ⟨2024, 3, 1⟩ ⟨2025, 3, 1⟩ .unbeschraenkt 1000 (some 800) (some 800) = none ∧
    fehlbetragZahlung ⟨2025, 3, 1⟩ ⟨2025, 2, 1⟩ .beschraenkt 500 (some 800) (some 800) = none := by
  decide +kernel

/-- Beispiele für die Verjährung nach § 11: am 31. Dezember des dritten Jahres nicht verjährt, am 1. Jänner danach offen. -/
theorem verjaehrung_11_beispiel :
    nichtVerjaehrt ⟨2026, 6, 1⟩ ⟨2029, 12, 31⟩ = .ja ∧
    nichtVerjaehrt ⟨2026, 6, 1⟩ ⟨2030, 1, 1⟩ = .offen := by
  decide +kernel

/-- Beispiele für die Verjährung nach § 12 Abs 3: fünf Jahre genau, einen Tag später offen, und der 29. Februar ist offen. -/
theorem verjaehrung_12_beispiel :
    schadenersatzNichtVerjaehrt ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = .ja ∧
    schadenersatzNichtVerjaehrt ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = .offen ∧
    schadenersatzNichtVerjaehrt ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = .ja ∧
    schadenersatzNichtVerjaehrt ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ = .offen := by
  decide +kernel

/-- Beispiele für § 9 Abs 1 und 2: ohne Widerspruch kein Recht; mit Widerspruch, bei Nichtzulassung oder mangelhafter Berufung ja; bei einer
Abgeordnetenversammlung jeder, der Abgeordnete nur nach Abs 1. Wer die Mitgliedschaft nicht durch die Verschmelzung erworben hat, nie. -/
theorem kuendigung_ohne_widerspruch :
    kuendigungsrecht ⟨true, false, true, false, false, false, false⟩ = false ∧
    kuendigungsrecht ⟨true, false, true, true, false, false, false⟩ = true ∧
    kuendigungsrecht ⟨true, false, false, false, true, false, false⟩ = true ∧
    kuendigungsrecht ⟨true, false, false, false, false, true, false⟩ = true ∧
    kuendigungsrecht ⟨true, false, false, false, false, false, true⟩ = true ∧
    kuendigungsrecht ⟨true, true, false, false, false, false, true⟩ = false ∧
    kuendigungsrecht ⟨false, false, false, false, true, false, false⟩ = false := by
  decide +kernel

end AustrianLawLean.GenVerschG.Austritt
