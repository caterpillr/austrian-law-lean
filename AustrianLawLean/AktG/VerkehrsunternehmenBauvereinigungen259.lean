import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Aktiengesellschaft: Bahn, Schiffahrt, Post- und Fernmeldeaufsicht und gemeinnützige Bauvereinigungen (§§ 259, 260 AktG, Anlage 1)

Das Modul erfasst die Sonderregeln für die Rechnungslegung öffentlicher Verkehrsunternehmen (§ 259 Abs 1), den Ersatz der Abschlussprüfung durch
die Prüfung der Aufsichtsbehörde (Abs 2), die Vertreter der Behörde (Abs 3), die Verweise des § 260 auf das UGB für gemeinnützige Bauvereinigungen
(Wohnbaugesellschaften nach dem Wohnungsgemeinnützigkeitsgesetz, WGG) und die eigenen Regeln der Anlage 1. Ein **Formblatt** ist ein amtlich
vorgeschriebenes Muster für den Jahresabschluss. Die Funktionen mit einem Tag antworten ab dem 1. August 2009 (sonst `none`); die Funktionen zur Anlage 1
und die Paragraphenregel `bauvereinigungRegel260` fragen nicht nach dem Tag.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 259 (`NOR40109418`), § 260 (`NOR40109419`), Anl. 1
(`NOR40269137`) in der Fassung BGBl. Nr. 532/1993. Frühere Fassungen: § 259 `NOR40070185`, § 260 `NOR40070186` und § 260 `NOR12035606`. § 13 Eisenbahngesetz 1957
(`NOR40176406`, seit 27. November 2015; früher `NOR12146257`). § 23 WGG (`NOR40177548`).

Zitate:
  * § 259 Abs 1: „Für Jahresabschlüsse von Aktiengesellschaften, bei denen die Erwerbung oder Ausübung einer eisenbahnrechtlichen Konzession zum Gegenstand des Unternehmens gehört oder die Unternehmungen auf dem Gebiet der Schiffahrt betreiben, gelten, wenn diese Geschäftszweige den Hauptbetrieb darstellen, unbeschadet einer weiteren Gliederung die §§ 222 bis 243 UGB insoweit, als nicht der Bundesminister für Justiz im Einvernehmen mit dem in seinem Wirkungsbereich berührten Bundesminister verbindliche Formblätter festlegt; die §§ 201 bis 211 UGB gelten sinngemäß.“
  * § 259 Abs 2 Satz 1: „Bei Aktiengesellschaften, bei denen die Erwerbung oder Ausübung einer eisenbahnrechtlichen Konzession zum Gegenstand des Unternehmens gehört, kann, wenn dieser Geschäftszweig den Hauptbetrieb darstellt, die Hauptversammlung beschließen, daß die aktienrechtliche Abschlußprüfung durch die aufsichtsbehördliche Prüfung des Jahresabschlusses ersetzt wird.“
  * § 259 Abs 2 Satz 2: „Ein solcher Beschluß setzt voraus, daß die eisenbahnrechtliche Aufsichtsbehörde einer solchen Übernahme der aktienrechtlichen Abschlußprüfung jeweils zugestimmt hat.“
  * § 259 Abs 2 Satz 3: „Die Prüfung durch die Aufsichtsbehörde hat sinngemäß nach Maßgabe der §§ 269, 272, 273 und 274 UGB zu erfolgen.“
  * § 259 Abs 2 Satz 4: „Diese Bestimmungen sind auch auf Aktiengesellschaften, für die das Bundesministerium für öffentliche Wirtschaft und Verkehr hinsichtlich des Post- und Fernmeldewesens Aufsichtsbehörde ist, anzuwenden.“
  * § 259 Abs 3 Satz 1: „An den Versammlungen und Sitzungen der Organe von im Abs. 1 genannten Aktiengesellschaften können Vertreter der Aufsichtsbehörde teilnehmen.“
  * § 259 Abs 3 Satz 2: „Sie überwachen die Einhaltung der Rechtsvorschriften und der sich aus den Genehmigungen und der Satzung ergebenden Verpflichtungen.“
  * § 259 Abs 3 Satz 3: „Für die im Abs. 2 genannten Aktiengesellschaften gilt § 13 des Eisenbahngesetzes 1957.“
  * § 260: „Für Aktiengesellschaften, die auf Grund der hiefür geltenden gesetzlichen Bestimmungen als gemeinnützige Bauvereinigungen anerkannt sind, gelten die §§ 201 bis 211, 260, 274 und 275 UGB sinngemäß, die §§ 268 bis 273 und 276 UGB gelten nicht.“
  * Anl 1 Z 8 Satz 2: „Aktien oder Anteile einer Kapitalgesellschaft, deren Nennbeträge insgesamt den vierten Teil des Grundkapitals dieser Gesellschaft erreichen, gelten im Zweifel als Beteiligung;“
  * Anl 1, Bahn, Aktivseite III Z 3: „eigene Aktien oder Aktien einer herrschenden Gesellschaft (Nennbetrag ... S)“
  * Anl 1, Bahn, Passivseite VII Z 1: „Anleihen (davon sind ... S dinglich gesichert)“
  * Anl 1, Schiffahrt, Aktivseite II Z 1a: „bebaute Grundstücke mit Wohngebäuden, davon auf fremdem Grund“
  * Anl 1, Schiffahrt, Aktivseite III Z 2f: „eigene Aktien und Anteile an einer Obergesellschaft, unter Angabe ihres Nennbetrags“
  * Anl 1, Schiffahrt, Passivseite IV Z 1: „Anleihen, unter Angabe ihrer dinglichen Sicherung“
  * Anl 1, Schiffahrt, Gewinn- und Verlustrechnung, Fußnote: „Aufwand für Eigenleistung ist in Z 1 - 3 und 5 enthalten“
  * Anl 1 Satz 4: „I. Grundkapital: die Gesamtnennbeträge der Aktien jeder Gattung sind gesondert anzugeben; bedingtes Kapital istmit dem Nennbetrag zu vermerken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), Justiz: ‚AktG §259‘ und ‚AktG §260‘ kein Rechtssatz; in Entscheidungstexten ‚§ 260 AktG‘ 4 Treffer, ‚§ 259 AktG‘
