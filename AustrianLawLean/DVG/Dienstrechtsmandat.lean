import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Dienstrechtsverfahrensgesetz 1984: Dienstrechtsmandat, Aufhebung und Fristen

Keine Rechtsauskunft. Siehe README.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Gesamtfassung des Dienstrechtsverfahrensgesetzes 1984
(DVG, Gesetzesnummer 10008550) in der Fassung, die am 29. Dezember 2026 gilt. Dokumentnummern der zitierten Bestimmungen:
§ 9 `NOR40172057` und § 13 `NOR40172159` (Fassung seit 18. Juni 2015), § 14 `NOR12105327` (seit 11. Juli 1991).

Zitate (Wortlaut der geltenden Fassung):
* **§ 9 Abs 3 Satz 1:** „binnen zwei Wochen Vorstellung erhoben werden“.
* **§ 9 Abs 3 Satz 2:** „Die Vorstellung hat keine aufschiebende Wirkung.“
* **§ 9 Abs 3 Satz 3:** „wenn dem nicht zwingende öffentliche Interessen entgegenstehen“ und „ein unverhältnismäßiger Nachteil verbunden wäre“.
* **§ 9 Abs 4 Satz 1:** „binnen zwei Wochen nach Einlangen der Vorstellung das Ermittlungsverfahren einzuleiten, widrigenfalls das
  angefochtene Dienstrechtsmandat von Gesetzes wegen außer Kraft tritt“.
* **§ 13 Abs 1:** „auch dann zulässig, wenn die Partei wußte oder wissen mußte, daß der Bescheid gegen zwingende gesetzliche
  Vorschriften verstößt“.
* **§ 13 Abs 4 Satz 1:** „jedenfalls innerhalb eines Jahres von dem Zeitpunkt an zulässig“ und „längstens jedoch innerhalb von zehn
  Jahren seit der Erlassung des Bescheides“.
* **§ 14 Abs 4:** „Die im § 69 Abs. 2 und 3 AVG mit drei Jahren festgesetzten Fristen betragen im Dienstrechtsverfahren zehn Jahre.“

## Geltungsbeginn

* § 9 und § 13 gelten in dieser Fassung seit 18. Juni 2015. Für Tage davor ist die frühere Fassung nicht gelesen; die Funktionen
  geben dort `offen`.
* § 14 Abs 4 gilt in dieser Fassung seit 11. Juli 1991; davor nennt das Modell keine Frist (`none`).

## Lesarten

* **Fristbeginn** der Vorstellung: die Zustellung des Dienstrechtsmandats (§ 32 Abs 2 AVG, über § 1 Abs 1 DVG). Der Text sagt es nicht
  ausdrücklich; die Eingabe ist die Zustellung. Eingang ist der Tag des Einlangens bei der Dienstbehörde; die Tage des Dienstweges
  (§ 6 DVG: nicht eingerechnet) sind eine Eingabe `dienstwegTage` (0, wenn der Weg direkt war). Bei Postaufgabe zählt der Tag der
  Übergabe an den Zustelldienst (§ 33 Abs 3 AVG).
* **Fristende am freien Tag:** Die Vorstellung ist ein Anbringen im Verfahren nach dem AVG (§ 1 Abs 1 DVG). Fällt das Ende auf einen Samstag,
  Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, ist der nächste Werktag der letzte Tag (§ 33 Abs 2 AVG). Für die Frist
  der Behörde nach § 9 Abs 4 bleibt die Verschiebung offen (`ermittlungRechtzeitig`).
* **Frühjahr 2020:** Die Vorstellungsfrist wurde als Frist in einem anhängigen Verfahren unterbrochen und lief ab 1. Mai neu (§ 1 Abs 1
  COVID-19-VwBG). Wäre die Vorstellung sonst verspätet, ist sie bis zum spätesten so gerechneten Ende `offen`.
* **Nichtigerklärung (§ 13 Abs 4):** Der Text nennt ein Jahr ab Kenntnis, „jedenfalls“, und zehn Jahre seit Erlassung, „längstens“.
  Gelesen als zwei Grenzen: zulässig bis zur früheren, nicht mehr nach der späteren; die Zehnjahresgrenze ist absolut (nach ihr `nein`).
  Dazwischen `offen`; der Text sagt nicht, welche Grenze die andere verdrängt. Die Dreijahresgrenze des § 68 Abs 5 AVG für § 68 Abs 4 Z 1
  (dort wäre zwischen den Grenzen ein `ja` möglich) ist nicht gerechnet.
