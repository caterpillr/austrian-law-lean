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

* **Die Frist für die Kündigung läuft zweimal** (`kuendigungRechtzeitig`): Ein Monat seit dem Zugang der Mitteilung und sechs Monate seit der Eintragung. Die Kündigung muss beide einhalten; die kürzere Frist entscheidet.
* **Ein Gläubiger kann die Auszahlung aufhalten** (`auszahlungZulaessig`): Die Auszahlung nach §§ 7 Abs 3 und 10 Abs 2 braucht den Ablauf von sechs Monaten seit der Veröffentlichung und die Befriedigung oder Sicherstellung der Gläubiger. Die Gläubiger sind eine Tatsachenfrage und gehen als Eingabe ein.
* **Der Fehlbetrag hat seit 2025 eine Obergrenze, wo ein Haftungsbetrag besteht** (`fehlbetragZahlung`): Vor 2025 galt die Obergrenze nur bei beschränkter Haftung. Ohne Haftungsbetrag gibt es bei beschränkter Haftung keine Zahl (`none`). Lesart: der Haftungsbetrag der übernehmenden Genossenschaft; ist der der übertragenden gemeint, bleibt das Ergebnis offen.
* **Verjährung ist nur eine Richtung sicher** (`nichtVerjaehrt`, `schadenersatzNichtVerjaehrt`): Vor dem Ende der Frist sind Ansprüche sicher nicht verjährt (`ja`). Nach dem Ende ist die Verjährung nicht sicher: Hemmung und Unterbrechung nach dem ABGB sind nicht geprüft (`offen`).

## Rechtsprechung

Abfrage nach Norm „GenVG“ (Justiz, VwGH): Zu §§ 7 bis 12 keine Rechtssätze gefunden. Die Rechtssätze zu § 5 und § 13 stehen im Abschnitt „Nicht modelliert“.

## Nicht modelliert