1 Treffer (1Ob18/53, zu einer früheren Fassung, nicht gelesen).

* **OGH 6Ob18/21x** (23. Juni 2021), zu § 23 Abs 2 WGG: Aus dem Verweis auf das UGB und § 260 AktG folgt die Maßgeblichkeit der §§ 201 bis 211 UGB
  für die Bilanzierung einer gemeinnützigen Bauvereinigung. Im Modell: `ugbFuerBauvereinigung260` gibt für diese Paragraphen `besteht`. Die
  weiteren Treffer (6Ob214/24z, 6Ob136/12m, 6Ob137/12h) sind nicht für diese Rechnung verwendet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Abs 1 spricht von Formblättern, die der Justizminister ‚festlegt‘. Die Anlage 1 (1993) enthält zwei Formblätter (Bahn und Schiffahrt). Ob sie ein solches
  Formblatt ist und wie weit sie neben den §§ 222 bis 243 UGB gilt, ist hier eine Eingabe (`ugb222bis243_259`).
* Abs 2 Satz 4 nennt das Bundesministerium für öffentliche Wirtschaft und Verkehr; welche Behörde diese Aufgabe heute hat, ist nicht geprüft. Abs 3 Satz 3
  verweist auf § 13 des Eisenbahngesetzes 1957; dessen Inhalt hat sich geändert (heute Genehmigungen und Staatskommissär nur für Infrastrukturunternehmen und
  ihre großen Eigentümer), den Verweis rechnet `eisbg13Gilt259` nur als Geltung, nicht als Inhalt (`pruefungErsetzt259`).
* § 23 Abs 2 WGG verweist auf § 260 AktG in der Fassung des Zweiten Wohnrechtsänderungsgesetzes (älterer Wortlaut mit HGB). Die hier gerechnete Fassung ist
  die geltende des AktG; die Rechnung für WGG-Gesellschaften steht im WGG-Modul (`ugbFuerBauvereinigung260`,
  `WGG.GrundsaetzeFixpreisband.rechnungslegungNachUgb`).

## Befunde

* **Bahn und Schiffahrt nur im Hauptbetrieb (`rechnungslegung259_beispiele`):** Sonst gelten die allgemeinen Regeln.
* **Ersatz der Abschlussprüfung nur mit beidem (`pruefungErsetzt259_beispiele`):** Beschluss der Hauptversammlung und Zustimmung der Behörde für
  die jeweilige Übernahme; die Schiffahrt allein genügt nicht.
* **Gemeinnützige Bauvereinigungen (`bauvereinigung260_grenzen`):** Die §§ 268 bis 273 und 276 UGB gelten nicht, die §§ 201 bis 211, 260, 274 und 275
  sinngemäß.