* **Aufhebung trotz Kenntnis (§ 13 Abs 1):** „wußte“ ist eine Tatfrage, „wissen mußte“ folgt der Rechtsprechung, dass sich der
  Widerspruch aus dem Bescheid selbst ergeben muss (siehe Rechtsprechung). Beides sind getrennte Eingaben. `nein` heißt nur: die
  Ausnahme des § 13 Abs 1 trägt nicht; eine Aufhebung nach § 68 AVG bleibt möglich. „rechtskräftig“ und „von Amts wegen“ sind
  Voraussetzungen des Falles und werden als gegeben übergeben.
* **Wiederaufnahmefrist (§ 14 Abs 4):** Gerechnet ist nur die objektive Frist für den Antrag (§ 69 Abs 2 Satz 3 AVG: ab Erlassung).
  Von Amts wegen ist die Wiederaufnahme aus dem Grund des § 69 Abs 1 Z 1 auch danach möglich (§ 69 Abs 3 Satz 2 AVG).

## Befunde

* Die Vorstellung gegen ein Dienstrechtsmandat ist binnen zwei Wochen zu erheben; ein Fristende an einem Sonntag rückt auf den
  nächsten Werktag, ebenso am Karfreitag und 24. Dezember (`vorstellung_sonntag_montag`,
  `vorstellung_heiligabend`), bei Postaufgabe zählt der Tag der Aufgabe (`vorstellung_postlauf`).
* Ohne fristgerechte Einleitung des Ermittlungsverfahrens tritt das Dienstrechtsmandat außer Kraft. `mandatAusserKraft` gibt `ja`
  erst nach Ablauf der Frist, wenn nicht eingeleitet wurde; vorher `offen`.
* Die Zuerkennung der aufschiebenden Wirkung ist Pflicht, wenn beide Bedingungen feststehen; fehlt eine sicher, besteht keine Pflicht;
  sonst `offen`. Dass die Behörde sonst nichts zuerkennen dürfte, sagt der Text nicht (`zuerkennungPflicht`).

## Rechtsprechung

Titelsuche „DVG 1984“ beim VwGH (704 Treffer), LVwG (3) und VfGH (25); die 14 neuesten Rechtssätze zu § 9 und § 13 wurden gesichtet. Gelesen für § 13 Abs 1:

* VwGH 24. Juni 2026, Ra 2023/12/0115, ECLI:AT:VWGH:2026:RA2023120115 (Rechtssatz »GRS wie Ra 2023/12/0116 E 30. März 2026«): Der Widerspruch zwischen Vorschrift und Bescheid muss
  sich aus dem Bescheid selbst ergeben; Umstände außerhalb des Bescheides verneinen die „hypothetische Kenntnis“ nicht. Das Modell
  übernimmt das für `erkennbar` als Rechtsprechungssatz, nicht als Gesetzeswortlaut.
* VwGH 15. Juni 2026, Ra 2023/12/0119 (RS 3, Verweis auf Ra 2018/12/0013, 28. Februar 2019): § 13 Abs 1 gilt auch bei für den
  Betroffenen wichtigen Angelegenheiten. Das bestätigt den Wortlaut; kein eigener Befund.

Zu § 9 Abs 3 gelesen: VwGH 12. Oktober 2026, Ra 2024/12/0093: Das Rechtsschutzinteresse an der Revision über die aufschiebende Wirkung
endet mit der Entscheidung in der Hauptsache. Auf den Eintritt der Pflicht nach § 9 Abs 3 Satz 3 ist das nicht übertragen.
Zu § 13 Abs 4 und § 14 Abs 4 ist keine Entscheidung gelesen. Die Rechtsprechung stammt aus einer Titelsuche, nicht aus einer
Normsuche.

## Nicht modelliert

