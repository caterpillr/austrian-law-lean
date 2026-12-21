import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ARG.Feiertage

/-!
# NÖ Gemeindeordnung 1973: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Gemeindeordnung 1973, Gesetzesnummer 20000105, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LNO…`):

* **§ 45 Abs 2** (`LNO40074404`): „Der Bürgermeister hat den Gemeinderat innerhalb von acht Tagen einzuberufen, wenn es von
  mindestens einem Drittel der Mitglieder des Gemeinderates oder von der Aufsichtsbehörde verlangt wird. Diese Sitzung ist
  spätestens innerhalb von drei Wochen ab dem Einlangen des Verlangens abzuhalten.“
* **§ 45 Abs 3** (`LNO40074404`): die Einberufung ist „spätestens am fünften Tag vor dem Tag der Gemeinderatssitzung“ mit
  nachweislicher Zustellung zu verschicken. „Fällt dieser Tag auf einen Samstag, Sonn- oder Feiertag, so verlängert sich diese
  Frist auf den vorhergehenden Werktag.“ Heilung: „Eine Verletzung der Form und Frist gilt als geheilt, wenn dieses Mitglied zur
  Sitzung erscheint oder dem Bürgermeister schriftlich oder in jeder anderen technisch möglichen Weise bekannt gibt, dass es von
  der Einberufung der Gemeinderatssitzung in Kenntnis war.“
* **§ 48 Abs 1 und 2** (`LNO40001718`): „Der Gemeinderat ist beschlußfähig, wenn mindestens zwei Drittel seiner Mitglieder zur
  Zeit der Beschlußfassung anwesend sind.“ Abs 2: „… genügt zur Beschlußfähigkeit die Anwesenheit von mehr als der Hälfte der
  Mitglieder des Gemeinderates.“
* **§ 51 Abs 1, 2 und 4** (`LNO40085223`): „Zu einem gültigen Beschluß ist, soweit gesetzlich nichts anderes bestimmt ist, die
  Zustimmung von mehr als der Hälfte der in beschlußfähiger Anzahl anwesenden Mitglieder des Gemeinderates erforderlich.“ Abs 2:
  „Eine Stimmenthaltung ist nicht zulässig.“ Abs 4: „Bei Stimmengleichheit gilt der Antrag als abgelehnt.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Index ‚Gemeindeordnung Niederösterreich‘ (VwGH) mit ‚Gemeinderat Sitzung‘: 0 Treffer; mit ‚Gemeinderatssitzung‘: drei Treffer. VwGH 17. 12. 1996, 94/01/0797, VwGH 30. 5. 2000, 96/05/0188 und VwGH 3. 7. 2002, 2002/08/0063 betreffen Pflichtverletzung, Vorsitz und Referat bzw. Erwerbstätigkeit, keine der in §§ 45, 48, 51 modellierten Fragen (Einberufungsfrist, Beschlussfähigkeit, Mehrheit). Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).
Norm-Abfragen in der RIS-Schreibweise ‚GdO NÖ 1973‘ (VwGH, 21. Dezember 2026): ‚§45‘ zwei Treffer, VwGH 3. 7. 2002, 2002/08/0020 und 2002/08/0063
(Arbeitslosenversicherung eines geschäftsführenden Gemeinderates, § 45 Abs 2 nur unter den Normen), nicht einschlägig; ‚§48‘ 0 Treffer; ‚§51‘ zwei
Treffer, VwGH 31. 1. 1995, 94/05/0226 (ECLI:AT:VWGH:1995:1994050226.X01) und VwGH 24. 3. 1998, 98/05/0001 (ECLI:AT:VWGH:1998:1998050001.X02, verweist
auf den ersten): die Mitwirkung eines befangenen Gemeindeorgans ist ein wesentlicher Verfahrensmangel, »wenn der Gemeinderat bei Abwesenheit des
befangenen Organs nicht beschlußfähig wäre und wenn ohne dessen Stimme die für die Beschlußfassung nach der Gemeindeordnung erforderliche
Stimmenmehrheit nicht zustandegekommen wäre« (94/05/0226). Befangenheit (§ 50) ist hier nicht modelliert; der Rechtssatz ändert `NOeGO.Gemeinderat.beschlussfaehig`
und `NOeGO.Gemeinderat.beschluss` nicht. Keine Entscheidung zur Verschiebung der Fünf-Tage-Frist oder zur Heilung (§ 45 Abs 3) gefunden.

## Befunde