* **Beteiligung (`anlage259_beispiele`):** Schon ab einem Viertel des Grundkapitals der anderen Gesellschaft gilt ein Anteil im Zweifel als
  Beteiligung.
* **Zusatzangaben der Formblätter (`angaben259_beispiele`):** Etwa beim Posten Anleihen ist die dingliche Sicherung anzugeben, bei eigenen Aktien der Nennbetrag.

**Annahmen:** (1) Hauptbetrieb, Formblatt und Widerlegung sind Wertungen. (2) § 260 zählt Paragraphen mit Buchstaben (§ 269a) zu ihrer Nummer.
(3) Ein Posten, den § 259 Abs 2 Satz 4 betrifft, braucht dafür vielleicht keinen Hauptbetrieb; dort `offen`.

## Nicht modelliert

* Die Gliederung der Formblätter und die Abgrenzung der Posten untereinander (‚soweit sie nicht ... aufzuführen sind‘) sowie der Ausweis des Gewinn- und
  Verlustvortrags; gerechnet sind die Zusatzangaben bei einzelnen Posten und die Zweifelsregel zur Beteiligung.
* @nicht-modelliert 10011302/p13: Der Inhalt des § 13 EisbG ist nicht gerechnet; § 259 Abs 3 Satz 3 verweist auf ihn (`eisbg13Gilt259`).
* @nicht-modelliert anl1: Katalog: Gliederung der zwei Formblätter (Bahn und Schiffahrt) und Abgrenzung der Posten; Zusatzangaben und Zweifelsregel sind gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 259, 260 AktG, Anl. 1 AktG, § 13 EisbG, § 23 WGG | `rechnungslegung259_beispiele`, `pruefungErsetzt259_beispiele`, `bauvereinigung260_grenzen`, `anlage259_beispiele`, `angaben259_beispiele`

namespace AustrianLawLean.AktG.VerkehrsunternehmenBauvereinigungen259

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Beginn der gelesenen Fassungen des § 259 (`NOR40109418`) und des § 260 (`NOR40109419`). -/
def fassung259 : Datum := ⟨2009, 8, 1⟩

/-- Antworten nur ab der gelesenen Fassung. -/
def seit259 {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag fassung259 then none else some x

/-! ## Rechnungslegung der Bahn- und Schiffahrtsunternehmen (§ 259 Abs 1) -/

/-- **§ 259 Abs 1:** Ist die Gesellschaft ein öffentliches Verkehrsunternehmen dieses Absatzes: Die Erwerbung oder Ausübung einer eisenbahnrechtlichen
    Konzession gehört zum Unternehmensgegenstand, oder sie betreibt Unternehmungen der Schiffahrt, und ‚diese Geschäftszweige‘ sind der Hauptbetrieb
    (Wertung). -/
def verkehrsunternehmen259 (konzessionImGegenstand schiffahrt : Bool) (hauptbetrieb : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (konzessionImGegenstand || schiffahrt)) hauptbetrieb

/-- **§ 259 Abs 1:** Gelten für eine Frage des Jahresabschlusses die §§ 222 bis 243 UGB? Nur wenn der Absatz greift (sonst ‚nicht geregelt‘: dann
    entscheidet er nicht), und nur insoweit, als kein verbindliches Formblatt für diese Frage festgelegt ist (`formblattRegelt`): soweit es regelt,
    `ausgeschlossen`. Offen, wenn Hauptbetrieb oder Formblatt offen.
    * @key p259/abs1 -/
def ugb222bis243_259 (tag : Datum) (konzessionImGegenstand schiffahrt : Bool) (hauptbetrieb formblattRegelt : Wertung) : Option Ausgang :=
  seit259 tag (match verkehrsunternehmen259 konzessionImGegenstand schiffahrt hauptbetrieb with
    | .nein => .nichtGeregelt
    | .offen => .offen
    | .ja => match formblattRegelt with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen)

/-- **§ 259 Abs 1 Halbsatz 2:** Gelten die §§ 201 bis 211 UGB sinngemäß? Bei jedem Unternehmen, auf das Abs 1 zutrifft, unabhängig vom Formblatt;
    sonst ‚nicht geregelt‘.
    * @key p259/abs1 -/
def ugb201bis211_259 (tag : Datum) (konzessionImGegenstand schiffahrt : Bool) (hauptbetrieb : Wertung) : Option Ausgang :=
  seit259 tag (match verkehrsunternehmen259 konzessionImGegenstand schiffahrt hauptbetrieb with
    | .nein => .nichtGeregelt
    | .offen => .offen
    | .ja => .besteht)

/-! ## Aufsichtsbehördliche Prüfung statt Abschlussprüfung (§ 259 Abs 2) -/

/-- Wer die Ersetzung beschließen kann: eine Gesellschaft mit eisenbahnrechtlicher Konzession als Hauptbetrieb, oder eine, für die das im Text genannte
    Ministerium im Post- und Fernmeldewesen Aufsichtsbehörde ist (Abs 2 Satz 4). -/
structure Pruefungsfall259 where
  /-- Die Erwerbung oder Ausübung einer eisenbahnrechtlichen Konzession gehört zum Gegenstand. -/
  konzessionImGegenstand : Bool
  /-- Dieser Geschäftszweig ist der Hauptbetrieb. -/
  hauptbetrieb : Wertung
  /-- Aufsichtsbehörde hinsichtlich des Post- und Fernmeldewesens ist das im Satz 4 genannte Ministerium. -/
  postAufsicht : Bool
  deriving DecidableEq, Repr

/-- **§ 259 Abs 2 Satz 1 und 4:** Ist die Gesellschaft eine, deren Hauptversammlung die Ersetzung beschließen kann? Eisenbahnkonzession mit Hauptbetrieb
    (die Schiffahrt allein genügt nicht), oder Post- und Fernmeldeaufsicht. Ob bei Satz 4 auch ein Hauptbetrieb nötig ist, sagt der Text nicht: bei
    Post ohne Hauptbetrieb `offen`.
    * @key p259/abs2/satz1
    * @key p259/abs2/satz4 -/
def ersetzungMoeglich259 (f : Pruefungsfall259) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool f.konzessionImGegenstand) f.hauptbetrieb)
    (if f.postAufsicht then (if f.hauptbetrieb = .ja then .ja else .offen) else .nein)