* § 1 Abs 2 bis 4, § 2 (Dienstbehörden und ihre Zuständigkeit), § 3 (Parteistellung), § 4 (Handlungsfähigkeit), § 5 (Zustellung).
* § 6 (Dienstweg: nur als Eingabe `dienstwegTage`), § 9 Abs 1, 2 und 5 (Dienstrechtsmandat ohne Ermittlung, mündlich oder per Akteneinsicht, Leiter einer Dienststelle).
* § 9 Abs 4 Satz 3 (Rückwirkung der stattgebenden Entscheidung), § 10 bis § 12 (Ernennungen, Zustellung zu eigenen Handen, Verlautbarung).
* § 13 Abs 2 und 3 nur als Zuständigkeitsfunktion (`obersteBehoerdeZustaendig`).
* § 14 Abs 1 bis 3 (Wirkung der Wiederaufnahme), § 15 (Wiedereinsetzung), § 16 (keine Anwendung der §§ 77 bis 79 AVG).
* Die zweiwöchige Frist und die Gründe des § 69 AVG sowie das Verfahren nach § 68 AVG außer § 13 (vgl. das Modul zur
  Wiederaufnahme im AVG).
* Die Abwägung „nach Abwägung der berührten öffentlichen Interessen“ (§ 9 Abs 3 Satz 3) ist eine Wertung der Behörde.

## Funktionen

Die Zeitpunkte sind Eingaben. Überlebende Mutanten (`tools/mutiere.py`) sind nur die drei gleichwertigen in `nichtigkeitRechtzeitig`: Die
Zehnjahresgrenze als spätere Grenze wirkt erst, wenn der erste Zweig sie schon entschieden hat, und bei gleichen Grenzen ist es gleich,
welche als erste gilt. Ein Wertungsergebnis `ja` heißt: der Fall liegt vor; `nein`: er liegt nicht vor; `offen`: nicht entschieden.
-/
-- Modultabelle: §§ 9, 13, 14 DVG 1984 (Vorstellung, Ermittlung, Aufhebung, Nichtigerklärung, Wiederaufnahme) | `vorstellung_sonntag_montag`, `vorstellung_heiligabend`, `mandat_einleitung_grenze`, `nichtigkeit_grenzen`

namespace AustrianLawLean.DVG.Dienstrechtsmandat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende fristendeAvg33)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist beruehrt2020 offenBis)

/-- Beginn der Fassung von § 9 und § 13 (`NOR40172057`, `NOR40172159`). Für frühere Tage ist die Fassung nicht gelesen. -/
def geltungsbeginn2015 : Datum := ⟨2015, 6, 18⟩

/-- Vorstellung gegen ein Dienstrechtsmandat (§ 9 Abs 3 Satz 1), eingelangt bei der Dienstbehörde am Tag `eingang`: rechtzeitig, wenn
    der maßgebliche Tag vor dem Ende der zweiwöchigen Frist liegt. Maßgeblich ist bei Übergabe an einen Zustelldienst der Tag der
    Übergabe (`uebergabeZustelldienst`, § 33 Abs 3 AVG über § 1 Abs 1 DVG; angenommen ist die richtig adressierte Sendung), sonst der
    Tag des Einlangens. Die Frist endet am 14. Tag nach der Zustellung, verlängert um die Tage des Dienstweges
    (`dienstwegTage`, § 6 DVG). Fristbeginn nach § 32 Abs 2 AVG (Lesart). Ein Ende am Samstag, Sonntag, Feiertag, Karfreitag oder
    24. Dezember rückt auf den nächsten Werktag (§ 33 Abs 2 AVG). Frist in einem anhängigen Verfahren, die im Frühjahr 2020 unterbrochen
    wurde und ab 1. Mai 2020 neu lief (§ 1 Abs 1 COVID-19-VwBG): bis zum spätesten so gerechneten Ende `offen` statt `nein`. Vor der Zustellung `offen`; vor 18. Juni 2015 `offen` (Fassung nicht gelesen). -/
def vorstellungRechtzeitig (zustellung eingang : Datum) (uebergabeZustelldienst : Option Datum) (dienstwegTage : Nat) : Wertung :=
  let tag := uebergabeZustelldienst.getD eingang
  if Datum.lt zustellung geltungsbeginn2015 then .offen
  else if Datum.lt tag zustellung then .offen
  else
    let ende := Datum.plusTage zustellung (14 + dienstwegTage)
    let spaet := Datum.plusTage ⟨2020, 5, 1⟩ (14 + dienstwegTage)
    offenBis ((Ende.am (fristendeAvg33 ende).toTag).rechtzeitig tag.toTag) (beruehrt2020 zustellung ende)
      (Ende.am (fristendeAvg33 spaet).toTag) tag