* @nicht-modelliert p7/abs1: Der Erwerb der Mitgliedschaft mit der Eintragung ist eine Rechtsfolge ohne Zahl. Die Rechtsprechung sieht darin Gesamtrechtsnachfolge (OGH RS0035032, 1 Ob 757/83; VwGH 83/08/0179).
* @nicht-modelliert p7/abs2: Die Zahl der Geschäftsanteile beim Übergang hängt von Einzahlungen, Gewinn und Abschreibungen ab; das Gesetz sagt nicht eindeutig, wie aus dem Betrag eine Anzahl wird. Lesart offen, nicht gerechnet.
* @nicht-modelliert p7/abs4: Die Schlussbilanz als Maßstab für die Geschäftsanteile ist Tatsache der Eingabe.
* @nicht-modelliert p5/abs2: Das Gericht übersendet die Urkunden nach der Eintragung von Amts wegen; kein Fristenrechnen.
* @nicht-modelliert p8/abs1: Eintragung der Mitglieder ins Register „unverzüglich“; ohne Zahl.
* @nicht-modelliert p8/abs2/z2: Der Haftungsbetrag der übernehmenden Genossenschaft ist bei unbeschränkter Haftung nicht bestimmt; die Mitteilungspflicht ist für diesen Fall offen.
* @nicht-modelliert p8/abs2: „unverzüglich“ hat keine Zahl. Gerechnet ist nur die Obergrenze von drei Monaten (`obergrenzeGewahrt`).
* @nicht-modelliert p9/abs1: Das Recht, im Widerspruch zu Protokoll zu gehen, ist eine Tatsache; die Versammlung wird im Modell nur als Eingabe geführt (`Versammlung`). Die Schriftform der Kündigung (Satz 1) und die Zustellung der Mitteilung sind nicht geprüft; ohne Zugang gibt es keine Monatsfrist (`kuendigungRechtzeitig` ist dann nur die Sechsmonatsgrenze, `offen` vor dem Zugang).
* @nicht-modelliert p10/abs1: Die Mitgliedschaft gilt bei Kündigung als nicht erworben; die Vermerkpflicht im Register ist eine Verfahrensfrage.
* @nicht-modelliert p10/abs2: Die Schlussbilanz als Maßstab der Auseinandersetzung ist Tatsache der Eingabe; die Ansprüche auf Geschäftsanteil und Rücklagen sind nicht berechnet.
* @nicht-modelliert p12/abs1: Haftung der Organe als Gesamtschuldner und die Sorgfaltsfrage sind Tatsachen- und Wertungsfragen; das Modell rechnet nur die Verjährung.
* @nicht-modelliert p12/abs2: Zuständigkeit des Gerichts.
* Zu den COVID-19-Gesetzen 2020 (Fristenunterbrechung zwischen 22. März und 30. April 2020): Die Fristen dieses Moduls sind Fristen des materiellen Rechts zwischen Privaten, und nach der Lesart dieses Moduls erfassen die COVID-19-Gesetze nur Fristen in Verfahren vor Behörden und Gerichten. Das ist nicht am Wortlaut dieser Gesetze nachgeprüft und daher offen.
* @nicht-modelliert p6: Gläubigerschutz sinngemäß nach § 226 AktG 1965; die Veröffentlichung nach § 6 ist Eingabe (`veroeffentlicht`).
* @nicht-modelliert p3: Schriftform des Vertrags; Formfrage ohne Rechtsfolge im Modell.
* @nicht-modelliert p5: Vermögensübergang samt Schulden (Gesamtrechtsnachfolge, OGH RS0035032); § 5 Abs 2 Übersendung der Urkunden durch das Gericht.
* @nicht-modelliert p7/abs2: Geschäftsanteile beim Übergang; siehe oben.
* @nicht-modelliert p8/abs2/z1: Inhalt der Benachrichtigung Z 1 bis 5 (Beträge der Anteile) ist Tatsache der Eingabe.
* @nicht-modelliert p10/abs2: Kein Anspruch auf Reservefonds und Vermögen ohne Vertragsregel; eine Wirkung für Mitglieder ohne Zahl.
* @nicht-modelliert p13/abs4: Verschmelzung durch Neubildung. Zur Haftung der neuen Genossenschaft für die Verbindlichkeiten der verschmolzenen gibt es OGH RS0059302 (9 ObA 131/91): Gesamtrechtsnachfolge, auch für vertragliche Verbindlichkeiten.
* @nicht-modelliert p5/abs1: Das Vorkaufsrecht geht im Weg der Gesamtrechtsnachfolge über (OGH RS0134059, 5 Ob 215/21k). Dieser Rechtssatz betrifft § 5 und nicht dieses Modul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 12 Genossenschaftsverschmelzungsgesetz (Geschäftsanteile und Auszahlung, Benachrichtigung, Kündigung der Mitglieder, Befriedigung, Fehlbetrag, Verjährung) | `monatsfristEnde`, `innerhalbMonate`, `auszahlungZulaessig`, `obergrenzeGewahrt`, `kuendigungsrecht`, `kuendigungRechtzeitig`, `befriedigungRechtzeitig`, `fehlbetragZahlung`, `nichtVerjaehrt`, `schadenersatzNichtVerjaehrt`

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

/-- Nach Ablauf von `n` Monaten ab `beginn`: `ja`, wenn der Tag `tag` nach dem Ende liegt; `nein` bis zum frühesten Ende; dazwischen (Monatsende) `offen`. -/
def nachMonaten (beginn tag : Datum) (n : Nat) : Wertung :=
  if Datum.lt tag beginn || tag.jahr < 2000 then .nein
  else match monatsfristEnde beginn n with
    | none => .offen
    | some e => if e.spaet < tag.toTag then .ja else if tag.toTag ≤ e.frueh then .nein else .offen

/-- **§ 7 Abs 3 Satz 2 und § 10 Abs 2 Satz 2 (Auszahlung):** Darf der Betrag am Tag `tag` ausgezahlt werden? Nach Ablauf von sechs Monaten seit der Veröffentlichung (§ 6)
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