/-- **§ 259 Abs 2 Satz 1 und 2:** Ist die aktienrechtliche Abschlussprüfung eines Jahres ersetzt? Dafür braucht es den Beschluss der Hauptversammlung
    und die Zustimmung der eisenbahnrechtlichen Aufsichtsbehörde ‚jeweils‘ (also für die jeweilige Übernahme). Fehlt Beschluss oder Zustimmung,
    `ausgeschlossen` (‚setzt voraus‘); ist die Gesellschaft keine solche, ‚nicht geregelt‘.
    * @key p259/abs2/satz1
    * @key p259/abs2/satz2 -/
def pruefungErsetzt259 (tag : Datum) (f : Pruefungsfall259) (beschluss zustimmungFuerDiesePruefung : Bool) : Option Ausgang :=
  seit259 tag (match ersetzungMoeglich259 f with
    | .nein => .nichtGeregelt
    | m =>
      if beschluss && zustimmungFuerDiesePruefung then (if m = .ja then .besteht else .offen)
      else .ausgeschlossen)

/-- **§ 259 Abs 2 Satz 3:** Nach welchen Bestimmungen des UGB prüft die Aufsichtsbehörde sinngemäß? Nach den §§ 269, 272, 273 und 274, wenn die
    Prüfung ersetzt ist; zu anderen Paragraphen (etwa § 268, § 270 oder § 271 UGB) sagt der Satz nichts.
    * @key p259/abs2/satz3 -/
def pruefungNach259 (tag : Datum) (f : Pruefungsfall259) (beschluss zustimmung : Bool) (paragraph : Nat) : Option Ausgang :=
  match pruefungErsetzt259 tag f beschluss zustimmung with
  | none => none
  | some .besteht =>
    some (if paragraph = 269 ∨ paragraph = 272 ∨ paragraph = 273 ∨ paragraph = 274 then .besteht else .nichtGeregelt)
  | some .offen => some (if paragraph = 269 ∨ paragraph = 272 ∨ paragraph = 273 ∨ paragraph = 274 then .offen else .nichtGeregelt)
  | some _ => some .nichtGeregelt

/-! ## Vertreter der Aufsichtsbehörde (§ 259 Abs 3) -/

/-- **§ 259 Abs 3 Satz 1:** Dürfen Vertreter der Aufsichtsbehörde an Versammlungen und Sitzungen der Organe teilnehmen? Bei den ‚im Abs. 1 genannten‘
    Gesellschaften. Ob dazu auch der Hauptbetrieb gehört, sagt der Verweis nicht: ohne Hauptbetrieb `offen`.
    * @key p259/abs3/satz1 -/