/-- Die Dienstbehörde hat das Ermittlungsverfahren binnen zwei Wochen nach dem Einlangen der Vorstellung einzuleiten (§ 9 Abs 4 Satz 1).
    `beginn` ist der Tag der Einleitung. Die Frist der Behörde: `behoerdenfrist`. -/
def ermittlungRechtzeitig (einlangen beginn : Datum) : Wertung :=
  if Datum.lt einlangen geltungsbeginn2015 then .offen
  else behoerdenfrist einlangen (Datum.plusTage einlangen 14) beginn

/-- Tritt das Dienstrechtsmandat von Gesetzes wegen außer Kraft (§ 9 Abs 4 Satz 1)? Das setzt eine rechtzeitige Vorstellung nach Abs 3 voraus
    (`vorstellung`, Ergebnis von `vorstellungRechtzeitig`): ist sie `nein`, gilt Abs 4 nicht, also `nein`. `beginn` ist der Tag der
    Einleitung des Ermittlungsverfahrens, `none` heißt: noch nicht eingeleitet; `heute` ist der Tag der Prüfung. Erst nach dem Ende der
    Frist ohne Einleitung `ja`; davor bei fehlender Einleitung `offen`. Ist die Einleitung sicher rechtzeitig, ist es `nein`, auch wenn
    die Rechtzeitigkeit der Vorstellung offen ist. Vor 18. Juni 2015 `offen`. -/
def mandatAusserKraft (vorstellung : Wertung) (einlangen : Datum) (beginn : Option Datum) (heute : Datum) : Wertung :=
  match vorstellung with
  | .nein => .nein
  | v =>
  if Datum.lt einlangen geltungsbeginn2015 then .offen
  else match beginn with
  | some b =>
    match ermittlungRechtzeitig einlangen b, v with
    | .ja, _ => .nein
    | .nein, .ja => .ja
    | _, _ => .offen
  | none =>
    match behoerdenfrist einlangen (Datum.plusTage einlangen 14) heute, v with
    | .nein, .ja => .ja
    | _, _ => .offen

/-- Ist die Dienstbehörde verpflichtet, der Vorstellung die aufschiebende Wirkung zuzuerkennen (§ 9 Abs 3 Satz 3)? Pflicht nur, wenn keine
    zwingenden öffentlichen Interessen entgegenstehen und der Partei ein unverhältnismäßiger Nachteil droht. Fehlt eine der beiden
    Bedingungen sicher, ist es `nein`; sind beide offen oder steht nur die zweite fest, `offen`. Der Text sagt nicht, dass die Behörde
    sonst nichts zuerkennen dürfte. -/
def zuerkennungPflicht (zwingendeInteressen unverhaeltnismaessig : Wertung) : Wertung :=
  match zwingendeInteressen, unverhaeltnismaessig with
  | .ja, _ => .nein
  | _, .nein => .nein
  | .nein, .ja => .ja
  | .nein, .offen => .offen
  | .offen, .ja => .offen
  | .offen, .offen => .offen

/-- Aufhebung eines Bescheides trotz Kenntnis oder Kennenmüssen (§ 13 Abs 1): Ist der Bescheid gegen zwingende Vorschriften verstoßen und
    wusste die Partei davon (`wusste`, Tatfrage) oder war der Verstoß aus dem Bescheid selbst erkennbar (`erkennbar`, Rechtsfrage nach
    VwGH Ra 2023/12/0115)? `ja`, wenn der Verstoß feststeht und einer der beiden Fälle vorliegt; `nein`, wenn der Verstoß nicht
    vorliegt oder beide Fälle sicher fehlen (dann trägt die Ausnahme nicht; § 68 AVG bleibt möglich); sonst `offen`. -/
def aufhebungTrotzKenntnis (zwingend wusste erkennbar : Wertung) : Wertung :=
  match zwingend with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    match wusste, erkennbar with
    | .ja, _ => .ja
    | _, .ja => .ja
    | .nein, .nein => .nein
    | _, _ => .offen