* **Fünf Tage, mit einer Verschiebung am Wochenende und an Feiertagen (`NOeGO.Gemeinderat.vorlauf`, `vorlaufDatum`).** Weniger als fünf Tage ist nicht
  rechtzeitig, außer das Mitglied erscheint oder gibt Kenntnis bekannt. Fünf oder mehr Tage sind nicht immer genug: fällt
  der Stichtag auf einen Samstag, Sonntag oder Feiertag, verschiebt der Text die Frist auf den Werktag davor. `NOeGO.Gemeinderat.vorlauf` zählt nur
  Tage und kann diese Verschiebung nicht rechnen; deshalb ist dort der Vorlauf ab fünf Tagen offen und nicht ja. `vorlaufDatum`
  rechnet mit den Daten von Zustellung und Sitzung: der Stichtag (fünf Tage vor der Sitzung) rückt, wenn er auf einen Samstag, Sonntag
  oder Feiertag nach dem Kalender des ARG fällt, auf den vorhergehenden Werktag zurück (`Grundlagen.Fristende.rueckVerschiebeP`).
  Lesart (nicht ausgewiesen im Text, Kopf): „Werktag“ ist hier ein Tag, der nicht Samstag, Sonntag oder Feiertag ist, denn der Satz
  nennt den Samstag ausdrücklich neben Sonn- und Feiertag; „verlängert sich diese Frist auf den vorhergehenden Werktag“ ist so
  gelesen, dass die Einberufung dann spätestens am vorhergehenden Werktag zugestellt sein muss (die Frist des Vorlaufs wird nie kürzer: `stichtag_nicht_nach_fuenftem_tag`).
* **Zwei Drittel zur Zeit der Beschlussfassung, in der zweiten Sitzung mehr als die Hälfte (`beschlussfaehig_zweidrittel`).** Der Satz zeigt nur, dass die zweite Sitzung nicht strenger ist als die erste.
* **Gleichstand ist abgelehnt (`noe_beschluss_gleichstand_abgelehnt`).** § 51 Abs 2 („Eine Stimmenthaltung ist nicht zulässig“) ist im Modell
  keine Eingabe: ja zählt die Zustimmungen, alles andere zählt nicht für den Antrag.

## Nicht modelliert

* § 45 Abs 2 (Frist „acht Tage“ zur Einberufung und „drei Wochen“ zur Abhaltung nach dem Verlangen): nicht gerechnet, nur das
  Drittel (`NOeGO.Gemeinderat.verlangenReicht`).
* Die Fünf-Tage-Grenze und die Verschiebung nach § 45 Abs 3 Satz 1 und 2 sind nur in `vorlaufDatum` (Daten) gerechnet; `NOeGO.Gemeinderat.vorlauf` (Kalendertage) rechnet die Verschiebung nicht.
* § 48 Abs 2 Satz 1 und § 48 Abs 3 (die zweite Sitzung setzt die zweite Einberufung und das Nichterscheinen voraus, ausdrücklicher
  Hinweis in der zweiten Einberufung): `NOeGO.Gemeinderat.beschlussfaehigZweiteSitzung` prüft nur die Anwesenheit, die Voraussetzungen sind Annahme des Aufrufers.
* Unmögliche Eingaben (mehr Zustimmungen als Anwesende) entscheidet `NOeGO.Gemeinderat.beschluss` nicht: das Ergebnis ist dort offen.
* „soweit gesetzlich nichts anderes bestimmt ist“ (§ 51 Abs 1): abweichende Mehrheiten sind nicht gerechnet; `NOeGO.Gemeinderat.beschluss` ist nur
  der Regelfall.
* § 45 Abs 3 Satz 1 (Schriftform, Tagesordnung, nachweisliche Zustellung) und Satz 3 bis 5 (elektronische Übermittlung, Zustellgesetz). Satz 7 („Eine telefonische Bekanntgabe ist nicht geeignet, eine mangelhafte Ladung zu sanieren“) schränkt die Heilung ein: geheilt ist die Heilung nach Satz 6, nicht durch bloß telefonische Bekanntgabe.
* § 45 Abs 4 (Abwesenheit von der Abgabestelle) und § 47 (Befreiung von der Anwesenheitspflicht).
* § 50 (Befangenheit) und § 51 Abs 3 (Form der Abstimmung).

-/