def teilnahmeAufsicht259 (tag : Datum) (konzessionImGegenstand schiffahrt : Bool) (hauptbetrieb : Wertung) : Option Ausgang :=
  seit259 tag (if konzessionImGegenstand || schiffahrt then (if hauptbetrieb = .ja then .besteht else .offen) else .nichtGeregelt)

/-- Was die Vertreter nach Satz 2 überwachen könnten. -/
inductive Gegenstand259 where
  | rechtsvorschriften
  | verpflichtungenAusGenehmigungen
  | verpflichtungenAusSatzung
  /-- Die Zweckmäßigkeit der Geschäftsführung (im Satz nicht genannt). -/
  | zweckmaessigkeit
  deriving DecidableEq, Repr

/-- **§ 259 Abs 3 Satz 2:** Überwachen die Vertreter (‚Sie‘, also die der Aufsichtsbehörde bei den ‚im Abs. 1 genannten‘ Gesellschaften) das? Die
    Einhaltung der Rechtsvorschriften und der Verpflichtungen aus Genehmigungen und Satzung: ja, bei Hauptbetrieb; ohne Hauptbetrieb `offen` wie in Satz 1.
    Anderes nennt der Satz nicht, bei anderen Gesellschaften ‚nicht geregelt‘.
    * @key p259/abs3/satz2 -/
def ueberwachung259 (tag : Datum) (konzessionImGegenstand schiffahrt : Bool) (hauptbetrieb : Wertung) (g : Gegenstand259) : Option Ausgang :=
  seit259 tag (match g with
    | .zweckmaessigkeit => .nichtGeregelt
    | _ => if konzessionImGegenstand || schiffahrt then (if hauptbetrieb = .ja then .besteht else .offen) else .nichtGeregelt)

/-- **§ 259 Abs 3 Satz 3:** Gilt § 13 Eisenbahngesetz 1957? Für die in Abs 2 genannten Gesellschaften (Eisenbahnkonzession als Hauptbetrieb oder
    Post- und Fernmeldeaufsicht). Was § 13 heute vorsieht, steht im Kopf. Sonst ‚nicht geregelt‘.
    * @key p259/abs3/satz3 -/
def eisbg13Gilt259 (tag : Datum) (f : Pruefungsfall259) : Option Ausgang :=
  seit259 tag (match ersetzungMoeglich259 f with
    | .ja => .besteht
    | .offen => .offen
    | .nein => .nichtGeregelt)

/-! ## Gemeinnützige Bauvereinigungen (§ 260) -/

/-- **§ 260 (Kern ohne Zeitangabe):** Die Paragraphengruppen: §§ 201 bis 211, 260, 274 und 275 UGB `besteht`, §§ 268 bis 273 und 276 UGB
    `ausgeschlossen`, andere und nicht anerkannte Gesellschaften ‚nicht geregelt‘. Paragraphen mit Buchstaben (§ 269a, § 271a) zählen zu ihrer Nummer.
    Auch `GmbHG.Pflichten21.bauvereinigungUgb23` rechnet mit dieser Regel. -/
def bauvereinigungRegel260 (anerkannt : Bool) (paragraph : Nat) : Ausgang :=
  if !anerkannt then .nichtGeregelt
  else if (201 ≤ paragraph ∧ paragraph ≤ 211) ∨ paragraph = 260 ∨ paragraph = 274 ∨ paragraph = 275 then .besteht
  else if (268 ≤ paragraph ∧ paragraph ≤ 273) ∨ paragraph = 276 then .ausgeschlossen
  else .nichtGeregelt

/-- **§ 260:** Gilt der Paragraph des UGB (nach der Nummer) für eine AG, die als gemeinnützige Bauvereinigung anerkannt ist? Die Regel ist
    `bauvereinigungRegel260`; ab dem 1. August 2009, davor `none`.
    * @key p260/t1 -/
def ugbFuerBauvereinigung260 (tag : Datum) (anerkannt : Bool) (paragraph : Nat) : Option Ausgang :=
  seit259 tag (bauvereinigungRegel260 anerkannt paragraph)

/-! ## Formblatt der Anlage 1 -/

/-- **Anl 1, I. Formblatt, Aktivseite II Z 8 Satz 2:** Gelten Aktien oder Anteile einer Kapitalgesellschaft im Zweifel als Beteiligung? Wenn ihre
    Nennbeträge insgesamt den vierten Teil des Grundkapitals dieser Gesellschaft erreichen, und zwar solange das Gegenteil nicht bewiesen ist
    (`widerlegt`): dann `besteht` die Vermutung, bewiesenes Gegenteil `ausgeschlossen`; darunter ‚nicht geregelt‘ (andere Gründe können die Beteiligung
    begründen, Satz 1). Bei Grundkapital 0: `none`.
    * @key anl1/z8/satz2 -/