/-- Ist die oberste Dienstbehörde des betrachteten Ressorts zuständig (§ 13 Abs 2)? `pensionsSache`: eine „übrige“ pensionsrechtliche
    Angelegenheit nach § 2 Abs 6 zweiter Satz; dann ist nach § 13 Abs 3 die Dienststelle zuständig, die über den Pensionsaufwand
    verfügt, also `nein`. Sonst zählt das Ressort zum Zeitpunkt der Erlassung (Z 1) und, wenn der Bedienstete ausgeschieden ist
    (`ausgeschieden`), auch das zum Zeitpunkt des Ausscheidens (Z 2). Lesart: Ergeben bei Ausgeschiedenen die beiden Zeitpunkte
    Verschiedenes, bleibt es `offen`, weil der Text nicht sagt, ob ein Zeitpunkt genügt. -/
def obersteBehoerdeZustaendig (pensionsSache : Wertung) (ausgeschieden : Bool) (beiErlassung beiAusscheiden : Wertung) : Wertung :=
  match pensionsSache with
  | .ja => .nein
  | .offen => .offen
  | .nein =>
    if ausgeschieden then
      match beiErlassung, beiAusscheiden with
      | .ja, .ja => .ja
      | .nein, .nein => .nein
      | _, _ => .offen
    else beiErlassung

/-- Ob eine Nichtigerklärung nach § 68 Abs 4 Z 1 AVG (§ 13 Abs 4) an dem Tag `tag` noch zulässig ist. Der Text setzt ein Jahr ab Kenntnis
    („jedenfalls“) und zehn Jahre seit Erlassung („längstens“) als Grenzen. Gelesen: `ja` bis zur früheren Grenze, `nein` nach der
    Zehnjahresgrenze (absolut), dazwischen `offen` (Lesart). Die Ein-Jahres-Grenze rückt am freien Tag nach § 33 Abs 2 AVG (Lesart);
    ob die Zehnjahresgrenze an einem freien Tag rückt, sagt der Text nicht: zwischen dem rechnerischen und dem verschobenen Tag
    `offen`, danach `nein`. Im Frühjahr 2020 `offen`. Vor 18. Juni 2015 und für Tage vor der Erlassung `offen`. Die Dreijahresgrenze
    des § 68 Abs 5 AVG ist nicht gerechnet. -/
def nichtigkeitRechtzeitig (kenntnis erlassung tag : Datum) : Wertung :=
  if Datum.lt kenntnis geltungsbeginn2015 then .offen
  else if Datum.lt tag erlassung then .offen
  else if Datum.lt (Datum.plusJahre erlassung 10) tag then
    (if Datum.lt (fristendeAvg33 (Datum.plusJahre erlassung 10)) tag then .nein else .offen)
  else if beruehrt2020 kenntnis (Datum.plusJahre kenntnis 1) then .offen
  else
    let a := Datum.plusJahre kenntnis 1
    let b := Datum.plusJahre erlassung 10
    let f := if Datum.le a b then a else b
    let s := if Datum.le a b then b else a
    (Ende.aus (fristendeAvg33 f).toTag (fristendeAvg33 s).toTag).rechtzeitig tag.toTag

/-- Objektive Frist für den Antrag auf Wiederaufnahme (§ 69 Abs 2 Satz 3 AVG) im Dienstrechtsverfahren: zehn statt drei Jahre nach
    Erlassung des Bescheides (§ 14 Abs 4 DVG). Nur der Antrag: Die Wiederaufnahme von Amts wegen (§ 69 Abs 3 Satz 2) bleibt aus dem Grund
    des § 69 Abs 1 Z 1 auch danach möglich. Vor 11. Juli 1991 `none`. Eine Verschiebung am freien Tag rechnet die Funktion nicht. -/
def antragsfristEndeZehnJahre (erlassung : Datum) : Option Datum :=
  if Datum.lt erlassung ⟨1991, 7, 11⟩ then none else some (Datum.plusJahre erlassung 10)

/-! ## Sätze -/

/-- Eine Vorstellung am 16. März 2026 ist rechtzeitig, wenn das Dienstrechtsmandat am Sonntag, 1. März 2026 zugestellt wurde: die
    Frist endet am 15. März (Sonntag), rückt also nach § 33 Abs 2 AVG auf Montag, den 16. März. Der Fall zeigt die Verschiebung. -/