/-- **§ 9 Abs 1 und 2 (wer die Mitgliedschaft kündigen kann):** Erschienen und Widerspruch zu Protokoll (Z 1), oder nicht erschienen und zu Unrecht nicht
    zugelassen oder ein Mangel bei der Einberufung oder Ankündigung (Z 2). Bei einer Versammlung aus abgeordneten Genossenschaftern kann jeder Genossenschafter
    kündigen (Abs 2 Satz 1); die abgeordneten Genossenschafter selbst unterliegen Abs 1 (Abs 2 Satz 2). Die Aufzählung ist vollständig, daher `false` nur bei
    Tatsachen, die vollständig eingegeben sind.
    * @key p9/abs1
    * @key p9/abs2 -/
def kuendigungsrecht (v : Versammlung) : Bool :=
  (v.abgeordnetenVersammlung && !v.istAbgeordneter) || (v.erschienen && v.widerspruchZuProtokoll)
    || (!v.erschienen && (v.nichtZugelassen || v.mangelBerufung))

/-- **§ 9 Abs 3 (Kündigungsfrist):** Die Kündigung muss innerhalb eines Monats seit Zugang der Mitteilung (§ 8 Abs 2) und längstens innerhalb sechs Monaten
    seit der Eintragung erklärt werden. Beide Fristen müssen gewahrt sein: die Lesart „längstens“ heißt, dass die kürzere gilt.
    * @key p9/abs3 -/
def kuendigungRechtzeitig (zugang eintragung tag : Datum) : Wertung :=
  Wertung.und (innerhalbMonate zugang tag 1) (innerhalbMonate eintragung tag 6)

/-- **§ 10 Abs 2 Satz 2 (Befriedigung):** Die Ansprüche des kündigenden Mitglieds sind binnen sechs Monaten seit der Kündigung zu befriedigen.
    Der Satz über die Auszahlung (Gläubiger, Veröffentlichung) steht in `auszahlungZulaessig`.
    * @key p10/abs2 -/
def befriedigungRechtzeitig (kuendigung tag : Datum) : Wertung :=
  innerhalbMonate kuendigung tag 6

/-- **§ 10 Abs 3 (Fehlbetrag, Fassung seit 1. Jänner 2025):** Der anteilige Fehlbetrag, den das kündigende Mitglied zahlen muss, ist höchstens der Haftungsbetrag
    der übernehmenden Genossenschaft. Vor 2025 begrenzte das den Betrag nur bei beschränkter Haftung; bei unbeschränkter Haftung war der Betrag dann
    ohne Grenze. Lesart: ‚die Genossenschaft mit beschränkter Haftung‘ (Fassung bis 2024) meint die übernehmende, denn an sie wird gezahlt (§ 8 Abs 2 Z 2 nennt deren Haftungsbetrag).
    Ohne Haftungsbetrag, wo die Grenze gilt, gibt es kein Ergebnis (`none`).
    * @key p10/abs3 -/
def fehlbetragZahlung (stichtag : Datum) (haftung : Haftung) (anteil : Nat) (haftungsbetrag : Option Nat) : Option Nat :=
  if Datum.lt stichtag neueFassungAb then
    match haftung with
    | .beschraenkt => haftungsbetrag.map (min anteil)
    | .unbeschraenkt => some anteil
  else haftungsbetrag.map (min anteil)

/-! ## Verjährung -/

/-- **§ 11 (Verjährung der Ansprüche nach § 10):** Drei Jahre, die mit dem Schluss des Kalenderjahres beginnen, in dem die Ansprüche fällig wurden.
    Das Ende fällt auf den 31. Dezember des dritten Jahres danach (Lesart: der Beginn ist der Schluss des Kalenderjahres, die Zählung wie in § 903 ABGB).
    Bis zum Ende ist nicht verjährt (`ja`). Danach ist nicht sicher, ob eine Hemmung oder Unterbrechung nach dem ABGB die Frist verlängert hat (`offen`).
    * @key p11 -/
def nichtVerjaehrt (faellig tag : Datum) : Wertung :=
  if Datum.le tag ⟨faellig.jahr + 3, 12, 31⟩ then .ja else .offen

/-- **§ 12 Abs 3 (Ersatzansprüche):** Die Ansprüche verjähren in fünf Jahren seit der Eintragung. Bis zum gleichen Tag fünf Jahre später ist nicht verjährt (`ja`).
    Danach ist die Verjährung nicht sicher (`offen`, Hemmung nicht geprüft). Am 29. Februar eines Jahres, das den Tag im Zieljahr nicht hat, ist es `offen`.
    * @key p12/abs3 -/