def beteiligungImZweifel259 (nennbetraege grundkapital : Nat) (widerlegt : Wertung) : Option Ausgang :=
  if grundkapital = 0 then none
  else if grundkapital ≤ 4 * nennbetraege then
    some (match widerlegt with
      | .nein => .besteht
      | .ja => .ausgeschlossen
      | .offen => .offen)
  else some .nichtGeregelt

/-- Die zwei Formblätter der Anlage 1. -/
inductive Formblatt259 where
  | bahn
  | schiffahrt
  deriving DecidableEq, Repr

/-- Die Posten, bei denen die Anlage 1 Zusatzangaben verlangt, und zum Vergleich einer ohne. -/
inductive Posten259 where
  | grundkapital
  | eigeneAktien
  | anleihen
  /-- Bebaute Grundstücke (Schiffahrt, Aktivseite II Z 1 und 2). -/
  | bebauteGrundstuecke
  /-- Instandhaltungsaufwand (Gewinn- und Verlustrechnung). -/
  | instandhaltung
  /-- Ein Posten ohne Zusatzangabe (etwa Stoffvorräte). -/
  | sonstigerPosten
  deriving DecidableEq, Repr

/-- Die Zusatzangaben. -/
inductive Angabe259 where
  /-- Die Gesamtnennbeträge der Aktien jeder Gattung gesondert. -/
  | nennbetragJeGattung
  /-- Ein bedingtes Kapital mit dem Nennbetrag. -/
  | bedingtesKapital
  /-- Der Nennbetrag der eigenen Aktien. -/
  | nennbetragEigeneAktien
  /-- Wie viel dinglich gesichert ist. -/
  | dinglichGesicherterBetrag
  /-- Die dingliche Sicherung. -/
  | dinglicheSicherung
  /-- Der Teil auf fremdem Grund. -/
  | davonAufFremdemGrund
  /-- Der Aufwand für Eigenleistung steht in den Zeilen Z 1 bis 3 und 5, nicht in Z 4. -/
  | eigenleistungInZ1bis3und5
  deriving DecidableEq, Repr

/-- **Anl 1, Formblätter I (Bahn) und II (Schiffahrt):** Welche Zusatzangaben verlangt das Formblatt beim Posten? Bahn: beim Grundkapital die Nennbeträge je
    Gattung und das bedingte Kapital, nur wenn es eines gibt (`bedingtesKapitalVorhanden`); bei eigenen Aktien den Nennbetrag; bei Anleihen den dinglich
    gesicherten Betrag. Schiffahrt: eigene Aktien mit Nennbetrag, Anleihen mit ihrer dinglichen Sicherung, bebaute Grundstücke mit dem Teil auf fremdem
    Grund, beim Instandhaltungsaufwand die Fußnote zur Eigenleistung. Sonst keine.
    * @key anl1/t1/satz4 -/
def angabenAnlage259 (f : Formblatt259) (p : Posten259) (bedingtesKapitalVorhanden : Bool) : List Angabe259 :=
  match f, p with
  | .bahn, .grundkapital => .nennbetragJeGattung :: (if bedingtesKapitalVorhanden then [.bedingtesKapital] else [])
  | _, .eigeneAktien => [.nennbetragEigeneAktien]
  | .bahn, .anleihen => [.dinglichGesicherterBetrag]
  | .schiffahrt, .anleihen => [.dinglicheSicherung]
  | .schiffahrt, .bebauteGrundstuecke => [.davonAufFremdemGrund]
  | .schiffahrt, .instandhaltung => [.eigenleistungInZ1bis3und5]
  | _, _ => []

/-! ## Sätze -/