theorem vorstellung_sonntag_montag :
    vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ none 0 = .ja := by decide +kernel

/-- Dieselbe Zustellung, Vorstellung am 17. März 2026: nach dem Fristende, also nicht rechtzeitig. Gegenstück zu `vorstellung_sonntag_montag`. -/
theorem vorstellung_nach_frist :
    vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ none 0 = .nein := by decide +kernel

/-- Postlauf (§ 33 Abs 3 AVG): Aufgabe am 16. März, Einlangen am 18. März: rechtzeitig; Aufgabe erst am 17. März: nicht. -/
theorem vorstellung_postlauf :
    vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 18⟩ (some ⟨2026, 3, 16⟩) 0 = .ja ∧
      vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 18⟩ (some ⟨2026, 3, 17⟩) 0 = .nein := by decide +kernel

/-- Frühjahr 2020: Die am 1. April 2020 zugestellte Frist wurde unterbrochen und lief ab 1. Mai neu; eine Vorstellung am 15. Mai 2020 ist
    nicht sicher verspätet. -/
theorem vorstellung_fruehjahr_2020 :
    vorstellungRechtzeitig ⟨2020, 4, 1⟩ ⟨2020, 5, 15⟩ none 0 ≠ .nein ∧
      vorstellungRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 5, 15⟩ none 0 ≠ .nein := by decide +kernel

/-- Karfreitag und 24. Dezember: Nach Zustellung am 10. Dezember 2026 endet die Frist rechnerisch am 24. Dezember und rückt auf Montag,
    den 28. Dezember; nach Zustellung am 20. März 2026 endet sie am Karfreitag, 3. April, und rückt auf Dienstag, den 7. April. -/
theorem vorstellung_heiligabend :
    vorstellungRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ none 0 = .ja ∧
      vorstellungRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ none 0 = .nein ∧
      vorstellungRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ none 0 = .ja ∧
      vorstellungRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 4, 8⟩ none 0 = .nein := by decide +kernel

/-- Frühjahr 2020 beidseitig: Zustellung am 10. März 2020; die neu laufende Frist endet am Freitag, 15. Mai (`offen`), am 16. Mai ist die
    Vorstellung verspätet. -/
theorem vorstellung_fruehjahr_2020_ende :
    vorstellungRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 15⟩ none 0 = .offen ∧
      vorstellungRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 16⟩ none 0 = .nein := by decide +kernel

/-- Ränder des Fassungsbeginns (18. Juni 2015), der Behördenfrist nach § 9 Abs 4 und der zehn Jahre nach § 14 Abs 4. -/
theorem dvg_raender :
    ermittlungRechtzeitig ⟨2015, 6, 17⟩ ⟨2015, 6, 18⟩ = .offen ∧ ermittlungRechtzeitig ⟨2015, 6, 18⟩ ⟨2015, 6, 18⟩ = .ja ∧
      mandatAusserKraft .ja ⟨2015, 6, 18⟩ (some ⟨2015, 6, 18⟩) ⟨2015, 6, 19⟩ = .nein ∧
      mandatAusserKraft .offen ⟨2026, 3, 2⟩ (some ⟨2026, 3, 17⟩) ⟨2026, 3, 20⟩ = .offen ∧
      mandatAusserKraft .ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 16⟩ = .offen ∧
      mandatAusserKraft .ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 17⟩ = .ja ∧
      mandatAusserKraft .ja ⟨2026, 3, 3⟩ none ⟨2026, 3, 17⟩ = .offen ∧
      vorstellungRechtzeitig ⟨2015, 6, 17⟩ ⟨2015, 6, 18⟩ none 0 = .offen ∧
      vorstellungRechtzeitig ⟨2015, 6, 18⟩ ⟨2015, 6, 18⟩ none 0 = .ja ∧
      vorstellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ none 0 = .offen ∧
      vorstellungRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 18⟩ none 2 = .offen ∧
      (antragsfristEndeZehnJahre ⟨1991, 7, 10⟩).isNone = true ∧ (antragsfristEndeZehnJahre ⟨1991, 7, 11⟩).isSome = true := by
  decide +kernel