def schadenersatzNichtVerjaehrt (eintragung tag : Datum) : Wertung :=
  if eintragung.monat = 2 && eintragung.tag = 29 then .offen
  else if Datum.le tag (eintragung.plusJahre 5) then .ja
  else .offen

/-! ## Beispiele und Sätze -/

/-- Beispiele für die Kündigungsfrist: ein Monat genau nach dem Zugang gilt noch, einen Tag später nicht; die sechs Monate laufen nach der Eintragung. -/
theorem genvg_kuendigung_beispiel :
    kuendigungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 15⟩ = .ja ∧
    kuendigungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 4, 16⟩ = .nein ∧
    kuendigungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 2, 1⟩ ⟨2026, 8, 1⟩ = .nein := by
  decide

/-- Beispiel: Die Auszahlung ist nach Ablauf von sechs Monaten zulässig, am Ablauftag selbst nicht. Die Gläubiger sind eine Eingabe. -/
theorem auszahlung_beispiel :
    auszahlungZulaessig ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩ .ja = .ja ∧
    auszahlungZulaessig ⟨2026, 1, 10⟩ ⟨2026, 7, 10⟩ .ja = .nein ∧
    auszahlungZulaessig ⟨2026, 1, 10⟩ ⟨2026, 7, 11⟩ .offen = .offen := by
  decide

/-- Beispiele für den Fehlbetrag an beiden Seiten des 1. Jänners 2025: vor 2025 ohne Grenze bei unbeschränkter Haftung, seit 2025 mit Grenze, wo ein Haftungsbetrag besteht. -/
theorem genvg_fehlbetrag_beispiel :
    fehlbetragZahlung ⟨2024, 12, 31⟩ .beschraenkt 1000 (some 800) = some 800 ∧
    fehlbetragZahlung ⟨2024, 12, 31⟩ .unbeschraenkt 1000 none = some 1000 ∧
    fehlbetragZahlung ⟨2025, 1, 1⟩ .unbeschraenkt 1000 none = none ∧
    fehlbetragZahlung ⟨2025, 1, 1⟩ .unbeschraenkt 1000 (some 800) = some 800 ∧
    fehlbetragZahlung ⟨2025, 1, 1⟩ .beschraenkt 500 (some 800) = some 500 := by
  decide

/-- Beispiele für die Verjährung nach § 11: am 31. Dezember des dritten Jahres nicht verjährt, am 1. Jänner danach offen. -/
theorem verjaehrung_11_beispiel :
    nichtVerjaehrt ⟨2026, 6, 1⟩ ⟨2029, 12, 31⟩ = .ja ∧
    nichtVerjaehrt ⟨2026, 6, 1⟩ ⟨2030, 1, 1⟩ = .offen := by
  decide

/-- Beispiele für die Verjährung nach § 12 Abs 3: fünf Jahre genau, einen Tag später offen, und der 29. Februar ist offen. -/
theorem verjaehrung_12_beispiel :
    schadenersatzNichtVerjaehrt ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = .ja ∧
    schadenersatzNichtVerjaehrt ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = .offen ∧
    schadenersatzNichtVerjaehrt ⟨2028, 2, 29⟩ ⟨2029, 1, 1⟩ = .offen := by
  decide

/-- Beispiele für § 9 Abs 1 und 2: Wer erschienen war und ohne Widerspruch blieb, kann nicht kündigen; bei einer Abgeordnetenversammlung kann jeder Genossenschafter kündigen, der Abgeordnete nur nach Abs 1. -/
theorem kuendigung_ohne_widerspruch :
    kuendigungsrecht ⟨false, true, false, false, false, false⟩ = false ∧
    kuendigungsrecht ⟨false, true, true, false, false, false⟩ = true ∧
    kuendigungsrecht ⟨false, false, false, true, false, false⟩ = true ∧
    kuendigungsrecht ⟨false, false, false, false, false, true⟩ = true ∧
    kuendigungsrecht ⟨true, false, false, false, false, true⟩ = false := by
  decide

end AustrianLawLean.GenVerschG.Austritt