/-- § 259 Abs 1: Tatbestand, Formblatt ersetzt die §§ 222 bis 243 UGB nur, soweit es regelt; die §§ 201 bis 211 UGB gelten trotzdem sinngemäß. -/
theorem rechnungslegung259_beispiele :
    ugb222bis243_259 ⟨2026, 1, 1⟩ true false .ja .nein = some .besteht ∧ ugb222bis243_259 ⟨2026, 1, 1⟩ false true .ja .ja = some .ausgeschlossen ∧
    ugb222bis243_259 ⟨2026, 1, 1⟩ true false .ja .offen = some .offen ∧ ugb222bis243_259 ⟨2026, 1, 1⟩ true false .offen .ja = some .offen ∧
    ugb222bis243_259 ⟨2026, 1, 1⟩ true false .nein .ja = some .nichtGeregelt ∧ ugb222bis243_259 ⟨2026, 1, 1⟩ false false .ja .nein = some .nichtGeregelt ∧
    ugb222bis243_259 ⟨2009, 7, 31⟩ true false .ja .nein = none ∧ ugb222bis243_259 ⟨2009, 8, 1⟩ true false .ja .nein = some .besteht ∧
    ugb201bis211_259 ⟨2026, 1, 1⟩ false true .ja = some .besteht ∧ ugb201bis211_259 ⟨2026, 1, 1⟩ false true .nein = some .nichtGeregelt ∧
    ugb201bis211_259 ⟨2026, 1, 1⟩ true true .offen = some .offen ∧ ugb201bis211_259 ⟨2009, 7, 31⟩ true true .ja = none := by decide

/-- § 259 Abs 2: Beschluss und Zustimmung der Behörde, beides; die Schiffahrt allein genügt nicht; bei Post ohne Hauptbetrieb offen. -/
theorem pruefungErsetzt259_beispiele :
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ true true = some .besteht ∧
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ true false = some .ausgeschlossen ∧
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ false true = some .ausgeschlossen ∧
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨false, .ja, false⟩ true true = some .nichtGeregelt ∧
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨true, .nein, false⟩ true true = some .nichtGeregelt ∧
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨true, .offen, false⟩ true true = some .offen ∧
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨false, .nein, true⟩ true true = some .offen ∧
    pruefungErsetzt259 ⟨2026, 1, 1⟩ ⟨false, .ja, true⟩ true true = some .besteht ∧
    pruefungErsetzt259 ⟨2009, 7, 31⟩ ⟨true, .ja, false⟩ true true = none := by decide

/-- § 259 Abs 2 Satz 3: sinngemäß nur §§ 269, 272, 273, 274 UGB; ohne Ersetzung keiner. -/
theorem pruefungNach259_beispiele :
    (∀ n ∈ [269, 272, 273, 274], pruefungNach259 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ true true n = some .besteht) ∧
    (∀ n ∈ [268, 270, 271, 275], pruefungNach259 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ true true n = some .nichtGeregelt) ∧
    pruefungNach259 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ true false 269 = some .nichtGeregelt ∧
    pruefungNach259 ⟨2026, 1, 1⟩ ⟨true, .offen, false⟩ true true 269 = some .offen ∧
    pruefungNach259 ⟨2026, 1, 1⟩ ⟨true, .offen, false⟩ true true 268 = some .nichtGeregelt ∧
    pruefungNach259 ⟨2009, 7, 31⟩ ⟨true, .ja, false⟩ true true 269 = none := by decide

/-- § 259 Abs 3: Teilnahme, Überwachung und der Verweis auf § 13 EisbG. -/
theorem aufsicht259_beispiele :
    teilnahmeAufsicht259 ⟨2026, 1, 1⟩ false true .ja = some .besteht ∧ teilnahmeAufsicht259 ⟨2026, 1, 1⟩ true false .nein = some .offen ∧
    teilnahmeAufsicht259 ⟨2026, 1, 1⟩ false false .ja = some .nichtGeregelt ∧ teilnahmeAufsicht259 ⟨2009, 7, 31⟩ true false .ja = none ∧
    ueberwachung259 ⟨2026, 1, 1⟩ true false .ja .rechtsvorschriften = some .besteht ∧
    ueberwachung259 ⟨2026, 1, 1⟩ false true .ja .verpflichtungenAusGenehmigungen = some .besteht ∧
    ueberwachung259 ⟨2026, 1, 1⟩ true false .nein .verpflichtungenAusSatzung = some .offen ∧
    ueberwachung259 ⟨2026, 1, 1⟩ false false .ja .verpflichtungenAusSatzung = some .nichtGeregelt ∧
    ueberwachung259 ⟨2026, 1, 1⟩ true false .ja .zweckmaessigkeit = some .nichtGeregelt ∧
    ueberwachung259 ⟨2009, 7, 31⟩ true false .ja .rechtsvorschriften = none ∧
    eisbg13Gilt259 ⟨2026, 1, 1⟩ ⟨true, .ja, false⟩ = some .besteht ∧ eisbg13Gilt259 ⟨2026, 1, 1⟩ ⟨true, .nein, false⟩ = some .nichtGeregelt ∧
    eisbg13Gilt259 ⟨2026, 1, 1⟩ ⟨false, .ja, false⟩ = some .nichtGeregelt ∧ eisbg13Gilt259 ⟨2026, 1, 1⟩ ⟨false, .nein, true⟩ = some .offen ∧
    eisbg13Gilt259 ⟨2009, 7, 31⟩ ⟨true, .ja, false⟩ = none := by decide