/-- Offene Wertungen bleiben offen und ein feststehender Fall trägt (§ 9 Abs 3 Satz 3, § 13 Abs 1 und 2). -/
theorem dvg_offene_wertungen :
    zuerkennungPflicht .nein .offen = .offen ∧ zuerkennungPflicht .offen .offen = .offen ∧
      aufhebungTrotzKenntnis .offen .ja .ja = .offen ∧ aufhebungTrotzKenntnis .ja .nein .ja = .ja ∧
      obersteBehoerdeZustaendig .offen false .ja .ja = .offen := by decide

/-- Ränder der Nichtigerklärung: Kenntnis vor dem 18. Juni 2015 und Tage vor der Erlassung sind `offen`, der Tag der Erlassung zählt; der
    zehnte Jahrestag zählt noch. Berührt das eine Jahr ab Kenntnis das Frühjahr 2020, bleibt es `offen`, ein erst im zweiten Jahr
    berührtes nicht. -/
theorem nichtigkeit_raender :
    nichtigkeitRechtzeitig ⟨2015, 6, 17⟩ ⟨2015, 1, 1⟩ ⟨2015, 7, 1⟩ = .offen ∧
      nichtigkeitRechtzeitig ⟨2015, 6, 18⟩ ⟨2015, 1, 1⟩ ⟨2015, 7, 1⟩ = .ja ∧
      nichtigkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen ∧
      nichtigkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
      nichtigkeitRechtzeitig ⟨2026, 1, 5⟩ ⟨2016, 3, 2⟩ ⟨2026, 1, 10⟩ = .ja ∧
      nichtigkeitRechtzeitig ⟨2026, 1, 5⟩ ⟨2016, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧
      nichtigkeitRechtzeitig ⟨2018, 6, 1⟩ ⟨2018, 1, 1⟩ ⟨2018, 7, 1⟩ = .ja ∧
      nichtigkeitRechtzeitig ⟨2019, 6, 1⟩ ⟨2019, 1, 1⟩ ⟨2019, 7, 1⟩ = .offen := by decide +kernel

/-- Dienstweg: Zwei Tage auf dem Dienstweg verlängern die Frist um zwei Tage: Frist bis 17. März (Dienstag). Am 17. März `ja`,
    am 18. März `nein`. -/
theorem vorstellung_dienstweg :
    vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ none 2 = .ja ∧
      vorstellungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 18⟩ none 2 = .nein := by decide +kernel

/-- Beispiel ohne Verschiebung: Zustellung am Montag, 2. März 2026; das Fristende ist Montag, 16. März. Einleitung am 16. März:
    rechtzeitig (`ja`); am 17. März: zu spät (`nein`). -/
theorem ermittlung_grenze :
    ermittlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧
      ermittlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein := by decide

/-- Ohne Einleitung tritt das Mandat erst nach Ablauf der Frist außer Kraft: am 10. März `offen`, am 20. März `ja`. -/
theorem mandat_ohne_einleitung :
    mandatAusserKraft .ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 10⟩ = .offen ∧
      mandatAusserKraft .ja ⟨2026, 3, 2⟩ none ⟨2026, 3, 20⟩ = .ja ∧
      mandatAusserKraft .nein ⟨2026, 3, 2⟩ none ⟨2026, 3, 20⟩ = .nein ∧
      mandatAusserKraft .ja ⟨2010, 1, 1⟩ none ⟨2010, 3, 1⟩ = .offen ∧
      mandatAusserKraft .offen ⟨2026, 3, 2⟩ (some ⟨2026, 3, 16⟩) ⟨2026, 3, 20⟩ = .nein := by decide

/-- Eingeleitet am 16. März: das Mandat bleibt in Kraft (`nein`); eingeleitet am 17. März: es tritt außer Kraft (`ja`). -/
theorem mandat_einleitung_grenze :
    mandatAusserKraft .ja ⟨2026, 3, 2⟩ (some ⟨2026, 3, 16⟩) ⟨2026, 3, 20⟩ = .nein ∧
      mandatAusserKraft .ja ⟨2026, 3, 2⟩ (some ⟨2026, 3, 17⟩) ⟨2026, 3, 20⟩ = .ja := by decide