-- Modultabelle: §§ 45 Abs 2 und 3, 48 Abs 1 und 2, 51 Abs 1, 2 und 4 NÖ GO (Niederösterreich) | `vorlauf_fuenf_tage`, `beschlussfaehig_zweidrittel`, `noe_beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.NOeGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 45 Abs 3: spätestens am fünften Tag vor der Sitzung (tage sind Kalendertage). Ohne Erscheinen oder Kenntnisbekanntgabe
(§ 45 Abs 3 Satz 6) ist der Vorlauf unter fünf Tagen nein; ab fünf Tagen offen, weil die Verschiebung bei
Samstag, Sonntag und Feiertag nicht gerechnet ist. geheilt ist die Tatsache, dass das Mitglied erschienen ist oder
Kenntnis bekannt gegeben hat. -/
def vorlauf (tage : Nat) (geheilt : Bool) : Wertung :=
  if geheilt then .ja else if 5 ≤ tage then .offen else .nein

/-- Frei von Fristende im Sinn von § 45 Abs 3 Satz 2: Samstag, Sonntag (Wochentag 5 und 6 nach `AVG.Fristen.wtNr`) oder gesetzlicher
Feiertag nach § 7 Abs 2 ARG. -/
def stichtagFrei (t : AustrianLawLean.AVG.Fristen.Tag) : Bool :=
  decide (5 ≤ AustrianLawLean.AVG.Fristen.wtNr t) ||
    AustrianLawLean.ARG.Feiertage.istFeiertag (AustrianLawLean.Grundlagen.Datum.ofTag t)

/-- § 45 Abs 3 Satz 1 und 2: der späteste Tag der Zustellung. Der Stichtag ist der fünfte Tag vor der Sitzung; fällt er auf einen
Samstag, Sonntag oder Feiertag, ist es der vorhergehende Werktag (`rueckVerschiebeP`, höchstens `maxVerschiebung` Schritte). -/
def stichtag (sitzung : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.AVG.Fristen.Tag :=
  AustrianLawLean.Grundlagen.Fristende.rueckVerschiebeP stichtagFrei AustrianLawLean.AVG.Fristen.maxVerschiebung (sitzung.toTag - 5)

/-- § 45 Abs 3: wie `vorlauf`, aber aus den Daten von Zustellung und Sitzung, mit der Verschiebung des Stichtags auf den
vorhergehenden Werktag (Lesart im Befund). Ohne Heilung ist die Zustellung am Stichtag oder früher ja, später nein; geheilt
(Erscheinen oder Kenntnisbekanntgabe) ist immer ja. -/
def vorlaufDatum (sitzung zustellung : AustrianLawLean.Grundlagen.Datum) (geheilt : Bool) : Wertung :=
  if geheilt then .ja else if zustellung.toTag ≤ stichtag sitzung then .ja else .nein

/-- § 48 Abs 1: beschlussfähig, wenn mindestens zwei Drittel der Mitglieder zur Zeit der Beschlussfassung anwesend sind. -/
def beschlussfaehig (anwesend mitglieder : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder (mindestensZweiDrittel anwesend mitglieder)

/-- § 48 Abs 2: zweite Sitzung, beschlussfähig mit mehr als der Hälfte der Mitglieder. Annahme, nicht geprüft: Die
Mitglieder sind zum zweiten Mal zur Beratung über denselben Gegenstand berufen, beim ersten Mal waren nicht genug erschienen, und
die zweite Einberufung weist ausdrücklich darauf hin (Abs 3). -/
def beschlussfaehigZweiteSitzung (anwesend mitglieder : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder (mehrAlsHaelfteDerMitglieder anwesend mitglieder)

/-- § 45 Abs 2: ein Drittel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Wertung :=
  pruefeZahl verlangende mitglieder (mindestensEinTeil 3 verlangende mitglieder)

/-- § 51 Abs 1, 2 und 4: mehr als die Hälfte der anwesenden Mitglieder stimmt zu. Enthaltung gibt es nicht; ja und
anwesend zählen alle Stimmen, `anwesend - ja` sind die Gegenstimmen. Bei Gleichstand ist der Antrag abgelehnt. -/
def beschluss (ja anwesend : Nat) : Ergebnis := einfacheMehrheit ja anwesend

/-! ## Einberufung -/

/-- Beispiel: fünf Tage sind die Regel, aber nur „offen“, solange die Verschiebung nicht geprüft ist;
vier Tage ohne Erscheinen sind nicht rechtzeitig. -/
example : vorlauf 5 false = .offen ∧ vorlauf 4 false = .nein := by decide

/-- Erscheinen oder Kenntnisbekanntgabe heilt die Frist. -/
example : vorlauf 0 true = .ja := by decide

/-- Grenze: vier Tage sind ohne Heilung nicht rechtzeitig, fünf Tage sind es noch nicht sicher. -/
theorem vorlauf_fuenf_tage (tage : Nat) :
    vorlauf tage false = .nein ↔ tage < 5 := by
  unfold vorlauf
  by_cases h : 5 ≤ tage
  · have hn : ¬ tage < 5 := by omega
    simp [h, hn]
  · have hl : tage < 5 := by omega
    simp [h, hl]

/-- Grenzfall ohne Verschiebung: Sitzung am Mittwoch, 14. Oktober 2026; der fünfte Tag davor ist Freitag, 9. Oktober 2026
(Werktag). Zustellung am 9. Oktober ist rechtzeitig, am 10. Oktober (Samstag) nicht. -/
example : vorlaufDatum ⟨2026, 10, 14⟩ ⟨2026, 10, 9⟩ false = .ja ∧ vorlaufDatum ⟨2026, 10, 14⟩ ⟨2026, 10, 10⟩ false = .nein := by
  decide +kernel

/-- Grenzfall mit Verschiebung vom Wochenende: Sitzung am Donnerstag, 22. Oktober 2026; der fünfte Tag davor ist Samstag,
17. Oktober 2026, die Frist rückt auf Freitag, 16. Oktober 2026: Zustellung am 16. Oktober ist rechtzeitig, am 17. Oktober (Samstag) nicht. -/
example : vorlaufDatum ⟨2026, 10, 22⟩ ⟨2026, 10, 16⟩ false = .ja ∧ vorlaufDatum ⟨2026, 10, 22⟩ ⟨2026, 10, 17⟩ false = .nein := by
  decide +kernel

/-- Grenzfall Feiertag: Sitzung am Sonntag, 13. Dezember 2026; der fünfte Tag davor ist Dienstag, 8. Dezember 2026 (Mariä Empfängnis,
Feiertag), die Frist rückt auf Montag, 7. Dezember 2026: Zustellung am 7. Dezember ist rechtzeitig, am 8. Dezember nicht. -/
example : vorlaufDatum ⟨2026, 12, 13⟩ ⟨2026, 12, 7⟩ false = .ja ∧ vorlaufDatum ⟨2026, 12, 13⟩ ⟨2026, 12, 8⟩ false = .nein := by
  decide +kernel

/-- Die Heilung gilt auch bei der Rechnung mit Daten: zu spät zugestellt, aber geheilt. -/
example : vorlaufDatum ⟨2026, 10, 14⟩ ⟨2026, 10, 13⟩ true = .ja := by decide +kernel

/-- Der Stichtag liegt nie nach dem fünften Tag vor der Sitzung: die Verschiebung verkürzt den Vorlauf nie. -/
theorem stichtag_nicht_nach_fuenftem_tag (sitzung : AustrianLawLean.Grundlagen.Datum) :
    stichtag sitzung ≤ sitzung.toTag - 5 :=
  AustrianLawLean.Grundlagen.Fristende.rueckVerschiebeP_le _ _ _

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, sieben anwesend, beschlussfähig; sechs nicht. -/
example : beschlussfaehig 7 10 = .ja ∧ beschlussfaehig 6 10 = .nein := by decide

/-- Unmögliche Zahlen bleiben offen: null Mitglieder, mehr Anwesende als Mitglieder. -/
example : beschlussfaehig 0 0 = .offen ∧ beschlussfaehig 15 10 = .offen ∧ beschlussfaehigZweiteSitzung 0 0 = .offen ∧
    verlangenReicht 0 0 = .offen ∧ verlangenReicht 11 10 = .offen := by decide

/-- Zweite Sitzung: sechs von zehn reichen (mehr als die Hälfte), fünf nicht. -/
example : beschlussfaehigZweiteSitzung 6 10 = .ja ∧ beschlussfaehigZweiteSitzung 5 10 = .nein := by decide

/-- Wer in der ersten Sitzung mit zwei Dritteln beschlussfähig ist, ist in der zweiten Sitzung mit mehr als der Hälfte
beschlussfähig. -/
theorem beschlussfaehig_zweidrittel (a m : Nat) (h : beschlussfaehig a m = .ja) :
    beschlussfaehigZweiteSitzung a m = .ja := by
  unfold beschlussfaehig at h
  unfold beschlussfaehigZweiteSitzung
  rw [pruefeZahl_ja] at h ⊢
  obtain ⟨hm, ha, hb⟩ := h
  refine ⟨hm, ha, ?_⟩
  simp only [mindestensZweiDrittel, mehrAlsHaelfteDerMitglieder, decide_eq_true_eq] at hb ⊢
  omega

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen (§ 51 Abs 4). -/
theorem noe_beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  exact einfacheMehrheit_gleichstand n

/-- Grenze des Verlangens (1/3 der Mitglieder): bei 9 Mitgliedern reichen 3, 2 nicht. -/
example : verlangenReicht 3 9 = .ja ∧ verlangenReicht 2 9 = .nein ∧ verlangenReicht 3 10 = .nein := by decide

end AustrianLawLean.NOeGO.Gemeinderat