/-- § 260: genau die genannten Paragraphen, an beiden Rändern der Bereiche; nicht anerkannt, keine Aussage. -/
theorem bauvereinigung260_grenzen :
    (∀ n ∈ [201, 211, 260, 274, 275], ugbFuerBauvereinigung260 ⟨2026, 1, 1⟩ true n = some .besteht) ∧
    (∀ n ∈ [268, 273, 276], ugbFuerBauvereinigung260 ⟨2026, 1, 1⟩ true n = some .ausgeschlossen) ∧
    (∀ n ∈ [200, 212, 259, 261, 267, 277], ugbFuerBauvereinigung260 ⟨2026, 1, 1⟩ true n = some .nichtGeregelt) ∧
    ugbFuerBauvereinigung260 ⟨2026, 1, 1⟩ false 268 = some .nichtGeregelt ∧ ugbFuerBauvereinigung260 ⟨2009, 7, 31⟩ true 268 = none ∧
    ugbFuerBauvereinigung260 ⟨2009, 8, 1⟩ true 201 = some .besteht := by decide

/-- Anl 1: die Vermutung beginnt genau beim vierten Teil; Gegenbeweis; das bedingte Kapital ist nur zu vermerken, wenn es besteht. -/
theorem anlage259_beispiele :
    beteiligungImZweifel259 25 100 .nein = some .besteht ∧ beteiligungImZweifel259 24 100 .nein = some .nichtGeregelt ∧
    beteiligungImZweifel259 25 101 .nein = some .nichtGeregelt ∧ beteiligungImZweifel259 25 100 .ja = some .ausgeschlossen ∧
    beteiligungImZweifel259 25 100 .offen = some .offen ∧ beteiligungImZweifel259 25 0 .nein = none := by decide

/-- Anl 1: die Zusatzangaben je Formblatt und Posten; das bedingte Kapital ist nur zu vermerken, wenn es besteht, und nur im Bahnformblatt. -/
theorem angaben259_beispiele :
    angabenAnlage259 .bahn .grundkapital false = [.nennbetragJeGattung] ∧
    angabenAnlage259 .bahn .grundkapital true = [.nennbetragJeGattung, .bedingtesKapital] ∧
    angabenAnlage259 .schiffahrt .grundkapital true = [] ∧
    angabenAnlage259 .bahn .eigeneAktien false = [.nennbetragEigeneAktien] ∧ angabenAnlage259 .schiffahrt .eigeneAktien false = [.nennbetragEigeneAktien] ∧
    angabenAnlage259 .bahn .anleihen false = [.dinglichGesicherterBetrag] ∧ angabenAnlage259 .schiffahrt .anleihen false = [.dinglicheSicherung] ∧
    angabenAnlage259 .schiffahrt .bebauteGrundstuecke false = [.davonAufFremdemGrund] ∧ angabenAnlage259 .bahn .bebauteGrundstuecke false = [] ∧
    angabenAnlage259 .schiffahrt .instandhaltung false = [.eigenleistungInZ1bis3und5] ∧ angabenAnlage259 .bahn .instandhaltung false = [] ∧
    angabenAnlage259 .schiffahrt .sonstigerPosten true = [] ∧ angabenAnlage259 .bahn .sonstigerPosten true = [] := by decide

/-- Die Konzession allein oder die Schiffahrt allein genügt für die sinngemäße Anwendung der §§ 201 bis 211 UGB; bei offenem Hauptbetrieb bleiben die
    Paragraphen der Behördenprüfung offen, die anderen nicht geregelt. -/
theorem zweige259 :
    ugb201bis211_259 ⟨2026, 1, 1⟩ true false .ja = some .besteht ∧
    (∀ n ∈ [269, 272, 273, 274], pruefungNach259 ⟨2026, 1, 1⟩ ⟨true, .offen, false⟩ true true n = some .offen) ∧
    (∀ n ∈ [268, 270, 271, 275], pruefungNach259 ⟨2026, 1, 1⟩ ⟨true, .offen, false⟩ true true n = some .nichtGeregelt) := by decide

end AustrianLawLean.AktG.VerkehrsunternehmenBauvereinigungen259