/-- Keine Umkehrung: Ist die zwingende Schranke sicher nicht gegeben und der Nachteil sicher unverhältnismäßig, ist die Pflicht `ja`;
    fehlt der Nachteil sicher, ist sie `nein`; ist offen, ob zwingende Interessen entgegenstehen, bleibt es `offen` (nicht `nein`). -/
theorem dvg_zuerkennung_faelle :
    zuerkennungPflicht .nein .ja = .ja ∧ zuerkennungPflicht .ja .ja = .nein ∧
      zuerkennungPflicht .nein .nein = .nein ∧ zuerkennungPflicht .offen .ja = .offen := by decide

/-- Trotz Kenntnis: Der Verstoß steht fest und die Partei wusste davon, also `ja`. Ohne Verstoß ist es `nein`, auch wenn die Partei
    wusste. Ist nur die Kenntnis offen und die Erkennbarkeit sicher verneint, bleibt es `offen`. -/
theorem aufhebung_trotz_kenntnis :
    aufhebungTrotzKenntnis .ja .ja .nein = .ja ∧ aufhebungTrotzKenntnis .nein .ja .ja = .nein ∧
      aufhebungTrotzKenntnis .ja .offen .nein = .offen ∧ aufhebungTrotzKenntnis .ja .nein .nein = .nein := by decide

/-- Zuständigkeit: Aktive zählen nach der Erlassung (Z 1); bei Ausgeschiedenen mit verschiedenen Ressorts bleibt es `offen`; in den übrigen
    Pensionssachen ist die oberste Dienstbehörde nicht zuständig. -/
theorem dvg_zustaendigkeit_faelle :
    obersteBehoerdeZustaendig .nein false .ja .nein = .ja ∧ obersteBehoerdeZustaendig .nein true .nein .ja = .offen ∧
      obersteBehoerdeZustaendig .nein true .ja .ja = .ja ∧ obersteBehoerdeZustaendig .nein true .nein .nein = .nein ∧
      obersteBehoerdeZustaendig .ja false .ja .ja = .nein := by decide

/-- Nichtigerklärung: Kenntnis am 2. März 2026, Erlassung am 2. März 2025. Die Frist endet im Jahr 2027 am früheren Tag (ein Jahr ab Kenntnis),
    das Ende der Zehnjahresgrenze liegt 2035. Am 2. März 2027 `ja`, am 3. März 2027 `offen`, im Jahr 2040 `nein`. -/
theorem nichtigkeit_grenzen :
    nichtigkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2025, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧
      nichtigkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2025, 3, 2⟩ ⟨2027, 3, 3⟩ = .offen ∧
      nichtigkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2025, 3, 2⟩ ⟨2040, 1, 1⟩ = .nein := by decide

/-- Zehnjahresgrenze: Erlassung 2. März 2010, Kenntnis 3. März 2025. Die Grenze seit Erlassung ist am 2. März 2020 abgelaufen; am
    2. Juni 2025 ist die Nichtigerklärung also `nein`, auch wenn das eine Jahr ab Kenntnis noch läuft. -/
theorem nichtigkeit_zehnjahresgrenze :
    nichtigkeitRechtzeitig ⟨2025, 3, 3⟩ ⟨2010, 3, 2⟩ ⟨2025, 6, 2⟩ = .nein := by decide

/-- Endet die Zehnjahresfrist am Sonntag, 7. März 2027, ist der folgende Montag `offen`, der Dienstag `nein`. -/
theorem nichtigkeit_zehn_jahre_freier_tag :
    nichtigkeitRechtzeitig ⟨2027, 1, 10⟩ ⟨2017, 3, 7⟩ ⟨2027, 3, 8⟩ = .offen ∧
      nichtigkeitRechtzeitig ⟨2027, 1, 10⟩ ⟨2017, 3, 7⟩ ⟨2027, 3, 9⟩ = .nein := by decide

/-- Zehn statt drei Jahre: bei Erlassung am 1. Jänner 2000 endet die Antragsfrist 2010; vor 11. Juli 1991 keine Frist gerechnet. -/
theorem wiederaufnahme_zehn_jahre :
    (antragsfristEndeZehnJahre ⟨2000, 1, 1⟩).map Datum.jahr = some 2010 ∧
      (antragsfristEndeZehnJahre ⟨1985, 1, 1⟩).isNone = true := by decide

end AustrianLawLean.DVG.Dienstrechtsmandat
